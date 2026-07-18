import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../widgets/widgets.dart';

/// Shared back/Edit bar for the World detail screens. `onEdit` null → back only.
class WorldTopBar extends StatelessWidget {
  const WorldTopBar({super.key, this.onEdit, this.backLabel = 'World'});

  final VoidCallback? onEdit;
  final String backLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 6, 12, 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () => context.pop(),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(spacing: 2, children: [
                const Icon(LucideIcons.chevronLeft, size: 18, color: AppColors.textDim),
                Text(backLabel, style: const TextStyle(fontSize: 13, color: AppColors.textDim)),
              ]),
            ),
          ),
          if (onEdit != null)
            TextButton(onPressed: onEdit, child: Text('Edit', style: AppText.body.copyWith(color: AppColors.accent)))
          else
            const SizedBox(width: 40),
        ],
      ),
    );
  }
}

Widget worldLabel(String text) =>
    Padding(padding: const EdgeInsets.only(top: 18, bottom: 8), child: SectionLabel(text));

/// A varied-but-stable avatar hue per notable person (the mockup uses different
/// colours per person). Deterministic from the id so it never flickers on rebuild.
Color personColor(String id) {
  const palette = [
    AppColors.mp,
    AppColors.hp,
    AppColors.accent,
    AppColors.statEnd,
    AppColors.spell,
    AppColors.statStr,
  ];
  return palette[id.hashCode.abs() % palette.length];
}

/// Location-type → icon + colour. Types are user-defined (no colour field), so
/// this maps by name heuristic with a sensible default (mockup: city=building/green,
/// district=map/blue, shop=store/gold, landmark=landmark/orange, dungeon=gem/red).
({IconData icon, Color color}) locationTypeVisual(String? typeName) {
  final t = (typeName ?? '').toLowerCase();
  if (t.contains('district')) return (icon: LucideIcons.map, color: AppColors.mp);
  if (t.contains('shop') || t.contains('store') || t.contains('market')) {
    return (icon: LucideIcons.store, color: AppColors.accent);
  }
  if (t.contains('landmark') || t.contains('wall') || t.contains('monument')) {
    return (icon: LucideIcons.landmark, color: AppColors.peopleColor);
  }
  if (t.contains('core')) return (icon: LucideIcons.gem, color: AppColors.danger);
  if (t.contains('dungeon')) return (icon: LucideIcons.gem, color: AppColors.danger);
  if (t.contains('wild') || t.contains('floor') || t.contains('zone')) {
    return (icon: LucideIcons.pawPrint, color: AppColors.hp);
  }
  if (t.contains('village') || t.contains('town')) return (icon: LucideIcons.house, color: AppColors.hp);
  if (t.contains('waypoint') || t.contains('crossing') || t.contains('road')) {
    return (icon: LucideIcons.signpost, color: AppColors.mp);
  }
  return (icon: LucideIcons.building2, color: AppColors.locColor); // city / capital / default
}


Widget detailRow(String label, String value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 84, child: Text(label, style: AppText.meta)),
          Expanded(child: Text(value, style: AppText.body)),
        ],
      ),
    );
