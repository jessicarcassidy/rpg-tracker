import '../models/ability_cost.dart';
import '../models/enums.dart';

/// Display formatters for the `{value, unit}` duration shape (C15). Storage stays
/// typed; these are the only place a duration becomes a string.

/// "hour"/"day" are words and pluralize ("2 hours"); "sec"/"min" are
/// abbreviations and don't ("30 sec").
String _unitLabel(DurationUnit u, int v) => switch (u) {
      DurationUnit.hour => v == 1 ? 'hour' : 'hours',
      DurationUnit.day => v == 1 ? 'day' : 'days',
      _ => u.name,
    };

/// Trim IEEE-754 noise from a display number: `7.0000000001` → "7", `12.5` → "12.5",
/// `-10.0` → "-10". Stat modifiers/bonuses are stored as doubles and the ×100
/// fraction math makes exact values inexact (0.07×100 = 7.000000000000001), which
/// leaked into fields and detail text. Rounds to 4 dp — finer isn't meaningful.
String trimNum(double v) {
  // Never throw on a non-finite value: toStringAsFixed / round() raise
  // UnsupportedError on Infinity/NaN, which would red-screen any surface that
  // formats an overflowed modifier. Input magnitude is capped at entry, so this
  // is a seatbelt for pre-existing/summed values, not an expected path.
  if (!v.isFinite) return v.isNaN ? '0' : (v.isNegative ? '−∞' : '∞');
  final r = double.parse(v.toStringAsFixed(4));
  return r == r.roundToDouble() ? '${r.round()}' : r.toString();
}

/// A stored percent FRACTION (0.125) as a signed display string: `+12.5`, `-10`.
String signedPercent(double fraction) => '${fraction >= 0 ? '+' : ''}${trimNum(fraction * 100)}';

/// The cost a character's ability actually pays: a per-character `costOverride`
/// merged onto the ability's base cost COMPONENT-WISE (C14/C15). A blank field
/// inherits the base for THAT component ("Mana (base)"), so an override that
/// sets only stamina must keep the base's mana / recurring interval / cooldown
/// rather than dropping them. Whole-object `override ?? base` lost them.
AbilityCost? effectiveCost(AbilityCost? override, AbilityCost? base) {
  if (override is SkillSpellCost) {
    final b = base is SkillSpellCost ? base : null;
    if (b == null) return override;
    return SkillSpellCost(
      mana: override.mana ?? b.mana,
      stamina: override.stamina ?? b.stamina,
      cooldown: override.cooldown ?? b.cooldown,
    );
  }
  return override ?? base;
}

/// A standalone duration/cooldown: `{5, min}` → "5 min"; `{2, hour}` → "2 hours".
String formatDuration(DurationVal d) => '${d.value} ${_unitLabel(d.unit, d.value)}';

/// A recurring interval suffix: `{1, day}` → "/ day"; `{5, sec}` → "/ 5 sec".
/// (Drops the "1" so the common per-unit case reads "10 mana / day", not
/// "10 mana / 1 day".)
String formatInterval(DurationVal d) =>
    d.value == 1 ? '/ ${d.unit.name}' : '/ ${d.value} ${_unitLabel(d.unit, d.value)}';
