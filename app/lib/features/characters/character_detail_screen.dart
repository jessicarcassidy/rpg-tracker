import 'package:collection/collection.dart';
import 'package:flutter/material.dart' hide Title; // Title = the DB row, not Flutter's widget
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../domain/stats.dart';
import '../../domain/formatters.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../world/world_providers.dart' show locationsProvider;
import '../snapshots/save_snapshot_sheet.dart';
import 'character_providers.dart';

/// Read-only character sheet. Stats are CALCULATED live via the engine (C7) from
/// the seeded base + class growth + titles + equipped gear — edit those and this
/// recomputes. Full-screen drill-down (no bottom nav); Edit + Save snapshot wire
/// up in the next M4 steps.
class CharacterDetailScreen extends ConsumerWidget {
  const CharacterDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charAsync = ref.watch(characterProvider(id));
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final titles = ref.watch(titlesProvider).dataOrNull ?? const [];
    final items = ref.watch(itemsProvider).dataOrNull ?? const [];
    final abilities = ref.watch(abilitiesProvider).dataOrNull ?? const [];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: charAsync.when(
          loading: () => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
          error: (e, _) => Center(child: Text('$e', style: AppText.meta)),
          data: (char) => char == null
              ? Center(child: Text('Character not found.', style: AppText.meta))
              : _Sheet(char: char, classes: classes, titles: titles, items: items, abilities: abilities, cache: cache),
        ),
      ),
    );
  }
}

class _Sheet extends ConsumerWidget {
  const _Sheet({
    required this.char,
    required this.classes,
    required this.titles,
    required this.items,
    required this.abilities,
    required this.cache,
  });

  final Character char;
  final List<RpgClass> classes;
  final List<Title> titles;
  final List<Item> items;
  final List<Ability> abilities;
  final SettingsCache? cache;

  Future<void> _saveSnapshot(BuildContext context, WidgetRef ref) => showSaveSnapshotSheet(context, ref, char);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cls = classes.where((c) => c.id == char.classId).firstOrNull;
    final species = cache?.name(char.speciesId);
    final locations = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];
    final books = ref.watch(booksProvider).dataOrNull ?? const <Book>[];
    final currentHome = char.homeHistory.firstWhereOrNull((h) => h.current);
    final homeName =
        currentHome == null ? null : locations.firstWhereOrNull((l) => l.id == currentHome.locationId)?.name;
    final introBook = char.introducedBookId == null
        ? null
        : (books.firstWhereOrNull((b) => b.id == char.introducedBookId)?.title ?? '(missing book)');
    final introText = [?introBook, ?char.introducedChapter].join(' · ');
    final charTitles = titles.where((t) => char.titleIds.contains(t.id)).toList();
    final rarityColor = hexToColor(cls == null ? null : cache?.color(cls.rarityId)) ?? AppColors.accentDim;

    final stats = computeCharacterStats(character: char, classes: classes, titles: titles, items: items);
    final abilityById = {for (final a in abilities) a.id: a};
    final skills = char.abilities.where((a) => abilityById[a.abilityId]?.type == AbilityType.skill).toList();
    final spells = char.abilities.where((a) => abilityById[a.abilityId]?.type == AbilityType.spell).toList();
    final mechanics = char.abilities.where((a) => abilityById[a.abilityId]?.type == AbilityType.mechanic).toList();
    // Deleted refs stay VISIBLE (C3) — missing abilities get their own section,
    // and gear keeps one row per stored id (null → "(missing item)").
    final missingAbilities = char.abilities.where((a) => abilityById[a.abilityId] == null).toList();
    final gear = char.equippedItems.map((id) => items.where((i) => i.id == id).firstOrNull).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // top bar
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 12, 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () => context.pop(),
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  child: Row(spacing: 2, children: [
                    Icon(LucideIcons.chevronLeft, size: 18, color: AppColors.textDim),
                    Text('Characters', style: TextStyle(fontSize: 13, color: AppColors.textDim)),
                  ]),
                ),
              ),
              TextButton(
                onPressed: () => context.push('/characters/${char.id}/edit'),
                child: Text('Edit', style: AppText.body.copyWith(color: AppColors.accent)),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            children: [
              // name (gold, per the mockup's .screen-title) + tags
              Text(char.name, style: AppText.cinzel(20, color: AppColors.accent)),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, children: [
                if (char.type == CharacterType.dungeon_core) const Tag('◈ Dungeon Core', color: AppColors.danger),
                if (cls != null)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => context.push('/reference/class/${cls.id}'),
                    child: Tag(cls.name, color: rarityColor),
                  ),
                for (final t in charTitles)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => context.push('/reference/title/${t.id}'),
                    child: Tag(t.name, color: AppColors.accent),
                  ),
                if (species != null) Tag(species, color: AppColors.hp),
              ]),
              const SizedBox(height: 14),
              // tier ring + progress bar together in one card (mockup)
              AppCard(
                compact: true,
                child: Row(spacing: 12, children: [
                  TierRing(tier: char.currentTier),
                  Expanded(
                    child: TierProgress(
                      tier: char.currentTier,
                      level: char.level,
                      bare: true,
                      link: GestureDetector(onTap: () => context.push('/characters/${char.id}/snapshots'), child: const Text('History ›')),
                    ),
                  ),
                ]),
              ),
              _label('Details'),
              AppCard(compact: true, child: _detailsGrid(context, species, homeName, currentHome, introText)),

              _label('Calculated stats'),
              StatGrid(cells: statCellsLive(cache, stats), total: stats.total),

              if (gear.isNotEmpty) ...[
                _label('Equipment (${gear.length})'),
                for (final g in gear) _gearRow(context, g),
              ],

              if (skills.isNotEmpty) ...[
                _label('Skills (${skills.length})', trailing: const Tag('internal', color: AppColors.skill, small: true)),
                for (final a in skills) _abilityCard(context, a, abilityById[a.abilityId]),
              ],
              if (spells.isNotEmpty) ...[
                _label('Spells (${spells.length})', trailing: const Tag('cast', color: AppColors.spell, small: true)),
                for (final a in spells) _abilityCard(context, a, abilityById[a.abilityId]),
              ],
              // Mechanics show even on a non-core character (C14/C18): an ability
              // retyped to "mechanic" after assignment would otherwise be an
              // invisible, unremovable ghost. Flag it as inactive so the user can
              // open the editor and remove it.
              if (mechanics.isNotEmpty) ...[
                _label('Mechanics (${mechanics.length})',
                    trailing: char.type == CharacterType.dungeon_core
                        ? const Tag('environmental', color: AppColors.danger, small: true)
                        : const Tag('inactive — not a dungeon core', color: AppColors.textMuted, small: true)),
                for (final a in mechanics) _abilityCard(context, a, abilityById[a.abilityId]),
              ],
              if (missingAbilities.isNotEmpty) ...[
                _label('Missing abilities (${missingAbilities.length})',
                    trailing: const Tag('deleted from Reference', color: AppColors.textMuted, small: true)),
                for (final a in missingAbilities) _abilityCard(context, a, null),
              ],
              if (char.loot.isNotEmpty) ...[
                _label('Loot / drops (${char.loot.length})'),
                for (final l in char.loot) _lootRow(l),
              ],

              const SizedBox(height: 18),
              Center(
                child: AppButton('Save snapshot',
                    icon: const Icon(LucideIcons.camera), onPressed: () => _saveSnapshot(context, ref)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _label(String text, {Widget? trailing}) => Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 8),
        child: SectionLabel(text, trailing: trailing),
      );

  Widget _detailsGrid(
      BuildContext context, String? species, String? homeName, HomeHistoryEntry? home, String introText) {
    final cells = <Widget>[
      if (species != null) _cell('Species', species),
      if (char.demographics.age != null) _cell('Age', '${char.demographics.age}'),
      if (char.demographics.gender != null) _cell('Gender', char.demographics.gender!),
      if (char.demographics.height != null) _cell('Height', char.demographics.height!),
      if (char.demographics.weight != null) _cell('Weight', char.demographics.weight!),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      for (var i = 0; i < cells.length; i += 2)
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: cells[i]),
          const SizedBox(width: 12),
          Expanded(child: i + 1 < cells.length ? cells[i + 1] : const SizedBox()),
        ]),
      // Show the home block whenever there's ANY home/journey data — a deleted
      // current-home location must not hide the only links to History/Places (C3).
      if (home != null || char.homeHistory.isNotEmpty || char.places.isNotEmpty)
        _homeRow(context, homeName, home?.locationId),
      if (introText.isNotEmpty) _cell('Introduced in', introText, valueColor: AppColors.accent),
    ]);
  }

  Widget _cell(String label, String value, {Color? valueColor}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Text.rich(TextSpan(children: [
          TextSpan(text: '$label: ', style: AppText.meta),
          TextSpan(text: value, style: AppText.body.copyWith(color: valueColor)),
        ])),
      );

  Widget _homeRow(BuildContext context, String? homeName, String? homeLocId) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Wrap(spacing: 12, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
          // Current home: a live location links to it; a deleted one shows
          // "(missing location)" (not a tap target) but never hides the row.
          if (homeName != null && homeLocId != null)
            GestureDetector(
              onTap: () => context.push('/world/location/$homeLocId'),
              child: Text.rich(TextSpan(children: [
                TextSpan(text: 'Home: ', style: AppText.meta),
                TextSpan(text: '$homeName ›', style: AppText.body.copyWith(color: AppColors.locColor)),
              ])),
            )
          else if (homeLocId != null)
            Text.rich(TextSpan(children: [
              TextSpan(text: 'Home: ', style: AppText.meta),
              TextSpan(text: '(missing location)', style: AppText.body.copyWith(color: AppColors.textMuted)),
            ])),
          if (char.homeHistory.isNotEmpty)
            GestureDetector(
              onTap: () => context.push('/characters/${char.id}/home-history'),
              child: Text('history ›', style: AppText.sub.copyWith(color: AppColors.accent, fontWeight: FontWeight.w700)),
            ),
          if (char.places.isNotEmpty)
            GestureDetector(
              onTap: () => context.push('/characters/${char.id}/places'),
              child: Text('places ›', style: AppText.sub.copyWith(color: AppColors.accent, fontWeight: FontWeight.w700)),
            ),
        ]),
      );

  Widget _gearRow(BuildContext context, Item? item) {
    if (item == null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: AppCard(
          compact: true,
          child: Row(children: [
            Expanded(child: Text('(missing item)', style: AppText.body.copyWith(color: AppColors.textMuted))),
            Text('deleted from Items', style: AppText.meta.copyWith(fontSize: 10)),
          ]),
        ),
      );
    }
    final rarityColor = hexToColor(cache?.color(item.rarityId)) ?? AppColors.textMuted;
    final rarityName = cache?.name(item.rarityId);
    final type = cache?.breadcrumb(item.itemTypeId);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: AppCard(
        compact: true,
        onTap: () => context.push('/reference/item/${item.id}'),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(item.name, style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
                  if (type != null && type.isNotEmpty) Text(type, style: AppText.sub),
                ],
              ),
            ),
            if (rarityName != null) RarityBadge(rarityName, color: rarityColor),
          ],
        ),
      ),
    );
  }

  Widget _abilityCard(BuildContext context, AssignedAbility assigned, Ability? ability) {
    final cost = effectiveCost(assigned.costOverride, ability?.baseRequirements.cost);
    final passive = ability?.activation == Activation.passive;
    final kindColor = switch (ability?.type) {
      AbilityType.spell => AppColors.spell,
      AbilityType.mechanic => AppColors.danger,
      _ => AppColors.skill,
    };
    final costStr = costSummary(cost);
    final metaChildren = <Widget>[
      if (passive) Tag(ability!.toggleable ? 'Passive · toggleable' : 'Passive', color: kindColor, small: true),
      if (costStr != null) Text(costStr, style: AppText.meta),
    ];
    return AbilityCard(
      name: ability?.name ?? '(missing ability)',
      kind: abilityKindOf(ability?.type ?? AbilityType.skill),
      onTap: ability == null ? null : () => context.push('/reference/ability/${ability.id}'),
      nameTrailing: Tag('Lv ${assigned.level}', color: AppColors.textMuted, small: true),
      meta: metaChildren.isEmpty
          ? null
          : Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: metaChildren),
    );
  }

  Widget _lootRow(LootEntry l) {
    final name = items.firstWhereOrNull((i) => i.id == l.itemRef)?.name ?? l.itemRef;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: AppCard(
        compact: true,
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text(name, style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
              if (l.note != null) Text(l.note!, style: AppText.sub),
            ]),
          ),
          if (l.dropChance case final dc?)
            Text('${dc == dc.roundToDouble() ? dc.round() : dc}%',
                style: AppText.meta.copyWith(fontWeight: FontWeight.w700, color: AppColors.textDim)),
        ]),
      ),
    );
  }
}

