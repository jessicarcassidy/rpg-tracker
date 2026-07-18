import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';

/// A titled screen with a centered empty-state — the M3 stand-in for the tab
/// roots whose real content lands in M4/M5. Keeps the shell demonstrable now.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.note,
  });

  final String title;
  final IconData icon;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(title, style: AppText.screenTitle),
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 44, color: AppColors.textMuted),
                      const SizedBox(height: 14),
                      Text(note, textAlign: TextAlign.center, style: AppText.meta),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
