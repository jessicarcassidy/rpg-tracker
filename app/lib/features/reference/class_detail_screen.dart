import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../domain/stats.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;

/// Reference › Class Detail — read-only class sheet: stat-growth grid, the
/// level-100 rollup, characters using it, and the other classes by rarity.
class ClassDetailScreen extends ConsumerWidget {
  const ClassDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final classes = ref.watch(classesProvider).dataOrNull ?? const <RpgClass>[];
    final chars = ref.watch(charactersProvider).dataOrNull ?? const [];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final cls = classes.firstWhereOrNull((c) => c.id == id);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: cls == null
            ? Center(child: Text('Class not found.', style: AppText.meta))
            : _body(context, cls, classes, chars, cache),
      ),
    );
  }

  Widget _body(BuildContext context, RpgClass cls, List<RpgClass> all, List<Character> chars, cache) {
    final rc = hexToColor(cache?.color(cls.rarityId)) ?? AppColors.accentDim;
    final rname = cache?.name(cls.rarityId);
    final g = cls.statGrowth;
    final cells = statCellsLive(cache, g);
    final total = g.total;
    final users = chars.where((c) => c.classId == cls.id).toList();
    final others = all.where((c) => c.id != cls.id).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WorldTopBar(backLabel: 'Classes', onEdit: () => context.push('/reference/class/${cls.id}/edit')),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            children: [
              Row(children: [
                Text(cls.name, style: AppText.cinzel(20, color: AppColors.accent)),
                if (rname != null) ...[const SizedBox(width: 8), Tag(rname, color: rc)],
              ]),

              _label('Stat growth per level'),
              _growthGrid(cells, total),

              _label('By level 100 this class adds (growth × 99)'),
              AppCard(
                compact: true,
                child: Wrap(spacing: 14, runSpacing: 6, children: [
                  for (final c in cells)
                    Text('${c.label} +${c.value * 99}',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: c.color)),
                ]),
              ),

              if (users.isNotEmpty) ...[
                _label('Characters using this class (${users.length})'),
                for (final u in users)
                  EntityRow(
                    lead: Avatar(u.name.isNotEmpty ? u.name.substring(0, 1).toUpperCase() : '?', color: rc, size: AvatarSize.sm),
                    title: u.name,
                    sub: 'Tier ${u.currentTier}, Level ${u.level}',
                    onTap: () => context.push('/characters/${u.id}'),
                  ),
              ],

              if (others.isNotEmpty) ...[
                _label('Other classes by rarity'),
                AppCard(
                  compact: true,
                  child: Wrap(spacing: 6, runSpacing: 6, children: [
                    for (final o in others)
                      GestureDetector(
                        onTap: () => context.push('/reference/class/${o.id}'),
                        child: _rarityPill(
                          '${cache?.name(o.rarityId) ?? '?'}: ${o.name}',
                          hexToColor(cache?.color(o.rarityId)) ?? AppColors.accentDim,
                        ),
                      ),
                  ]),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _label(String t) => Padding(padding: const EdgeInsets.only(top: 18, bottom: 8), child: SectionLabel(t));

  Widget _growthGrid(List<({String label, int value, Color color})> cells, int total) {
    Widget cell(String label, int val, Color color, {bool isTotal = false}) => Container(
          margin: const EdgeInsets.all(3),
          padding: const EdgeInsets.symmetric(vertical: 14),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10)),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('+$val', style: AppText.cinzel(18, color: isTotal ? AppColors.textDim : color)),
            const SizedBox(height: 2),
            Text('${isTotal ? 'Total' : label}/lvl', style: AppText.meta.copyWith(fontSize: 10)),
          ]),
        );
    final all = [for (final c in cells) cell(c.label, c.value, c.color), cell('Total', total, AppColors.textDim, isTotal: true)];
    final rows = <Widget>[];
    for (var i = 0; i < all.length; i += 3) {
      final chunk = all.sublist(i, (i + 3) > all.length ? all.length : i + 3);
      rows.add(Row(children: [
        for (final w in chunk) Expanded(child: w),
        for (var j = chunk.length; j < 3; j++) const Expanded(child: SizedBox.shrink()),
      ]));
    }
    return Column(children: rows);
  }

  Widget _rarityPill(String label, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
        decoration: BoxDecoration(color: AppColors.tint(color, 0.16), borderRadius: BorderRadius.circular(20)),
        child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
      );
}
