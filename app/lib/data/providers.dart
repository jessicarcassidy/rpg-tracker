import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../domain/stat_engine.dart';
import '../models/enums.dart';
import 'local/database.dart';
import 'reference_validator.dart';
import 'repositories.dart';
import 'settings_cache.dart';

/// Inline-create a managed-list value (species / occupation / material / location_type…)
/// and return its id. The [settingsCacheProvider] stream picks it up automatically
/// (invalidate-on-write, C6). Used by the pickers' "+ Create new …" affordance.
Future<String> createManagedValue(Repository<AppSetting> repo, AppSettingType type, String name) async {
  final id = const Uuid().v4();
  final now = DateTime.now().millisecondsSinceEpoch;
  // Append at the END of the list: inserting everything at sortOrder 0 made the
  // manage-lists reorder arrows swap equal values — a visual no-op.
  final siblings = (await repo.getAll()).where((r) => r.type == type);
  final nextSort = siblings.isEmpty ? 0 : siblings.map((r) => r.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
  await repo.upsert(AppSettingsCompanion.insert(
    id: id,
    type: type,
    name: name,
    sortOrder: Value(nextSort),
    createdAt: now,
    updatedAt: now,
  ));
  return id;
}

/// Cascade-delete a journal and its entries at the DATA layer, in one
/// transaction — never from a UI provider cache, which may not be loaded (C16).
Future<void> deleteJournalCascade(AppDatabase db, String journalId) async {
  await db.transaction(() async {
    await (db.delete(db.journalEntries)..where((t) => t.journalId.equals(journalId))).go();
    await (db.delete(db.journals)..where((t) => t.id.equals(journalId))).go();
  });
}

/// The Riverpod DI seam (C5). Every repository binding lives here; Phase 2 swaps
/// the Drift implementations for synced ones by editing ONLY this file.

/// The single database instance for the app.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

// --- one repository per aggregate (interface-typed; Drift-bound) ---

final characterRepositoryProvider = Provider<Repository<Character>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.characters);
});

final classRepositoryProvider = Provider<Repository<RpgClass>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.classes);
});

final titleRepositoryProvider = Provider<Repository<Title>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.titles);
});

final itemRepositoryProvider = Provider<Repository<Item>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.items);
});

final abilityRepositoryProvider = Provider<Repository<Ability>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.abilities);
});

final snapshotRepositoryProvider = Provider<Repository<Snapshot>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.snapshots);
});

final locationRepositoryProvider = Provider<Repository<Location>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.locations);
});

final notablePersonRepositoryProvider = Provider<Repository<NotablePerson>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.notablePeople);
});

final appSettingRepositoryProvider = Provider<Repository<AppSetting>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.appSettings);
});

final bookRepositoryProvider = Provider<Repository<Book>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.books);
});

final noteRepositoryProvider = Provider<Repository<Note>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.notes);
});

final journalRepositoryProvider = Provider<Repository<Journal>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.journals);
});

final journalEntryRepositoryProvider = Provider<Repository<JournalEntry>>((ref) {
  final db = ref.watch(databaseProvider);
  return DriftRepository(db, db.journalEntries);
});

// --- derived services ---

/// The settings cache (C6), rebuilt reactively on any `app_settings` write so
/// rarity/type/name/color/breadcrumb lookups are always current. A startup gate
/// (M3) awaits its first value before the UI resolves any lookup.
final settingsCacheProvider = StreamProvider<SettingsCache>((ref) {
  return ref.watch(appSettingRepositoryProvider).watchAll().map(SettingsCache.new);
});

/// Pure stat mathematics (C7/C8) — stateless.
final statEngineProvider = Provider<StatEngine>((ref) => const StatEngine());

/// Write-path reference integrity (C3).
final referenceValidatorProvider =
    Provider<ReferenceValidator>((ref) => ReferenceValidator(ref.watch(databaseProvider)));
