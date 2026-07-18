// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'value_objects.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Demographics _$DemographicsFromJson(Map<String, dynamic> json) =>
    _Demographics(
      age: (json['age'] as num?)?.toInt(),
      gender: json['gender'] as String?,
      height: json['height'] as String?,
      weight: json['weight'] as String?,
    );

Map<String, dynamic> _$DemographicsToJson(_Demographics instance) =>
    <String, dynamic>{
      'age': instance.age,
      'gender': instance.gender,
      'height': instance.height,
      'weight': instance.weight,
    };

_BookRef _$BookRefFromJson(Map<String, dynamic> json) => _BookRef(
  bookId: json['book_id'] as String,
  chapter: json['chapter'] as String?,
);

Map<String, dynamic> _$BookRefToJson(_BookRef instance) => <String, dynamic>{
  'book_id': instance.bookId,
  'chapter': instance.chapter,
};

_WritingStyle _$WritingStyleFromJson(Map<String, dynamic> json) =>
    _WritingStyle(
      font: json['font'] as String,
      size: (json['size'] as num).toDouble(),
    );

Map<String, dynamic> _$WritingStyleToJson(_WritingStyle instance) =>
    <String, dynamic>{'font': instance.font, 'size': instance.size};

_LootEntry _$LootEntryFromJson(Map<String, dynamic> json) => _LootEntry(
  itemRef: json['item_ref'] as String,
  note: json['note'] as String?,
  dropChance: (json['drop_chance'] as num?)?.toDouble(),
);

Map<String, dynamic> _$LootEntryToJson(_LootEntry instance) =>
    <String, dynamic>{
      'item_ref': instance.itemRef,
      'note': instance.note,
      'drop_chance': instance.dropChance,
    };

_HomeHistoryEntry _$HomeHistoryEntryFromJson(Map<String, dynamic> json) =>
    _HomeHistoryEntry(
      locationId: json['location_id'] as String,
      note: json['note'] as String?,
      current: json['current'] as bool? ?? false,
      tier: (json['tier'] as num?)?.toInt(),
      level: (json['level'] as num?)?.toInt(),
      bookId: json['book_id'] as String?,
      chapter: json['chapter'] as String?,
    );

Map<String, dynamic> _$HomeHistoryEntryToJson(_HomeHistoryEntry instance) =>
    <String, dynamic>{
      'location_id': instance.locationId,
      'note': instance.note,
      'current': instance.current,
      'tier': instance.tier,
      'level': instance.level,
      'book_id': instance.bookId,
      'chapter': instance.chapter,
    };

_PlaceEvent _$PlaceEventFromJson(Map<String, dynamic> json) => _PlaceEvent(
  locationId: json['location_id'] as String,
  kind: $enumDecode(_$PlaceKindEnumMap, json['kind']),
  bookId: json['book_id'] as String?,
  chapter: json['chapter'] as String?,
  note: json['note'] as String?,
  seq: (json['seq'] as num).toInt(),
);

Map<String, dynamic> _$PlaceEventToJson(_PlaceEvent instance) =>
    <String, dynamic>{
      'location_id': instance.locationId,
      'kind': _$PlaceKindEnumMap[instance.kind]!,
      'book_id': instance.bookId,
      'chapter': instance.chapter,
      'note': instance.note,
      'seq': instance.seq,
    };

const _$PlaceKindEnumMap = {PlaceKind.home: 'home', PlaceKind.visit: 'visit'};

_RouteStop _$RouteStopFromJson(Map<String, dynamic> json) => _RouteStop(
  locationId: json['location_id'] as String,
  note: json['note'] as String?,
  current: json['current'] as bool? ?? false,
  bookId: json['book_id'] as String?,
  chapter: json['chapter'] as String?,
);

Map<String, dynamic> _$RouteStopToJson(_RouteStop instance) =>
    <String, dynamic>{
      'location_id': instance.locationId,
      'note': instance.note,
      'current': instance.current,
      'book_id': instance.bookId,
      'chapter': instance.chapter,
    };

_AssignedAbility _$AssignedAbilityFromJson(Map<String, dynamic> json) =>
    _AssignedAbility(
      abilityId: json['ability_id'] as String,
      level: (json['level'] as num?)?.toInt() ?? 1,
      costOverride: json['cost_override'] == null
          ? null
          : AbilityCost.fromJson(json['cost_override'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AssignedAbilityToJson(_AssignedAbility instance) =>
    <String, dynamic>{
      'ability_id': instance.abilityId,
      'level': instance.level,
      'cost_override': instance.costOverride?.toJson(),
    };

_SnapshotData _$SnapshotDataFromJson(Map<String, dynamic> json) =>
    _SnapshotData(
      baseStats: StatBlock.fromJson(json['base_stats'] as Map<String, dynamic>),
      calculatedStats: StatBlock.fromJson(
        json['calculated_stats'] as Map<String, dynamic>,
      ),
      titleIds:
          (json['title_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      equippedItems:
          (json['equipped_items'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      abilities:
          (json['abilities'] as List<dynamic>?)
              ?.map((e) => AssignedAbility.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <AssignedAbility>[],
      demographics: json['demographics'] == null
          ? null
          : Demographics.fromJson(json['demographics'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SnapshotDataToJson(_SnapshotData instance) =>
    <String, dynamic>{
      'base_stats': instance.baseStats.toJson(),
      'calculated_stats': instance.calculatedStats.toJson(),
      'title_ids': instance.titleIds,
      'equipped_items': instance.equippedItems,
      'abilities': instance.abilities.map((e) => e.toJson()).toList(),
      'demographics': instance.demographics?.toJson(),
    };
