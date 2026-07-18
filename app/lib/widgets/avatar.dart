import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_text.dart';

enum AvatarSize { sm, md, lg }

/// Rounded-square avatar with a Cinzel initial. Tinted per entity (person hue,
/// class hue, …); the initial sits in the dark app-bg colour.
/// Source: `_ds/components/core/Avatar.jsx`.
class Avatar extends StatelessWidget {
  final String initial;
  final Color color;
  final AvatarSize size;

  const Avatar(this.initial, {super.key, this.color = AppColors.accentDim, this.size = AvatarSize.md});

  @override
  Widget build(BuildContext context) {
    final dim = switch (size) { AvatarSize.sm => 36.0, AvatarSize.md => 48.0, AvatarSize.lg => 56.0 };
    final radius = size == AvatarSize.sm ? 10.0 : 12.0;
    final font = switch (size) { AvatarSize.sm => 14.0, AvatarSize.md => 18.0, AvatarSize.lg => 20.0 };
    return Container(
      width: dim,
      height: dim,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(radius)),
      child: Text(initial, style: AppText.cinzel(font, color: AppColors.bg)),
    );
  }
}
