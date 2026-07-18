import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';

/// A segmented control — 2+ full-width segments. Used for Character type
/// (Normal/Core), World (Locations/People), and the journal Reader/Plain toggle.
/// `activeColor` lets the Dungeon-Core segment go red.
class SegmentedToggle extends StatelessWidget {
  final List<String> segments;
  final int activeIndex;
  final ValueChanged<int>? onChanged;
  final Color activeColor;

  const SegmentedToggle({
    super.key,
    required this.segments,
    required this.activeIndex,
    this.onChanged,
    this.activeColor = AppColors.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Row(
        children: [
          for (var i = 0; i < segments.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: onChanged == null ? null : () => onChanged!(i),
                child: Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(
                    color: i == activeIndex ? activeColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Text(
                    segments[i],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: i == activeIndex ? FontWeight.w700 : FontWeight.w400,
                      color: i == activeIndex ? AppColors.bg : AppColors.textDim,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Read-only "Introduced in: Book · Chapter" gold pill shown on detail screens.
class IntroPill extends StatelessWidget {
  final String label;
  const IntroPill(this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.tint(AppColors.accent),
        borderRadius: BorderRadius.circular(AppRadius.tag),
      ),
      child: Text.rich(TextSpan(children: [
        const TextSpan(text: 'Introduced in: ', style: TextStyle(color: AppColors.textMuted, fontSize: 10)),
        TextSpan(text: label, style: const TextStyle(color: AppColors.accent, fontSize: 10, fontWeight: FontWeight.w600)),
      ])),
    );
  }
}
