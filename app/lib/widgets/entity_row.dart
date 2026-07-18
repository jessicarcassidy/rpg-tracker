import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';
import '../app/theme/app_text.dart';

/// Small colour-tinted tile holding an icon — the leading element of a location
/// row (city/district/shop/landmark). Bg = hue at 15%, icon full hue.
/// Source: `_ds/components/cards/EntityTile.jsx`.
class EntityTile extends StatelessWidget {
  final Widget child;
  final Color color;
  final double size;

  const EntityTile({super.key, required this.child, this.color = AppColors.accent, this.size = 32});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.tint(color), borderRadius: BorderRadius.circular(AppRadius.xs)),
      child: IconTheme.merge(data: IconThemeData(color: color, size: size * 0.5), child: child),
    );
  }
}

/// The universal list row — locations, people, residents, tree nodes. A leading
/// tile/avatar, title + sub, optional trailing (chevron by default). `indent`
/// steps the row right for hierarchy (0/1/2 → 0/24/48px).
/// Source: `_ds/components/cards/EntityRow.jsx`.
class EntityRow extends StatelessWidget {
  final Widget? lead;
  final String title;
  final bool serif;
  final Widget? titleBadge;
  final String? sub;
  final Widget? trailing;
  final int indent;
  final VoidCallback? onTap;

  const EntityRow({
    super.key,
    this.lead,
    required this.title,
    this.serif = false,
    this.titleBadge,
    this.sub,
    this.trailing,
    this.indent = 0,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.sm);
    final row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        spacing: 10,
        children: [
          ?lead,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  spacing: 6,
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: serif
                            ? AppText.cinzel(13, color: AppColors.text)
                            : const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text),
                      ),
                    ),
                    ?titleBadge,
                  ],
                ),
                if (sub != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 1),
                    child: Text(sub!, style: const TextStyle(fontSize: 10, color: AppColors.textDim)),
                  ),
              ],
            ),
          ),
          trailing ?? const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.textMuted),
        ],
      ),
    );

    return Padding(
      padding: EdgeInsets.only(left: indent * 24.0, bottom: 6),
      child: Material(
        color: AppColors.card,
        borderRadius: radius,
        child: onTap != null ? InkWell(borderRadius: radius, onTap: onTap, child: row) : row,
      ),
    );
  }
}
