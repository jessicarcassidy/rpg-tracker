# RPG Character Tracker

Mobile app for tracking characters from books with RPG-style progression systems
(stats, classes, tiers, equipment, skills/spells, locations). Built as a gift for a
non-technical end user — simplicity and a clean UI are top priorities.

## Stack
- **App:** Flutter/Dart, mobile-first (Android + iOS), desktop in Phase 4
- **Local DB:** SQLite via Drift. JSON columns with TypeConverters for nested data
- **Phase 2 cloud:** AWS — DynamoDB, AppSync, Cognito — provisioned with Terraform
- **State/DI:** Riverpod (or Provider); repositories injected, never constructed in widgets

## Read these before making changes
- `docs/decisions.md` — every architecture decision and why. Do not contradict these without asking.
- `docs/data-model/erd.svg` — the canonical schema (9 tables)
- `docs/design/design-system.md` — colors, typography, component patterns
- `docs/design/wireframes/` — 8 standalone HTML screens; match these layouts
- `docs/roadmap.md` — phase plan

## Non-negotiable conventions
1. **UUIDs** for all primary keys (`uuid` package, v4). Never auto-increment.
2. **Sync-readiness fields on every table:** `created_at`, `updated_at`, `sync_status`
   (int: 0=synced, 1=pendingUpload, 2=pendingDelete). Nothing reads them in Phase 1;
   they exist so Phase 2 cloud sync needs no migrations.
3. **No DB-enforced foreign keys.** References are UUID strings validated at the
   repository layer. Keeps the schema DynamoDB-compatible.
4. **JSON columns via Drift TypeConverters** for all nested data. App code never sees
   raw JSON strings — always typed Dart objects.
5. **Repository pattern.** UI depends on abstract repository interfaces only.
   Phase 1 = local implementations; Phase 2 swaps in synced implementations via DI.
6. **Settings cache.** `app_settings` rows are loaded into an in-memory cache at
   startup, grouped by type. All rarity/material/type/species lookups resolve through
   the cache, never per-render queries. Store IDs on entities, not denormalized copies.
7. **Stat calculation order (never reorder):**
   `character.base_stats` + (`class.stat_growth` × level) → × ALL percent modifiers
   (all titles + all equipment) → + ALL flat modifiers (all titles + all equipment).
8. **Tier-up (level cap 100):** `new_base = old_base + (stat_growth × 100)`.
   Title and equipment bonuses are NOT baked into the rollup. Level resets to 1,
   tier increments, class may change, a tier_completion snapshot is auto-saved.
9. **Skills vs spells:** one `abilities` table with `type` enum. UI always shows them
   as separate sections — teal (#1D9E75) for skills, purple (#7F77DD) for spells.
10. **Snapshots are immutable** once created. Top-level fields (tier, level, class_id,
    title_ids) duplicate values inside `snapshot_data` for filtering — set once, never updated.

## UI rules
- Dark RPG aesthetic per design-system.md. Cinzel for display text, Nunito for body.
- 5-tab bottom nav: Chars / World / Ref / Snaps / Tools
- Every list screen: search bar → labeled filter-chip rows → results count → cards
- Rarity colors are user-defined (RGB picker) and applied dynamically from the cache
- All filtering happens in-memory on typed Dart objects (data volume is tiny)

## Current phase
Phase 1 — local-only app. No AWS code yet. See docs/roadmap.md.
