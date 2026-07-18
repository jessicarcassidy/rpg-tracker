import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/database.dart';
import 'package:rpg_tracker/features/world/world_providers.dart';

Location _loc(String id, String name, {String? parent}) => Location(
      id: id,
      name: name,
      parentId: parent,
      locationTypeId: 'lt',
      demographics: const {},
      achievements: const [],
      loot: const [],
      createdAt: 0,
      updatedAt: 0,
      syncStatus: 0,
    );

void main() {
  group('locationTree (C13) degrades safely on dangling/cyclic parents (C3)', () {
    test('normal nesting: depth-ordered walk', () {
      final tree = locationTree([_loc('a', 'Feltopia'), _loc('b', 'Felt R Us', parent: 'a')]);
      expect(tree.map((e) => (e.$1.id, e.$2)), [('a', 0), ('b', 1)]);
    });

    test('a deleted parent promotes its children to roots', () {
      final tree = locationTree([
        _loc('child', 'Shop', parent: 'GONE'),
        _loc('grand', 'Backroom', parent: 'child'),
        _loc('root', 'City'),
      ]);
      final ids = tree.map((e) => e.$1.id).toList();
      expect(ids, containsAll(['child', 'grand', 'root']));
      expect(tree.firstWhere((e) => e.$1.id == 'child').$2, 0); // promoted to root
      expect(tree.firstWhere((e) => e.$1.id == 'grand').$2, 1); // still nested under it
    });

    test('a parent cycle still renders every member exactly once', () {
      final tree = locationTree([
        _loc('a', 'A', parent: 'b'),
        _loc('b', 'B', parent: 'a'),
        _loc('root', 'City'),
      ]);
      final ids = tree.map((e) => e.$1.id).toList();
      expect(ids.toSet(), {'a', 'b', 'root'});
      expect(ids.length, 3); // no duplicates, nothing hidden
    });
  });
}
