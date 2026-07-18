import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

/// Uppercase, tracked, muted divider above every content group ("Calculated
/// stats", "Equipment (2)"). Optional trailing widget (count / inline tag).
/// Source: `_ds/components/core/SectionLabel.jsx`.
class SectionLabel extends StatelessWidget {
  final String text;
  final Widget? trailing;

  const SectionLabel(this.text, {super.key, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 8),
      child: Row(
        children: [
          Text(
            text.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
              color: AppColors.textMuted,
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 8), trailing!],
        ],
      ),
    );
  }
}
