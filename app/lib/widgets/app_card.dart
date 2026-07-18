import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';

/// The base container of the whole app — flat dark fill, 14px radius, no shadow.
/// `compact` tightens padding; `surface` uses the lighter surface fill.
/// Source component: `_ds/components/cards/Card.jsx`.
class AppCard extends StatelessWidget {
  final Widget child;
  final bool compact;
  final bool surface;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;

  const AppCard({
    super.key,
    required this.child,
    this.compact = false,
    this.surface = false,
    this.onTap,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.card);
    final pad = padding ??
        (compact
            ? const EdgeInsets.symmetric(horizontal: 12, vertical: 10)
            : const EdgeInsets.all(AppSpace.cardPad));
    final bg = surface ? AppColors.surface : AppColors.card;
    final content = Padding(padding: pad, child: child);

    if (onTap == null) {
      return DecoratedBox(
        decoration: BoxDecoration(color: bg, borderRadius: radius),
        child: content,
      );
    }
    return Material(
      color: bg,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        highlightColor: AppColors.cardHover,
        splashColor: AppColors.cardHover.withValues(alpha: 0.4),
        child: content,
      ),
    );
  }
}
