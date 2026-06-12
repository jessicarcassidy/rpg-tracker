# Architecture Decision Log

Each entry: decision, rationale. Newest concepts build on earlier ones — read top to bottom.

## Platform & stack

**Flutter/Dart over React Native, KMP, Kivy/BeeWare.** Single codebase for Android,
iOS, and desktop (Phase 4). Best UI polish for the effort; first-class tooling; Claude
Code generates it well. Python mobile frameworks rejected for UI quality.

**Local-first, AWS later.** Phase 1 ships a fully functional local app fast; Phase 2
adds cloud sync without rewrites. AWS chosen over Firebase/Supabase deliberately for
professional learning value, accepting the longer Phase 2 timeline.

**AWS via Terraform** (DynamoDB, AppSync, Cognito). User has prior Terraform
experience; skills transfer to work. Amplify DataStore rejected (deprecated, Gen 2
unsupported) — sync layer will be custom Dart behind the repository interfaces.

**Claude Code is the primary developer.** Design docs in this repo are written to be
consumed by it. Claude Design may be used to refine wireframes; its handoff bundle is
a visual spec for Flutter, not code to reuse.

## Data architecture

**SQLite via Drift with JSON columns + TypeConverters.** Hybrid schema: real tables
for entities, JSON text columns for nested data that's always read/written with its
parent (stats maps, ID arrays, override maps). Avoids 10+ over-normalized tables and
maps nearly 1:1 to DynamoDB documents in Phase 2.

**UUID primary keys everywhere.** Two devices will create records independently in
Phase 2; integer IDs would collide.

**Sync-readiness fields on every table** (`created_at`, `updated_at`, `sync_status`).
Unused in Phase 1; prevents migrations when sync arrives.

**No DB-enforced foreign keys; app-level validation.** Referential integrity checks
live in repositories (friendlier errors, DynamoDB has no FKs anyway).

**Store IDs, not denormalized copies.** Entities reference app_settings rows by UUID;
an in-memory settings cache (loaded at startup, updated on edit) resolves names/colors
instantly. Denormalization deferred to Phase 2 if DynamoDB demands it — a one-time
migration script, trivial at this data volume.

## Domain model (9 tables)

**characters** — `base_stats` lives here (user-entered, overwritten at tier-up), plus
`current_tier`, `level` (1–100 within tier), `class_id`, `title_ids` (JSON array —
titles are one-to-many), `equipped_items` (JSON array), `ability_overrides` (flat JSON
map keyed by ability UUID; type resolved from abilities table), `species_id`,
`demographics` (JSON), `home_location_id` (optional).

**classes** — `stat_growth` (per-stat flat gain per level — NOT a single multiplier,
NOT percentages) and `rarity_id`. Classes do not own base stats or tiers; tiers are a
character-level concept. Classes can change at tier-up.

**titles** — `percent_modifiers` (0.10 = +10%) and `flat_modifiers` as two separate
JSON fields. All titles stack.

**equipment** — `equipment_type_id`, `material_id`, `rarity_id` (all → app_settings),
plus `percent_bonuses` and `stat_bonuses` (flat). No equipment slots or limits — the
user manages loadouts manually by choice.

**abilities** — unified skills + spells with `type` enum ("skill" = internal, e.g.
chameleon blending; "spell" = cast, e.g. ice blast). One table because attributes are
identical; UI treats them as fully separate sections. Renamed from "spells".
`class_ids` (JSON array of class UUIDs) restricts which classes can use an ability;
**an empty array means usable by ALL classes**, so only class-locked abilities need
tagging. Powers the "which spells can a Shadow Mage use" filter.

**snapshots** — ONE table for both `tier_completion` (auto-saved at tier-up; no
equipment captured) and `manual` (user bookmark; full state + name + notes). Single
table because the UI is one unified, filterable snapshots browser. Top-level filter
fields (tier, level, class_id, title_ids) + `snapshot_data` JSON blob with the full
frozen state. Tapping a snapshot renders a complete read-only character sheet —
reuse the character detail component with a snapshot data source.

**app_settings** — one table, `type` discriminator: rarity (has `color`, RGB picker),
material, equipment_category, equipment_type (has `parent_id` → category),
location_type, species. Plus `sort_order` for display ordering (e.g. Common→Divine).
One table chosen over four after DynamoDB single-table-design review: one management
UI, one cache, one table to sync.

**locations** — hierarchical via self-referencing `parent_id` (City → District →
Shop, unlimited depth), `location_type_id`, `population`, `demographics` (JSON map of
species_id → percentage), `achievements` (JSON string list), `description`.

**notable_people** — NPCs: name, occupation, description, `species_id`,
`demographics` (JSON), `location_id`, and optional `character_id` bridging to a full
character sheet (e.g. Remi the blacksmith = NPC only; Lola the mayor = linked sheet).

**Demographics pattern (people):** `species_id` is a proper FK (filterable, shared
with location demographics); everything else (age, gender, height, weight, custom
attributes) is free-form JSON. "Species" replaced "race" as the term. Only species is
a managed list.

## Stat mechanics

**Within a tier:** `base_stats + (stat_growth × level)`, then × ALL percent modifiers
(from all titles and all equipment together), then + ALL flat modifiers (from all
titles and all equipment together). Percentages always complete before any flats — no
double-dipping.

**Tier system (prestige):** level cap is always 100. At tier-up:
`new_base = old_base + (stat_growth × 100)`; equipment/title contributions are
stripped, level resets to 1, tier increments, class may change, tier_completion
snapshot auto-saves. Old stat sheets remain viewable via snapshots.

## Deferred / open
- Possible extra character fields: current HP, inventory, notes.
- Phase 3 LLM chat: context-stuffed (serialize all data into the prompt) — no
  RAG/embeddings; dataset is tiny. A `DataSerializer` for export/import doubles as
  the context builder. Decided against building any of it in Phase 1.
- Gender intentionally free-text, not a managed list.
