import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../data/providers.dart';
import '../data/seed.dart';
import 'diagnostics.dart';
import 'logging.dart';
import 'theme/app_colors.dart';
import 'theme/app_text.dart';

/// The startup dependency (C6): seed default lookups on first run, then warm the
/// settings cache. The UI must not resolve any name/color/type before this
/// completes, so it gates the whole shell.
/// Process-scoped guard: this provider re-runs on every settings-cache emission
/// (it watches the cache), so without this the seed would re-fire the instant the
/// user emptied the managed lists to define their own — silently resurrecting the
/// defaults. We only need it once per launch; a truly-fresh DB on the next launch
/// still seeds (seedDefaultsIfEmpty no-ops when app_settings is non-empty).
bool _seedCheckedThisSession = false;

// Startup failures must surface as AsyncError (not retry forever) so the error splash can
// offer "Send report". That's handled at the ROOT via ProviderScope(retry: _noRetry) in
// main.dart, which also covers the awaited settingsCacheProvider — disabling retry only here
// would leave that inner provider retrying and the outer future pending on the spinner.
final appStartupProvider = FutureProvider<void>((ref) async {
  final db = ref.watch(databaseProvider);
  if (!_seedCheckedThisSession) {
    _seedCheckedThisSession = true;
    await seedDefaultsIfEmpty(db);
  }
  // Warm the cache — its first value proves lookups are ready.
  await ref.watch(settingsCacheProvider.future);
});

/// Holds a splash over the app until [appStartupProvider] resolves.
class StartupGate extends ConsumerWidget {
  const StartupGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Log a startup failure deterministically (independent of ProviderObserver timing),
    // so the error splash's "Send report" always has the failure to send. Fires once on
    // the loading→error transition; markError/write are idempotent/deduped.
    ref.listen(appStartupProvider, (prev, next) {
      if (next is AsyncError) {
        AppLog.write('STARTUP FAILED: ${next.error}\n${next.stackTrace}');
        AppLog.markError();
      }
    });
    final startup = ref.watch(appStartupProvider);
    // Any app_settings write re-runs startup (it watches the cache). During that
    // refresh the state is AsyncLoading *with the previous value* — keep the app
    // mounted, or every inline "+ Create new …" would swap in the splash and
    // destroy open-form state. Only the FIRST load (no value yet) shows a splash.
    if (startup.hasValue) return child;
    return switch (startup) {
      AsyncError(:final error) => _Splash(error: '$error'),
      _ => const _Splash(),
    };
  }
}

class _Splash extends StatelessWidget {
  const _Splash({this.error});

  final String? error;

  @override
  Widget build(BuildContext context) {
    // A Scaffold (not a bare ColoredBox) so a startup failure — which never gets past
    // this splash — can still surface a snackbar AND offer an explicit "Send report"
    // button. Otherwise the most likely disconnected failure would be unreportable.
    // The WHOLE splash scrolls (SafeArea + SingleChildScrollView), so the Send report button
    // stays reachable even in landscape, split-screen, or at large accessibility text scale —
    // a bounded error box alone wasn't enough. The full error still goes to the log.
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('RPG Tracker', style: AppText.cinzel(22, color: AppColors.accent)),
                const SizedBox(height: 18),
                if (error == null)
                  const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.accent),
                  )
                else ...[
                  Text(
                    'Something went wrong starting the app.',
                    textAlign: TextAlign.center,
                    style: AppText.meta.copyWith(color: AppColors.danger),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$error',
                    textAlign: TextAlign.center,
                    style: AppText.micro.copyWith(color: AppColors.danger),
                  ),
                  const SizedBox(height: 12),
                  TextButton.icon(
                    onPressed: sendDiagnosticLog,
                    icon: const Icon(LucideIcons.bug, size: 16, color: AppColors.accent),
                    label: Text('Send report', style: AppText.meta.copyWith(color: AppColors.accent)),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
