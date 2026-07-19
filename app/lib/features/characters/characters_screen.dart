import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../models/enums.dart';
import '../../widgets/widgets.dart';
import '../world/world_providers.dart' show locationsProvider;
import 'character_providers.dart';

/// Chars tab root — search → labelled Class/Tier/Book filter rows → count →
/// book-grouped cards (C UI rule). Data comes from the seeded example world.
class CharactersScreen extends ConsumerStatefulWidget {
  const CharactersScreen({super.key});

  @override
  ConsumerState<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends ConsumerState<CharactersScreen> {
  static const _noBook = '__none__';

  String _query = '';
  String? _classFilter;
  int? _tierFilter;
  String? _bookFilter; // book id, or _noBook, or null = All

  void _clear() => setState(() {
        _classFilter = null;
        _tierFilter = null;
        _bookFilter = null;
        _query = '';
      });

  @override
  Widget build(BuildContext context) {
    final charsAsync = ref.watch(charactersProvider);
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final booksAsync = ref.watch(booksProvider);
    final books = booksAsync.dataOrNull ?? const <Book>[];
    final locations = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final classById = {for (final c in classes) c.id: c};
    final bookById = {for (final b in books) b.id: b};

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => context.push('/characters/new'),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Text('Characters', style: AppText.screenTitle),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DsSearchBar(
                hint: 'Search characters…',
                icon: const Icon(LucideIcons.search),
                onChanged: (v) => setState(() => _query = v),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: charsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
                error: (e, _) => Center(child: Text('$e', style: AppText.meta)),
                data: (all) {
                  final q = _query.trim().toLowerCase();
                  final tiers = (all.map((c) => c.currentTier).toSet().toList()..sort());
                  final presentBookIds = {for (final c in all) if (c.introducedBookId != null) c.introducedBookId!};
                  final presentBooks = books.where((b) => presentBookIds.contains(b.id)).toList()
                    ..sort((a, b) => (a.orderInSeries ?? 999).compareTo(b.orderInSeries ?? 999));
                  final anyNoBook = all.any((c) => c.introducedBookId == null);

                  final filtered = all.where((c) {
                    if (_classFilter != null && c.classId != _classFilter) return false;
                    if (_tierFilter != null && c.currentTier != _tierFilter) return false;
                    if (_bookFilter == _noBook && c.introducedBookId != null) return false;
                    if (_bookFilter != null && _bookFilter != _noBook && c.introducedBookId != _bookFilter) return false;
                    if (q.isNotEmpty && !c.name.toLowerCase().contains(q)) return false;
                    return true;
                  }).toList()
                    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

                  final filtering = _classFilter != null || _tierFilter != null || _bookFilter != null || q.isNotEmpty;

                  // Group filtered characters by their introduced-in book (book order, "No book" last).
                  final groups = <String?, List<Character>>{};
                  for (final c in filtered) {
                    (groups[c.introducedBookId] ??= []).add(c);
                  }
                  final keys = <String?>[
                    for (final b in presentBooks) if (groups.containsKey(b.id)) b.id,
                    // Dangling introduced-in ids (book deleted, C3) still render —
                    // otherwise these characters silently vanish from the list.
                    ...groups.keys.where((k) => k != null && !books.any((b) => b.id == k)),
                    if (groups.containsKey(null)) null,
                  ];

                  return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        if (classes.isNotEmpty)
                          filterRow('Class', [
                            DsFilterChip('All', active: _classFilter == null, onTap: () => setState(() => _classFilter = null)),
                            for (final c in classes)
                              DsFilterChip(c.name, active: _classFilter == c.id, onTap: () => setState(() => _classFilter = c.id)),
                          ]),
                        if (tiers.length > 1)
                          filterRow('Tier', [
                            DsFilterChip('All', active: _tierFilter == null, onTap: () => setState(() => _tierFilter = null)),
                            for (final t in tiers)
                              DsFilterChip('$t', active: _tierFilter == t, onTap: () => setState(() => _tierFilter = t)),
                          ]),
                        if (presentBooks.isNotEmpty)
                          filterRow('Book', [
                            DsFilterChip('All', active: _bookFilter == null, onTap: () => setState(() => _bookFilter = null)),
                            for (final b in presentBooks)
                              DsFilterChip(b.title, active: _bookFilter == b.id, onTap: () => setState(() => _bookFilter = b.id)),
                            if (anyNoBook)
                              DsFilterChip('No book', active: _bookFilter == _noBook, onTap: () => setState(() => _bookFilter = _noBook)),
                          ]),
                      ]),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Row(children: [
                        Text(
                          filtering
                              ? '${filtered.length} of ${all.length} characters'
                              : '${all.length} character${all.length == 1 ? '' : 's'}',
                          style: AppText.meta.copyWith(fontSize: 11),
                        ),
                        const Spacer(),
                        if (filtering)
                          GestureDetector(
                            onTap: _clear,
                            child: Text('Clear filters', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent)),
                          ),
                      ]),
                    ),
                    Expanded(
                      child: filtered.isEmpty
                          ? Center(child: Text('No characters match these filters.', style: AppText.meta))
                          : ListView(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                              children: [
                                for (final key in keys) ...[
                                  _bookHeader(
                                      booksAsync.hasValue
                                          ? (bookById[key]?.title ?? (key == null ? 'No book' : '(missing book)'))
                                          : (key == null ? 'No book' : '…'),
                                      groups[key]!.length),
                                  for (final c in groups[key]!) _card(context, c, classById[c.classId], cache, locations),
                                ],
                              ],
                            ),
                    ),
                  ]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookHeader(String title, int count) => Padding(
        padding: const EdgeInsets.fromLTRB(0, 10, 0, 8),
        child: Row(children: [
          const Icon(LucideIcons.bookOpen, size: 13, color: AppColors.textMuted),
          const SizedBox(width: 6),
          Text(title.toUpperCase(),
              style: AppText.meta.copyWith(fontSize: 11, letterSpacing: 1, fontWeight: FontWeight.w700)),
          const SizedBox(width: 6),
          Text('· $count', style: AppText.meta),
        ]),
      );

  Widget _card(BuildContext context, Character c, RpgClass? cls, SettingsCache? cache, List<Location> locations) {
    final className = cls?.name ?? '—';
    final species = cache?.name(c.speciesId);
    final rarityName = cls == null ? null : cache?.name(cls.rarityId);
    final rarityColor = hexToColor(cls == null ? null : cache?.color(cls.rarityId)) ?? AppColors.accentDim;
    final currentHome = c.homeHistory.firstWhereOrNull((h) => h.current);
    final homeName = currentHome == null ? null : locations.firstWhereOrNull((l) => l.id == currentHome.locationId)?.name;
    final row3 = [?species, ?homeName].join(' · ');

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        onTap: () => context.push('/characters/${c.id}'),
        child: Row(spacing: 12, children: [
          Avatar(c.name.isNotEmpty ? c.name.substring(0, 1).toUpperCase() : '?', color: rarityColor),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Expanded(
                  child: Row(children: [
                    Flexible(child: Text(c.name, style: AppText.name, overflow: TextOverflow.ellipsis)),
                    if (c.type == CharacterType.dungeon_core) ...[
                      const SizedBox(width: 6),
                      const Tag('◈ Core', color: AppColors.danger, small: true),
                    ],
                  ]),
                ),
                const SizedBox(width: 6),
                Tag('Tier ${c.currentTier}', color: AppColors.accent, small: true),
                const SizedBox(width: 6),
                Text('Lv ${c.level}', style: AppText.meta),
              ]),
              Padding(
                padding: const EdgeInsets.only(top: 3),
                child: Row(children: [
                  Text(className, style: AppText.meta),
                  if (rarityName != null) ...[const SizedBox(width: 6), Tag(rarityName, color: rarityColor, small: true)],
                ]),
              ),
              if (row3.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 2), child: Text(row3, style: AppText.sub)),
            ]),
          ),
        ]),
      ),
    );
  }
}
