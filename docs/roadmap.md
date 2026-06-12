# Roadmap

## Phase 1 — Local-only app (current) · ~23–33 hrs Claude Code · ~8–15 sessions
1. Flutter project scaffold + Drift schema (9 tables, TypeConverters) — 2–3 hrs
2. Models, repositories, DI, settings cache, stat calculation engine — 2–3 hrs
3. Core screens (Chars / World / Ref / Snaps / Tools, detail + edit flows) — 8–12 hrs
4. Navigation + reactive state (watch streams) — 2–3 hrs
5. Filters & search across all list screens — 3–4 hrs
6. Edit/create forms incl. tier-up flow, snapshot capture, RGB rarity picker — 3–4 hrs
7. Polish, empty states, device testing, sideload packaging — 3–4 hrs

Deliverable: fully usable app on girlfriend's phone. Data lives on-device.

## Phase 2 — AWS cloud sync · ~2–3 weeks part-time
Terraform: DynamoDB tables (9), Cognito user pool, AppSync GraphQL API.
Dart sync service behind existing repository interfaces (upload queue, delta pull,
last-write-wins via updated_at). Strip sync_status before upload. Cross-device test.

## Phase 3 (maybe) — LLM chat · ~5–10 hrs
Context-stuffed advisor chat (Anthropic API or Bedrock). Requires only the
DataSerializer from Phase 1's export feature. No embeddings.

## Phase 4 — Desktop · ~5–10 hrs
Flutter desktop targets; responsive layouts (side-by-side panels), keyboard shortcuts.
