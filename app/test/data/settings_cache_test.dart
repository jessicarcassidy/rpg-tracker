import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/database.dart';
import 'package:rpg_tracker/data/settings_cache.dart';
import 'package:rpg_tracker/models/enums.dart';

AppSetting _node(
  String id,
  String name, {
  String? parent,
  AppSettingType type = AppSettingType.item_type,
  String? color,
  int sort = 0,
}) =>
    AppSetting(
      id: id,
      type: type,
      name: name,
      parentId: parent,
      color: color,
      sortOrder: sort,
      createdAt: 0,
      updatedAt: 0,
      syncStatus: 0,
    );

void main() {
  // Tree:  Weapon › Sword › Greatsword
  //        Weapon › Axe
  //        Consumable › Potion
  final cache = SettingsCache([
    _node('w', 'Weapon', sort: 0),
    _node('sw', 'Sword', parent: 'w', sort: 1),
    _node('gs', 'Greatsword', parent: 'sw', sort: 2),
    _node('ax', 'Axe', parent: 'w', sort: 3),
    _node('con', 'Consumable', sort: 4),
    _node('pot', 'Potion', parent: 'con', sort: 5),
    _node('epic', 'Epic', type: AppSettingType.rarity, color: '#7F77DD', sort: 0),
  ]);

  group('basic resolution (C6)', () {
    test('name / color / miss', () {
      expect(cache.name('gs'), 'Greatsword');
      expect(cache.color('epic'), '#7F77DD');
      expect(cache.name('nope'), isNull); // orphan → null, not a crash (C3)
      expect(cache.name(null), isNull);
    });

    test('ofType is scoped and sorted', () {
      expect(cache.ofType(AppSettingType.rarity).map((s) => s.id), ['epic']);
      expect(cache.ofType(AppSettingType.item_type).map((s) => s.id),
          ['w', 'sw', 'gs', 'ax', 'con', 'pot']);
    });
  });

  group('item_type tree (C11)', () {
    test('childrenOf', () {
      expect(cache.childrenOf('w').map((s) => s.id), ['sw', 'ax']);
      expect(cache.childrenOf(null).map((s) => s.id), ['w', 'con']); // roots
    });

    test('ancestry is root→leaf inclusive', () {
      expect(cache.ancestry('gs').map((s) => s.id), ['w', 'sw', 'gs']);
    });

    test('breadcrumb', () {
      expect(cache.breadcrumb('gs'), 'Weapon › Sword › Greatsword');
      expect(cache.breadcrumb('w'), 'Weapon');
    });

    test('descendantIds', () {
      expect(cache.descendantIds('w'), {'sw', 'gs', 'ax'});
      expect(cache.descendantIds('gs'), isEmpty);
    });

    test('itemMatchesType is hierarchy-aware', () {
      expect(cache.itemMatchesType('gs', 'w'), isTrue); // greatsword under weapon
      expect(cache.itemMatchesType('w', 'w'), isTrue); // self
      expect(cache.itemMatchesType('pot', 'w'), isFalse); // potion not under weapon
    });
  });

  group('dangling parents (C3 — a deleted parent promotes its children)', () {
    // Same tree but Weapon was deleted: Sword/Axe now have a dangling parentId.
    final orphaned = SettingsCache([
      _node('sw', 'Sword', parent: 'w-DELETED', sort: 1),
      _node('gs', 'Greatsword', parent: 'sw', sort: 2),
      _node('ax', 'Axe', parent: 'w-DELETED', sort: 3),
      _node('con', 'Consumable', sort: 4),
      _node('pot', 'Potion', parent: 'con', sort: 5),
    ]);

    test('orphans surface as roots', () {
      expect(orphaned.childrenOf(null).map((s) => s.id), ['sw', 'ax', 'con']);
    });

    test('ancestry/breadcrumb degrade to the surviving chain', () {
      expect(orphaned.breadcrumb('gs'), 'Sword › Greatsword'); // no crash, no ghost segment
      expect(orphaned.ancestry('sw').map((s) => s.id), ['sw']);
    });

    test('hierarchy matching still works under the promoted root', () {
      expect(orphaned.itemMatchesType('gs', 'sw'), isTrue);
      expect(orphaned.itemMatchesType('gs', 'con'), isFalse);
    });
  });
}
