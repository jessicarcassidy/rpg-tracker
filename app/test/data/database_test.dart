import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/database.dart';
import 'package:rpg_tracker/data/repositories.dart';
import 'package:rpg_tracker/models/ability_cost.dart';
import 'package:rpg_tracker/models/enums.dart';
import 'package:rpg_tracker/models/value_objects.dart';

/// End-to-end through real (in-memory) SQLite: proves the JSON TypeConverters,
/// `textEnum` columns, column defaults, and the AbilityCost union all survive a
/// write→read round-trip, plus upsert-by-PK and delete.
void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('character round-trips (JSON + enum + union + defaults)', () async {
    final repo = DriftRepository<Character, $CharactersTable>(db, db.characters);

    await repo.upsert(CharactersCompanion.insert(
      id: 'c1',
      name: 'Elara',
      baseStats: const StatBlock({'str': 4, 'agi': 8, 'intel': 14, 'wis': 10, 'end': 6}),
      classId: 'cls-shadow',
      createdAt: 0,
      updatedAt: 0,
      type: const Value(CharacterType.dungeon_core),
      titleIds: const Value(['t-archmage']),
      abilities: const Value([
        AssignedAbility(
          abilityId: 'ab-1',
          level: 7,
          costOverride: AbilityCost.skillSpell(
            mana: CostComponent(amount: 20, mode: CostMode.fixed),
          ),
        ),
      ]),
    ));

    final read = await repo.getById('c1');
    expect(read, isNotNull);
    expect(read!.name, 'Elara');
    expect(read.baseStats['intel'], 14); // StatBlock JSON, "intel" key
    expect(read.type, CharacterType.dungeon_core); // textEnum
    expect(read.currentTier, 1); // column default
    expect(read.level, 1); // column default
    expect(read.titleIds, ['t-archmage']); // list converter
    expect(read.equippedItems, isEmpty); // '[]' default converter
    expect(read.syncStatus, 0); // sync field default (C2)

    final ability = read.abilities.single;
    expect(ability.level, 7);
    expect((ability.costOverride! as SkillSpellCost).mana!.amount, 20); // union through the DB

    // upsert replaces by PK
    await repo.upsert(read.copyWith(name: 'Elara Nightwhisper'));
    expect((await repo.getById('c1'))!.name, 'Elara Nightwhisper');
    expect(await repo.getAll(), hasLength(1)); // replaced, not duplicated

    await repo.deleteById('c1');
    expect(await repo.getById('c1'), isNull);
  });

  test('watchAll is reactive (re-emits after a write)', () async {
    final repo = DriftRepository<Book, $BooksTable>(db, db.books);
    final emitted = expectLater(repo.watchAll().map((rows) => rows.length), emitsThrough(1));
    await repo.upsert(BooksCompanion.insert(id: 'b1', title: 'The Sunken Depths', createdAt: 0, updatedAt: 0));
    await emitted;
  });
}
