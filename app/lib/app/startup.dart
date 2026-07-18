import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/providers.dart';
import '../data/seed.dart';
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
    return ColoredBox(
      color: AppColors.bg,
      child: Center(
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
            else
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Startup failed:\n$error',
                  textAlign: TextAlign.center,
                  style: AppText.meta.copyWith(color: AppColors.danger),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
