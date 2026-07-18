import 'package:collection/collection.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/repositories.dart';
import '../../domain/stat_engine.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import 'character_providers.dart';

/// Snapshot + tier-up operations (C8/C10). A snapshot freezes the character's
/// full state (base + calculated stats, titles, gear, abilities, demographics)
/// into an immutable row, with the filter fields (tier/level/class/titles) as
/// columns. Tier-up rolls the class growth into a new base, resets to level 1,
/// bumps the tier, and auto-saves a `tier_completion` snapshot of the old state.
class SnapshotService {
  SnapshotService({
    required this.db,
    required this.characters,
    required this.snapshots,
    required this.classes,
    required this.titles,
    required this.items,
  });

  final AppDatabase db;
  final Repository<Character> characters;
  final Repository<Snapshot> snapshots;
  final Repository<RpgClass> classes;
  final Repository<Title> titles;
  final Repository<Item> items;

  static const _uuid = Uuid();
  static const _engine = StatEngine();

  Future<void> saveSnapshot(
    Character c, {
    SnapshotType type = SnapshotType.manual,
    String? name,
    String? notes,
    String? bookId,
    String? chapter,
  }) async {
    final calc = computeCharacterStats(
      character: c,
      classes: await classes.getAll(),
      titles: await titles.getAll(),
      items: await items.getAll(),
    );
    final now = DateTime.now().millisecondsSinceEpoch;
    await snapshots.upsert(SnapshotsCompanion.insert(
      id: _uuid.v4(),
      characterId: c.id,
      type: type,
      tier: c.currentTier,
      level: c.level,
      classId: c.classId,
      titleIds: Value(c.titleIds),
      bookId: Value(bookId),
      chapter: Value(chapter),
      snapshotData: SnapshotData(
        baseStats: c.baseStats,
        calculatedStats: calc,
        titleIds: c.titleIds,
        equippedItems: c.equippedItems,
        abilities: c.abilities,
        demographics: c.demographics,
      ),
      name: Value(name),
      notes: Value(notes),
      createdAt: now,
      updatedAt: now,
    ));
  }

  /// C8: auto-snapshot the current state, then advance a tier — level → 1,
  /// tier + 1, and set the new base.
  ///
  /// Same class ([newClassId] null / unchanged): the new base is the auto-rollup
  /// `old_base + growth×100` (title/gear bonuses are NOT baked in). Changing class
  /// on tier-up passes [newClassId] plus a hand-entered [baseOverride] — the new
  /// class defines a fresh base, so we use it verbatim instead of the rollup. The
  /// snapshot always freezes the COMPLETING tier (the class you levelled with).
  Future<void> tierUp(Character c, {String? newClassId, StatBlock? baseOverride}) async {
    // One transaction: a failure can't leave a "Tier N completed" snapshot with
    // the character still on tier N (nor duplicate snapshots on retry).
    await db.transaction(() async {
      // Re-read the SAVED row inside the txn — the caller passes a captured
      // widget row that may be stale (an interleaved edit elsewhere), and the
      // freeze is permanent (C10). Abort cleanly if it was deleted mid-edit.
      final cur = await characters.getById(c.id);
      if (cur == null) return;
      await saveSnapshot(cur, type: SnapshotType.tier_completion, name: 'Tier ${cur.currentTier} completed');

      // Roll up with the COMPLETING tier's class growth (the one levelled with).
      final cls = (await classes.getAll()).firstWhereOrNull((x) => x.id == cur.classId);
      final newBase = baseOverride ?? _engine.tierUpBase(oldBase: cur.baseStats, growth: cls?.statGrowth ?? const StatBlock());
      await characters.upsert(cur.copyWith(
        baseStats: newBase,
        classId: newClassId ?? cur.classId,
        currentTier: cur.currentTier + 1,
        level: 1,
        updatedAt: DateTime.now().millisecondsSinceEpoch,
      ));
    });
  }
}

final snapshotServiceProvider = Provider<SnapshotService>((ref) => SnapshotService(
      db: ref.watch(databaseProvider),
      characters: ref.watch(characterRepositoryProvider),
      snapshots: ref.watch(snapshotRepositoryProvider),
      classes: ref.watch(classRepositoryProvider),
      titles: ref.watch(titleRepositoryProvider),
      items: ref.watch(itemRepositoryProvider),
    ));
