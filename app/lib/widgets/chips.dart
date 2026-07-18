import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';
import '../app/theme/app_text.dart';

/// Pill-shaped filter chip. Off = surface + hairline; on = gold tint + gold
/// border. Used in the labelled filter rows on every list screen.
/// Source: `_ds/components/core/FilterChip.jsx`.
class DsFilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final bool center;
  final VoidCallback? onTap;

  const DsFilterChip(this.label, {super.key, this.active = false, this.center = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.pill);
    return Material(
      color: active ? AppColors.tint(AppColors.accent, 0.20) : AppColors.surface,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Container(
          alignment: center ? Alignment.center : null,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: active ? AppColors.accentDim : AppColors.hairline),
          ),
          child: Text(
            label,
            style: TextStyle(fontSize: 11, height: 1.2, color: active ? AppColors.accent : AppColors.textDim),
          ),
        ),
      ),
    );
  }
}

/// A labelled filter-chip row: uppercase muted label + a horizontally-scrolling
/// chip strip (the `search → labelled filter-chip rows → count → cards` convention).
Widget filterRow(String label, List<Widget> chips) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        SizedBox(width: 58, child: Text(label.toUpperCase(), style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1))),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(spacing: 6, children: chips),
          ),
        ),
      ]),
    );
