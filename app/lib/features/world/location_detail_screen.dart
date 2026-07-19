import 'package:collection/collection.dart';
import 'package:flutter/material.dart' hide Title;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../models/value_objects.dart';
import '../../data/providers.dart';
import '../../domain/formatters.dart';
import '../../data/settings_cache.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart'
    show booksProvider, charactersProvider, itemsProvider, resolveBookTitle, titlesProvider;
import 'world_providers.dart';
import 'world_widgets.dart';

/// Read-only location sheet. One screen serves every location type — city-only
/// sections (population, demographics pie, sub-areas) simply don't render for a
/// shop or dungeon. Section order + styling follow Location Detail.html.
class LocationDetailScreen extends ConsumerWidget {
  const LocationDetailScreen({super.key, required this.id});

  final String id;

  static const _palette = [
    AppColors.hp,
    AppColors.mp,
    AppColors.statEnd,
    AppColors.statStr,
    AppColors.statInt,
    AppColors.statWis,
  ];
  static final _num = NumberFormat.decimalPattern();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locAsync = ref.watch(locationProvider(id));
    final allLocs = ref.watch(locationsProvider).dataOrNull ?? const [];
    final people = ref.watch(notablePeopleProvider).dataOrNull ?? const [];
    final chars = ref.watch(charactersProvider).dataOrNull ?? const [];
    final titles = ref.watch(titlesProvider).dataOrNull ?? const [];
    final items = ref.watch(itemsProvider).dataOrNull ?? const [];
    final booksAsync = ref.watch(booksProvider);
    final cache = ref.watch(settingsCacheProvider).dataOrNull;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: switch (locAsync) {
          AsyncData(:final value) => value == null
              ? Center(child: Text('Location not found.', style: AppText.meta))
              : _body(context, ref, value, allLocs, people, chars, titles, items, booksAsync, cache),
          AsyncError(:final error) => Center(child: Text('$error', style: AppText.meta)),
          _ => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
        },
      ),
    );
  }

  Widget _body(BuildContext context, WidgetRef ref, Location loc, List<Location> allLocs, List<NotablePerson> people,
      List<Character> chars, List<Title> titles, List<Item> items, AsyncValue<List<Book>> booksAsync, SettingsCache? cache) {
    final type = cache?.name(loc.locationTypeId);
    final vis = locationTypeVisual(type);
    final parent = loc.parentId == null ? null : allLocs.firstWhereOrNull((l) => l.id == loc.parentId);
    final children = allLocs.where((l) => l.parentId == loc.id).toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    // Shared "currently here" rule so this agrees with the People tab.
    final peopleHere = people.where((p) => currentStopOf(p.locationIds)?.locationId == loc.id).toList();
    final residents = chars.where((c) => c.homeHistory.any((h) => h.current && h.locationId == loc.id)).toList();
    // Keep EVERY stored achievement id (C3): a deleted title renders '(missing title)', not vanish.
    final achievements = [for (final tid in loc.achievements) (id: tid, title: titles.firstWhereOrNull((x) => x.id == tid))];

    final introBook = resolveBookTitle(booksAsync, loc.introducedIn?.bookId);
    final introText = [?introBook, ?loc.introducedIn?.chapter].join(' · ');

    final demo = loc.demographics.entries.toList();
    final pie = [
      for (var i = 0; i < demo.length; i++)
        PieSlice(cache?.name(demo[i].key) ?? '?', demo[i].value, _palette[i % _palette.length]),
    ];

    String itemName(String ref) => items.firstWhereOrNull((it) => it.id == ref)?.name ?? ref;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WorldTopBar(backLabel: parent?.name ?? 'World', onEdit: () => context.push('/world/location/${loc.id}/edit')),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            children: [
              Text(loc.name, style: AppText.cinzel(20, color: AppColors.accent)),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                if (type != null) Tag(type, color: vis.color),
                if (parent != null)
                  GestureDetector(
                    onTap: () => context.push('/world/location/${parent.id}'),
                    child: Text('in ${parent.name} ›', style: AppText.meta.copyWith(color: AppColors.locColor)),
                  ),
              ]),
              if (loc.population != null) ...[
                const SizedBox(height: 8),
                Text('Population ${_num.format(loc.population)}', style: AppText.meta.copyWith(fontSize: 12)),
              ],

              // Description (carded, dim) + introduced-in pill
              if (loc.description != null) ...[
                const SizedBox(height: 14),
                AppCard(child: Text(loc.description!, style: AppText.sub.copyWith(color: AppColors.textDim))),
              ],
              if (introText.isNotEmpty) ...[
                const SizedBox(height: 10),
                timelineBookPill('Introduced in: $introText'),
              ],

              // Loot / resources
              if (loc.loot.isNotEmpty) ...[
                _label('Loot (${loc.loot.length})'),
                for (final l in loc.loot)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: AppCard(
                      compact: true,
                      child: Row(children: [
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                            Text(itemName(l.itemRef), style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
                            if (l.note != null) Text(l.note!, style: AppText.sub),
                          ]),
                        ),
                        if (l.dropChance != null)
                          Text('${trimNum(l.dropChance!)}%', style: AppText.meta.copyWith(fontWeight: FontWeight.w700, color: AppColors.textDim)),
                      ]),
                    ),
                  ),
              ],

              // Achievements
              if (achievements.isNotEmpty) ...[
                _label('Achievements'),
                Wrap(spacing: 6, runSpacing: 6, children: [
                  for (final t in achievements)
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: t.title == null ? null : () => context.push('/reference/title/${t.id}'),
                      child: Tag(t.title?.name ?? '(missing title)',
                          color: t.title == null ? AppColors.textMuted : AppColors.accent),
                    ),
                ]),
              ],

              // Demographics
              if (pie.isNotEmpty) ...[
                _label('Demographics'),
                Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  DemographicsPie(data: pie, size: 108),
                  const SizedBox(width: 18),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [for (final s in pie) _legendRow(s, pie.fold(0.0, (a, x) => a + x.pct))])),
                ]),
              ],

              // Areas within — the add affordance shows even for the FIRST one.
              if (children.isNotEmpty) ...[
                _label('Areas within (${children.length})'),
                for (final c in children)
                  Builder(builder: (context) {
                    final cvis = locationTypeVisual(cache?.name(c.locationTypeId));
                    return EntityRow(
                      lead: EntityTile(color: cvis.color, child: Icon(cvis.icon)),
                      title: c.name,
                      sub: cache?.name(c.locationTypeId),
                      onTap: () => context.push('/world/location/${c.id}'),
                    );
                  }),
              ],
              _AddCard(label: '+ Add sublocation', onTap: () => context.push('/world/location/new?parent=${loc.id}')),

              // Notable people here
              if (peopleHere.isNotEmpty) ...[
                _label('Notable people (${peopleHere.length})'),
                for (final p in peopleHere)
                  EntityRow(
                    lead: Avatar(_initial(p.name), color: personColor(p.id), size: AvatarSize.sm),
                    title: p.name,
                    titleBadge: p.characterId != null ? const Tag('Has character sheet', color: AppColors.mp, small: true) : null,
                    sub: [?cache?.name(p.occupationId), ?cache?.name(p.speciesId), 'resident'].join(' · '),
                    onTap: () => context.push('/world/person/${p.id}'),
                  ),
              ],

              // Characters based here
              if (residents.isNotEmpty) ...[
                _label('Characters based here (${residents.length})'),
                for (final c in residents)
                  EntityRow(
                    lead: Avatar(_initial(c.name), color: AppColors.accentDim, size: AvatarSize.sm),
                    title: c.name,
                    sub: [?cache?.name(c.classId), 'T${c.currentTier} · Lvl ${c.level}'].join(' · '),
                    onTap: () => context.push('/characters/${c.id}'),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  String _initial(String s) => s.isNotEmpty ? s.substring(0, 1).toUpperCase() : '?';
  Widget _label(String t) => Padding(padding: const EdgeInsets.only(top: 18, bottom: 8), child: SectionLabel(t));

  // Normalized by the slice total — the pie painter normalizes, so the legend
  // must agree (raw weights 20/20 are two half-circles, i.e. 50% each).
  Widget _legendRow(PieSlice s, double total) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(children: [
          Container(width: 10, height: 10, decoration: BoxDecoration(color: s.color, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 8),
          Text('${s.label} ${total <= 0 ? 0 : (s.pct / total * 100).toStringAsFixed(0)}%', style: AppText.body),
        ]),
      );
}

/// A centered accent "+ Add …" card (mockup add affordance).
class _AddCard extends StatelessWidget {
  const _AddCard({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Material(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: onTap,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              alignment: Alignment.center,
              child: Text(label, style: AppText.body.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
            ),
          ),
        ),
      );
}
