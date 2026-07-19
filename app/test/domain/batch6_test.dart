import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/converters.dart';
import 'package:rpg_tracker/domain/formatters.dart';
import 'package:rpg_tracker/domain/stat_engine.dart';
import 'package:rpg_tracker/models/value_objects.dart';

/// Regression tests for the numeric-overflow hardening (fix batch 6). A modifier
/// magnitude is capped at input, but every place that scales/sums those values —
/// trimNum, the StatEngine floor, mergeMods — must ALSO refuse to throw on a
/// non-finite aggregate, so a pre-existing or summed Infinity/NaN degrades to a
/// safe value instead of red-screening the surface.
void main() {
  group('trimNum — non-finite guard (never throws)', () {
    test('infinity / -infinity / NaN map to safe sentinels, not UnsupportedError', () {
      expect(() => trimNum(double.infinity), returnsNormally);
      expect(trimNum(double.infinity), '∞');
      expect(trimNum(double.negativeInfinity), '−∞');
      expect(trimNum(double.nan), '0');
    });

    test('finite values are unaffected by the guard', () {
      expect(trimNum(1.01), '1.01');
      expect(trimNum(100.0), '100');
      expect(trimNum(-7.5), '-7.5');
    });
  });

  group('StatEngine.calculate — monotonic clamp (no throw, no wrap, no collapse-to-0)', () {
    const engine = StatEngine();

    test('positive overflow (+Infinity) clamps UP to kMaxStat, not down to 0', () {
      late final int v;
      expect(() {
        v = engine.calculate(
          base: const StatBlock({'s': 100}),
          growth: const StatBlock(),
          level: 1,
          percentMods: {'s': double.maxFinite}, // 100 × (1 + 1.8e308) = +Infinity
        )['s'];
      }, returnsNormally);
      expect(v, kMaxStat); // monotonic: a huge positive buff must NOT become 0
    });

    test('a flat +Infinity clamps to kMaxStat', () {
      final v = engine.calculate(
        base: const StatBlock({'s': 50}),
        growth: const StatBlock(),
        level: 1,
        flatMods: {'s': double.infinity},
      )['s'];
      expect(v, kMaxStat);
    });

    test('a flat −Infinity clamps DOWN to 0', () {
      final v = engine.calculate(
        base: const StatBlock({'s': 50}),
        growth: const StatBlock(),
        level: 1,
        flatMods: {'s': double.negativeInfinity},
      )['s'];
      expect(v, 0);
    });

    test('a NaN modifier clamps to 0', () {
      final v = engine.calculate(
        base: const StatBlock({'s': 10}),
        growth: const StatBlock(),
        level: 1,
        percentMods: {'s': double.nan},
      )['s'];
      expect(v, 0);
    });

    test('mergeMods summing two finite values to +Infinity → kMaxStat (not 0, not wrap)', () {
      final merged = StatEngine.mergeMods([
        {'s': double.maxFinite},
        {'s': double.maxFinite},
      ]);
      expect(merged['s']!.isFinite, isFalse);
      final v = engine.calculate(
        base: const StatBlock({'s': 100}),
        growth: const StatBlock(),
        level: 1,
        flatMods: merged,
      )['s'];
      expect(v, kMaxStat);
    });

    test('int64-min level does NOT wrap grown positive (level.toDouble()−1 stays negative → 0)', () {
      // Old (level - 1) int subtraction: level == -2^63 wraps to +2^63−1, so positive
      // growth wrongly yields kMaxStat. Double subtraction keeps it negative → 0.
      final v = engine.calculate(
        base: const StatBlock({'s': 0}),
        growth: const StatBlock({'s': 1000}),
        level: -9223372036854775808, // int64 min
      )['s'];
      expect(v, 0);
    });

    test('ordinary finite modifiers are unchanged (100 +10% +5 = 115)', () {
      final v = engine.calculate(
        base: const StatBlock({'s': 100}),
        growth: const StatBlock(),
        level: 1,
        percentMods: {'s': 0.10},
        flatMods: {'s': 5},
      )['s'];
      expect(v, 115);
    });
  });

  group('StatBlock.total — every failure dimension: magnitude, count, sign, precision', () {
    test('realistic values sum exactly', () {
      const b = StatBlock({'str': 62, 'agi': 59, 'int': 117, 'wis': 74, 'end': 39});
      expect(b.total, 351);
    });

    test('SIGN: negatives are counted (displayed total == sum of displayed cells)', () {
      const b = StatBlock({'a': 10, 'b': -3});
      expect(b.total, 7); // not 10 — the −3 cell is reflected
    });

    test('MAGNITUDE: total is the EXACT sum, not clamped to the per-stat bound', () {
      const b = StatBlock({'a': kMaxStat, 'b': kMaxStat});
      expect(b.total, 2 * kMaxStat); // two 1e9 stats total 2e9 — a total isn't per-stat-bounded
    });

    test('MAGNITUDE: an int64-overflowing block saturates, never wraps negative', () {
      const b = StatBlock({'a': 9223372036854775807, 'b': 9223372036854775807}); // 2× int64-max
      expect(b.total, 9223372036854775807); // saturates to int64 max, not a wrapped −2
    });

    test('COUNT: thousands of entries sum EXACTLY (int64 accumulator, no wrap)', () {
      final many = <String, int>{for (var i = 0; i < 5000; i++) 's$i': kMaxStat};
      final total = StatBlock(many).total;
      expect(total, 5000 * kMaxStat); // 5000 × 1e9 = 5e12, exact
      expect(total, greaterThan(0));
    });

    test('PRECISION: exact signed net despite large individual values (int, not double)', () {
      // Large magnitudes, small net — an int fold is exact where a double loses the
      // small net once the running sum passes 2^53.
      final m = <String, int>{};
      for (var i = 0; i < 1000; i++) {
        m['p$i'] = 900000000;
        m['n$i'] = -899999999;
      }
      expect(StatBlock(m).total, 1000); // 1000 × (900000000 − 899999999)
    });

    test('fromJson clamps a finite-huge value to ±kMaxStat (no maxInt saturation)', () {
      final b = StatBlock.fromJson({'a': 1e308, 'b': -1e308, 'c': 5});
      expect(b['a'], kMaxStat);
      expect(b['b'], -kMaxStat);
      expect(b['c'], 5);
    });

    test('toJson CLAMPS on write too (so a snapshot freezes the bound, not the raw value)', () {
      const b = StatBlock({'a': 5000000000, 'b': -5000000000}); // ±5e9, past kMaxStat
      final json = b.toJson();
      expect(json['a'], kMaxStat);
      expect(json['b'], -kMaxStat);
    });
  });

  group('StatMap/SpeciesPercent converters — sanitize non-finite at the ingress', () {
    test('oversized JSON number (1e999 → Infinity) is DROPPED; finite kept', () {
      final m = const StatMapConverter().fromSql('{"a": 1e999, "b": 12.5}');
      expect(m.containsKey('a'), isFalse); // Infinity never enters app data
      expect(m['b'], 12.5);
    });

    test('SpeciesPercentConverter drops non-finite too', () {
      final m = const SpeciesPercentConverter().fromSql('{"x": 1e999, "y": 40}');
      expect(m.containsKey('x'), isFalse);
      expect(m['y'], 40);
    });

    test('a finite-huge modifier is CLAMPED to ±kMaxStat (no maxInt round-trip)', () {
      final m = const StatMapConverter().fromSql('{"a": 1e308, "b": -1e308, "c": 0.15}');
      expect(m['a'], kMaxStat.toDouble());
      expect(m['b'], -kMaxStat.toDouble());
      expect(m['c'], 0.15);
    });

    test('toSql CLAMPS an overflowed aggregate to ±kMaxStat (not dropped — preview/save agree)', () {
      final sql = const StatMapConverter().toSql({'a': double.infinity, 'b': 5000000000.0});
      final back = const StatMapConverter().fromSql(sql);
      expect(back['a'], kMaxStat.toDouble()); // +Infinity clamped to kMaxStat, NOT dropped
      expect(back['b'], kMaxStat.toDouble());
    });

    test('malformed JSON still degrades to empty, no throw (unchanged)', () {
      expect(const StatMapConverter().fromSql('{not json'), isEmpty);
    });

    test('LootListConverter drops a non-finite drop_chance, keeps the entry', () {
      final list = const LootListConverter().fromSql('[{"item_ref":"x","drop_chance":1e999}]');
      expect(list, hasLength(1));
      expect(list.first.itemRef, 'x');
      expect(list.first.dropChance, isNull); // Infinity dropped, not persisted
      final ok = const LootListConverter().fromSql('[{"item_ref":"y","drop_chance":50}]');
      expect(ok.first.dropChance, 50);
    });

    test('LootListConverter clamps a finite-huge drop_chance to ±kMaxStat', () {
      final list = const LootListConverter().fromSql('[{"item_ref":"x","drop_chance":1e28}]');
      expect(list.first.dropChance, kMaxStat.toDouble()); // no maxInt round-trip on display
    });

    test('LootListConverter sanitizes drop_chance on WRITE too (toSql), not just read', () {
      // Without the write-side sanitize, jsonEncode(Infinity) throws → unsaveable record.
      const inf = LootEntry(itemRef: 'x', dropChance: double.infinity);
      expect(() => const LootListConverter().toSql([inf]), returnsNormally);
      expect(const LootListConverter().fromSql(const LootListConverter().toSql([inf])).first.dropChance, isNull);
      // A finite-huge value is stored clamped, so it doesn't silently change on reload.
      const huge = LootEntry(itemRef: 'y', dropChance: 1e20);
      final back = const LootListConverter().fromSql(const LootListConverter().toSql([huge]));
      expect(back.first.dropChance, kMaxStat.toDouble());
    });

    test('StatBlock.fromJson drops only the non-finite key, not the whole map', () {
      final b = StatBlock.fromJson({'a': double.infinity, 'b': 5});
      expect(b.values.containsKey('a'), isFalse);
      expect(b['b'], 5);
    });
  });

  group('StatEngine — clamps a finite-huge result to kMaxStat (no int64 saturate/wrap)', () {
    const engine = StatEngine();

    test('a finite product past kMaxStat clamps to kMaxStat, not maxInt', () {
      // base 1e9 × (1 + 1e6) ≈ 1e15 — finite, but past kMaxStat.
      final v = engine.calculate(
        base: const StatBlock({'s': 1000000000}),
        growth: const StatBlock(),
        level: 1,
        percentMods: {'s': 1000000},
      )['s'];
      expect(v, kMaxStat);
    });

    test('a huge level does not wrap grown (double math), clamps instead', () {
      // growth 1e12 × ~1e9 levels ≈ 1e21 — as int this WRAPS; double + clamp → kMaxStat.
      final v = engine.calculate(
        base: const StatBlock({'s': 0}),
        growth: const StatBlock({'s': 1000000000000}),
        level: 1000000000,
      )['s'];
      expect(v, kMaxStat);
    });

    test('PRECISION: FP representation noise is corrected — 25 × 1.16 floors to 29', () {
      // 25 × 1.16 = 29 exactly, but doubles compute 28.999999999999996; the fixed
      // epsilon recovers 29 (a realistic-magnitude stat, where the floor must be exact).
      final v = engine.calculate(
        base: const StatBlock({'s': 25}),
        growth: const StatBlock(),
        level: 1,
        percentMods: {'s': 0.16},
      )['s'];
      expect(v, 29);
    });

    test('tierUpBase computes a moderate rollup exactly (under the clamp)', () {
      final b = engine.tierUpBase(
        oldBase: const StatBlock({'s': 1000}),
        growth: const StatBlock({'s': 50}), // 1000 + 50×100 = 6000
      );
      expect(b['s'], 6000);
    });

    test('tierUpBase clamps an over-kMaxStat rollup instead of wrapping', () {
      // ~1e12 base + ~1e12 growth ×100 ≈ 1e14 > kMaxStat → clamp.
      final b = engine.tierUpBase(
        oldBase: const StatBlock({'s': 999999999999}),
        growth: const StatBlock({'s': 999999999999}),
      );
      expect(b['s'], kMaxStat);
    });
  });
}
