import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/database.dart';
import 'package:rpg_tracker/data/seed.dart';
import 'package:rpg_tracker/data/settings_cache.dart';
import 'package:rpg_tracker/models/enums.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('seeds a barebones, usable starting world', () async {
    await seedDefaultsIfEmpty(db);
    final settings = await db.select(db.appSettings).get();

    // the five user-defined stats (C7 runs over these)
    final stats = settings.where((s) => s.type == AppSettingType.stat).toList();
    expect(stats.map((s) => s.name), containsAll(['Strength', 'Constitution', 'Agility', 'Will', 'Intelligence']));

    // rarity palette
    final rarities = settings.where((s) => s.type == AppSettingType.rarity).toList();
    expect(rarities, hasLength(7));
    expect(rarities.firstWhere((r) => r.name == 'Epic').color, '#7F77DD');

    // item_type tree is real and hierarchy-aware (barebones: one gear + one consumable branch)
    final cache = SettingsCache(settings);
    final sword = settings.firstWhere((s) => s.name == 'Sword');
    expect(cache.breadcrumb(sword.id), 'Weapon › Sword');
    final potion = settings.firstWhere((s) => s.name == 'Potion');
    expect(cache.breadcrumb(potion.id), 'Consumable › Potion');

    // dungeon location types exist (Floor / Wild / Core, C13)
    final locTypes = settings.where((s) => s.type == AppSettingType.location_type).map((s) => s.name);
    expect(locTypes, containsAll(['City', 'Shop', 'Dungeon', 'Floor', 'Wild', 'Core']));

    // no demo entities — starts essentially empty
    expect(await db.select(db.characters).get(), isEmpty);
    expect(await db.select(db.classes).get(), isEmpty);
    expect(await db.select(db.books).get(), isEmpty);

    // two example locations, with Felt R Us nested under Feltopia
    final locs = await db.select(db.locations).get();
    expect(locs.map((l) => l.name), containsAll(['Feltopia', 'Felt R Us']));
    final feltopia = locs.firstWhere((l) => l.name == 'Feltopia');
    final feltrus = locs.firstWhere((l) => l.name == 'Felt R Us');
    expect(feltrus.parentId, feltopia.id);
  });

  test('is idempotent', () async {
    await seedDefaultsIfEmpty(db);
    final count = (await db.select(db.appSettings).get()).length;
    await seedDefaultsIfEmpty(db);
    expect((await db.select(db.appSettings).get()).length, count);
  });
}
