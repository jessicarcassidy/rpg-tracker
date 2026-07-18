import 'dart:convert';

import 'package:drift/drift.dart';

import '../../models/ability_cost.dart';
import '../../models/value_objects.dart';

/// Drift TypeConverters — the only place raw JSON strings exist. App code always
/// sees typed Dart objects (C4). One trivial converter per JSON column shape.

/// Decode defensively: a single truncated/malformed stored value would otherwise
/// throw inside fromSql and fail row mapping for the ENTIRE table (bricking a
/// whole screen with no recourse — bad for a non-technical user). For collection
/// and stat columns an empty value is a safe degradation; rich single-object
/// columns (SnapshotData, AbilityRequirements, …) are left to surface, being rarer and
/// genuinely unrecoverable. Phase 1 has no external writers, so this only guards
/// against a power-loss-mid-write style corruption.
T _safeDecode<T>(String raw, T Function(dynamic decoded) parse, T fallback) {
  try {
    return parse(jsonDecode(raw));
  } catch (_) {
    return fallback;
  }
}

// --- generic bases (kill the boilerplate) ---

/// A single JSON object ⇄ typed value.
abstract class _JsonConverter<T extends Object> extends TypeConverter<T, String> {
  const _JsonConverter();
  T decode(Map<String, dynamic> json);
  Map<String, dynamic> encode(T value);
  @override
  T fromSql(String fromDb) => decode(jsonDecode(fromDb) as Map<String, dynamic>);
  @override
  String toSql(T value) => jsonEncode(encode(value));
}

/// A JSON array of typed values.
abstract class _JsonListConverter<T extends Object> extends TypeConverter<List<T>, String> {
  const _JsonListConverter();
  T decode(Map<String, dynamic> json);
  Map<String, dynamic> encode(T value);
  @override
  List<T> fromSql(String fromDb) => _safeDecode(
        fromDb,
        (d) => (d as List).map((e) => decode(e as Map<String, dynamic>)).toList(),
        const [],
      );
  @override
  String toSql(List<T> value) => jsonEncode(value.map(encode).toList());
}

// --- scalars / arrays of primitives ---

/// `["uuid", ...]` — title_ids, equipped_items, class_ids, character_ids,
/// chapters, achievements, item_type_tags.
class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();
  @override
  List<String> fromSql(String fromDb) => _safeDecode(fromDb, (d) => List<String>.from(d as List), const []);
  @override
  String toSql(List<String> value) => jsonEncode(value);
}

/// Partial stat modifiers/bonuses (titles, items): `{statId: amount}` keyed by
/// the user-defined stat's UUID.
class StatMapConverter extends TypeConverter<Map<String, double>, String> {
  const StatMapConverter();
  @override
  Map<String, double> fromSql(String fromDb) => _safeDecode(
      fromDb, (d) => (d as Map<String, dynamic>).map((k, v) => MapEntry(k, (v as num).toDouble())), const {});
  @override
  String toSql(Map<String, double> value) => jsonEncode(value);
}

/// Location demographics: `{species_id: percentage}` (C: locations).
class SpeciesPercentConverter extends TypeConverter<Map<String, double>, String> {
  const SpeciesPercentConverter();
  @override
  Map<String, double> fromSql(String fromDb) => _safeDecode(
      fromDb, (d) => (d as Map<String, dynamic>).map((k, v) => MapEntry(k, (v as num).toDouble())), const {});
  @override
  String toSql(Map<String, double> value) => jsonEncode(value);
}

// --- single objects ---

class StatBlockConverter extends _JsonConverter<StatBlock> {
  const StatBlockConverter();
  @override
  StatBlock decode(Map<String, dynamic> j) => StatBlock.fromJson(j);
  @override
  Map<String, dynamic> encode(StatBlock v) => v.toJson();
  // base_stats / stat_growth sit on every character and class — degrade a corrupt
  // one to empty rather than brick the whole table.
  @override
  StatBlock fromSql(String fromDb) => _safeDecode(fromDb, (d) => decode(d as Map<String, dynamic>), const StatBlock());
}

class DemographicsConverter extends _JsonConverter<Demographics> {
  const DemographicsConverter();
  @override
  Demographics decode(Map<String, dynamic> j) => Demographics.fromJson(j);
  @override
  Map<String, dynamic> encode(Demographics v) => v.toJson();
  // On every character + notable_person row; degrade a corrupt one to empty
  // rather than brick the table (all fields are optional, so empty is valid).
  @override
  Demographics fromSql(String fromDb) => _safeDecode(fromDb, (d) => decode(d as Map<String, dynamic>), const Demographics());
}

class DurationValConverter extends _JsonConverter<DurationVal> {
  const DurationValConverter();
  @override
  DurationVal decode(Map<String, dynamic> j) => DurationVal.fromJson(j);
  @override
  Map<String, dynamic> encode(DurationVal v) => v.toJson();
}

class BookRefConverter extends _JsonConverter<BookRef> {
  const BookRefConverter();
  @override
  BookRef decode(Map<String, dynamic> j) => BookRef.fromJson(j);
  @override
  Map<String, dynamic> encode(BookRef v) => v.toJson();
}

class WritingStyleConverter extends _JsonConverter<WritingStyle> {
  const WritingStyleConverter();
  @override
  WritingStyle decode(Map<String, dynamic> j) => WritingStyle.fromJson(j);
  @override
  Map<String, dynamic> encode(WritingStyle v) => v.toJson();
}

class AbilityRequirementsConverter extends _JsonConverter<AbilityRequirements> {
  const AbilityRequirementsConverter();
  @override
  AbilityRequirements decode(Map<String, dynamic> j) => AbilityRequirements.fromJson(j);
  @override
  Map<String, dynamic> encode(AbilityRequirements v) => v.toJson();
}

class SnapshotDataConverter extends _JsonConverter<SnapshotData> {
  const SnapshotDataConverter();
  @override
  SnapshotData decode(Map<String, dynamic> j) => SnapshotData.fromJson(j);
  @override
  Map<String, dynamic> encode(SnapshotData v) => v.toJson();
}

// --- object arrays ---

class LootListConverter extends _JsonListConverter<LootEntry> {
  const LootListConverter();
  @override
  LootEntry decode(Map<String, dynamic> j) => LootEntry.fromJson(j);
  @override
  Map<String, dynamic> encode(LootEntry v) => v.toJson();
}

class HomeHistoryConverter extends _JsonListConverter<HomeHistoryEntry> {
  const HomeHistoryConverter();
  @override
  HomeHistoryEntry decode(Map<String, dynamic> j) => HomeHistoryEntry.fromJson(j);
  @override
  Map<String, dynamic> encode(HomeHistoryEntry v) => v.toJson();
}

class PlaceListConverter extends _JsonListConverter<PlaceEvent> {
  const PlaceListConverter();
  @override
  PlaceEvent decode(Map<String, dynamic> j) => PlaceEvent.fromJson(j);
  @override
  Map<String, dynamic> encode(PlaceEvent v) => v.toJson();
}

class RouteStopListConverter extends _JsonListConverter<RouteStop> {
  const RouteStopListConverter();
  @override
  RouteStop decode(Map<String, dynamic> j) => RouteStop.fromJson(j);
  @override
  Map<String, dynamic> encode(RouteStop v) => v.toJson();
}

class AssignedAbilityListConverter extends _JsonListConverter<AssignedAbility> {
  const AssignedAbilityListConverter();
  @override
  AssignedAbility decode(Map<String, dynamic> j) => AssignedAbility.fromJson(j);
  @override
  Map<String, dynamic> encode(AssignedAbility v) => v.toJson();
}
