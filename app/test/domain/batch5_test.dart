import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/converters.dart';
import 'package:rpg_tracker/domain/formatters.dart';
import 'package:rpg_tracker/domain/stats.dart';
import 'package:rpg_tracker/models/ability_cost.dart';
import 'package:rpg_tracker/models/enums.dart';
import 'package:rpg_tracker/models/value_objects.dart';
import 'package:rpg_tracker/widgets/pickers.dart';

void main() {
  group('trimNum / signedPercent (FP-noise regression)', () {
    test('kills IEEE noise but keeps real fractions', () {
      expect(trimNum(0.07 * 100), '7'); // 7.000000000000001
      expect(trimNum(0.29 * 100), '29'); // 28.999999999999996
      expect(trimNum(12.5), '12.5');
      expect(trimNum(-10.0), '-10');
      expect(signedPercent(0.125), '+12.5');
      expect(signedPercent(-0.1), '-10');
      expect(signedPercent(0.07), '+7');
    });
  });

  group('effectiveCost (per-component override merge)', () {
    final base = SkillSpellCost(
      mana: const CostComponent(amount: 20, mode: CostMode.recurring, interval: DurationVal(value: 1, unit: DurationUnit.min)),
      stamina: const CostComponent(amount: 10, mode: CostMode.fixed),
      cooldown: const DurationVal(value: 30, unit: DurationUnit.sec),
    );

    test('a stamina-only override keeps the base mana/interval/cooldown', () {
      final override = const SkillSpellCost(stamina: CostComponent(amount: 5, mode: CostMode.fixed));
      final eff = effectiveCost(override, base) as SkillSpellCost;
      expect(eff.stamina!.amount, 5); // overridden
      expect(eff.mana!.amount, 20); // inherited, not dropped
      expect(eff.mana!.mode, CostMode.recurring); // structure preserved
      expect(eff.cooldown!.value, 30); // inherited
    });

    test('null override inherits the base entirely', () {
      expect(effectiveCost(null, base), base);
    });
  });

  group('statCells (deleted-stat visibility)', () {
    // Two live stats; a StatBlock also carries a value under a deleted id.
    final block = const StatBlock({'a': 10, 'b': 20, 'deleted': 5});
    // statDefsOf reads a cache; with a null cache there are no live defs, so
    // every stored key is an orphan — visible cells then sum to the block total.
    test('live cells + orphan cells cover the whole stored map', () {
      final cells = statCellsLive(null, block);
      final sum = cells.fold<int>(0, (a, c) => a + c.value);
      expect(sum, block.total, reason: 'visible cells must sum to Total (35)');
      expect(cells.where((c) => c.label == '?').length, 3, reason: 'all 3 ids orphaned under a null cache');
      expect(cells.where((c) => c.label == '?').map((c) => c.value).toList(), containsAll([10, 20, 5]));
    });

    test('frozen cells never invent a phantom for an added stat', () {
      // No captured keys → no cells (a stat added post-capture must not show as 0).
      expect(statCellsFrozen(null, const StatBlock()), isEmpty);
      expect(statCellsFrozen(null, block).length, 3);
    });
  });

  group('currentStopOf (shared "currently here")', () {
    RouteStop s(String id, {bool current = false}) => RouteStop(locationId: id, current: current);
    test('prefers the flagged stop, else falls back to the last', () {
      expect(currentStopOf([s('a'), s('b', current: true), s('c')])!.locationId, 'b');
      expect(currentStopOf([s('a'), s('b'), s('c')])!.locationId, 'c'); // none flagged → last
      expect(currentStopOf([]), isNull);
    });
    test('with multiple flagged, the last flagged wins', () {
      expect(currentStopOf([s('a', current: true), s('b', current: true)])!.locationId, 'b');
    });
  });

  group('reconcileDanglingSafe (multi-picker dangling preservation)', () {
    final nameById = {'t1': 'Hero', 't2': 'Sage'}; // 'gone' is deleted
    final idByName = {'Hero': 't1', 'Sage': 't2'};
    const missing = '(missing title)';

    test('a preserved dangling id survives picker interaction', () {
      final current = ['t1', 'gone'];
      final labels = danglingSafeSelected(current, nameById, missing); // ['Hero', '(missing title)']
      expect(labels, ['Hero', missing]);
      // User adds Sage; the dangling id must NOT be purged.
      final next = reconcileDanglingSafe(['Hero', missing, 'Sage'], current, nameById, idByName, missing);
      expect(next, containsAll(['t1', 'gone', 't2']));
    });

    test('removing the (missing) chip drops exactly one dangling id', () {
      final current = ['gone', 'gone2', 't1'];
      final next = reconcileDanglingSafe(['Hero', missing], current, {'t1': 'Hero'}, {'Hero': 't1'}, missing);
      // One missing chip kept → exactly one dangling id retained.
      expect(next.where((id) => id == 'gone' || id == 'gone2').length, 1);
      expect(next, contains('t1'));
    });

    test('a real option named exactly like the sentinel maps to its id, not dropped', () {
      // A live title literally called "(missing title)" must be treated as real.
      final byId = {'t1': 'Hero', 'real': missing};
      final byName = {'Hero': 't1', missing: 'real'};
      final next = reconcileDanglingSafe(['Hero', missing], ['t1', 'real'], byId, byName, missing);
      expect(next, ['t1', 'real']);
    });
  });

  group('converter resilience (corrupt value degrades, no table brick)', () {
    test('a malformed collection/stat column decodes to empty, not a throw', () {
      expect(const StringListConverter().fromSql('{not json'), isEmpty);
      expect(const StatMapConverter().fromSql('garbage'), isEmpty);
      expect(const StatBlockConverter().fromSql(']['), const StatBlock());
      // A well-formed value still decodes normally.
      expect(const StringListConverter().fromSql('["a","b"]'), ['a', 'b']);
    });
  });
}
