import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';

/// Number + unit control ({value, unit}) reused for cooldowns, recurring-cost
/// intervals, upkeep intervals, and consumable durations. Source: Edit Ability.
class DurationField extends StatelessWidget {
  final TextEditingController? valueController;
  final String unit; // sec | min | hour | day
  final ValueChanged<String?>? onUnitChanged;

  const DurationField({super.key, this.valueController, this.unit = 'sec', this.onUnitChanged});

  static const _units = ['sec', 'min', 'hour', 'day'];

  BoxDecoration get _box => BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.hairline),
      );

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Expanded(
          child: Container(
            decoration: _box,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: TextField(
              controller: valueController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              cursorColor: AppColors.accent,
              style: const TextStyle(fontSize: 14, color: AppColors.text),
              decoration: const InputDecoration(
                isDense: true,
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
                hintText: '1',
              ),
            ),
          ),
        ),
        Container(
          decoration: _box,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: unit,
              dropdownColor: AppColors.surface,
              style: const TextStyle(fontSize: 14, color: AppColors.text),
              icon: const Icon(LucideIcons.chevronDown, color: AppColors.textMuted),
              onChanged: onUnitChanged,
              items: [for (final u in _units) DropdownMenuItem(value: u, child: Text(u))],
            ),
          ),
        ),
      ],
    );
  }
}
