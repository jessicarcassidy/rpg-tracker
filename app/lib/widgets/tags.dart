import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';

/// Small rounded tag/badge — background is the hue at ~15%, text the full hue.
/// The brand's universal tag treatment (class, title, species, …).
/// Source: `_ds/components/core/Tag.jsx`.
class Tag extends StatelessWidget {
  final String label;
  final Color color;
  final bool small;

  const Tag(this.label, {super.key, this.color = AppColors.accent, this.small = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: small ? 7 : 9, vertical: small ? 2 : 3),
      decoration: BoxDecoration(
        color: AppColors.tint(color),
        borderRadius: BorderRadius.circular(AppRadius.tag),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: small ? 9 : 10, fontWeight: FontWeight.w600, height: 1.4, color: color),
      ),
    );
  }
}

/// Rarity badge — a bold pill whose colour comes from the (user-editable) rarity
/// ramp. Pass the resolved colour (from the settings cache at call sites).
/// Source: `_ds/components/core/RarityBadge.jsx`.
class RarityBadge extends StatelessWidget {
  final String rarity;
  final Color color;

  const RarityBadge(this.rarity, {super.key, this.color = AppColors.rarityCommon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.tint(color),
        borderRadius: BorderRadius.circular(AppRadius.tag),
      ),
      child: Text(
        rarity,
        style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.3, color: color),
      ),
    );
  }
}
