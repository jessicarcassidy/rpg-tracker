import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../models/enums.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;

/// Reference › Books — the canonical sources. Grouped by series (C16).
class BooksListScreen extends ConsumerStatefulWidget {
  const BooksListScreen({super.key});

  @override
  ConsumerState<BooksListScreen> createState() => _BooksListScreenState();
}

class _BooksListScreenState extends ConsumerState<BooksListScreen> {
  String _query = '';
  String? _series; // series setting id; null = All

  @override
  Widget build(BuildContext context) {
    final books = ref.watch(booksProvider).dataOrNull ?? const [];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final seriesList = cache?.ofType(AppSettingType.series) ?? const [];
    final q = _query.trim().toLowerCase();
    final filtering = _query.isNotEmpty || _series != null;

    final visible = books.where((b) {
      if (_series != null && b.seriesId != _series) return false;
      if (q.isNotEmpty) {
        final sn = cache?.name(b.seriesId)?.toLowerCase() ?? '';
        if (!b.title.toLowerCase().contains(q) && !sn.contains(q)) return false;
      }
      return true;
    }).toList();

    int order(Book b) => b.orderInSeries ?? 9999;
    List<Book> sorted(Iterable<Book> xs) =>
        xs.toList()..sort((a, b) => order(a) != order(b) ? order(a).compareTo(order(b)) : a.title.toLowerCase().compareTo(b.title.toLowerCase()));

    // Grouped in managed-series order, with an "unfiled" group last.
    final groups = <({String label, List<Book> rows})>[
      for (final s in seriesList)
        if (visible.any((b) => b.seriesId == s.id)) (label: s.name, rows: sorted(visible.where((b) => b.seriesId == s.id))),
    ];
    final unfiled = sorted(visible.where((b) => cache?.byId(b.seriesId) == null));
    if (unfiled.isNotEmpty) groups.add((label: 'No series', rows: unfiled));

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => context.push('/reference/book/new'),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const WorldTopBar(backLabel: 'Reference'),
          Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 8), child: Text('Books', style: AppText.screenTitle)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DsSearchBar(hint: 'Search books…', icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
          ),
          const SizedBox(height: 12),
          if (seriesList.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: filterRow('Series', [
                DsFilterChip('All', active: _series == null, onTap: () => setState(() => _series = null)),
                for (final s in seriesList) DsFilterChip(s.name, active: _series == s.id, onTap: () => setState(() => _series = s.id)),
              ]),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(children: [
              Text('${visible.length} book${visible.length == 1 ? '' : 's'}', style: AppText.meta.copyWith(fontSize: 11)),
              const Spacer(),
              if (filtering)
                GestureDetector(
                  onTap: () => setState(() {
                    _series = null;
                    _query = '';
                  }),
                  child: Text('Clear filters', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent)),
                ),
            ]),
          ),
          Expanded(
            child: groups.isEmpty
                ? Center(child: Text('No books match these filters.', style: AppText.meta))
                : ListView(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    children: [
                      for (final g in groups) ...[
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 14, 0, 8),
                          child: Row(children: [
                            const Icon(LucideIcons.layers, size: 13, color: AppColors.textMuted),
                            const SizedBox(width: 8),
                            Text(g.label.toUpperCase(), style: AppText.meta.copyWith(fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w700)),
                            const SizedBox(width: 8),
                            Text('· ${g.rows.length}', style: AppText.meta.copyWith(fontSize: 11)),
                          ]),
                        ),
                        for (final b in g.rows) _bookRow(context, b, cache),
                      ],
                    ],
                  ),
          ),
        ]),
      ),
    );
  }

  Widget _bookRow(BuildContext context, Book b, SettingsCache? cache) {
    final series = cache?.name(b.seriesId);
    final sub = [?series, '${b.chapters.length} chapter${b.chapters.length == 1 ? '' : 's'}'].join(' · ');
    return EntityRow(
      lead: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: AppColors.tint(AppColors.accent, 0.15), borderRadius: BorderRadius.circular(AppRadius.sm)),
        child: const Icon(LucideIcons.book, size: 18, color: AppColors.accent),
      ),
      title: b.title,
      sub: sub,
      trailing: const Icon(Icons.chevron_right, size: 18, color: AppColors.textMuted),
      onTap: () => context.push('/reference/book/${b.id}'),
    );
  }
}
