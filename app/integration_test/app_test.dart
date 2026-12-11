// End-to-end smoke suite (C-plan). Drives the REAL app on a simulator/emulator
// by widget finders. Run:
//   flutter test integration_test/app_test.dart -d <device>
// Uninstall first for a clean barebones seed.
//
// Tests deep-link to their start route with `appRouter.go(...)` instead of tapping
// tabs: StatefulShellRoute preserves each tab's navigation stack across the global
// router, so tapping a tab can reveal a screen a prior test pushed. go() resets the
// branch cleanly.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:rpg_tracker/app/diagnostics.dart';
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

/// Pump the app, then deep-link to [route] and wait for [ready] to appear.
Future<void> _bootTo(WidgetTester tester, String route, Finder ready) async {
  // Use the SAME root wiring as main() (no-retry policy + diagnostics observer) so the suite
  // exercises the production Riverpod configuration, not a hand-rolled one that could drift.
  await tester.pumpWidget(buildRootScope(child: const RpgTrackerApp()));
  await tester.pump();
  appRouter.go(route);
  await _pumpUntil(tester, ready);
  // Let the route transition fully complete before interacting — otherwise the
  // outgoing screen's widgets (e.g. its FAB) are still in the tree.
  await tester.pump(const Duration(milliseconds: 700));
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await _pumpUntil(tester, f);
  await tester.tap(f.first, warnIfMissed: false);
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pump(const Duration(milliseconds: 350));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('boot & navigation', () {
    testWidgets('boots and all five tabs open without error', (tester) async {
      await _bootTo(tester, '/characters', find.text('Characters'));
      for (final tab in ['World', 'Ref', 'Snaps', 'Tools', 'Chars']) {
        await _tap(tester, find.text(tab));
        expect(tester.takeException(), isNull, reason: 'tab "$tab" threw');
      }
    });
  });

  group('barebones seed', () {
    testWidgets('Reference hub lists the categories', (tester) async {
      await _bootTo(tester, '/reference', find.text('Reference'));
      for (final c in ['Classes', 'Titles', 'Items', 'Skills', 'Books']) {
        expect(find.text(c), findsWidgets, reason: 'Reference card "$c" missing');
      }
    });

    testWidgets('Items catalogue shows the seeded type roots', (tester) async {
      await _bootTo(tester, '/reference/items', find.text('Weapon'));
      expect(find.text('Weapon'), findsWidgets);
      expect(find.text('Consumable'), findsWidgets);
    });

    testWidgets('Manage lists shows the five seeded stats', (tester) async {
      await _bootTo(tester, '/tools/lists', find.text('Strength'));
      for (final s in ['Strength', 'Constitution', 'Agility', 'Will', 'Intelligence']) {
        expect(find.text(s), findsWidgets, reason: 'seeded stat "$s" missing');
      }
    });

    testWidgets('item-type manager shows the tree', (tester) async {
      await _bootTo(tester, '/reference/item-types', find.text('Weapon'));
      for (final t in ['Weapon', 'Sword', 'Consumable', 'Potion']) {
        expect(find.text(t), findsWidgets, reason: 'item type "$t" missing');
      }
    });
  });

  group('create flows', () {
    testWidgets('create a class → it appears in the list', (tester) async {
      await _bootTo(tester, '/reference/classes', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New class'));
      await tester.enterText(find.byType(TextField).first, 'Test Knight');
      await tester.pump(const Duration(milliseconds: 200));
      await _tap(tester, find.text('Choose')); // rarity picker dropdown
      await _tap(tester, find.text('Rare'));
      await _tap(tester, find.text('Create'));
      await _pumpUntil(tester, find.text('Test Knight'));
      expect(find.text('Test Knight'), findsWidgets);
    });

    testWidgets('create an item via the tree picker → it appears', (tester) async {
      await _bootTo(tester, '/reference/items', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New item'));
      await tester.enterText(find.byType(TextField).first, 'Test Dagger');
      await tester.pump(const Duration(milliseconds: 200));
      await _tap(tester, find.text('Choose a type'));
      // Scope to the sheet — find.text also matches TextField contents.
      await _pumpUntil(tester, find.byType(BottomSheet));
      await _tap(tester, find.descendant(of: find.byType(BottomSheet), matching: find.textContaining('Sword')));
      await _tap(tester, find.text('Save'));
      await _pumpUntil(tester, find.text('Test Dagger'));
      expect(find.text('Test Dagger'), findsWidgets);
    });

    testWidgets('create a title (name only) → it appears', (tester) async {
      await _bootTo(tester, '/reference/titles', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New title'));
      await tester.enterText(find.byType(TextField).first, 'Test Champion');
      await tester.pump(const Duration(milliseconds: 200));
      await _tap(tester, find.text('Create'));
      await _pumpUntil(tester, find.text('Test Champion'));
      expect(find.text('Test Champion'), findsWidgets);
    });
  });

  group('character create + the "+ Add new" picker flow', () {
    testWidgets('empty Class dropdown → "+ Add new class" → auto-selected → save → detail', (tester) async {
      await _bootTo(tester, '/characters', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New character'));
      await tester.enterText(find.byType(TextField).first, 'Test Hero');
      await tester.pump(const Duration(milliseconds: 200));

      // Class picker → "+ Add new class" navigates to the class editor.
      await _tap(tester, find.text('Choose').first);
      await _tap(tester, find.text('+ Add new class'));
      await _pumpUntil(tester, find.text('New class'));
      await tester.enterText(find.byType(TextField).first, 'Hero Job');
      await tester.pump(const Duration(milliseconds: 200));
      await _tap(tester, find.text('Choose')); // rarity
      await _tap(tester, find.text('Epic'));
      await _tap(tester, find.text('Create'));

      // Back on the character form: the new class should be auto-selected.
      await _pumpUntil(tester, find.text('Hero Job'));
      expect(find.text('Hero Job'), findsWidgets, reason: '"+ Add new class" did not auto-select');

      await _tap(tester, find.text('Save'));
      await _pumpUntil(tester, find.text('Test Hero'));
      // Open the character; detail renders without error and shows its class.
      await _tap(tester, find.text('Test Hero'));
      await _pumpUntil(tester, find.text('Hero Job'));
      expect(tester.takeException(), isNull);
    });
  });

  group('diagnostics', () {
    testWidgets('Tools shows "Send logs" and tapping it is safe', (tester) async {
      await _bootTo(tester, '/tools', find.text('Tools'));
      expect(find.text('Send logs'), findsOneWidget);
      await _tap(tester, find.text('Send logs'));
      await tester.pump(const Duration(milliseconds: 500));
      // Under the test harness AppLog isn't initialized, so this shows the 'no log yet'
      // snackbar instead of composing an email — the assertion is that it can't throw.
      expect(tester.takeException(), isNull);
    });

    testWidgets('an error surfaces a one-tap "Send report" prompt', (tester) async {
      await _bootTo(tester, '/characters', find.byType(FloatingActionButton));
      resetSendReportThrottle(); // don't let the 15s window from another test suppress this
      promptSendReport(); // stand in for an error handler firing
      // The prompt is deferred to a post-frame callback, so pump a frame to run it, then
      // another for the snackbar to animate in.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Send report'), findsOneWidget);
      await _tap(tester, find.text('Send report')); // action is safe with no log present
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    });
  });
}
