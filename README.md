# RPG Character Tracker

A Flutter app for tracking characters from books with RPG-style progression —
stats, prestige tiers, classes, titles, items (equipment, consumables, plants,
and more), skills, spells, and dungeon mechanics, plus snapshots and
world-building (locations and notable people, including dungeons).

Phase 1 is a local-only mobile app (Android + iOS): Flutter/Dart with a local
SQLite database (Drift) and Riverpod for state and dependency injection.

## Getting started

    cd app
    flutter pub get
    flutter run

Run the tests with `flutter test` (unit/widget) and
`flutter test integration_test/` (on a connected device or simulator).
