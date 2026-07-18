import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';

enum AbilityKind { skill, spell, mechanic }

/// Ability card with a 3px coloured left border — teal (skill), purple (spell),
/// red (mechanic). Skills & spells must always read differently.
/// Source: `_ds/components/cards/AbilityCard.jsx`.
class AbilityCard extends StatelessWidget {
  final String name;
  final Widget? nameTrailing; // e.g. a "Lv 7" chip
  final Widget? meta;
  final AbilityKind kind;
  final VoidCallback? onTap;

  const AbilityCard({
    super.key,
    required this.name,
    this.nameTrailing,
    this.meta,
    this.kind = AbilityKind.skill,
    this.onTap,
  });

  Color get _color => switch (kind) {
        AbilityKind.skill => AppColors.skill,
        AbilityKind.spell => AppColors.spell,
        AbilityKind.mechanic => AppColors.danger,
      };

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.card);
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            spacing: 6,
            children: [
              Flexible(
                child: Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.text)),
              ),
              ?nameTrailing,
            ],
          ),
          if (meta != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: DefaultTextStyle.merge(
                style: const TextStyle(fontSize: 10, color: AppColors.textDim),
                child: meta!,
              ),
            ),
        ],
      ),
    );

    // A left-only coloured border can't coexist with a borderRadius in a single
    // BoxDecoration, so compose a 3px strip + card body clipped to the radius.
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: ClipRRect(
        borderRadius: radius,
        child: Material(
          color: AppColors.card,
          child: InkWell(
            onTap: onTap,
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(width: 3, color: _color),
                  Expanded(child: content),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
