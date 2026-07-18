import 'package:drift/drift.dart';

import 'local/database.dart';

/// The repository abstraction (C5): UI/feature code depends on [Repository] only.
/// Phase 1 binds [DriftRepository]; Phase 2 swaps a synced implementation at the
/// providers with no UI change.
abstract interface class Repository<Row> {
  Stream<List<Row>> watchAll();
  Future<List<Row>> getAll();
  Future<Row?> getById(String id);
  Stream<Row?> watchById(String id);

  /// Insert-or-replace by primary key.
  Future<void> upsert(Insertable<Row> row);
  Future<void> deleteById(String id);
}

/// Generic Drift-backed repository over any table with a text `id` PK (every
/// table has one via the sync mixin). Pure CRUD + reactive streams — all
/// filtering and search happen in-memory on the typed rows in the feature layer
/// (the data volume is tiny), so no per-entity query methods live here.
class DriftRepository<Row extends DataClass, Tbl extends Table> implements Repository<Row> {
  DriftRepository(this._db, this._table);

  final AppDatabase _db;
  final TableInfo<Tbl, Row> _table;

  Expression<bool> _idEq(String id) => _table.columnsByName['id']!.equals(id);

  @override
  Stream<List<Row>> watchAll() => _db.select(_table).watch();

  @override
  Future<List<Row>> getAll() => _db.select(_table).get();

  @override
  Future<Row?> getById(String id) =>
      (_db.select(_table)..where((_) => _idEq(id))).getSingleOrNull();

  @override
  Stream<Row?> watchById(String id) =>
      (_db.select(_table)..where((_) => _idEq(id))).watchSingleOrNull();

  @override
  Future<void> upsert(Insertable<Row> row) =>
      // insertOrReplace, NOT insertOnConflictUpdate: the latter's update path
      // builds its SET clause from toColumns(nullToAbsent:true), so a nulled
      // nullable field is OMITTED and the OLD value silently survives — every
      // "clear this field" (species, material, parent, journal style_override →
      // C17 inherit) was a no-op. Every caller passes a COMPLETE row (edit =
      // copyWith DataClass, create = full .insert companion), never a partial
      // merge, so replacing the whole row is correct and actually clears nulls.
      _db.into(_table).insert(row, mode: InsertMode.insertOrReplace);

  @override
  Future<void> deleteById(String id) => (_db.delete(_table)..where((_) => _idEq(id))).go();
}
