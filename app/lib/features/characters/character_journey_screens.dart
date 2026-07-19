import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../world/world_providers.dart' show locationsProvider;
import 'character_providers.dart';

// ─────────────────────────── shared timeline chrome ───────────────────────────

Widget _header(BuildContext context, String backName, String title, String sub, {VoidCallback? onEdit}) =>
    Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(8, 6, 12, 2),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          InkWell(
            onTap: () => context.pop(),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(mainAxisSize: MainAxisSize.min, spacing: 2, children: [
                const Icon(LucideIcons.chevronLeft, size: 18, color: AppColors.textDim),
                Text(backName, style: const TextStyle(fontSize: 13, color: AppColors.textDim)),
              ]),
            ),
          ),
          if (onEdit != null)
            TextButton(onPressed: onEdit, child: Text('Edit', style: AppText.body.copyWith(color: AppColors.accent))),
        ]),
      ),
      Padding(padding: const EdgeInsets.fromLTRB(16, 2, 16, 2), child: Text(title, style: AppText.screenTitle)),
      Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 6), child: Text(sub, style: AppText.sub)),
    ]);

// ─────────────────────────────── Home History ───────────────────────────────

/// Character home-history timeline (C3): one card per home on a rail, green
/// location name, Tier·Lvl·present period line, and a "Moved here in [book]" pill.
class HomeHistoryScreen extends ConsumerWidget {
  const HomeHistoryScreen({super.key, required this.id});

  final String id;

  static String _period(HomeHistoryEntry h) {
    if (h.tier == null) return 'Pre-tier';
    var t = 'Tier ${h.tier}';
    if (h.level != null) t += ' · Lvl ${h.level}';
    if (h.current) t += ' · present';
    return t;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(characterProvider(id));
    final locs = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];
    final booksAsync = ref.watch(booksProvider);
    String locName(String lid) => locs.firstWhereOrNull((l) => l.id == lid)?.name ?? '(missing place)';
    // Dangling book (deleted) → '(missing book)' so the pill still shows the stop
    // and its chapter; null only for no-book / still-loading (pill hides, no flash).
    String? book(String? bid) => resolveBookTitle(booksAsync, bid);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: switch (async) {
          AsyncData(:final value) => value == null
              ? Center(child: Text('Not found.', style: AppText.meta))
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  _header(context, value.name.split(' ').first, 'Home history',
                      '${value.name} · ${value.homeHistory.length} home${value.homeHistory.length == 1 ? '' : 's'}',
                      onEdit: () => context.push('/characters/${value.id}/edit')),
                  Expanded(
                    child: value.homeHistory.isEmpty
                        ? Center(child: Text('No home history yet.', style: AppText.meta))
                        : SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                            child: AppTimeline(rows: [
                              for (final h in value.homeHistory)
                                timelineRow(
                                  node: timelineNode(
                                    current: h.current,
                                    borderColor: h.current ? AppColors.accent : AppColors.hairline,
                                    iconColor: h.current ? AppColors.bg : AppColors.locColor,
                                    icon: LucideIcons.mapPin,
                                  ),
                                  card: timelineCard(
                                    current: h.current,
                                    onTap: () => context.push('/world/location/${h.locationId}'),
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                                      Row(children: [
                                        Expanded(child: timelineName(locName(h.locationId))),
                                        if (h.current) const Tag('Current', color: AppColors.accent, small: true)
                                        else Text('Past', style: AppText.meta.copyWith(fontSize: 10)),
                                      ]),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 2, bottom: 6),
                                        child: Text(_period(h), style: AppText.meta.copyWith(fontSize: 10)),
                                      ),
                                      if (h.note != null) Text('"${h.note}"', style: AppText.sub),
                                      if (book(h.bookId) case final b?) ...[
                                        const SizedBox(height: 6),
                                        timelineBookPill('Moved here in $b${h.chapter != null ? ' · ${h.chapter}' : ''}'),
                                      ],
                                    ]),
                                  ),
                                ),
                            ]),
                          ),
                  ),
                ]),
          _ => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
        },
      ),
    );
  }
}

// ─────────────────────────────── Places Visited ──────────────────────────────

/// Character places-visited trace (C19): the sequential journey on a rail; the
/// same place can repeat; a Book filter scopes it; "currently here" = last by seq.
class PlacesScreen extends ConsumerStatefulWidget {
  const PlacesScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends ConsumerState<PlacesScreen> {
  String _book = 'all';

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(characterProvider(widget.id));
    final locs = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];
    final booksAsync = ref.watch(booksProvider);
    final books = booksAsync.dataOrNull ?? const <Book>[];
    String locName(String lid) => locs.firstWhereOrNull((l) => l.id == lid)?.name ?? '(missing place)';
    String? bookTitle(String? bid) => resolveBookTitle(booksAsync, bid);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: switch (async) {
          AsyncData(:final value) => value == null
              ? Center(child: Text('Not found.', style: AppText.meta))
              : _body(context, value, locName, bookTitle, books),
          _ => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
        },
      ),
    );
  }

  Widget _body(BuildContext context, Character c, String Function(String) locName, String? Function(String?) bookTitle,
      List<Book> books) {
    final ordered = [...c.places]..sort((a, b) => a.seq.compareTo(b.seq));
    // Book filter chips: All + books actually present in the trace.
    final bookIds = {for (final p in ordered) if (p.bookId != null) p.bookId!};
    final presentBooks = books.where((b) => bookIds.contains(b.id)).toList();
    final visible = _book == 'all' ? ordered : ordered.where((p) => p.bookId == _book).toList();
    final lastSeq = ordered.isEmpty ? -1 : ordered.last.seq;

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _header(context, c.name.split(' ').first, 'Places visited', '${c.name} · trace their path · ${ordered.length} stops',
          onEdit: () => context.push('/characters/${c.id}/places/edit')),
      Expanded(
        child: ordered.isEmpty
            ? Center(child: Text('No places recorded yet.', style: AppText.meta))
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (presentBooks.isNotEmpty) ...[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(children: [
                        Text('BOOK', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
                        const SizedBox(width: 8),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(spacing: 6, children: [
                              DsFilterChip('All', active: _book == 'all', onTap: () => setState(() => _book = 'all')),
                              for (final b in presentBooks)
                                DsFilterChip(b.title, active: _book == b.id, onTap: () => setState(() => _book = b.id)),
                            ]),
                          ),
                        ),
                      ]),
                    ),
                  ],
                  if (visible.isEmpty)
                    Padding(
                        padding: const EdgeInsets.all(24),
                        child: Center(child: Text('No places in this book.', style: AppText.sub)))
                  else
                    AppTimeline(rows: [
                      for (final p in visible)
                        () {
                          final home = p.kind == PlaceKind.home;
                          final current = p.seq == lastSeq;
                          return timelineRow(
                            node: timelineNode(
                              current: current,
                              borderColor: home ? AppColors.accent : AppColors.hairline,
                              iconColor: current ? AppColors.bg : (home ? AppColors.accent : AppColors.locColor),
                              icon: home ? LucideIcons.house : LucideIcons.mapPin,
                            ),
                            card: timelineCard(
                              current: current,
                              onTap: () => context.push('/world/location/${p.locationId}'),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                                Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                                  _StepPill(ordered.indexOf(p) + 1),
                                  const SizedBox(width: 8),
                                  Expanded(child: timelineName(locName(p.locationId))),
                                  Tag(current ? 'Currently here' : (home ? 'Home' : 'Visited'),
                                      color: home ? AppColors.accent : AppColors.mp, small: true),
                                ]),
                                if (p.note != null) Padding(padding: const EdgeInsets.only(top: 6), child: Text('"${p.note}"', style: AppText.sub)),
                                if (bookTitle(p.bookId) case final b?) ...[
                                  const SizedBox(height: 8),
                                  timelineBookPill('$b${p.chapter != null ? ' · ${p.chapter}' : ''}'),
                                ],
                              ]),
                            ),
                          );
                        }(),
                    ]),
                ]),
              ),
      ),
    ]);
  }
}

class _StepPill extends StatelessWidget {
  const _StepPill(this.step);
  final int step;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.hairline),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text('Step $step', style: AppText.meta.copyWith(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.textMuted)),
      );
}
