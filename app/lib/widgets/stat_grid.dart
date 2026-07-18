import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';
import '../app/theme/app_text.dart';

/// 3-column grid of stat cards — Cinzel value in the stat's hue, uppercase label.
/// Pass resolved [cells] (user-defined stats, in order); optional total renders
/// dimmed. Source: `_ds/components/character/StatGrid.jsx`.
class StatGrid extends StatelessWidget {
  final List<({String label, int value, Color color})> cells;
  final int? total;

  const StatGrid({super.key, required this.cells, this.total});

  @override
  Widget build(BuildContext context) {
    final widgets = <Widget>[
      for (var i = 0; i < cells.length; i++) _cell(cells[i].label, cells[i].value, cells[i].color, i),
      if (total != null) _cell('Total', total!, AppColors.textDim, cells.length),
    ];

    final rows = <Widget>[];
    for (var i = 0; i < widgets.length; i += 3) {
      final chunk = widgets.sublist(i, (i + 3) > widgets.length ? widgets.length : i + 3);
      rows.add(Padding(
        padding: EdgeInsets.only(bottom: i + 3 < widgets.length ? 6 : 0),
        child: Row(
          spacing: 6,
          children: [
            for (final c in chunk) Expanded(child: c),
            for (var j = chunk.length; j < 3; j++) const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ));
    }
    return Column(mainAxisSize: MainAxisSize.min, children: rows);
  }

  Widget _cell(String name, int val, Color color, int idx) => Container(
        // Stable key so integration tests can read a specific stat's value. Deleted-
        // stat orphan cells all label '?', so key those by index to avoid a
        // duplicate-key crash when two+ deleted stats hold values.
        key: ValueKey('statcell-${name == '?' ? 'orphan-$idx' : name.toUpperCase()}'),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Text('$val', style: AppText.cinzel(20, color: color)),
            const SizedBox(height: 2),
            Text(name.toUpperCase(), style: const TextStyle(fontSize: 10, letterSpacing: 1, color: AppColors.textDim)),
          ],
        ),
      );
}
