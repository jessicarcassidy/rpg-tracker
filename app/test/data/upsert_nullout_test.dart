import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/database.dart';
import 'package:rpg_tracker/data/repositories.dart';
import 'package:rpg_tracker/models/value_objects.dart';

/// Regression for the upsert null-out bug: clearing a nullable field through the
/// repository must persist NULL, not silently keep the old value. (insertOnConflictUpdate
/// omitted null columns from the SET clause — every "clear this field" no-op'd.)
void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('upsert clears a nullable field to NULL on re-save', () async {
    final repo = DriftRepository<Item, $ItemsTable>(db, db.items);
    await repo.upsert(ItemsCompanion.insert(
      id: 'i', name: 'Sword', itemTypeId: 't',
      materialId: const Value('steel'), effectNote: const Value('burns'),
      createdAt: 0, updatedAt: 0,
    ));
    var row = (await repo.getById('i'))!;
    expect(row.materialId, 'steel');
    expect(row.effectNote, 'burns');

    // Clear both optional fields (the C3/C17 "set back to inherit / none" path).
    await repo.upsert(row.copyWith(
      materialId: const Value(null),
      effectNote: const Value(null),
      name: 'Blade',
    ));
    row = (await repo.getById('i'))!;
    expect(row.name, 'Blade', reason: 'non-null edit still persists');
    expect(row.materialId, isNull, reason: 'nulled material must persist as NULL');
    expect(row.effectNote, isNull, reason: 'nulled effect note must persist as NULL');
  });

  test('upsert still updates non-null fields (no regression)', () async {
    final repo = DriftRepository<RpgClass, $ClassesTable>(db, db.classes);
    await repo.upsert(ClassesCompanion.insert(
        id: 'c', name: 'Mage', rarityId: 'r', statGrowth: const StatBlock(), createdAt: 0, updatedAt: 0));
    final row = (await repo.getById('c'))!;
    await repo.upsert(row.copyWith(name: 'Archmage', rarityId: 'r2'));
    final after = (await repo.getById('c'))!;
    expect(after.name, 'Archmage');
    expect(after.rarityId, 'r2');
  });
}
