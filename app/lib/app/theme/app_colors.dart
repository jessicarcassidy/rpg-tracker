import 'package:flutter/painting.dart';

/// RPG Tracker palette — dark-fantasy navy surfaces + gold accent.
///
/// Derived from the design system's colour tokens.
/// NOTE: the rarity colours here are only *seed defaults*. At runtime, rarity
/// colours are user-editable (RGB picker) and resolved from the settings cache
/// — never read these constants for a rarity badge.
abstract final class AppColors {
  // ---- Base surfaces (dark navy ramp) ----
  static const bg = Color(0xFF1A1B2E); // app background
  static const surface = Color(0xFF232541); // nav bars, fields, search
  static const card = Color(0xFF2A2D52); // primary container
  static const cardHover = Color(0xFF323668); // pressed/hover
  static const hairline = Color(0xFF3A3D66); // 1px borders, dividers

  // ---- Gold accent ----
  static const accent = Color(0xFFC9A84C); // titles, tier badges, FAB
  static const accentDim = Color(0xFFA8893F); // avatars, borders

  // ---- Text ramp ----
  static const text = Color(0xFFE8E6DF); // primary (warm off-white)
  static const textDim = Color(0xFF9895A8); // secondary
  static const textMuted = Color(0xFF6B6880); // tertiary, section labels

  // ---- Functional hues ----
  static const hp = Color(0xFF4ABA7A); // green — HP, success
  static const mp = Color(0xFF5B8DEE); // blue — MP, class tags
  static const danger = Color(0xFFE05656); // red — delete/remove
  static const locColor = Color(0xFF4ABA7A); // locations (alias of hp)
  static const peopleColor = Color(0xFFE0894A); // notable people

  // ---- Stat hues (never remap) ----
  static const statStr = Color(0xFFE05656);
  static const statAgi = Color(0xFF4ABA7A);
  static const statInt = Color(0xFF5B8DEE);
  static const statWis = Color(0xFFC9A84C);
  static const statEnd = Color(0xFFE0894A);

  // ---- Abilities (IMMUTABLE — skills & spells must stay distinct) ----
  static const skill = Color(0xFF1D9E75); // teal — internal abilities
  static const spell = Color(0xFF7F77DD); // purple — cast abilities

  // ---- Default rarity ramp (Common → Divine) — seed defaults only ----
  static const rarityCommon = Color(0xFF9895A8);
  static const rarityUncommon = Color(0xFF4ABA7A);
  static const rarityRare = Color(0xFF5B8DEE);
  static const rarityEpic = Color(0xFF7F77DD);
  static const rarityLegendary = Color(0xFFC9A84C);
  static const rarityMythic = Color(0xFFE05656);
  static const rarityDivine = Color(0xFFE0894A);

  /// The universal tag/chip fill: a hue at ~15% over the dark background.
  static Color tint(Color hue, [double opacity = 0.15]) =>
      hue.withValues(alpha: opacity);
}
