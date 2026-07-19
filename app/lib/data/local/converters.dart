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

/// Decode a `{id: number}` JSON map to doubles, DROPPING non-finite values.
/// An oversized JSON number (e.g. `1e999`) decodes to `double.infinity`, which
/// would later throw in `.round()`/`.toStringAsFixed` on a display surface.
/// Sanitizing at this single storage ingress keeps every stat/modifier/percent
/// value finite app-wide, so no downstream guard is the only line of defense.
Map<String, double> _finiteDoubleMap(dynamic decoded) {
  final out = <String, double>{};
  (decoded as Map<String, dynamic>).forEach((k, v) {
    final n = (v as num).toDouble();
    // Drop non-finite (1e999 → Infinity) AND clamp finite-huge to ±kMaxStat, so a
    // stored modifier can't render/re-save as maxInt or scale to Infinity on ×100.
    if (n.isFinite) out[k] = n.clamp(-kMaxStat, kMaxStat).toDouble();
  });
  return out;
}

/// Write side of [_finiteDoubleMap]: clamp a `{id: number}` map to ±kMaxStat before
/// storage. An aggregate that overflowed to ±Infinity clamps to ±kMaxStat — MATCHING
/// the preview (which clamps through StatEngine) instead of being dropped, so the
/// saved value agrees with what the form showed. Only NaN is dropped.
Map<String, double> _clampDoubleMap(Map<String, double> value) => {
      for (final e in value.entries)
        if (!e.value.isNaN) e.key: e.value.clamp(-kMaxStat, kMaxStat).toDouble(),
    };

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
  Map<String, double> fromSql(String fromDb) => _safeDecode(fromDb, _finiteDoubleMap, const {});
  @override
  String toSql(Map<String, double> value) => jsonEncode(_clampDoubleMap(value));
}

/// Location demographics: `{species_id: percentage}` (C: locations).
class SpeciesPercentConverter extends TypeConverter<Map<String, double>, String> {
  const SpeciesPercentConverter();
  @override
  Map<String, double> fromSql(String fromDb) => _safeDecode(fromDb, _finiteDoubleMap, const {});
  @override
  String toSql(Map<String, double> value) => jsonEncode(_clampDoubleMap(value));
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

  /// Drop a non-finite drop_chance (1e999 → Infinity) and clamp a finite-huge one to
  /// ±kMaxStat, on BOTH read AND write — else a detail screen's dropChance.round()
  /// throws/saturates, toSql's jsonEncode fails on Infinity, or a stored value
  /// silently changes on the next load (write went unclamped, read clamps).
  LootEntry _sanitize(LootEntry e) {
    final dc = e.dropChance;
    if (dc == null) return e;
    if (!dc.isFinite) return e.copyWith(dropChance: null);
    final clamped = dc.clamp(-kMaxStat, kMaxStat).toDouble();
    return clamped == dc ? e : e.copyWith(dropChance: clamped);
  }

  @override
  LootEntry decode(Map<String, dynamic> j) => _sanitize(LootEntry.fromJson(j));
  @override
  Map<String, dynamic> encode(LootEntry v) => _sanitize(v).toJson();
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
