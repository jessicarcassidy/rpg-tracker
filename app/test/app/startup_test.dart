import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/app/diagnostics.dart';
import 'package:rpg_tracker/app/logging.dart';
import 'package:rpg_tracker/app/startup.dart';

/// StartupGate gating, and the guarantee that a startup failure is REPORTABLE (not a frozen
/// spinner): it must surface a Scaffold error splash with a reachable Send report button AND
/// log the failure. The key is retry:null at the ProviderScope (matching the app root) — with
/// riverpod's default retry the errored future never settles and the splash spins forever.
void main() {
  testWidgets('startup LOADING shows the splash spinner, then mounts the app when it resolves',
      (tester) async {
    final completer = Completer<void>();
    await tester.pumpWidget(ProviderScope(
      overrides: [appStartupProvider.overrideWith((ref) => completer.future)],
      child: const MaterialApp(home: StartupGate(child: Text('REAL APP'))),
    ));
    await tester.pump();
    expect(find.text('REAL APP'), findsNothing, reason: 'app is gated until startup resolves');
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.complete();
    await tester.pumpAndSettle();
    expect(find.text('REAL APP'), findsOneWidget, reason: 'app mounts once startup resolves');
  });

  testWidgets('startup FAILURE: reachable Send report splash AND the failure is logged + flagged',
      (tester) async {
    final tmp = Directory.systemTemp.createTempSync('startup_test');
    final log = File('${tmp.path}/log.txt');
    final flag = File('${tmp.path}/error_flag');
    // Point AppLog at temp files so we can assert StartupGate's ref.listen actually logs.
    AppLog.debugReset(file: log, errorFlag: flag);
    addTearDown(() {
      AppLog.debugReset();
      try {
        tmp.deleteSync(recursive: true);
      } catch (_) {}
    });

    await tester.pumpWidget(ProviderScope(
      retry: (retryCount, error) => null, // match the app root: surface errors, do not retry
      overrides: [appStartupProvider.overrideWith((ref) => Future<void>.error(Exception('db boom')))],
      child: MaterialApp(
        scaffoldMessengerKey: scaffoldMessengerKey,
        home: const StartupGate(child: Text('REAL APP')),
      ),
    ));
    await tester.pump(); // loading
    await tester.pump(const Duration(milliseconds: 50)); // error settles (no retry to spin)

    // UI half of the fix.
    expect(find.text('REAL APP'), findsNothing, reason: 'app is gated behind the failed startup');
    expect(find.textContaining('went wrong starting'), findsOneWidget);
    expect(find.text('Send report'), findsWidgets, reason: 'the escape hatch is present');
    expect(find.byType(Scaffold), findsWidgets, reason: 'a snackbar/banner needs a Scaffold ancestor');

    // Logging half of the fix (StartupGate.ref.listen): the failure is captured + flagged so
    // "Send report" has something to send and the next launch reminds.
    expect(log.readAsStringSync(), contains('STARTUP FAILED'), reason: 'failure written to the log');
    expect(flag.existsSync(), isTrue, reason: 'error flag set for the next-launch reminder');
  });
}
