// Correctness suite — unlike app_test/edge_cases (which check flows and crash-
// safety), these enter REAL data through the UI and assert the COMPUTED numbers
// the app shows, so a wrong formula or a bad display-wiring is caught end-to-end.
// Stat cells expose ValueKey('statcell-<SHORT>'); stat inputs ValueKey('statfield-<SHORT>').
//   flutter test integration_test/calculations_test.dart -d <device>
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:rpg_tracker/app/router.dart';
import 'package:rpg_tracker/main.dart';

Future<void> _pumpUntil(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 25)}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    await tester.pump(const Duration(milliseconds: 80));
    if (finder.evaluate().isNotEmpty) return;
  }
  fail('Timed out waiting for: $finder');
}

Future<void> _bootTo(WidgetTester tester, String route, Finder ready) async {
  await tester.pumpWidget(const ProviderScope(child: RpgTrackerApp()));
  await tester.pump();
  appRouter.go(route);
  await _pumpUntil(tester, ready);
  await tester.pump(const Duration(milliseconds: 700));
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await _pumpUntil(tester, f);
  await tester.tap(f.first, warnIfMissed: false);
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pump(const Duration(milliseconds: 350));
}

Future<void> _enterText(WidgetTester tester, Finder f, String text) async {
  await tester.enterText(f, text);
  await tester.pump(const Duration(milliseconds: 150));
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pump(const Duration(milliseconds: 350));
}

/// Type into a keyed stat field, scrolling it into view first only if it isn't
/// already built (forms are long lists). Guards the empty-Scrollable case.
Future<void> _enterStat(WidgetTester tester, String short, String value) async {
  final key = find.byKey(ValueKey('statfield-$short'));
  if (key.evaluate().isEmpty) {
    final scrollables = find.byType(Scrollable);
    if (scrollables.evaluate().isNotEmpty) {
      await tester.scrollUntilVisible(key, 100, scrollable: scrollables.first, maxScrolls: 20);
    }
  }
  await _pumpUntil(tester, key);
  await tester.pump(const Duration(milliseconds: 150));
  await _enterText(tester, key, value);
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('stat calculation (end-to-end, C7)', () {
    testWidgets('detail shows base + growth×(level−1) — level 1 is the base', (tester) async {
      // A class whose STR grows 5 per level.
      await _bootTo(tester, '/reference/classes', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New class'));
      await _enterText(tester, find.byType(TextField).first, 'CalcWarrior');
      await _tap(tester, find.text('Choose'));
      await _tap(tester, find.text('Rare'));
      await _enterStat(tester, 'STR', '5');
      await _tap(tester, find.text('Save'));
      await _pumpUntil(tester, find.text('CalcWarrior'));

      // A character: base STR 10, level 3, that class → STR = 10 + 5×(3−1) = 20.
      await _bootTo(tester, '/characters', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New character'));
      await _enterText(tester, find.byType(TextField).at(0), 'CalcHero'); // name
      await _enterText(tester, find.byType(TextField).at(2), '3'); // level
      await _enterStat(tester, 'STR', '10'); // base STR
      await _tap(tester, find.text('Choose').first); // class picker
      await _tap(tester, find.text('CalcWarrior'));
      await _tap(tester, find.text('Save'));
      await _pumpUntil(tester, find.text('CalcHero'));

      await _tap(tester, find.text('CalcHero')); // open detail
      await _pumpUntil(tester, find.byKey(const ValueKey('statcell-STR')));
      expect(
        find.descendant(of: find.byKey(const ValueKey('statcell-STR')), matching: find.text('20')),
        findsOneWidget,
        reason: 'STR = base 10 + growth 5 × (level 3 − 1) = 20',
      );
    });
  });
}
