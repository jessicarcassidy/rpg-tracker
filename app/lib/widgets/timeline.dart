import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_text.dart';

/// Vertical timeline rail with a circle node per row — the shared mockup pattern
/// behind Home History, Places Visited, and Person Route.
class AppTimeline extends StatelessWidget {
  const AppTimeline({super.key, required this.rows});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) => Stack(children: [
        Positioned(left: 11, top: 12, bottom: 12, child: Container(width: 2, color: AppColors.hairline)),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: rows),
      ]);
}

/// A single rail row: the node sits on the rail, the card fills the rest.
Widget timelineRow({required Widget node, required Widget card}) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 24, child: Padding(padding: const EdgeInsets.only(top: 2), child: Center(child: node))),
        Expanded(child: Padding(padding: const EdgeInsets.only(bottom: 12), child: card)),
      ],
    );

/// The circle node — gold-filled when current, else surface with a tinted icon.
Widget timelineNode({required bool current, required Color borderColor, required Color iconColor, required IconData icon}) =>
    Container(
      width: 20,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: current ? AppColors.accent : AppColors.surface,
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Icon(icon, size: 11, color: iconColor),
    );

/// The timeline card body wrapper (accent-dim border when current).
Widget timelineCard({required bool current, VoidCallback? onTap, required Widget child}) => GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: current ? AppColors.accentDim : Colors.transparent),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: child,
      ),
    );

/// The gold "📖 [book · chapter]" pill used on timeline cards.
Widget timelineBookPill(String text) => Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, spacing: 4, children: [
          const Icon(LucideIcons.book, size: 9, color: AppColors.accent),
          Flexible(child: Text(text, style: AppText.meta.copyWith(fontSize: 9, color: AppColors.accent, fontWeight: FontWeight.w600))),
        ]),
      ),
    );

/// A location name styled for timeline cards: green Cinzel (loc-color).
Widget timelineName(String name) => Text(name, style: AppText.cinzel(14, color: AppColors.locColor));
