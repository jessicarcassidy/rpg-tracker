import 'package:drift/drift.dart' show Value;
import 'package:uuid/uuid.dart';

import '../models/enums.dart';
import 'local/database.dart';

const _uuid = Uuid();

/// Seeds a *barebones* starting world on first run (idempotent — no-ops if any
/// app_settings row already exists). This is a near-empty scaffold, not a demo:
/// just the managed lists the app needs to be usable from a cold start (stats,
/// rarities, a couple of item/location types, occupations) plus two example
/// locations to show the World tab isn't broken. Everything here is ordinary,
/// fully-editable, deletable user data. Species / materials / series start empty.
Future<void> seedDefaultsIfEmpty(AppDatabase db) async {
  if ((await db.select(db.appSettings).get()).isNotEmpty) return;
  final locationsEmpty = (await db.select(db.locations).get()).isEmpty;

  final now = DateTime.now().millisecondsSinceEpoch;
  final ids = <String, String>{};
  // Stable UUID per slug — lets any row reference another by slug regardless of
  // insertion order (no DB FKs, C3; the reference is just the shared UUID).
  String id(String slug) => ids.putIfAbsent(slug, () => _uuid.v4());

  AppSettingsCompanion setting(String slug, AppSettingType type, String name,
          {String? parent, String? color, int sort = 0}) =>
      AppSettingsCompanion.insert(
        id: id(slug),
        type: type,
        name: name,
        parentId: Value(parent == null ? null : id(parent)),
        color: Value(color),
        sortOrder: Value(sort),
        createdAt: now,
        updatedAt: now,
      );

  LocationsCompanion location(String slug, String name, String locType, {String? parent, int? pop, String? desc}) =>
      LocationsCompanion.insert(
        id: id(slug),
        name: name,
        locationTypeId: id(locType),
        parentId: Value(parent == null ? null : id(parent)),
        population: Value(pop),
        description: Value(desc),
        createdAt: now,
        updatedAt: now,
      );

  await db.batch((b) {
    b.insertAll(db.appSettings, [
      // ---- stats (user-defined; short code + colour auto-derived, both editable, C7) ----
      setting('st_str', AppSettingType.stat, 'Strength', color: '#E05656', sort: 0),
      setting('st_con', AppSettingType.stat, 'Constitution', color: '#E0894A', sort: 1),
      setting('st_agi', AppSettingType.stat, 'Agility', color: '#4ABA7A', sort: 2),
      setting('st_wil', AppSettingType.stat, 'Will', color: '#C9A84C', sort: 3),
      setting('st_int', AppSettingType.stat, 'Intelligence', color: '#5B8DEE', sort: 4),

      // ---- rarity ramp (colours user-editable via the RGB picker) ----
      setting('r_common', AppSettingType.rarity, 'Common', color: '#9895A8', sort: 0),
      setting('r_uncommon', AppSettingType.rarity, 'Uncommon', color: '#4ABA7A', sort: 1),
      setting('r_rare', AppSettingType.rarity, 'Rare', color: '#5B8DEE', sort: 2),
      setting('r_epic', AppSettingType.rarity, 'Epic', color: '#7F77DD', sort: 3),
      setting('r_legendary', AppSettingType.rarity, 'Legendary', color: '#C9A84C', sort: 4),
      setting('r_mythic', AppSettingType.rarity, 'Mythic', color: '#E05656', sort: 5),
      setting('r_divine', AppSettingType.rarity, 'Divine', color: '#E0894A', sort: 6),

      // ---- item type tree (C11) — one gear branch, one consumable branch ----
      setting('it_weapon', AppSettingType.item_type, 'Weapon', sort: 0),
      setting('it_sword', AppSettingType.item_type, 'Sword', parent: 'it_weapon', sort: 0),
      setting('it_consumable', AppSettingType.item_type, 'Consumable', sort: 1),
      setting('it_potion', AppSettingType.item_type, 'Potion', parent: 'it_consumable', sort: 0),

      // ---- location types (incl. dungeon parts: Floor / Wild / Core, C13) ----
      setting('lt_city', AppSettingType.location_type, 'City', sort: 0),
      setting('lt_district', AppSettingType.location_type, 'District', sort: 1),
      setting('lt_shop', AppSettingType.location_type, 'Shop', sort: 2),
      setting('lt_landmark', AppSettingType.location_type, 'Landmark', sort: 3),
      setting('lt_waypoint', AppSettingType.location_type, 'Waypoint', sort: 4),
      setting('lt_dungeon', AppSettingType.location_type, 'Dungeon', sort: 5),
      setting('lt_floor', AppSettingType.location_type, 'Floor', sort: 6),
      setting('lt_wild', AppSettingType.location_type, 'Wild', sort: 7),
      setting('lt_core', AppSettingType.location_type, 'Core', sort: 8),

      // ---- occupations (notable-person jobs; dropdown-or-free-text) ----
      setting('occ_mayor', AppSettingType.occupations, 'Mayor', sort: 0),
      setting('occ_blacksmith', AppSettingType.occupations, 'Blacksmith', sort: 1),
    ]);

    // ---- two example locations (a city and a shop within it) ----
    // Guarded on locations being empty too (not just app_settings) so a re-seed
    // can never DUPLICATE them with fresh UUIDs.
    if (locationsEmpty) {
      b.insertAll(db.locations, [
        location('loc_feltopia', 'Feltopia', 'lt_city', desc: 'A cozy little starting town.'),
        location('loc_feltrus', 'Felt R Us', 'lt_shop', parent: 'loc_feltopia', desc: 'The town general store.'),
      ]);
    }
  });
}
