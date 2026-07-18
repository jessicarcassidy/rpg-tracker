import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import 'world_providers.dart';
import 'world_widgets.dart';

/// World tab root — a Locations / Notable People toggle. Locations render as a
/// hierarchical tree (C13); notable people as a list. Both follow the list
/// convention: search → labelled filter-chip rows → results count → cards.
class WorldScreen extends ConsumerStatefulWidget {
  const WorldScreen({super.key});

  @override
  ConsumerState<WorldScreen> createState() => _WorldScreenState();
}

class _WorldScreenState extends ConsumerState<WorldScreen> {
  int _tab = 0; // 0 = Locations, 1 = Notable People
  String _query = '';
  String _typeFilter = 'all'; // location_type id
  String _speciesFilter = 'all'; // species id
  String _sheetFilter = 'all'; // all | has | npc
  String _whereFilter = 'all'; // current-location id

  static final _num = NumberFormat.decimalPattern();

  void _clearLoc() => setState(() {
        _typeFilter = 'all';
        _query = '';
      });
  void _clearPeople() => setState(() {
        _speciesFilter = 'all';
        _sheetFilter = 'all';
        _whereFilter = 'all';
        _query = '';
      });

  @override
  Widget build(BuildContext context) {
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final locations = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];
    final people = ref.watch(notablePeopleProvider).dataOrNull ?? const <NotablePerson>[];
    final q = _query.trim().toLowerCase();

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => context.push(_tab == 0 ? '/world/location/new' : '/world/person/new'),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Text('World', style: AppText.screenTitle),
            ),
            // Mode toggle: two full-width pill chips (mockup uses FilterChips, not a segmented control).
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(children: [
                Expanded(child: DsFilterChip('Locations', center: true, active: _tab == 0, onTap: () => setState(() => _tab = 0))),
                const SizedBox(width: 8),
                Expanded(
                    child: DsFilterChip('Notable People', center: true, active: _tab == 1, onTap: () => setState(() => _tab = 1))),
              ]),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DsSearchBar(
                hint: _tab == 0 ? 'Search locations…' : 'Search people…',
                icon: const Icon(LucideIcons.search),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(child: _tab == 0 ? _locations(cache, locations, q) : _people(cache, locations, people, q)),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────── Locations ───────────────────────────────

  Widget _locations(SettingsCache? cache, List<Location> all, String q) {
    final tree = locationTree(all);
    final types = cache?.ofType(AppSettingType.location_type) ?? const [];
    final filtering = q.isNotEmpty || _typeFilter != 'all';
    final rows = filtering
        ? tree
            .where((e) =>
                (q.isEmpty || e.$1.name.toLowerCase().contains(q)) &&
                (_typeFilter == 'all' || e.$1.locationTypeId == _typeFilter))
            .toList()
        : tree;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: filterRow('Type', [
          DsFilterChip('All', active: _typeFilter == 'all', onTap: () => setState(() => _typeFilter = 'all')),
          for (final t in types)
            DsFilterChip(t.name, active: _typeFilter == t.id, onTap: () => setState(() => _typeFilter = t.id)),
        ]),
      ),
      _countRow(
        filtering ? '${rows.length} of ${tree.length} locations' : '${tree.length} locations',
        onClear: filtering ? _clearLoc : null,
      ),
      Expanded(
        child: rows.isEmpty
            ? Center(child: Text(filtering ? 'No locations match these filters.' : 'No locations yet.', style: AppText.meta))
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                itemCount: rows.length,
                itemBuilder: (context, i) {
                  final (loc, depth) = rows[i];
                  final typeName = cache?.name(loc.locationTypeId);
                  final vis = locationTypeVisual(typeName);
                  final childCount = all.where((l) => l.parentId == loc.id).length;
                  final sub = [
                    ?typeName,
                    if (loc.population != null) 'Pop ${_num.format(loc.population)}',
                    if (childCount > 0) '$childCount ${childCount == 1 ? 'area' : 'areas'}',
                  ].join(' · ');
                  return EntityRow(
                    indent: filtering ? 0 : depth.clamp(0, 2),
                    lead: EntityTile(color: vis.color, child: Icon(vis.icon)),
                    title: loc.name,
                    serif: (typeName?.toLowerCase().contains('city') ?? false),
                    sub: sub.isEmpty ? null : sub,
                    onTap: () => context.push('/world/location/${loc.id}'),
                  );
                },
              ),
      ),
    ]);
  }

  // ───────────────────────────── Notable People ─────────────────────────────

  String? _currentLoc(NotablePerson p) => currentStopOf(p.locationIds)?.locationId;

  Widget _people(SettingsCache? cache, List<Location> locations, List<NotablePerson> all, String q) {
    final species = cache?.ofType(AppSettingType.species) ?? const [];
    String locName(String? id) => id == null ? '' : locations.firstWhereOrNull((l) => l.id == id)?.name ?? '';

    final filtering = q.isNotEmpty || _speciesFilter != 'all' || _sheetFilter != 'all' || _whereFilter != 'all';
    final filtered = all.where((p) {
      if (q.isNotEmpty && !p.name.toLowerCase().contains(q)) return false;
      if (_speciesFilter != 'all' && p.speciesId != _speciesFilter) return false;
      if (_sheetFilter == 'has' && p.characterId == null) return false;
      if (_sheetFilter == 'npc' && p.characterId != null) return false;
      if (_whereFilter != 'all' && _currentLoc(p) != _whereFilter) return false;
      return true;
    }).toList();

    // "Where" chips = the distinct current locations people are in.
    final whereIds = {for (final p in all) if (_currentLoc(p) != null) _currentLoc(p)!};
    final whereLocs = locations.where((l) => whereIds.contains(l.id)).toList();

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (whereLocs.isNotEmpty)
            filterRow('Where', [
              DsFilterChip('All', active: _whereFilter == 'all', onTap: () => setState(() => _whereFilter = 'all')),
              for (final l in whereLocs)
                DsFilterChip(l.name, active: _whereFilter == l.id, onTap: () => setState(() => _whereFilter = l.id)),
            ]),
          filterRow('Species', [
            DsFilterChip('All', active: _speciesFilter == 'all', onTap: () => setState(() => _speciesFilter = 'all')),
            for (final s in species)
              DsFilterChip(s.name, active: _speciesFilter == s.id, onTap: () => setState(() => _speciesFilter = s.id)),
          ]),
          filterRow('Sheet', [
            DsFilterChip('All', active: _sheetFilter == 'all', onTap: () => setState(() => _sheetFilter = 'all')),
            DsFilterChip('Has character sheet', active: _sheetFilter == 'has', onTap: () => setState(() => _sheetFilter = 'has')),
            DsFilterChip('NPC only', active: _sheetFilter == 'npc', onTap: () => setState(() => _sheetFilter = 'npc')),
          ]),
        ]),
      ),
      _countRow(
        filtering ? '${filtered.length} of ${all.length} people' : '${all.length} notable people',
        onClear: filtering ? _clearPeople : null,
      ),
      Expanded(
        child: filtered.isEmpty
            ? Center(
                child: Text(filtering ? 'No people match these filters.' : 'No notable people yet.', style: AppText.meta))
            : ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                itemCount: filtered.length,
                itemBuilder: (context, i) {
                  final p = filtered[i];
                  final route = p.locationIds;
                  final traveler = route.length > 1;
                  final place = traveler ? 'Travels: ${locName(route.first.locationId)} +${route.length - 1}' : locName(_currentLoc(p));
                  final sub = [
                    ?cache?.name(p.occupationId),
                    ?cache?.name(p.speciesId),
                  ].join(' · ');
                  final age = p.demographics.age;
                  final subFull = [
                    if (sub.isNotEmpty) sub + (age != null ? ', $age' : ''),
                    if (place.isNotEmpty) place,
                  ].join(' · ');
                  return EntityRow(
                    lead: Avatar(p.name.isNotEmpty ? p.name.substring(0, 1).toUpperCase() : '?',
                        color: personColor(p.id), size: AvatarSize.sm),
                    title: p.name,
                    titleBadge: p.characterId != null ? const Tag('Character', color: AppColors.mp, small: true) : null,
                    sub: subFull.isEmpty ? null : subFull,
                    onTap: () => context.push('/world/person/${p.id}'),
                  );
                },
              ),
      ),
    ]);
  }

  Widget _countRow(String text, {VoidCallback? onClear}) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: Row(children: [
          Text(text, style: AppText.meta.copyWith(fontSize: 11)),
          const Spacer(),
          if (onClear != null)
            GestureDetector(
              onTap: onClear,
              child: Text('Clear filters', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent)),
            ),
        ]),
      );
}
