import 'package:drift/drift.dart';

import '../../models/enums.dart';
import 'converters.dart';

/// The 13-table schema (docs/data-model/erd.svg). Conventions: UUID `id` PK,
/// sync-readiness fields on every table (C2), no DB foreign keys (C3 — refs are
/// UUID strings validated at the repo layer), nested data in JSON columns via
/// TypeConverters (C4). FK-required vs FK-optional follows the ERD's markers.

/// Columns every table carries (C2). `id` + the three sync fields; nothing reads
/// the sync fields in Phase 1 — they exist so Phase-2 cloud sync needs no migration.
mixin _Sync on Table {
  TextColumn get id => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();
  IntColumn get syncStatus => integer().withDefault(const Constant(0))();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('Character')
class Characters extends Table with _Sync {
  TextColumn get name => text()();
  TextColumn get baseStats => text().map(const StatBlockConverter())();
  IntColumn get currentTier => integer().withDefault(const Constant(1))();
  IntColumn get level => integer().withDefault(const Constant(1))();
  TextColumn get classId => text()(); // FK (required)
  TextColumn get type => textEnum<CharacterType>().withDefault(const Constant('normal'))();
  TextColumn get titleIds => text().map(const StringListConverter()).withDefault(const Constant('[]'))();
  TextColumn get equippedItems =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();
  TextColumn get abilities =>
      text().map(const AssignedAbilityListConverter()).withDefault(const Constant('[]'))();
  TextColumn get speciesId => text().nullable()(); // FK?
  TextColumn get demographics =>
      text().map(const DemographicsConverter()).withDefault(const Constant('{}'))();
  TextColumn get loot => text().map(const LootListConverter()).withDefault(const Constant('[]'))();
  TextColumn get homeHistory =>
      text().map(const HomeHistoryConverter()).withDefault(const Constant('[]'))();
  TextColumn get places => text().map(const PlaceListConverter()).withDefault(const Constant('[]'))();
  TextColumn get introducedBookId => text().nullable()();
  TextColumn get introducedChapter => text().nullable()();
  TextColumn get writingStyle => text().map(const WritingStyleConverter()).nullable()();
}

@DataClassName('RpgClass')
class Classes extends Table with _Sync {
  TextColumn get name => text()();
  TextColumn get statGrowth => text().map(const StatBlockConverter())();
  TextColumn get rarityId => text()(); // FK (required)
}

@DataClassName('Title')
class Titles extends Table with _Sync {
  TextColumn get name => text()();
  TextColumn get percentModifiers =>
      text().map(const StatMapConverter()).withDefault(const Constant('{}'))();
  TextColumn get flatModifiers =>
      text().map(const StatMapConverter()).withDefault(const Constant('{}'))();
}

@DataClassName('Item')
class Items extends Table with _Sync {
  TextColumn get name => text()();
  TextColumn get itemTypeId => text()(); // FK (required)
  TextColumn get itemTypeTags =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();
  TextColumn get materialId => text().nullable()(); // FK?
  TextColumn get rarityId => text().nullable()(); // FK?
  TextColumn get flatBonuses =>
      text().map(const StatMapConverter()).withDefault(const Constant('{}'))();
  TextColumn get percentBonuses =>
      text().map(const StatMapConverter()).withDefault(const Constant('{}'))();
  TextColumn get duration => text().map(const DurationValConverter()).nullable()();
  TextColumn get effectNote => text().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get introducedIn => text().map(const BookRefConverter()).nullable()();
}

@DataClassName('Ability')
class Abilities extends Table with _Sync {
  TextColumn get name => text()();
  TextColumn get description => text().nullable()();
  TextColumn get type => textEnum<AbilityType>()();
  TextColumn get activation => textEnum<Activation>().withDefault(const Constant('active'))();
  BoolColumn get toggleable => boolean().withDefault(const Constant(false))();
  TextColumn get mechanicSubtype => textEnum<MechanicSubtype>().nullable()();
  TextColumn get baseRequirements =>
      text().map(const AbilityRequirementsConverter()).withDefault(const Constant('{}'))();
  TextColumn get classIds => text().map(const StringListConverter()).withDefault(const Constant('[]'))();
}

@DataClassName('Snapshot')
class Snapshots extends Table with _Sync {
  TextColumn get characterId => text()(); // FK (required)
  TextColumn get type => textEnum<SnapshotType>()();
  TextColumn get name => text().nullable()();
  TextColumn get notes => text().nullable()();
  IntColumn get tier => integer()();
  IntColumn get level => integer()();
  TextColumn get classId => text()(); // FK (required) — filter field
  TextColumn get titleIds => text().map(const StringListConverter()).withDefault(const Constant('[]'))();
  TextColumn get bookId => text().nullable()(); // filter field, NOT in blob (C10)
  TextColumn get chapter => text().nullable()();
  TextColumn get snapshotData => text().map(const SnapshotDataConverter())();
}

@DataClassName('Location')
class Locations extends Table with _Sync {
  TextColumn get name => text()();
  TextColumn get parentId => text().nullable()(); // self-ref (C13)
  TextColumn get locationTypeId => text()(); // FK (required)
  IntColumn get population => integer().nullable()();
  TextColumn get demographics =>
      text().map(const SpeciesPercentConverter()).withDefault(const Constant('{}'))();
  TextColumn get achievements =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))(); // title_id refs (C20)
  TextColumn get description => text().nullable()();
  TextColumn get loot => text().map(const LootListConverter()).withDefault(const Constant('[]'))();
  TextColumn get introducedIn => text().map(const BookRefConverter()).nullable()();
}

@DataClassName('NotablePerson')
class NotablePeople extends Table with _Sync {
  TextColumn get name => text()();
  TextColumn get occupationId => text().nullable()(); // FK? → occupations list
  TextColumn get description => text().nullable()();
  TextColumn get speciesId => text().nullable()(); // FK?
  TextColumn get demographics =>
      text().map(const DemographicsConverter()).withDefault(const Constant('{}'))();
  TextColumn get locationIds =>
      text().map(const RouteStopListConverter()).withDefault(const Constant('[]'))(); // ordered route (C3)
  TextColumn get characterId => text().nullable()(); // FK? bridge to a full sheet
}

@DataClassName('AppSetting')
class AppSettings extends Table with _Sync {
  TextColumn get type => textEnum<AppSettingType>()();
  TextColumn get name => text()();
  TextColumn get parentId => text().nullable()(); // item_type tree (C11)
  TextColumn get color => text().nullable()(); // rarities + stats
  TextColumn get abbrev => text().nullable()(); // stats only — custom short code; blank = auto-derive from name
  TextColumn get icon => text().nullable()(); // item_types only — Lucide icon name (C11 · Option B)
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
}

@DataClassName('Book')
class Books extends Table with _Sync {
  TextColumn get title => text()();
  TextColumn get seriesId => text().nullable()(); // FK?
  TextColumn get chapters => text().map(const StringListConverter()).withDefault(const Constant('[]'))();
  TextColumn get author => text().nullable()();
  IntColumn get orderInSeries => integer().nullable()();
  TextColumn get description => text().nullable()();
}

@DataClassName('Note')
class Notes extends Table with _Sync {
  TextColumn get bookId => text().nullable()(); // FK?
  TextColumn get chapter => text().nullable()();
  DateTimeColumn get date => dateTime().nullable()(); // real calendar date (C16)
  TextColumn get title => text().nullable()();
  TextColumn get body => text()(); // the only required field (C16)
}

@DataClassName('Journal')
class Journals extends Table with _Sync {
  TextColumn get characterIds =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))(); // M:N (C16)
  TextColumn get title => text()();
  TextColumn get description => text().nullable()();
}

@DataClassName('JournalEntry')
class JournalEntries extends Table with _Sync {
  TextColumn get journalId => text()(); // FK (required)
  // page number is DERIVED from this (C16). `order` is a SQL reserved word → store as entry_order.
  IntColumn get order => integer().named('entry_order')();
  TextColumn get authorId => text().nullable()(); // FK? a journal character
  TextColumn get authorName => text().nullable()(); // free-text fallback
  TextColumn get dateLabel => text().nullable()(); // fluid narrative time, NOT a date
  TextColumn get bookId => text().nullable()(); // FK?
  TextColumn get chapter => text().nullable()();
  TextColumn get title => text().nullable()();
  TextColumn get body => text()();
  TextColumn get styleOverride => text().map(const WritingStyleConverter()).nullable()(); // null = inherit (C17)
}
