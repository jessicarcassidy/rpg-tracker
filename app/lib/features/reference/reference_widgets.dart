import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../data/settings_cache.dart';
import '../../domain/stats.dart';
import '../../domain/formatters.dart';

/// Title modifier summary — percent (stored as a FRACTION → ×100 for display)
/// then flat, e.g. "STR +10%, WIL +15%, INT +5". Resolves the user's stat ids to
/// their short labels via the cache. Handles negatives.
String titleModifierSummary(SettingsCache? cache, Map<String, double> percent, Map<String, double> flat) {
  String label(String id) => statDefById(cache, id)?.short ?? '?';
  String sign(double v) => v >= 0 ? '+' : '';
  final parts = <String>[
    for (final e in percent.entries) '${label(e.key)} ${sign(e.value)}${trimNum(e.value * 100)}%',
    for (final e in flat.entries) '${label(e.key)} ${sign(e.value)}${trimNum(e.value)}',
  ];
  return parts.isEmpty ? 'No modifiers' : parts.join(', ');
}


/// Solid colour icon tile used on Reference list rows + the hub cards — bg is the
/// category/rarity colour, the glyph sits in the near-black bg colour. (The shared
/// EntityTile is tinted/translucent; the Reference mockups use solid tiles.)
class SolidIconTile extends StatelessWidget {
  const SolidIconTile(this.icon, {super.key, this.color = AppColors.accent, this.size = 40});

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: AppColors.bg, size: size * 0.52),
      );
}
