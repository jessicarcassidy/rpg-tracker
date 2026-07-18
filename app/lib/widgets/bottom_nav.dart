import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';

/// A bottom-nav tab spec.
typedef NavTab = ({IconData icon, String label});

/// 5-tab bottom navigation — surface bg, hairline top border, active tab gold.
/// Source: `_ds/components/navigation/BottomNav.jsx`.
/// Icons are Lucide IconData, supplied by the caller via [NavTab.icon].
class AppBottomNav extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int>? onTap;
  final List<NavTab> items;

  const AppBottomNav({super.key, required this.activeIndex, required this.items, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSpace.navHeight,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.hairline)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          for (var i = 0; i < items.length; i++) _tab(i, items[i], i == activeIndex),
        ],
      ),
    );
  }

  Widget _tab(int i, NavTab t, bool active) {
    final color = active ? AppColors.accent : AppColors.textMuted;
    return InkWell(
      onTap: onTap == null ? null : () => onTap!(i),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(t.icon, size: 22, color: color),
            const SizedBox(height: 3),
            Text(t.label, style: TextStyle(fontSize: 9, color: color)),
          ],
        ),
      ),
    );
  }
}
