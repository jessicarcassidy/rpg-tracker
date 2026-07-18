import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'ability_cost.freezed.dart';
part 'ability_cost.g.dart';

/// A `{value, unit}` time quantity. Cooldowns, recurring-cost intervals, upkeep
/// intervals, and consumable-item durations all share this one shape (C15). It
/// is stored typed and never flattened to seconds — [inSeconds] covers the rare
/// cross-unit comparison.
@freezed
abstract class DurationVal with _$DurationVal {
  const DurationVal._();
  const factory DurationVal({
    required int value,
    required DurationUnit unit,
  }) = _DurationVal;
  factory DurationVal.fromJson(Map<String, dynamic> json) => _$DurationValFromJson(json);

  int get inSeconds => switch (unit) {
        DurationUnit.sec => value,
        DurationUnit.min => value * 60,
        DurationUnit.hour => value * 3600,
        DurationUnit.day => value * 86400,
      };
}

/// One stat requirement, e.g. `{stat: <statId>, value: 50}`. `stat` is a
/// user-defined stat's UUID (enums.dart). There is NO level gate (C15).
@freezed
abstract class MinStat with _$MinStat {
  const factory MinStat({required String stat, required int value}) = _MinStat;
  factory MinStat.fromJson(Map<String, dynamic> json) => _$MinStatFromJson(json);
}

/// A single resource cost (mana or stamina) on a skill/spell (C15). `mode` fixed =
/// one-time on activation; `recurring` = [amount] per [interval] while active.
@freezed
abstract class CostComponent with _$CostComponent {
  const factory CostComponent({
    required int amount,
    required CostMode mode,
    DurationVal? interval, // present iff mode == recurring
  }) = _CostComponent;
  factory CostComponent.fromJson(Map<String, dynamic> json) => _$CostComponentFromJson(json);
}

/// A recurring `{amount, interval}` cost — a trap's ongoing upkeep (C15).
@freezed
abstract class RecurringCost with _$RecurringCost {
  const factory RecurringCost({
    required int amount,
    required DurationVal interval,
  }) = _RecurringCost;
  factory RecurringCost.fromJson(Map<String, dynamic> json) => _$RecurringCostFromJson(json);
}

/// One row of a spawner's per-level cost table (C15). `upkeep` is a bare amount;
/// its interval is shared on [SpawnerCost.upkeepInterval].
@freezed
abstract class SpawnerLevel with _$SpawnerLevel {
  const factory SpawnerLevel({
    required int level,
    required int upgradeCost,
    required int upkeep,
  }) = _SpawnerLevel;
  factory SpawnerLevel.fromJson(Map<String, dynamic> json) => _$SpawnerLevelFromJson(json);
}

/// The 3-shape ability cost union (C15) — the serialization backbone the plan
/// flags as the most bug-prone code, so it is codegen'd, not hand-dispatched.
/// Discriminated on a `subtype` JSON key: `skill_spell` | `trap` | `spawner`.
/// Mechanics (trap/spawner) are mana-only with NO activation cost — cooldown is
/// their only execution constraint.
@Freezed(unionKey: 'subtype', fallbackUnion: 'unknown')
sealed class AbilityCost with _$AbilityCost {
  const AbilityCost._();

  /// Skills & spells. Spells are mana-only (`stamina == null`); skills may carry
  /// mana and/or stamina, or neither (a free skill).
  @FreezedUnionValue('skill_spell')
  const factory AbilityCost.skillSpell({
    CostComponent? mana,
    CostComponent? stamina,
    DurationVal? cooldown,
  }) = SkillSpellCost;

  /// Dungeon trap: one-time [placement] mana + recurring [upkeep]. No level, no
  /// upgrade (C15).
  @FreezedUnionValue('trap')
  const factory AbilityCost.trap({
    required int placement,
    required RecurringCost upkeep,
    DurationVal? cooldown,
  }) = TrapCost;

  /// Dungeon spawner: per-level cost [levels] + a shared [upkeepInterval] — the
  /// one place ability scaling is structured (C15).
  @FreezedUnionValue('spawner')
  const factory AbilityCost.spawner({
    required List<SpawnerLevel> levels,
    required DurationVal upkeepInterval,
    DurationVal? cooldown,
  }) = SpawnerCost;

  /// Fallback for an unrecognized `subtype` (a row written by a future app
  /// version, Phase-2 sync). Without it the generated dispatcher throws inside
  /// the Drift TypeConverter and ONE such row bricks every list that reads the
  /// table. Displays as "(unknown cost)"; original payload is not preserved —
  /// full round-tripping is a Phase-2 concern.
  @FreezedUnionValue('unknown')
  const factory AbilityCost.unknown() = UnknownCost;

  factory AbilityCost.fromJson(Map<String, dynamic> json) => _$AbilityCostFromJson(json);
}

/// The whole `base_requirements` JSON on an ability (C15): the universal
/// [minStats] gates plus the type-specific [cost] union (cooldown lives inside
/// the cost variant). `cost` is null for a free passive with no cost.
@freezed
abstract class AbilityRequirements with _$AbilityRequirements {
  const factory AbilityRequirements({
    @Default(<MinStat>[]) List<MinStat> minStats,
    AbilityCost? cost,
  }) = _AbilityRequirements;
  factory AbilityRequirements.fromJson(Map<String, dynamic> json) => _$AbilityRequirementsFromJson(json);
}
