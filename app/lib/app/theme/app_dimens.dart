// Spacing, radii, and layout constants — tight mobile rhythm on a 2px base.
// Derived from the design system's spacing tokens.

/// Spacing scale (2px base) + layout constants.
abstract final class AppSpace {
  static const x1 = 2.0;
  static const x2 = 4.0;
  static const x3 = 6.0;
  static const x4 = 8.0;
  static const x5 = 10.0;
  static const x6 = 12.0;
  static const x7 = 14.0;
  static const x8 = 16.0;
  static const x10 = 20.0;
  static const x12 = 24.0;

  static const contentPad = 16.0; // horizontal screen padding
  static const cardPad = 14.0;
  static const cardPadCompact = 10.0;
  static const navHeight = 56.0; // bottom tab bar
  static const statusBarHeight = 36.0;
  static const fabSize = 48.0;
  static const avatarSize = 48.0;
  static const avatarSmSize = 36.0;
  static const tapTarget = 44.0; // min interactive hit area
}

/// Corner radii.
abstract final class AppRadius {
  static const card = 14.0; // primary cards
  static const sm = 10.0; // small cards, fields, search
  static const xs = 8.0; // tags, swatches, badges
  static const tag = 6.0; // tiny tags / rarity badges
  static const pill = 20.0; // filter chips (full pill)
  static const avatar = 12.0; // 48px avatar
}
