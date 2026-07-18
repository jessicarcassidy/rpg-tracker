import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart' show booksProvider;
import 'world_providers.dart';
import 'world_widgets.dart';

/// The person-scoped full route (C3) — a drill-down reachable ONLY via the
/// "View full route" button on Person detail, never a top-level screen. Rendered
/// as the shared timeline (flag = current stop), matching Person Route.html.
class PersonRouteScreen extends ConsumerWidget {
  const PersonRouteScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(personProvider(id));
    final locs = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];
    final books = ref.watch(booksProvider).dataOrNull ?? const <Book>[];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;

    String locName(String lid) => locs.firstWhereOrNull((l) => l.id == lid)?.name ?? '(missing place)';
    String stopSub(String lid) {
      final loc = locs.firstWhereOrNull((l) => l.id == lid);
      if (loc == null) return '';
      final type = cache?.name(loc.locationTypeId) ?? '';
      final parent = loc.parentId == null ? null : locs.firstWhereOrNull((l) => l.id == loc.parentId)?.name;
      return parent == null ? type : '$type · $parent';
    }

    String? arrived(RouteStop s) {
      if (s.bookId == null && s.chapter == null) return null;
      final b = s.bookId == null ? null : books.firstWhereOrNull((x) => x.id == s.bookId)?.title;
      if (b == null) return s.chapter;
      return s.chapter == null ? b : '$b · ${s.chapter}';
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: switch (async) {
          AsyncData(:final value) => value == null
              ? Center(child: Text('Person not found.', style: AppText.meta))
              : Builder(builder: (context) {
                  final route = value.locationIds;
                  // Effective current stop INDEX (last flagged, or last stop when
                  // none) so the full route agrees with every other view (C3) and
                  // value-identical stops don't both light up.
                  final effCurrentIdx =
                      route.lastIndexWhere((r) => r.current) >= 0 ? route.lastIndexWhere((r) => r.current) : route.length - 1;
                  bool isCurrent(int i) => i == effCurrentIdx;
                  return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    WorldTopBar(backLabel: value.name),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 2, 16, 2),
                      child: Text('${value.name} — Route', style: AppText.screenTitle),
                    ),
                    if (route.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
                        child: Text('${route.length} stops · ${locName(route.first.locationId)} → ${locName(route.last.locationId)}',
                            style: AppText.sub),
                      ),
                    Expanded(
                      child: route.isEmpty
                          ? Center(child: Text('No route recorded.', style: AppText.meta))
                          : SingleChildScrollView(
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                              child: AppTimeline(rows: [
                                for (var i = 0; i < route.length; i++)
                                  timelineRow(
                                    node: timelineNode(
                                      current: isCurrent(i),
                                      borderColor: isCurrent(i) ? AppColors.accent : AppColors.hairline,
                                      iconColor: isCurrent(i) ? AppColors.bg : AppColors.locColor,
                                      icon: isCurrent(i) ? LucideIcons.flag : LucideIcons.mapPin,
                                    ),
                                    card: timelineCard(
                                      current: isCurrent(i),
                                      onTap: () => context.push('/world/location/${route[i].locationId}'),
                                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                                        Row(children: [
                                          SizedBox(
                                              width: 16,
                                              child: Text('${i + 1}',
                                                  style: AppText.meta.copyWith(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textMuted))),
                                          const SizedBox(width: 6),
                                          Expanded(child: timelineName(locName(route[i].locationId))),
                                          if (isCurrent(i)) const Tag('Currently here', color: AppColors.accent, small: true),
                                        ]),
                                        Padding(
                                          padding: const EdgeInsets.only(left: 22, top: 2),
                                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                                            if (stopSub(route[i].locationId).isNotEmpty)
                                              Text(stopSub(route[i].locationId), style: AppText.meta.copyWith(fontSize: 10)),
                                            if (route[i].note != null)
                                              Padding(padding: const EdgeInsets.only(top: 4), child: Text('"${route[i].note}"', style: AppText.sub)),
                                            if (arrived(route[i]) case final a?)
                                              Padding(padding: const EdgeInsets.only(top: 6), child: timelineBookPill('Arrived in $a')),
                                          ]),
                                        ),
                                      ]),
                                    ),
                                  ),
                              ]),
                            ),
                    ),
                  ]);
                }),
          AsyncError(:final error) => Center(child: Text('$error', style: AppText.meta)),
          _ => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
        },
      ),
    );
  }
}
