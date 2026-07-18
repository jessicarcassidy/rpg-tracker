import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/hex.dart';
import '../data/local/database.dart';
import '../data/settings_cache.dart';
import '../models/enums.dart';
import '../models/value_objects.dart';

/// A resolved user-defined stat (from the `stat` managed list, C6): its id, full
/// name, derived short label, and colour. Everything stat-related in the UI reads
/// through this so adding/renaming/recolouring a stat flows everywhere.
class StatDef {
  const StatDef({required this.id, required this.name, required this.color, this.abbrevOverride});
  final String id;
  final String name;
  final Color color;

  /// Custom short code (`abbrev`) if the user set one, else auto-derived.
  final String? abbrevOverride;

  /// Short label: the custom code if set, else 3 letters from the name
  /// (Strength → STR, Will → WIL).
  String get short {
    final o = abbrevOverride?.trim();
    if (o != null && o.isNotEmpty) return o.toUpperCase();
    final n = name.trim();
    return n.length >= 3 ? n.substring(0, 3).toUpperCase() : n.toUpperCase();
  }
}

/// Fallback palette for stats with no stored colour (cycled by position).
const _statPalette = <Color>[
  AppColors.statStr, AppColors.statAgi, AppColors.statInt, AppColors.statWis, AppColors.statEnd,
  AppColors.mp, AppColors.hp, AppColors.spell, AppColors.peopleColor, AppColors.accent,
];

/// The user's stats in display order (from the settings cache).
List<StatDef> statDefsOf(SettingsCache? cache) {
  final rows = [...(cache?.ofType(AppSettingType.stat) ?? const <AppSetting>[])]
    ..sort((a, b) => a.sortOrder != b.sortOrder ? a.sortOrder.compareTo(b.sortOrder) : a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  return [
    for (var i = 0; i < rows.length; i++)
      StatDef(
        id: rows[i].id,
        name: rows[i].name,
        color: hexToColor(rows[i].color) ?? _statPalette[i % _statPalette.length],
        abbrevOverride: rows[i].abbrev,
      ),
  ];
}

/// Resolve one stat by id (for a modifier row / min-stat display).
StatDef? statDefById(SettingsCache? cache, String id) => statDefsOf(cache).firstWhereOrNull((d) => d.id == id);

typedef StatCell = ({String label, int value, Color color});

/// Cells for a LIVE entity's stat grid (character/class): every current stat,
/// PLUS a "(?)" cell for any value stored under a now-deleted stat id (C3/C22).
/// Without the orphan cells the visible cells silently summed to less than the
/// grid's Total, which sums the whole stored map.
List<StatCell> statCellsLive(SettingsCache? cache, StatBlock block) {
  final defs = statDefsOf(cache);
  final liveIds = {for (final d in defs) d.id};
  return [
    for (final d in defs) (label: d.short, value: block[d.id], color: d.color),
    for (final id in block.values.keys.where((k) => !liveIds.contains(k)))
      (label: '?', value: block[id], color: AppColors.textDim),
  ];
}

/// Cells for a FROZEN snapshot's stat grid (C10): iterate the CAPTURED keys, not
/// the live stat list — so a stat added since capture doesn't appear as a phantom
/// 0, and a stat deleted since capture still shows (as "(?)") with its frozen
/// value. Def name/short/colour resolve live (ids stored, C6), ordered by the
/// current stat order with captured-but-deleted stats last.
List<StatCell> statCellsFrozen(SettingsCache? cache, StatBlock block) {
  final defs = statDefsOf(cache);
  final captured = block.values.keys.toSet();
  final ordered = [for (final d in defs) if (captured.contains(d.id)) d];
  return [
    for (final d in ordered) (label: d.short, value: block[d.id], color: d.color),
    for (final id in captured.where((k) => defs.every((d) => d.id != k)))
      (label: '?', value: block[id], color: AppColors.textDim),
  ];
}
