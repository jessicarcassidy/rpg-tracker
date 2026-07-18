import 'package:flutter/widgets.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../data/settings_cache.dart';
import 'icon_picker.dart';

/// Item icon (C11 · Option B): the nearest ancestor's user-picked icon if any,
/// else a name-based heuristic, walking the type path most-specific-first (so a
/// Sword shows a sword even though its parent Weapon would too).
IconData itemTypeIcon(SettingsCache? cache, String? typeId) {
  if (cache == null || typeId == null) return LucideIcons.package;
  final anc = cache.ancestry(typeId);
  for (final a in anc.reversed) {
    final picked = lucideIconByName(a.icon);
    if (picked != null) return picked;
  }
  for (final a in anc.reversed) {
    final ic = _iconForName(a.name.toLowerCase());
    if (ic != null) return ic;
  }
  return LucideIcons.package;
}

IconData? _iconForName(String n) {
  bool has(List<String> ks) => ks.any(n.contains);
  if (has(['sword', 'blade', 'dagger', 'axe', 'weapon'])) return LucideIcons.sword;
  if (has(['staff', 'wand', 'rod'])) return LucideIcons.sparkles;
  if (has(['armor', 'armour', 'cloak', 'plate', 'shield', 'mail', 'robe'])) return LucideIcons.shield;
  if (has(['ring', 'amulet', 'pendant', 'accessor', 'circlet', 'crown', 'relic', 'jewel'])) return LucideIcons.gem;
  if (has(['potion', 'elixir', 'flask', 'consum', 'drink', 'brew', 'vial'])) return LucideIcons.flaskConical;
  if (has(['scroll'])) return LucideIcons.scrollText;
  if (has(['plant', 'herb', 'flower', 'root', 'leaf', 'seed', 'fruit'])) return LucideIcons.leaf;
  if (has(['material', 'ore', 'reagent', 'hide', 'gem', 'crystal', 'ingot', 'metal'])) return LucideIcons.gem;
  return null;
}

/// A dashed rounded-rect border — the cross-branch item-role tag pills (C11).
class DashedBorder extends StatelessWidget {
  const DashedBorder({
    super.key,
    required this.child,
    this.color = AppColors.hairline,
    this.radius = 20,
    this.dash = 3,
    this.gap = 3,
    this.strokeWidth = 1,
  });

  final Widget child;
  final Color color;
  final double radius, dash, gap, strokeWidth;

  @override
  Widget build(BuildContext context) => CustomPaint(painter: _DashedPainter(color, radius, dash, gap, strokeWidth), child: child);
}

class _DashedPainter extends CustomPainter {
  _DashedPainter(this.color, this.radius, this.dash, this.gap, this.strokeWidth);
  final Color color;
  final double radius, dash, gap, strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..addRRect(RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)));
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    for (final metric in path.computeMetrics()) {
      var dist = 0.0;
      while (dist < metric.length) {
        final next = dist + dash;
        canvas.drawPath(metric.extractPath(dist, next.clamp(0.0, metric.length)), paint);
        dist = next + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedPainter old) => old.color != color || old.radius != radius;
}

/// Category colour = the top of the type path's bucket. Gear vs consumable are
/// just user-defined types (C4), so we colour by name and default to accent.
Color itemCategoryColor(SettingsCache? cache, String? typeId) {
  if (cache == null || typeId == null) return AppColors.accent;
  final anc = cache.ancestry(typeId);
  if (anc.isEmpty) return AppColors.accent;
  final top = anc.first.name.toLowerCase();
  if (['weapon', 'armor', 'armour', 'equipment', 'gear', 'accessor'].any(top.contains)) return AppColors.mp;
  if (['consum', 'potion', 'food', 'drink'].any(top.contains)) return AppColors.hp;
  if (['plant', 'herb'].any(top.contains)) return AppColors.statAgi;
  if (['material', 'ore', 'reagent'].any(top.contains)) return AppColors.statEnd;
  return AppColors.accent;
}
