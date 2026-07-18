import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/domain/formatters.dart';
import 'package:rpg_tracker/domain/stat_engine.dart';
import 'package:rpg_tracker/models/ability_cost.dart';
import 'package:rpg_tracker/models/enums.dart';
import 'package:rpg_tracker/models/value_objects.dart';

/// Tests target the C7/C8 *rules* with hand-computed oracles. Stats are now
/// user-defined string ids (StatBlock is a `{statId: value}` map); the engine
/// runs the same per-stat formula over whatever ids appear.
void main() {
  const engine = StatEngine();

  group('StatEngine.calculate (C7 order)', () {
    test('base + growth×(level−1), then ×(1+%), then +flat', () {
      final out = engine.calculate(
        base: const StatBlock({'str': 10}),
        growth: const StatBlock({'str': 2}),
        level: 5,
        percentMods: {'str': 0.10},
        flatMods: {'str': 5},
      );
      // grown 10 + 2×(5−1) = 18 → ×1.10 = 19.8 → +5 = 24.8 → floor 24
      expect(out['str'], 24);
    });

    test('level 1 shows the base itself; growth accrues from level 2 (C7)', () {
      const base = StatBlock({'str': 10});
      const growth = StatBlock({'str': 5});
      expect(engine.calculate(base: base, growth: growth, level: 1)['str'], 10); // base + 5×0
      expect(engine.calculate(base: base, growth: growth, level: 2)['str'], 15); // base + 5×1
      expect(engine.calculate(base: base, growth: growth, level: 100)['str'], 10 + 5 * 99);
    });

    test('percent completes before flat (no double-dip)', () {
      final out = engine.calculate(
        base: const StatBlock({'str': 100}),
        growth: const StatBlock(),
        level: 0,
        percentMods: {'str': 0.5},
        flatMods: {'str': 10},
      );
      expect(out['str'], 160); // 100×1.5=150, +10=160 — NOT (100+10)×1.5=165
    });

    test('multiple percents sum, then apply once', () {
      final merged = StatEngine.mergeMods([
        {'intel': 0.10}, // e.g. Archmage
        {'intel': 0.15}, // e.g. a gear percent bonus
      ]);
      final out = engine.calculate(
        base: const StatBlock({'intel': 100}),
        growth: const StatBlock(),
        level: 0,
        percentMods: merged,
      );
      expect(out['intel'], 125); // 100×1.25 — NOT 100×1.10×1.15 = 126.5
    });

    test('FP representation error cannot floor an exact result one short', () {
      // 25 × 1.16 = 28.999999999999996 in doubles; the epsilon restores 29.
      final a = engine.calculate(base: const StatBlock({'s': 25}), growth: const StatBlock(), level: 0, percentMods: {'s': 0.16});
      expect(a['s'], 29);
      final b = engine.calculate(base: const StatBlock({'s': 50}), growth: const StatBlock(), level: 0, percentMods: {'s': 0.82});
      expect(b['s'], 91);
    });

    test('result floors to an int', () {
      final out = engine.calculate(
        base: const StatBlock(),
        growth: const StatBlock({'str': 3}),
        level: 2, // growth × (2−1) = 3
        percentMods: {'str': 0.33},
      );
      expect(out['str'], 3); // 3 × 1.33 = 3.99 → floor 3
    });

    test('untouched stats pass through base + growth only', () {
      final out = engine.calculate(
        base: const StatBlock({'agi': 8}),
        growth: const StatBlock({'agi': 4}),
        level: 12,
      );
      expect(out['agi'], 8 + 4 * (12 - 1)); // 52, no mods
    });

    test('buffs over +100% just multiply (no cap)', () {
      final out = engine.calculate(
        base: const StatBlock({'str': 40}),
        growth: const StatBlock(),
        level: 0,
        percentMods: {'str': 1.5}, // +150%
      );
      expect(out['str'], 100); // 40 × (1 + 1.5) = 100
    });

    test('cumulative penalties past −100% clamp at 0 (never negative)', () {
      final out = engine.calculate(
        base: const StatBlock({'str': 40}),
        growth: const StatBlock(),
        level: 0,
        percentMods: {'str': -1.5}, // −150% → 40 × (−0.5) = −20
      );
      expect(out['str'], 0);
    });

    test('a flat bonus can still recover a negative percent result', () {
      final out = engine.calculate(
        base: const StatBlock({'str': 40}),
        growth: const StatBlock(),
        level: 0,
        percentMods: {'str': -2.0}, // ×(−1) = −40
        flatMods: {'str': 50}, // −40 + 50 = 10 → positive, not clamped
      );
      expect(out['str'], 10);
    });
  });

  group('StatEngine.tierUpBase (C8)', () {
    test('new_base = old_base + growth×100', () {
      final out = engine.tierUpBase(
        oldBase: const StatBlock({'str': 50, 'agi': 20}),
        growth: const StatBlock({'str': 3, 'agi': 4}),
      );
      expect(out['str'], 350); // 50 + 3×100
      expect(out['agi'], 420); // 20 + 4×100
    });

    test('negative growth clamps the new base at 0', () {
      final out = engine.tierUpBase(
        oldBase: const StatBlock({'str': 10}),
        growth: const StatBlock({'str': -1}), // 10 + (−1×100) = −90 → 0
      );
      expect(out['str'], 0);
    });

    test('continuity: new base = level-100 value + one step, and shows at level 1', () {
      const base = StatBlock({'str': 10});
      const growth = StatBlock({'str': 2});
      final l100 = engine.calculate(base: base, growth: growth, level: 100)['str']; // 10 + 2×99 = 208
      final newBase = engine.tierUpBase(oldBase: base, growth: growth); // 10 + 2×100 = 210
      expect(newBase['str'], l100 + 2); // the single transition step baked in
      // Same class → new tier's level 1 reads the new base directly (growth×0).
      expect(engine.calculate(base: newBase, growth: growth, level: 1)['str'], 210);
    });
  });

  group('StatEngine.mergeMods', () {
    test('sums across sources', () {
      final merged = StatEngine.mergeMods([
        {'str': 0.1},
        {'str': 0.15, 'agi': 0.2},
      ]);
      expect(merged['str'], closeTo(0.25, 1e-9));
      expect(merged['agi'], closeTo(0.2, 1e-9));
    });
  });

  group('duration formatters (C15)', () {
    test('formatDuration pluralizes word-units, keeps abbreviations terse', () {
      expect(formatDuration(const DurationVal(value: 5, unit: DurationUnit.min)), '5 min');
      expect(formatDuration(const DurationVal(value: 1, unit: DurationUnit.hour)), '1 hour');
      expect(formatDuration(const DurationVal(value: 2, unit: DurationUnit.hour)), '2 hours');
      expect(formatDuration(const DurationVal(value: 3, unit: DurationUnit.day)), '3 days');
      expect(formatDuration(const DurationVal(value: 30, unit: DurationUnit.sec)), '30 sec');
    });
    test('formatInterval drops a leading 1', () {
      expect(formatInterval(const DurationVal(value: 1, unit: DurationUnit.day)), '/ day');
      expect(formatInterval(const DurationVal(value: 5, unit: DurationUnit.sec)), '/ 5 sec');
    });
    test('DurationVal.inSeconds converts', () {
      expect(const DurationVal(value: 2, unit: DurationUnit.min).inSeconds, 120);
      expect(const DurationVal(value: 1, unit: DurationUnit.day).inSeconds, 86400);
    });
  });
}
