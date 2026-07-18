import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';

/// The bordered surface "field" container used across all edit forms — an
/// uppercase label above a child input. Source: Edit Character `FieldShell`.
class FieldShell extends StatelessWidget {
  final String label;
  final Widget child;
  const FieldShell({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label.toUpperCase(),
              style: const TextStyle(fontSize: 10, letterSpacing: 1, color: AppColors.textMuted)),
          child,
        ],
      ),
    );
  }
}

/// Single-line text field wrapped in a [FieldShell]. Source: Edit Character `TextField`.
class DsTextField extends StatelessWidget {
  final String label;
  final TextEditingController? controller;
  final String? hint;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final int maxLines;

  const DsTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.onChanged,
    this.keyboardType,
    this.inputFormatters,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return FieldShell(
      label: label,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        keyboardType: maxLines > 1 ? TextInputType.multiline : keyboardType,
        inputFormatters: inputFormatters,
        maxLines: maxLines,
        cursorColor: AppColors.accent,
        style: const TextStyle(fontSize: 14, color: AppColors.text),
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.only(top: 2),
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 14, color: AppColors.textMuted),
        ),
      ),
    );
  }
}
