import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/database.dart';
import 'package:rpg_tracker/data/repositories.dart';
import 'package:rpg_tracker/features/characters/snapshot_service.dart';
import 'package:rpg_tracker/models/enums.dart';
import 'package:rpg_tracker/models/value_objects.dart';

void main() {
  late AppDatabase db;
  late SnapshotService svc;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    svc = SnapshotService(
      db: db,
      characters: DriftRepository(db, db.characters),
      snapshots: DriftRepository(db, db.snapshots),
      classes: DriftRepository(db, db.classes),
      titles: DriftRepository(db, db.titles),
      items: DriftRepository(db, db.items),
    );
  });
  tearDown(() => db.close());

  // Build an Elara-equivalent fixture over user-defined string stat ids:
  // tier 2, lvl 12, base {4,8,14,10,6}, Shadow growth {3,4,7,5,3}, Archmage
  // title + three equipped items (so the frozen calc matches C7).
  Future<void> seedFixture() async {
    const now = 0;
    await db.into(db.classes).insert(ClassesCompanion.insert(
          id: 'cls', name: 'Shadow Sovereign',
          statGrowth: const StatBlock({'str': 3, 'agi': 4, 'intel': 7, 'wis': 5, 'end': 3}),
          rarityId: 'r_epic', createdAt: now, updatedAt: now,
        ));
    await db.into(db.titles).insert(TitlesCompanion.insert(
          id: 'ttl', name: 'Archmage',
          percentModifiers: const Value({'intel': 0.10, 'wis': 0.15}),
          flatModifiers: const Value({'intel': 5, 'str': 25}),
          createdAt: now, updatedAt: now,
        ));
    await db.batch((b) {
      b.insertAll(db.items, [
        ItemsCompanion.insert(id: 'itm_pendant', name: 'Arcane Pendant', itemTypeId: 'it_acc',
            percentBonuses: const Value({'intel': 0.05}), createdAt: now, updatedAt: now),
        ItemsCompanion.insert(id: 'itm_staff', name: 'Staff of Whispers', itemTypeId: 'it_wpn',
            flatBonuses: const Value({'intel': 8}), createdAt: now, updatedAt: now),
        ItemsCompanion.insert(id: 'itm_cloak', name: 'Shadowveil Cloak', itemTypeId: 'it_armor',
            flatBonuses: const Value({'agi': 5}), percentBonuses: const Value({'agi': 0.05}),
            createdAt: now, updatedAt: now),
      ]);
    });
    await db.into(db.characters).insert(CharactersCompanion.insert(
          id: 'ch', name: 'Elara Nightwhisper',
          baseStats: const StatBlock({'str': 4, 'agi': 8, 'intel': 14, 'wis': 10, 'end': 6}),
          classId: 'cls', currentTier: const Value(2), level: const Value(12),
          titleIds: const Value(['ttl']),
          equippedItems: const Value(['itm_pendant', 'itm_staff', 'itm_cloak']),
          createdAt: now, updatedAt: now,
        ));
  }

  Future<Character> elara() async => (await db.select(db.characters).get()).single;

  test('tierUp: new_base = old + growth×100, level→1, tier+1, auto-snapshots old state', () async {
    await seedFixture();
    final before = await elara();
    await svc.tierUp(before);
    final after = await elara();

    expect(after.currentTier, 3);
    expect(after.level, 1);
    expect(after.baseStats['str'], 304); // 4 + 3×100
    expect(after.baseStats['agi'], 408); // 8 + 4×100
    expect(after.baseStats['intel'], 714); // 14 + 7×100
    expect(after.baseStats['wis'], 510); // 10 + 5×100
    expect(after.baseStats['end'], 306); // 6 + 3×100

    final snaps = (await db.select(db.snapshots).get()).where((s) => s.characterId == before.id).toList();
    expect(snaps, hasLength(1));
    expect(snaps.first.type, SnapshotType.tier_completion);
    expect(snaps.first.tier, 2); // froze the OLD tier/level as filter columns (C10)
    expect(snaps.first.level, 12);
    expect(snaps.first.snapshotData.calculatedStats['intel'], 117); // frozen calc @ tier2 lvl12 (growth×11)
  });

  test('tierUp with a class change: uses the hand-entered base, switches class, snapshot keeps the OLD class', () async {
    await seedFixture();
    // A second class to switch into on tier-up (C8 class-change path).
    await db.into(db.classes).insert(ClassesCompanion.insert(
          id: 'cls2', name: 'Arcane Warden',
          statGrowth: const StatBlock({'str': 9, 'intel': 2}),
          rarityId: 'r_epic', createdAt: 0, updatedAt: 0,
        ));
    final before = await elara();
    const handBase = StatBlock({'str': 500, 'agi': 400, 'intel': 700, 'wis': 500, 'end': 300});
    await svc.tierUp(before, newClassId: 'cls2', baseOverride: handBase);
    final after = await elara();

    expect(after.classId, 'cls2'); // class switched
    expect(after.baseStats, handBase); // hand-entered base used VERBATIM — NOT the rollup
    expect(after.currentTier, 3);
    expect(after.level, 1);

    final snap = (await db.select(db.snapshots).get()).single;
    expect(snap.type, SnapshotType.tier_completion);
    expect(snap.tier, 2); // froze the completing tier
    expect(snap.level, 12);
    expect(snap.classId, 'cls'); // snapshot keeps the OLD class (the one levelled with)
  });

  test('saveSnapshot: a named manual snapshot freezes base stats', () async {
    await seedFixture();
    await svc.saveSnapshot(await elara(), name: 'Before the battle');
    final snap = (await db.select(db.snapshots).get()).single;
    expect(snap.type, SnapshotType.manual);
    expect(snap.name, 'Before the battle');
    expect(snap.snapshotData.baseStats['intel'], 14);
  });
}
