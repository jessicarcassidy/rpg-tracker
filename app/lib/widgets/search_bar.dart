import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';

/// Search field — surface fill, hairline border, muted placeholder, optional
/// leading icon. Source: `_ds/components/navigation/SearchBar.jsx`.
class DsSearchBar extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final Widget? icon;

  const DsSearchBar({super.key, this.hint = 'Search…', this.onChanged, this.controller, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Row(
        spacing: 10,
        children: [
          if (icon != null)
            IconTheme.merge(data: const IconThemeData(color: AppColors.textMuted, size: 16), child: icon!),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              cursorColor: AppColors.accent,
              style: const TextStyle(fontSize: 13, color: AppColors.text),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: hint,
                hintStyle: const TextStyle(fontSize: 13, color: AppColors.textMuted),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
