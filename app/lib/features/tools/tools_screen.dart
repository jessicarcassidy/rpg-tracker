import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/diagnostics.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../widgets/widgets.dart';

/// Tools tab root — a HUB (C16): Settings (manage lists) + Notes, plus a muted
/// diagnostics entry that emails the on-device log to the developer (works disconnected).
class ToolsScreen extends ConsumerWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tools = <({IconData icon, Color color, String title, String sub, VoidCallback onTap})>[
      (icon: LucideIcons.settings2, color: AppColors.accent, title: 'Settings', sub: 'Rarities, materials, types, and other lists', onTap: () => context.push('/tools/lists')),
      (icon: LucideIcons.notebookPen, color: AppColors.mp, title: 'Notes', sub: 'Freeform notes, tied to a book or general', onTap: () => context.push('/tools/notes')),
      (icon: LucideIcons.bug, color: AppColors.textMuted, title: 'Send logs', sub: 'Email the diagnostic log to the developer', onTap: () => sendDiagnosticLog()),
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 8), child: Text('Tools', style: AppText.screenTitle)),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                for (final t in tools)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AppCard(
                      onTap: t.onTap,
                      child: Row(children: [
                        Container(
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: AppColors.tint(t.color, 0.15), borderRadius: BorderRadius.circular(AppRadius.sm)),
                          child: Icon(t.icon, size: 18, color: t.color),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                            Text(t.title, style: AppText.cinzel(14, color: AppColors.text)),
                            Text(t.sub, style: AppText.sub),
                          ]),
                        ),
                        const Icon(LucideIcons.chevronRight, size: 18, color: AppColors.textMuted),
                      ]),
                    ),
                  ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
