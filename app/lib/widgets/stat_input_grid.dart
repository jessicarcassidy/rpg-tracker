import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';
import '../app/theme/app_text.dart';

/// Grid of numeric stat inputs for the user's stats — Cinzel value in the stat's
/// hue. Pass resolved [fields] (id/label/colour, in order) + [controllers] keyed
/// by stat id. Flows across rows (≤5 per row). Source: Edit Character `StatBox`.
class StatInputGrid extends StatelessWidget {
  final List<({String id, String label, Color color})> fields;
  final Map<String, TextEditingController> controllers;
  const StatInputGrid({super.key, required this.fields, required this.controllers});

  @override
  Widget build(BuildContext context) {
    if (fields.isEmpty) {
      return Text('No stats defined — add some in Tools › Manage lists.', style: AppText.meta);
    }
    return LayoutBuilder(builder: (context, c) {
      final perRow = fields.length <= 5 ? fields.length : 5;
      final w = (c.maxWidth - 6 * (perRow - 1)) / perRow;
      return Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [for (final f in fields) SizedBox(width: w, child: _box(f))],
      );
    });
  }

  Widget _box(({String id, String label, Color color}) f) => Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: AppColors.hairline),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Column(
          children: [
            Text(f.label, style: const TextStyle(fontSize: 10, letterSpacing: 1, color: AppColors.textMuted)),
            TextField(
              // Stable key so integration tests can target a specific stat's field.
              key: ValueKey('statfield-${f.label}'),
              controller: controllers[f.id],
              keyboardType: TextInputType.number,
              // Length cap so a huge entry can't slip past `int.tryParse(...) ?? 0` and
              // silently save as 0. Safe now that kMaxStat is 1e9 (10 digits) AND
              // tierUpBase clamps the ×100 rollup to it — the field never legitimately
              // shows >10 digits, so 12 chars can't truncate a real value (the reason
              // this cap was removed when the bound was 1e15 no longer applies).
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(12)],
              textAlign: TextAlign.center,
              cursorColor: AppColors.accent,
              style: AppText.cinzel(18, color: f.color),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.only(top: 2),
                hintText: '0',
              ),
            ),
          ],
        ),
      );
}
