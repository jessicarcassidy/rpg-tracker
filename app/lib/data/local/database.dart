import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../models/ability_cost.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import 'converters.dart';
import 'tables.dart';

part 'database.g.dart';

/// The single local Drift database (13 tables). Phase 1 is local-only; the sync
/// fields on every row exist for Phase-2 cloud sync (C2). Pass an executor to
/// inject an in-memory database in tests.
@DriftDatabase(
  tables: [
    Characters,
    Classes,
    Titles,
    Items,
    Abilities,
    Snapshots,
    Locations,
    NotablePeople,
    AppSettings,
    Books,
    Notes,
    Journals,
    JournalEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'rpg_tracker'));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, from, to) async {
          // v2: stats can carry a custom short code (C7 stats are user-defined).
          if (from < 2) await m.addColumn(appSettings, appSettings.abbrev);
          // v3: item types can carry a user-picked Lucide icon (C11 · Option B).
          if (from < 3) await m.addColumn(appSettings, appSettings.icon);
        },
      );
}
