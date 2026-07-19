import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart' show booksProvider, charactersProvider, classesProvider, resolveBookTitle;
import 'world_providers.dart';
import 'world_widgets.dart';

/// Read-only notable-person sheet. Section order + styling follow Person Detail.html:
/// Details → Locations (route preview, first ~3 + current) → Description → character sheet.
class PersonDetailScreen extends ConsumerWidget {
  const PersonDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(personProvider(id));
    final locs = ref.watch(locationsProvider).dataOrNull ?? const [];
    final chars = ref.watch(charactersProvider).dataOrNull ?? const [];
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final booksAsync = ref.watch(booksProvider);
    final cache = ref.watch(settingsCacheProvider).dataOrNull;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: switch (async) {
          AsyncData(:final value) => value == null
              ? Center(child: Text('Person not found.', style: AppText.meta))
              : _body(context, value, locs, chars, classes, booksAsync, cache),
          AsyncError(:final error) => Center(child: Text('$error', style: AppText.meta)),
          _ => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
        },
      ),
    );
  }

  Widget _body(BuildContext context, NotablePerson p, List<Location> locs, List<Character> chars, List<RpgClass> classes,
      AsyncValue<List<Book>> booksAsync, SettingsCache? cache) {
    final occ = cache?.name(p.occupationId);
    final species = cache?.name(p.speciesId);
    final d = p.demographics;
    final route = p.locationIds;
    final linked = p.characterId == null ? null : chars.firstWhereOrNull((c) => c.id == p.characterId);

    Location? locOf(String id) => locs.firstWhereOrNull((l) => l.id == id);
    String stopSub(String id) {
      final l = locOf(id);
      if (l == null) return '';
      final type = cache?.name(l.locationTypeId) ?? '';
      final parent = l.parentId == null ? null : locOf(l.parentId!)?.name;
      return parent == null ? type : '$type · $parent';
    }

    String? arrived(RouteStop s) {
      if (s.bookId == null && s.chapter == null) return null;
      final b = resolveBookTitle(booksAsync, s.bookId); // dangling → '(missing book)'
      return [?b, ?s.chapter].join(' · ');
    }

    // Preview = first 3 stops + always the EFFECTIVE current one (flagged, or the
    // last stop when none is flagged — matches every other view, C3).
    final currentIdx = route.lastIndexWhere((r) => r.current) >= 0 ? route.lastIndexWhere((r) => r.current) : route.length - 1;
    final previewIdx = <int>[for (var i = 0; i < route.length && i < 3; i++) i];
    if (currentIdx >= 0 && !previewIdx.contains(currentIdx)) previewIdx.add(currentIdx);
    final preview = [for (final i in previewIdx) route[i]];
    final hasMore = route.length > preview.length;

    final cells = <(String, String)>[
      if (species != null) ('Species', species),
      if (d.age != null) ('Age', '${d.age}'),
      if (d.gender != null) ('Gender', d.gender!),
      if (d.height != null) ('Height', d.height!),
      if (d.weight != null) ('Weight', d.weight!),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WorldTopBar(backLabel: 'People', onEdit: () => context.push('/world/person/${p.id}/edit')),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            children: [
              Text(p.name, style: AppText.cinzel(20, color: AppColors.accent)),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, children: [
                if (occ != null) Tag(occ, color: AppColors.peopleColor),
                if (species != null) Tag(species, color: AppColors.hp),
                if (route.length > 1) const Tag('Traveler', color: AppColors.accent),
              ]),

              // Details (first section, 2-col grid)
              if (cells.isNotEmpty) ...[
                worldLabel('Details'),
                AppCard(compact: true, child: _grid(cells)),
              ],

              // Locations / route preview
              if (route.isNotEmpty) ...[
                worldLabel(route.length == 1 ? 'Locations' : 'Locations (route)'),
                for (final i in previewIdx)
                  _stopRow(context, route[i], locOf(route[i].locationId)?.name ?? '(missing place)', stopSub(route[i].locationId),
                      arrived(route[i]), cache?.name(locOf(route[i].locationId)?.locationTypeId),
                      isCurrent: i == currentIdx),
                if (hasMore)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Material(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () => context.push('/world/person/${p.id}/route'),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          alignment: Alignment.center,
                          child: Text('View full route (${route.length} stops) ›',
                              style: AppText.body.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ),
                  ),
              ],

              // Description (below route, carded, dim)
              if (p.description != null) ...[
                worldLabel('Description'),
                AppCard(child: Text(p.description!, style: AppText.sub.copyWith(color: AppColors.textDim))),
              ],

              // Character sheet — blue card, or dashed "no sheet" placeholder
              worldLabel('Character sheet'),
              if (linked != null)
                _sheetCard(context, linked, classes.firstWhereOrNull((c) => c.id == linked.classId)?.name, classes)
              else
                _noSheet(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _grid(List<(String, String)> cells) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < cells.length; i += 2)
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: _cell(cells[i])),
              const SizedBox(width: 12),
              Expanded(child: i + 1 < cells.length ? _cell(cells[i + 1]) : const SizedBox()),
            ]),
        ],
      );

  Widget _cell((String, String) c) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Text.rich(TextSpan(children: [
          TextSpan(text: '${c.$1}: ', style: AppText.meta),
          TextSpan(text: c.$2, style: AppText.body),
        ])),
      );

  Widget _stopRow(BuildContext context, RouteStop stop, String name, String sub, String? arrived, String? typeName,
      {bool isCurrent = false}) {
    final vis = locationTypeVisual(typeName);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: isCurrent ? AppColors.accent.withValues(alpha: 0.10) : AppColors.card,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => context.push('/world/location/${stop.locationId}'),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: isCurrent ? AppColors.accentDim : Colors.transparent),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              EntityTile(color: vis.color, child: Icon(vis.icon)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Row(children: [
                    Flexible(child: Text(name, style: AppText.body.copyWith(fontWeight: FontWeight.w600))),
                    if (isCurrent) ...[const SizedBox(width: 6), const Tag('Currently here', color: AppColors.accent, small: true)],
                  ]),
                  if (sub.isNotEmpty) Text(sub, style: AppText.meta.copyWith(fontSize: 10)),
                  if (stop.note != null) Padding(padding: const EdgeInsets.only(top: 4), child: Text('"${stop.note}"', style: AppText.sub)),
                  if (arrived != null && arrived.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 6), child: timelineBookPill('Arrived in $arrived')),
                ]),
              ),
              const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.textMuted),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _sheetCard(BuildContext context, Character c, String? className, List<RpgClass> classes) {
    final cls = className ?? classes.firstWhereOrNull((x) => x.id == c.classId)?.name;
    return Material(
      color: AppColors.mp.withValues(alpha: 0.10),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => context.push('/characters/${c.id}'),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.mp.withValues(alpha: 0.30)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(children: [
            Avatar(c.name.isNotEmpty ? c.name.substring(0, 1).toUpperCase() : '?', color: AppColors.mp, size: AvatarSize.sm),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text('Full character sheet', style: AppText.cinzel(13, color: AppColors.text)),
                Text([?cls, 'Tier ${c.currentTier} · Level ${c.level}'].join(' · '), style: AppText.meta),
              ]),
            ),
            Text('View ›', style: AppText.body.copyWith(color: AppColors.mp, fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }

  Widget _noSheet() => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.hairline),
        ),
        alignment: Alignment.center,
        child: Text('No character sheet — tap "Promote to character" in Edit to create one.',
            textAlign: TextAlign.center, style: AppText.meta),
      );
}
