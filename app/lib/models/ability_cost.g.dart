// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ability_cost.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DurationVal _$DurationValFromJson(Map<String, dynamic> json) => _DurationVal(
  value: (json['value'] as num).toInt(),
  unit: $enumDecode(_$DurationUnitEnumMap, json['unit']),
);

Map<String, dynamic> _$DurationValToJson(_DurationVal instance) =>
    <String, dynamic>{
      'value': instance.value,
      'unit': _$DurationUnitEnumMap[instance.unit]!,
    };

const _$DurationUnitEnumMap = {
  DurationUnit.sec: 'sec',
  DurationUnit.min: 'min',
  DurationUnit.hour: 'hour',
  DurationUnit.day: 'day',
};

_MinStat _$MinStatFromJson(Map<String, dynamic> json) => _MinStat(
  stat: json['stat'] as String,
  value: (json['value'] as num).toInt(),
);

Map<String, dynamic> _$MinStatToJson(_MinStat instance) => <String, dynamic>{
  'stat': instance.stat,
  'value': instance.value,
};

_CostComponent _$CostComponentFromJson(Map<String, dynamic> json) =>
    _CostComponent(
      amount: (json['amount'] as num).toInt(),
      mode: $enumDecode(_$CostModeEnumMap, json['mode']),
      interval: json['interval'] == null
          ? null
          : DurationVal.fromJson(json['interval'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CostComponentToJson(_CostComponent instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'mode': _$CostModeEnumMap[instance.mode]!,
      'interval': instance.interval?.toJson(),
    };

const _$CostModeEnumMap = {
  CostMode.fixed: 'fixed',
  CostMode.recurring: 'recurring',
};

_RecurringCost _$RecurringCostFromJson(Map<String, dynamic> json) =>
    _RecurringCost(
      amount: (json['amount'] as num).toInt(),
      interval: DurationVal.fromJson(json['interval'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecurringCostToJson(_RecurringCost instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'interval': instance.interval.toJson(),
    };

_SpawnerLevel _$SpawnerLevelFromJson(Map<String, dynamic> json) =>
    _SpawnerLevel(
      level: (json['level'] as num).toInt(),
      upgradeCost: (json['upgrade_cost'] as num).toInt(),
      upkeep: (json['upkeep'] as num).toInt(),
    );

Map<String, dynamic> _$SpawnerLevelToJson(_SpawnerLevel instance) =>
    <String, dynamic>{
      'level': instance.level,
      'upgrade_cost': instance.upgradeCost,
      'upkeep': instance.upkeep,
    };

SkillSpellCost _$SkillSpellCostFromJson(Map<String, dynamic> json) =>
    SkillSpellCost(
      mana: json['mana'] == null
          ? null
          : CostComponent.fromJson(json['mana'] as Map<String, dynamic>),
      stamina: json['stamina'] == null
          ? null
          : CostComponent.fromJson(json['stamina'] as Map<String, dynamic>),
      cooldown: json['cooldown'] == null
          ? null
          : DurationVal.fromJson(json['cooldown'] as Map<String, dynamic>),
      $type: json['subtype'] as String?,
    );

Map<String, dynamic> _$SkillSpellCostToJson(SkillSpellCost instance) =>
    <String, dynamic>{
      'mana': instance.mana?.toJson(),
      'stamina': instance.stamina?.toJson(),
      'cooldown': instance.cooldown?.toJson(),
      'subtype': instance.$type,
    };

TrapCost _$TrapCostFromJson(Map<String, dynamic> json) => TrapCost(
  placement: (json['placement'] as num).toInt(),
  upkeep: RecurringCost.fromJson(json['upkeep'] as Map<String, dynamic>),
  cooldown: json['cooldown'] == null
      ? null
      : DurationVal.fromJson(json['cooldown'] as Map<String, dynamic>),
  $type: json['subtype'] as String?,
);

Map<String, dynamic> _$TrapCostToJson(TrapCost instance) => <String, dynamic>{
  'placement': instance.placement,
  'upkeep': instance.upkeep.toJson(),
  'cooldown': instance.cooldown?.toJson(),
  'subtype': instance.$type,
};

SpawnerCost _$SpawnerCostFromJson(Map<String, dynamic> json) => SpawnerCost(
  levels: (json['levels'] as List<dynamic>)
      .map((e) => SpawnerLevel.fromJson(e as Map<String, dynamic>))
      .toList(),
  upkeepInterval: DurationVal.fromJson(
    json['upkeep_interval'] as Map<String, dynamic>,
  ),
  cooldown: json['cooldown'] == null
      ? null
      : DurationVal.fromJson(json['cooldown'] as Map<String, dynamic>),
  $type: json['subtype'] as String?,
);

Map<String, dynamic> _$SpawnerCostToJson(SpawnerCost instance) =>
    <String, dynamic>{
      'levels': instance.levels.map((e) => e.toJson()).toList(),
      'upkeep_interval': instance.upkeepInterval.toJson(),
      'cooldown': instance.cooldown?.toJson(),
      'subtype': instance.$type,
    };

UnknownCost _$UnknownCostFromJson(Map<String, dynamic> json) =>
    UnknownCost($type: json['subtype'] as String?);

Map<String, dynamic> _$UnknownCostToJson(UnknownCost instance) =>
    <String, dynamic>{'subtype': instance.$type};

_AbilityRequirements _$AbilityRequirementsFromJson(Map<String, dynamic> json) =>
    _AbilityRequirements(
      minStats:
          (json['min_stats'] as List<dynamic>?)
              ?.map((e) => MinStat.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <MinStat>[],
      cost: json['cost'] == null
          ? null
          : AbilityCost.fromJson(json['cost'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AbilityRequirementsToJson(
  _AbilityRequirements instance,
) => <String, dynamic>{
  'min_stats': instance.minStats.map((e) => e.toJson()).toList(),
  'cost': instance.cost?.toJson(),
};
