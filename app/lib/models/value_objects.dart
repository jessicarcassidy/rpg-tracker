import 'package:collection/collection.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'ability_cost.dart';
import 'enums.dart';

part 'value_objects.freezed.dart';
part 'value_objects.g.dart';

/// Upper clamp for any single stat VALUE — a billion, well above any real stat. The
/// engine's OUTPUT clamp keeps an absurd per-stat result in range; floors are exact for
/// realistic magnitudes (at absurd magnitudes IEEE doubles are ±1 — an accepted limit,
/// see StatEngine). One overflow bound, shared by StatBlock (per-value clamp on
/// read/write), StatEngine (output clamp), and the JSON converters. NOTE: `.total` is
/// NOT bounded by this — a whole-block sum is legitimately larger than one stat.
const int kMaxStat = 1000000000; // 1e9

/// A `{statId: value}` stat block — `base_stats`, `stat_growth`, and snapshot
/// base/calculated stats. Stats are USER-DEFINED (enums.dart), so this is a
/// dynamic map keyed by the stat's `app_settings` UUID, not fixed fields. A stat
/// absent from the map reads as 0.
class StatBlock {
  final Map<String, int> values;
  const StatBlock([Map<String, int>? values]) : values = values ?? const {};

  factory StatBlock.fromJson(Map<String, dynamic> json) => StatBlock({
        // Skip non-finite (oversized JSON → Infinity) and clamp finite-huge to
        // ±kMaxStat: an unbounded toInt() would otherwise throw (→ _safeDecode
        // zeroes the WHOLE map) or saturate to maxInt (→ .total wraps). Bounds
        // every stored stat so downstream raw sums/products stay in range.
        for (final e in json.entries)
          if ((e.value as num).toDouble().isFinite)
            e.key: (e.value as num).toDouble().clamp(-kMaxStat, kMaxStat).toInt(),
      });
  // Clamp on WRITE too (not just fromJson on read), so a value entered above the bound
  // is stored — and frozen into an immutable snapshot (C10) — clamped, matching what
  // the engine displayed. No drift across a restart.
  Map<String, dynamic> toJson() =>
      {for (final e in values.entries) e.key: e.value.clamp(-kMaxStat, kMaxStat)};

  int operator [](String statId) => values[statId] ?? 0;

  /// EXACT sum of the cells for display — a plain int64 accumulator (a double loses
  /// ±1-magnitude addends once the running sum passes 2^53), SIGN-preserving so a
  /// negative cell is counted. NOT clamped to kMaxStat: that is a per-STAT bound, but
  /// a whole-block total is legitimately larger (two 1e9 stats total 2e9). The
  /// per-step guard only saturates to the int64 bound to avoid wrap — unreachable for
  /// app data (values are ±kMaxStat-bounded at every ingress), and order-dependent
  /// only in that (hand-constructed) saturating regime.
  int get total {
    var sum = 0;
    for (final v in values.values) {
      if (v > 0 && sum > 9223372036854775807 - v) return 9223372036854775807;
      if (v < 0 && sum < -9223372036854775807 - v) return -9223372036854775807;
      sum += v;
    }
    return sum;
  }

  StatBlock withStat(String statId, int value) => StatBlock({...values, statId: value});

  @override
  bool operator ==(Object other) =>
      other is StatBlock && const MapEquality<String, int>().equals(values, other.values);
  @override
  int get hashCode => const MapEquality<String, int>().hash(values);
  @override
  String toString() => 'StatBlock($values)';
}

/// Free-form demographics for a character or notable person (people pattern).
/// `species_id` is a managed FK stored on the row, NOT here; the rest is free text.
@freezed
abstract class Demographics with _$Demographics {
  const factory Demographics({
    int? age,
    String? gender,
    String? height,
    String? weight,
  }) = _Demographics;
  factory Demographics.fromJson(Map<String, dynamic> json) => _$DemographicsFromJson(json);
}

/// The reused optional book+chapter reference (C16/C21): `{book_id, chapter?}`.
/// Used as the JSON `introduced_in` on items & locations. (Characters and
/// snapshots store `book_id`/`chapter` as plain columns instead.)
@freezed
abstract class BookRef with _$BookRef {
  const factory BookRef({required String bookId, String? chapter}) = _BookRef;
  factory BookRef.fromJson(Map<String, dynamic> json) => _$BookRefFromJson(json);
}

/// A journal "hand" (C17): `{font, size}`. Null/absent means inherit.
@freezed
abstract class WritingStyle with _$WritingStyle {
  const factory WritingStyle({required String font, required double size}) = _WritingStyle;
  factory WritingStyle.fromJson(Map<String, dynamic> json) => _$WritingStyleFromJson(json);
}

/// One loot row (C12) on a location (treasure/resource/plant) or a character
/// (creature drop). `itemRef` → items-catalog UUID or free text.
@freezed
abstract class LootEntry with _$LootEntry {
  const factory LootEntry({
    required String itemRef,
    String? note,
    double? dropChance,
  }) = _LootEntry;
  factory LootEntry.fromJson(Map<String, dynamic> json) => _$LootEntryFromJson(json);
}

/// One home in a character's `home_history` (C3): a home with a tier/level
/// progression marker and an optional "moved here in" book/chapter. Exactly one
/// entry is `current`.
@freezed
abstract class HomeHistoryEntry with _$HomeHistoryEntry {
  const factory HomeHistoryEntry({
    required String locationId,
    String? note,
    @Default(false) bool current,
    int? tier,
    int? level,
    String? bookId,
    String? chapter,
  }) = _HomeHistoryEntry;
  factory HomeHistoryEntry.fromJson(Map<String, dynamic> json) => _$HomeHistoryEntryFromJson(json);
}

/// One event in a character's `places[]` movement trace (C19). The SAME location
/// repeats once per visit; `kind` is stored per-event; "currently here" is the
/// last by `seq` (derived, not stored).
@freezed
abstract class PlaceEvent with _$PlaceEvent {
  const factory PlaceEvent({
    required String locationId,
    required PlaceKind kind,
    String? bookId,
    String? chapter,
    String? note,
    required int seq,
  }) = _PlaceEvent;
  factory PlaceEvent.fromJson(Map<String, dynamic> json) => _$PlaceEventFromJson(json);
}

/// One stop in a notable person's `location_ids` route (C3). A fixed person has
/// one; a traveler has several (order = route); ≤1 is `current`. Per-stop
/// book/chapter = "arrived in".
@freezed
abstract class RouteStop with _$RouteStop {
  const factory RouteStop({
    required String locationId,
    String? note,
    @Default(false) bool current,
    String? bookId,
    String? chapter,
  }) = _RouteStop;
  factory RouteStop.fromJson(Map<String, dynamic> json) => _$RouteStopFromJson(json);
}

/// The single "currently here" stop for a notable person's route (C3): the stop
/// flagged `current`, or — when none is (a legal, editor-reachable state) — the
/// LAST stop. Every view (World list, Location detail, Person detail, full route)
/// MUST resolve "currently here" through this so they can't disagree.
RouteStop? currentStopOf(List<RouteStop> route) =>
    route.where((r) => r.current).lastOrNull ?? route.lastOrNull;

/// One entry in a character's `abilities[]` roster (C14): assigned at BASE values;
/// `level` is per-character (default 1); `costOverride` optional (null = inherit
/// the ability's base cost).
@freezed
abstract class AssignedAbility with _$AssignedAbility {
  const factory AssignedAbility({
    required String abilityId,
    @Default(1) int level,
    AbilityCost? costOverride,
  }) = _AssignedAbility;
  factory AssignedAbility.fromJson(Map<String, dynamic> json) => _$AssignedAbilityFromJson(json);
}

/// The immutable frozen state inside a snapshot's `snapshot_data` blob (C10/C14).
/// Freezes `abilities[]`; the legacy `ability_overrides` map is intentionally not
/// modeled (C14 replaced it).
@freezed
abstract class SnapshotData with _$SnapshotData {
  const factory SnapshotData({
    required StatBlock baseStats,
    required StatBlock calculatedStats,
    @Default(<String>[]) List<String> titleIds,
    @Default(<String>[]) List<String> equippedItems,
    @Default(<AssignedAbility>[]) List<AssignedAbility> abilities,
    Demographics? demographics,
  }) = _SnapshotData;
  factory SnapshotData.fromJson(Map<String, dynamic> json) => _$SnapshotDataFromJson(json);
}
