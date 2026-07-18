import 'dart:ui';

/// Parse a user-defined rarity hex string ("#7F77DD" or "7F77DD") into a [Color].
/// Rarity colors live in the settings cache as strings (UI-agnostic); this is the
/// single UI-side conversion. Returns null on a malformed value so callers fall
/// back gracefully.
Color? hexToColor(String? hex) {
  if (hex == null) return null;
  var h = hex.replaceFirst('#', '').trim();
  if (h.length == 6) h = 'FF$h';
  if (h.length != 8) return null;
  final v = int.tryParse(h, radix: 16);
  return v == null ? null : Color(v);
}
