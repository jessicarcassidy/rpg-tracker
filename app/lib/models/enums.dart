// Enums stored as strings. Multi-word values use snake_case IDENTIFIERS on
// purpose so that BOTH Drift `textEnum()` (which stores `.name`) and
// json_serializable (which uses `.name` by default) emit the exact canonical
// spec string ("dungeon_core", "tier_completion", "item_type", …) with no
// converter. That trades the lowerCamelCase lint for a single source of truth.
// ignore_for_file: constant_identifier_names

// Stats are USER-DEFINED (a managed list, AppSettingType.stat) — not a fixed
// enum. A stat is referenced everywhere by its `app_settings` UUID; `base_stats`,
// `stat_growth`, snapshot stats are `{statId: value}` maps, and title/item
// modifiers are `{statId: amount}`. The C7 formula runs per-stat over whatever
// stats exist (see StatBlock / StatEngine).

/// Character structural marker (C18). Default `normal`; extensible (boss/deity).
enum CharacterType { normal, dungeon_core }

/// Ability discriminator (C9). UI shows skills/spells separately; `mechanic` is
/// dungeon-core only.
enum AbilityType { skill, spell, mechanic }

/// Whether an ability is used (`active`) or always-on (`passive`) (C15).
enum Activation { active, passive }

/// Only meaningful when `AbilityType == mechanic` (C13/C15).
enum MechanicSubtype { trap, spawner }

/// Snapshot origin (C10). `tier_completion` = auto at tier-up; `manual` = bookmark.
enum SnapshotType { tier_completion, manual }

/// The single managed-lookup discriminator for `app_settings` (C6/C11).
enum AppSettingType { stat, rarity, material, item_type, location_type, species, series, occupations }

/// Per-resource cost mode (C15). `recurring` carries an interval.
enum CostMode { fixed, recurring }

/// Duration axis unit (C15). Stored typed; converted to seconds only on demand.
enum DurationUnit { sec, min, hour, day }

/// A `places[]` movement-event kind (C19) — drives the home icon on home stops.
enum PlaceKind { home, visit }
