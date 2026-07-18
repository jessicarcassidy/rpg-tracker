import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/database.dart';
import 'package:rpg_tracker/features/characters/character_providers.dart';
import 'package:rpg_tracker/models/value_objects.dart';

/// End-to-end stat calculation over hand-built fixtures: proves the detail
/// screen's numbers follow C7 (base + growth×(level−1) → ×Σ% → +Σflat) across a
/// class's growth, a title, and equipped items — now over user-defined string
/// stat ids (StatBlock is a `{statId: value}` map).
void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('base + growth×12, then ×(1+Σ%), then +Σflat', () async {
    const now = 0;
    await db.into(db.classes).insert(ClassesCompanion.insert(
          id: 'cls',
          name: 'Shadow Sovereign',
          statGrowth: const StatBlock({'str': 3, 'agi': 4, 'intel': 7, 'wis': 5, 'end': 3}),
          rarityId: 'r_epic',
          createdAt: now,
          updatedAt: now,
        ));
    await db.into(db.titles).insert(TitlesCompanion.insert(
          id: 'ttl',
          name: 'Archmage',
          percentModifiers: const Value({'intel': 0.10, 'wis': 0.15}),
          flatModifiers: const Value({'intel': 5, 'str': 25}),
          createdAt: now,
          updatedAt: now,
        ));
    await db.batch((b) {
      b.insertAll(db.items, [
        ItemsCompanion.insert(
            id: 'itm_pendant', name: 'Arcane Pendant', itemTypeId: 'it_acc',
            percentBonuses: const Value({'intel': 0.05}), createdAt: now, updatedAt: now),
        ItemsCompanion.insert(
            id: 'itm_staff', name: 'Staff of Whispers', itemTypeId: 'it_wpn',
            flatBonuses: const Value({'intel': 8}), createdAt: now, updatedAt: now),
        ItemsCompanion.insert(
            id: 'itm_cloak', name: 'Shadowveil Cloak', itemTypeId: 'it_armor',
            flatBonuses: const Value({'agi': 5}), percentBonuses: const Value({'agi': 0.05}),
            createdAt: now, updatedAt: now),
      ]);
    });
    await db.into(db.characters).insert(CharactersCompanion.insert(
          id: 'ch',
          name: 'Elara',
          baseStats: const StatBlock({'str': 4, 'agi': 8, 'intel': 14, 'wis': 10, 'end': 6}),
          classId: 'cls',
          level: const Value(12),
          titleIds: const Value(['ttl']),
          equippedItems: const Value(['itm_pendant', 'itm_staff', 'itm_cloak']),
          createdAt: now,
          updatedAt: now,
        ));

    final character = (await db.select(db.characters).get()).single;
    final stats = computeCharacterStats(
      character: character,
      classes: await db.select(db.classes).get(),
      titles: await db.select(db.titles).get(),
      items: await db.select(db.items).get(),
    );

    // Σ% = intel:0.15 (Archmage .10 + Pendant .05), wis:0.15, agi:0.05
    // Σflat = str:25, intel:13 (Archmage 5 + Staff 8), agi:5
    // Level 12 → growth × (12−1) = ×11 (C7: base is the level-1 value).
    expect(stats['str'], 62); // (4 + 3·11)          + 25  → 37+25
    expect(stats['agi'], 59); // (8 + 4·11)·1.05     + 5   → 54.6+5 → 59
    expect(stats['intel'], 117); // (14 + 7·11)·1.15 + 13  → 104.65+13 → 117
    expect(stats['wis'], 74); // (10 + 5·11)·1.15          → 74.75 → 74
    expect(stats['end'], 39); // (6 + 3·11)
    expect(statTotal(stats), 351);
  });
}
