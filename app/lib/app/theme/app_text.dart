import 'package:flutter/painting.dart';

import 'app_colors.dart';

/// Type scale — Cinzel (display serif) for titles/names/stat values, Nunito
/// (body sans) for everything else. Compact mobile scale.
/// Derived from the design system's typography tokens.
///
/// Fonts are BUNDLED as pubspec assets (fully offline — this is a sideloaded
/// gift app; see plan / C17). Cinzel and Nunito are variable fonts, so weight
/// is driven through the `wght` axis via [FontVariation] — a bare `fontWeight`
/// does not move a variable axis on its own. The 6 journal "hands" (C17) get
/// bundled the same way when journals land.
///
/// Callers override the colour with `.copyWith(color: …)` where needed.
abstract final class AppText {
  static const _cinzel = 'Cinzel';
  static const _nunito = 'Nunito';

  static TextStyle _style(
    String family,
    double size,
    FontWeight weight,
    Color? color, {
    double? height,
    double? letterSpacing,
  }) =>
      TextStyle(
        fontFamily: family,
        fontSize: size,
        fontWeight: weight,
        // Variable fonts: drive the `wght` axis explicitly (100..900).
        fontVariations: [FontVariation('wght', weight.value.toDouble())],
        color: color,
        height: height,
        letterSpacing: letterSpacing,
      );

  // ---- Display (Cinzel) ----
  /// Cinzel display at an arbitrary size (Avatar initials, stat values, …).
  static TextStyle cinzel(double size, {FontWeight weight = FontWeight.w700, Color? color}) =>
      _style(_cinzel, size, weight, color);

  static TextStyle get screenTitle => _style(_cinzel, 18, FontWeight.w700, AppColors.accent);
  static TextStyle get name => _style(_cinzel, 14, FontWeight.w700, AppColors.text);
  static TextStyle get statValue => _style(_cinzel, 20, FontWeight.w700, AppColors.text);

  // ---- Body (Nunito) ----
  static TextStyle get body => _style(_nunito, 13, FontWeight.w400, AppColors.text, height: 1.4);
  static TextStyle get meta => _style(_nunito, 12, FontWeight.w400, AppColors.textDim);
  static TextStyle get sub => _style(_nunito, 11, FontWeight.w400, AppColors.textDim);

  /// Uppercase section label (apply `.toUpperCase()` at the call site).
  static TextStyle get label =>
      _style(_nunito, 10, FontWeight.w700, AppColors.textMuted, letterSpacing: 1.5);
  static TextStyle get micro => _style(_nunito, 9, FontWeight.w400, AppColors.textMuted);
}
