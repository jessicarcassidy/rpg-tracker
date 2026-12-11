import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/app/diagnostics.dart';

/// Regression tests for the deferred / dismissible "Send report" prompt.
void main() {
  testWidgets('promptSendReport fired DURING build does not throw a secondary error', (tester) async {
    // Old synchronous code threw "showSnackBar() cannot be called during build" here.
    resetSendReportThrottle();
    await tester.pumpWidget(MaterialApp(
      scaffoldMessengerKey: scaffoldMessengerKey,
      home: Builder(builder: (context) {
        promptSendReport(); // stand in for FlutterError.onError firing during build
        return const Scaffold(body: SizedBox.shrink());
      }),
    ));
    await tester.pump(); // run the scheduled post-frame callback → _showPrompt
    await tester.pump(const Duration(milliseconds: 300)); // snackbar animates in

    expect(tester.takeException(), isNull, reason: 'deferral avoids setState-during-build');
    expect(find.text('Send report'), findsOneWidget);
  });

  testWidgets('the prior-session prompt is a DISMISSIBLE banner (Send report + Dismiss)', (tester) async {
    resetSendReportThrottle();
    await tester.pumpWidget(MaterialApp(
      scaffoldMessengerKey: scaffoldMessengerKey,
      home: const Scaffold(body: SizedBox.shrink()),
    ));
    promptSendReport(priorSession: true);
    await tester.pump(); // run post-frame → showMaterialBanner
    await tester.pumpAndSettle(); // let the banner slide fully into view

    // A cancelled send must still be recoverable, so the reminder is a persistent banner
    // with both a Send report action AND a way to permanently dismiss it.
    expect(find.byType(MaterialBanner), findsOneWidget);
    expect(find.text('Send report'), findsOneWidget);
    expect(find.text('Dismiss'), findsOneWidget);

    await tester.tap(find.text('Dismiss'));
    await tester.pumpAndSettle();
    expect(find.byType(MaterialBanner), findsNothing, reason: 'Dismiss removes the reminder');
    expect(tester.takeException(), isNull);
  });
}
