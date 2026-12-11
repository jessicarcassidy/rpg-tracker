import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/diagnostics.dart';
import 'app/logging.dart';
import 'app/router.dart';
import 'app/startup.dart';
import 'app/theme/app_theme.dart';

/// Log the error, flag the session (so a hard crash is caught on next launch), and
/// surface the one-tap "Send report?" prompt. Best-effort: this runs from inside the
/// framework's error path, so it must never itself throw back into it.
void _report(String message) {
  try {
    AppLog.write(message);
    AppLog.markError();
    promptSendReport();
  } catch (_) {}
}

/// Route Riverpod provider failures into the same diagnostic trail. Provider errors are
/// async VALUES, not thrown exceptions, so FlutterError/PlatformDispatcher never see them
/// — yet a failed DB open, seed, or settings-cache warm-up is the most likely disconnected
/// failure. Without this the log would hold only the app-start marker and the tester would
/// be stuck on the splash with nothing to send.
final class _DiagnosticsObserver extends ProviderObserver {
  const _DiagnosticsObserver();

  @override
  void providerDidFail(ProviderObserverContext context, Object error, StackTrace stackTrace) {
    _report('PROVIDER ERROR (${context.provider.name ?? context.provider.runtimeType}): $error\n$stackTrace');
  }
}

/// Never auto-retry a failed provider. Riverpod 3.x's default retries forever with backoff,
/// which pins the app on the loading splash instead of ever surfacing a reportable error —
/// and a provider this awaits (settingsCacheProvider) would keep the outer startup future
/// pending through its own retries. This is a local-only app, so provider failures are
/// deterministic (bad data / DB); retrying won't heal them, so surface them at the root.
Duration? _noRetry(int retryCount, Object error) => null;

/// The production Riverpod root wiring — the no-retry policy (so failures surface instead of
/// spinning) plus the diagnostics observer. Exposed so tests exercise the SAME configuration
/// as [main], rather than a hand-rolled ProviderScope that could drift from production.
ProviderScope buildRootScope({required Widget child}) => ProviderScope(
      observers: const [_DiagnosticsObserver()],
      retry: _noRetry,
      child: child,
    );

void main() {
  // Guard the whole app in one zone so async errors are captured too, and route every
  // framework/platform/zone/provider error into the on-device diagnostic log + a "Send
  // report?" prompt. This is what lets a DISCONNECTED release build both record WHY
  // something broke and nudge the tester to send it (no logcat once unplugged).
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await AppLog.init();
    AppLog.write('--- app start ---');

    final priorOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      _report('FLUTTER ERROR: ${details.exceptionAsString()}\n${details.stack}');
      priorOnError?.call(details); // keep default reporting (red screen / grey box)
    };
    PlatformDispatcher.instance.onError = (error, stack) {
      _report('UNCAUGHT: $error\n$stack');
      return false; // not handled — let the platform report it as usual
    };

    runApp(buildRootScope(child: const RpgTrackerApp()));

    // If a PREVIOUS session hit a problem, remind once the UI is up. The flag persists (it's
    // cleared only by an explicit Dismiss), so a null messenger on the first tick just means
    // "retry" — nothing is lost, and an unresolved reminder simply reappears next launch.
    if (AppLog.hadPriorErrorSession) _promptPriorSessionWhenReady();
  }, (error, stack) {
    _report('ZONE ERROR: $error\n$stack');
  });
}

/// Show the prior-session prompt as soon as a ScaffoldMessenger exists, retrying briefly
/// instead of firing once and losing it if the first frame isn't up yet.
void _promptPriorSessionWhenReady([int attempt = 0]) {
  if (scaffoldMessengerKey.currentState != null) {
    promptSendReport(priorSession: true);
  } else if (attempt < 60) {
    // Retry for up to ~30s: a slow first-run seed on old hardware can delay the first
    // frame well past a few seconds, and init() already consumed the one-shot flag, so
    // giving up early would drop the reminder. (The log + Tools › Send logs are backstops.)
    Future.delayed(const Duration(milliseconds: 500), () => _promptPriorSessionWhenReady(attempt + 1));
  }
}

class RpgTrackerApp extends StatelessWidget {
  const RpgTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'RPG Character Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: appRouter,
      scaffoldMessengerKey: scaffoldMessengerKey, // lets error handlers show the prompt
      // Gate the whole shell behind the settings-cache warm-up + first-run seed (C6).
      builder: (context, child) => StartupGate(child: child ?? const SizedBox.shrink()),
    );
  }
}
