import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Baseline dark ThemeData. Most of the UI is custom-drawn from the token
/// classes ([AppColors], [AppSpace], [AppRadius], [AppText]); this theme just
/// sets sane defaults so stray Material widgets read correctly on the dark bg.
abstract final class AppTheme {
  static ThemeData get dark {
    final base = ThemeData(brightness: Brightness.dark, useMaterial3: true);
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.accent,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AppColors.accent,
      onPrimary: AppColors.bg,
      surface: AppColors.bg,
      onSurface: AppColors.text,
      error: AppColors.danger,
    );

    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.bg,
      canvasColor: AppColors.bg,
      dividerColor: AppColors.hairline,
      splashColor: AppColors.accent.withValues(alpha: 0.08),
      highlightColor: AppColors.cardHover,
      textTheme: base.textTheme
          .apply(fontFamily: 'Nunito', bodyColor: AppColors.text, displayColor: AppColors.text),
    );
  }
}
