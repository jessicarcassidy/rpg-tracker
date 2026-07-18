import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/database.dart';
import 'package:rpg_tracker/data/reference_validator.dart';
import 'package:rpg_tracker/models/enums.dart';

/// The validator polices only the two invariants C3 preservation can't recover
/// from: a journal-entry's parent must still exist (no orphan resurrection), and
/// a location's parent chain must stay acyclic. Ordinary dangling refs are NOT
/// rejected — that was removed as over-validation (it blocked editing entities
/// that legitimately carry a "(missing)" ref).
void main() {
  late AppDatabase db;
  late ReferenceValidator v;
  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    v = ReferenceValidator(db);
  });
  tearDown(() => db.close());

  Future<void> setting(String id, AppSettingType type) => db.into(db.appSettings).insert(
      AppSettingsCompanion.insert(id: id, type: type, name: id, createdAt: 0, updatedAt: 0));

  Future<void> loc(String id, {String? parent}) => db.into(db.locations).insert(
      LocationsCompanion.insert(id: id, name: id, locationTypeId: 'lt', parentId: Value(parent), createdAt: 0, updatedAt: 0));

  test('journal-entry parent: missing journal throws, present passes', () async {
    expect(() => v.validateJournalEntryParent('GONE'), throwsA(isA<ReferenceError>()));
    await db.into(db.journals).insert(JournalsCompanion.insert(id: 'j1', title: 'J', createdAt: 0, updatedAt: 0));
    await v.validateJournalEntryParent('j1');
  });

  test('location acyclic: a cycle is rejected, a legal move passes', () async {
    await setting('lt', AppSettingType.location_type);
    await loc('a');
    await loc('b', parent: 'a');
    await loc('c', parent: 'b');
    // Re-parenting a under its own grandchild c closes the loop a→b→c→a.
    expect(() => v.validateLocationAcyclic(parentId: 'c', selfId: 'a'), throwsA(isA<ReferenceError>()));
    // A downward move stays legal.
    await v.validateLocationAcyclic(parentId: 'a', selfId: 'c');
  });

  test('location acyclic: a preserved/dangling parent is allowed (not rejected)', () async {
    // parent 'GONE' does not resolve — the read path promotes such a location to a
    // root, and the validator must let it save rather than block on existence.
    await v.validateLocationAcyclic(parentId: 'GONE', selfId: 'orphan');
    // A new/root location (no self or no parent) is trivially fine.
    await v.validateLocationAcyclic(parentId: null, selfId: 'x');
    await v.validateLocationAcyclic(parentId: 'a', selfId: null);
  });
}
