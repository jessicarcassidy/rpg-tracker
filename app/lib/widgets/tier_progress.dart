import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';
import '../app/theme/app_text.dart';

/// Tier + level progress card. Gold bar fills level/cap (cap 100). Optional
/// trailing link (e.g. "History ›"). `bare` drops the card chrome (for nesting).
/// Source: `_ds/components/character/TierProgress.jsx`.
class TierProgress extends StatelessWidget {
  final int tier;
  final int level;
  final int cap;
  final Widget? link;
  final bool bare;

  const TierProgress({super.key, required this.tier, required this.level, this.cap = 100, this.link, this.bare = false});

  @override
  Widget build(BuildContext context) {
    final pct = (level / cap).clamp(0.0, 1.0);
    final inner = Row(
      spacing: 12,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Tier $tier · Level $level / $cap',
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.text)),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: LinearProgressIndicator(
                  value: pct,
                  minHeight: 4,
                  backgroundColor: Colors.white.withValues(alpha: 0.06),
                  valueColor: const AlwaysStoppedAnimation(AppColors.accent),
                ),
              ),
            ],
          ),
        ),
        if (link != null)
          DefaultTextStyle.merge(
            style: const TextStyle(fontSize: 11, color: AppColors.accent),
            child: link!,
          ),
      ],
    );
    if (bare) return inner;
    return Container(
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.card)),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: inner,
    );
  }
}

/// Circular "T{tier}" badge shown beside a character's name. Source: Character
/// Detail `TierRing`.
class TierRing extends StatelessWidget {
  final int tier;
  const TierRing({super.key, required this.tier});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.accent.withValues(alpha: 0.12),
        border: Border.all(color: AppColors.accent, width: 2),
      ),
      child: Text('T$tier', style: AppText.cinzel(13, color: AppColors.accent)),
    );
  }
}
