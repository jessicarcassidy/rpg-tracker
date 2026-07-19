import '../models/value_objects.dart';

/// Pure stat mathematics — the single source of truth for C7 (calculation order)
/// and C8 (tier-up rollup). Stats are user-defined, so everything is keyed by
/// stat UUID and the formula simply runs per-stat over whatever stats exist.
class StatEngine {
  const StatEngine();

  /// C7 — **NEVER reorder**: `base + growth×(level−1)`, then `×(1 + Σpercent)`,
  /// then `+ Σflat`, per stat. Level 1 shows the BASE itself (growth×0) — `base`
  /// is defined as the level-1 value of the current tier, so growth accrues from
  /// level 2 up. The step that carries you into the next tier is not applied here;
  /// it's baked into the new base by the tier-up rollup ([tierUpBase], the 100th
  /// of its ×100 steps). All percent modifiers (every title + every equipped gear
  /// item, summed) complete before ANY flat modifier — no double-dipping.
  /// Callers pass the already-merged [percentMods] / [flatMods] (see [mergeMods]).
  /// Buffs over +100% work unchanged (they're just a bigger multiplier); the final
  /// value is clamped at 0 so cumulative penalties past −100% can't go negative.
  StatBlock calculate({
    required StatBlock base,
    required StatBlock growth,
    required int level,
    Map<String, double> percentMods = const {},
    Map<String, double> flatMods = const {},
  }) {
    final ids = <String>{...base.values.keys, ...growth.values.keys, ...percentMods.keys, ...flatMods.keys};
    return StatBlock({
      for (final id in ids)
        id: () {
          // (1)+(2) base + growth × (level−1), ALL in double — level.toDouble()
          // FIRST so even the subtraction can't wrap a 64-bit int, and the multiply
          // can't wrap for large growth/level, before the guards below run.
          final grown = base[id] + growth[id] * (level.toDouble() - 1);
          final afterPct = grown * (1 + (percentMods[id] ?? 0)); // (3) × Σpercent
          // (4) + Σflat, floored to int. The small FIXED epsilon absorbs FP
          // representation error for realistic stats (25 × 1.16 = 28.999999999999996
          // → 29) and — being fixed, not magnitude-relative — over-rounds nothing.
          // ACCEPTED LIMIT: at absurd magnitudes (million/billion-value stats) the
          // floor of base×(1+pct)+flat is inherently ±1 in IEEE doubles — no epsilon
          // separates FP noise from a genuine near-integer fraction there. Realistic
          // stats are exact; exactness at 1e9 would require arbitrary-precision math.
          final raw = afterPct + (flatMods[id] ?? 0);
          final combined = raw + 1e-9;
          // Clamp, don't crash, and stay MONOTONIC: mergeMods sums modifiers across
          // all titles + gear, so values can scale past finite or past int64. NaN→0;
          // negative (incl. −∞) → 0 (a stat never shows below 0); above range —
          // including +∞ — → kMaxStat (a huge buff must NOT collapse to 0).
          if (combined.isNaN) return 0;
          if (combined < 0) return 0; // (5) a stat never displays below 0
          if (combined > kMaxStat) return kMaxStat; // incl. +Infinity
          return combined.floor();
        }(),
    });
  }

  /// C8 — tier-up rollup: `new_base = old_base + growth×100`, per stat, where
  /// old_base is the completing tier's level-1 value. The ×100 = the 99 growth
  /// steps climbed within the tier (levels 1→100) PLUS the 1 step into the next
  /// tier, so the new base IS the next tier's level-1 value. Only the class growth
  /// rolls in; title and item/gear bonuses are NOT baked in. Used only when the
  /// class is UNCHANGED — a class change supplies a hand-entered base instead.
  StatBlock tierUpBase({required StatBlock oldBase, required StatBlock growth}) {
    final ids = <String>{...oldBase.values.keys, ...growth.values.keys};
    return StatBlock({
      for (final id in ids)
        id: () {
          final v = oldBase[id] + growth[id] * 100.0; // double: no int-multiply wrap
          if (v.isNaN || v < 0) return 0; // NaN / negative → 0 (base never rolls up negative)
          return v > kMaxStat ? kMaxStat : v.floor(); // huge (incl. +∞) → kMaxStat
        }(),
    });
  }

  /// Sum stat-modifier maps (all titles + all equipped gear) into one map, so
  /// `{X:0.10}` and `{X:0.15}` combine to `{X:0.25}` (added, then applied once —
  /// the C7 "no double-dipping" rule).
  static Map<String, double> mergeMods(Iterable<Map<String, double>> maps) {
    final out = <String, double>{};
    for (final m in maps) {
      m.forEach((k, v) => out[k] = (out[k] ?? 0) + v);
    }
    return out;
  }
}
