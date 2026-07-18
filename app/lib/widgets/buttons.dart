import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';
import '../app/theme/app_text.dart';

enum AppButtonVariant { primary, secondary, ghost, danger }

enum AppButtonSize { sm, md, lg }

/// Primary call-to-action. Gold fill + Cinzel label is the brand's confirm
/// action; secondary = surface fill, ghost = text only, danger = red outline.
/// Source: `_ds/components/core/Button.jsx`.
class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final AppButtonSize size;
  final bool block;
  final Widget? icon;

  const AppButton(
    this.label, {
    super.key,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.size = AppButtonSize.md,
    this.block = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg, Color? border) = switch (variant) {
      AppButtonVariant.primary => (AppColors.accent, AppColors.bg, null),
      AppButtonVariant.secondary => (AppColors.surface, AppColors.text, AppColors.hairline),
      AppButtonVariant.ghost => (Colors.transparent, AppColors.accent, null),
      AppButtonVariant.danger => (Colors.transparent, AppColors.danger, AppColors.danger.withValues(alpha: 0.4)),
    };
    final pad = switch (size) {
      AppButtonSize.sm => const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      AppButtonSize.md => const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      AppButtonSize.lg => const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    };
    final fontSize = switch (size) {
      AppButtonSize.sm => 12.0,
      AppButtonSize.md => 14.0,
      AppButtonSize.lg => 15.0,
    };
    final radius = BorderRadius.circular(AppRadius.sm);

    final button = DecoratedBox(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: radius,
        border: border != null ? Border.all(color: border) : null,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onPressed,
          child: Padding(
            padding: pad,
            child: Row(
              mainAxisSize: block ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  IconTheme.merge(data: IconThemeData(color: fg, size: fontSize + 2), child: icon!),
                  const SizedBox(width: 8),
                ],
                Text(label, style: AppText.cinzel(fontSize, color: fg)),
              ],
            ),
          ),
        ),
      ),
    );

    return Opacity(
      opacity: onPressed == null ? 0.45 : 1,
      child: block ? SizedBox(width: double.infinity, child: button) : button,
    );
  }
}

/// Square icon button for toolbar / status actions. Ghost by default; `tile`
/// gives it a card fill + hairline border.
/// Source: `_ds/components/core/IconButton.jsx`.
class AppIconButton extends StatelessWidget {
  final Widget icon;
  final VoidCallback? onPressed;
  final double size;
  final bool tile;
  final Color color;

  const AppIconButton(
    this.icon, {
    super.key,
    this.onPressed,
    this.size = 40,
    this.tile = false,
    this.color = AppColors.textDim,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.sm);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: tile ? AppColors.card : Colors.transparent,
        borderRadius: radius,
        border: tile ? Border.all(color: AppColors.hairline) : null,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onPressed,
          child: SizedBox(
            width: size,
            height: size,
            child: IconTheme.merge(
              data: IconThemeData(color: color, size: 18),
              child: Center(child: icon),
            ),
          ),
        ),
      ),
    );
  }
}
