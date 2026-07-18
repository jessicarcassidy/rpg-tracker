// Edge-case suite — stresses the app's deliberate weak points: no DB foreign
// keys (C3, dangling refs must render "(missing)"-safe), user-defined lookups
// that can be deleted while referenced, blank-start validation guards, and
// extreme inputs. Run:
//   flutter test integration_test/edge_cases_test.dart -d <device>
// Uninstall first for a clean barebones seed. Tests run in order and share the
// one database (unique names per test).
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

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
  await tester.pump(const Duration(milliseconds: 700)); // settle the route transition
}

Future<void> _tap(WidgetTester tester, Finder f) async {
  await _pumpUntil(tester, f);
  await tester.tap(f.first, warnIfMissed: false);
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pump(const Duration(milliseconds: 350));
}

/// enterText + drop the keyboard — on the shorter iOS sim the keyboard hides
/// (and un-builds, in lazy lists) the fields below, breaking subsequent taps.
Future<void> _enterText(WidgetTester tester, Finder f, String text) async {
  await tester.enterText(f, text);
  await tester.pump(const Duration(milliseconds: 150));
  FocusManager.instance.primaryFocus?.unfocus();
  await tester.pump(const Duration(milliseconds: 350));
}

Future<void> _createClass(WidgetTester tester, String name, {String rarity = 'Rare'}) async {
  await _bootTo(tester, '/reference/classes', find.byType(FloatingActionButton));
  await _tap(tester, find.byType(FloatingActionButton));
  await _pumpUntil(tester, find.text('New class'));
  await _enterText(tester, find.byType(TextField).first, name);
  await _tap(tester, find.text('Choose'));
  await _tap(tester, find.text(rarity));
  await _tap(tester, find.text('Create'));
  await _pumpUntil(tester, find.text(name));
}

Future<void> _createItem(WidgetTester tester, String name) async {
  await _bootTo(tester, '/reference/items', find.byType(FloatingActionButton));
  await _tap(tester, find.byType(FloatingActionButton));
  await _pumpUntil(tester, find.text('New item'));
  await _enterText(tester, find.byType(TextField).first, name);
  await _tap(tester, find.text('Choose a type'));
  // Scope to the sheet — find.text also matches TextField contents, so an item
  // NAME containing "Sword" would otherwise swallow this tap (learned the hard way).
  await _pumpUntil(tester, find.byType(BottomSheet));
  await _tap(tester, find.descendant(of: find.byType(BottomSheet), matching: find.textContaining('Sword')));
  await _tap(tester, find.text('Save'));
  await _pumpUntil(tester, find.text(name));
}

/// Create a character; [className] must already exist. Optionally equips an item.
Future<void> _createCharacter(WidgetTester tester, String name, String className, {String? equip}) async {
  await _bootTo(tester, '/characters', find.byType(FloatingActionButton));
  await _tap(tester, find.byType(FloatingActionButton));
  await _pumpUntil(tester, find.text('New character'));
  await _enterText(tester, find.byType(TextField).first, name);
  await _tap(tester, find.text('Choose').first); // Class picker (first Choose in the tree)
  await _tap(tester, find.text(className));
  if (equip != null) {
    // Below the fold on shorter screens (lazy ListView) — scroll it into build range.
    await tester.scrollUntilVisible(find.text('+ Add equipment'), 300, scrollable: find.byType(Scrollable).first);
    await tester.pump(const Duration(milliseconds: 250));
    await _tap(tester, find.text('+ Add equipment'));
    await _tap(tester, find.text(equip));
  }
  await _tap(tester, find.text('Save'));
  await _pumpUntil(tester, find.text(name));
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('validation guards', () {
    testWidgets('a character cannot be saved without a name', (tester) async {
      await _bootTo(tester, '/characters', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New character'));
      await _tap(tester, find.text('Save'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('New character'), findsOneWidget, reason: 'form should stay open (toast, no save)');
      expect(tester.takeException(), isNull);
    });

    testWidgets('an item cannot be saved without a primary type', (tester) async {
      await _bootTo(tester, '/reference/items', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New item'));
      await _enterText(tester, find.byType(TextField).first, 'Typeless Thing');
      await _tap(tester, find.text('Save'));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('New item'), findsOneWidget, reason: 'form should stay open (toast, no save)');
      expect(tester.takeException(), isNull);
    });
  });

  group('odd inputs', () {
    testWidgets('duplicate class names do not break the class picker', (tester) async {
      await _createClass(tester, 'Twin');
      await _createClass(tester, 'Twin'); // same name again
      await _bootTo(tester, '/characters', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New character'));
      await _tap(tester, find.text('Choose').first);
      await _tap(tester, find.text('Twin')); // two identical options — picking must not crash
      expect(tester.takeException(), isNull);
      await _tap(tester, find.text('Cancel'));
    });

    testWidgets('tier 0 and level 999 render without crashing', (tester) async {
      await _bootTo(tester, '/characters', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New character'));
      await _enterText(tester, find.byType(TextField).at(0), 'Extremis');
      await _enterText(tester, find.byType(TextField).at(1), '0'); // tier
      await _enterText(tester, find.byType(TextField).at(2), '999'); // level
      await _tap(tester, find.text('Choose').first);
      await _tap(tester, find.text('Twin'));
      await _tap(tester, find.text('Save'));
      await _pumpUntil(tester, find.text('Extremis'));
      await _tap(tester, find.text('Extremis')); // open detail
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull, reason: 'tier 0 / level 999 crashed a widget');
    });

    testWidgets('a very long item name renders without overflow errors', (tester) async {
      const longName = 'Extremely Grandiose Ceremonial Greatsword of the Everlasting Twilight Bastion';
      await _createItem(tester, longName);
      await _tap(tester, find.textContaining('Extremely Grandiose')); // open detail
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull, reason: 'long name overflowed (RenderFlex)');
    });

    testWidgets('a search with no matches shows the empty state', (tester) async {
      await _bootTo(tester, '/reference/items', find.byType(TextField));
      await tester.enterText(find.byType(TextField).first, 'zzzqqxx');
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.textContaining('No items'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('dangling references (C3 — no DB foreign keys)', () {
    testWidgets('deleting a class in use leaves the character rendering safely', (tester) async {
      await _createClass(tester, 'Doomed Class');
      await _createCharacter(tester, 'Orphan Hero', 'Doomed Class');
      // Delete the class via its detail → edit → delete.
      await _bootTo(tester, '/reference/classes', find.text('Doomed Class'));
      await _tap(tester, find.text('Doomed Class'));
      await _tap(tester, find.text('Edit'));
      await _pumpUntil(tester, find.text('Delete class'));
      await _tap(tester, find.text('Delete class'));
      await _tap(tester, find.text('Delete')); // confirm dialog
      // The character list and detail must survive the dangling class id.
      await _bootTo(tester, '/characters', find.text('Orphan Hero'));
      await _tap(tester, find.text('Orphan Hero'));
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull, reason: 'character with a deleted class crashed');
    });

    testWidgets('deleting an equipped item leaves the character rendering safely', (tester) async {
      await _createItem(tester, 'Doomed Blade');
      await _createCharacter(tester, 'Gear Hero', 'Twin', equip: 'Doomed Blade');
      // Delete the item via detail → Edit → Delete item.
      await _bootTo(tester, '/reference/items', find.text('Doomed Blade'));
      await _tap(tester, find.text('Doomed Blade'));
      await _tap(tester, find.text('Edit'));
      await _pumpUntil(tester, find.byType(ListView));
      await tester.scrollUntilVisible(find.text('Delete item'), 400, scrollable: find.byType(Scrollable).first);
      await _tap(tester, find.text('Delete item'));
      await _tap(tester, find.text('Delete')); // confirm dialog
      await _bootTo(tester, '/characters', find.text('Gear Hero'));
      await _tap(tester, find.text('Gear Hero'));
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull, reason: 'character with a deleted equipped item crashed');
    });

    testWidgets('deleting a stat leaves title modifiers on a "(stat)" fallback', (tester) async {
      // Title with a +10% Will modifier.
      await _bootTo(tester, '/reference/titles', find.byType(FloatingActionButton));
      await _tap(tester, find.byType(FloatingActionButton));
      await _pumpUntil(tester, find.text('New title'));
      await _enterText(tester, find.byType(TextField).at(0), 'Willful');
      await _tap(tester, find.text('+ Add modifier'));
      await _tap(tester, find.text('Strength')); // row's stat picker (defaults to first stat)
      await _tap(tester, find.text('Will'));
      await _enterText(tester, find.byType(TextField).at(1), '10'); // the row's value field
      await _tap(tester, find.text('Create'));
      await _pumpUntil(tester, find.text('Willful'));
      // Delete the Will stat (4th row → 4th delete icon) in Manage lists.
      // Managed-list deletes now CONFIRM (audit fix) — accept the dialog.
      await _bootTo(tester, '/tools/lists', find.text('Will'));
      await _tap(tester, find.byIcon(LucideIcons.x).at(3));
      await _tap(tester, find.text('Delete')); // confirm dialog (with usage count)
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Will'), findsNothing);
      // Title list + detail render with the fallback, no crash.
      await _bootTo(tester, '/reference/titles', find.text('Willful'));
      await _tap(tester, find.text('Willful'));
      await _pumpUntil(tester, find.text('(stat)'));
      expect(tester.takeException(), isNull);
    });

    testWidgets('deleting a parent item type promotes children and keeps the catalogue safe', (tester) async {
      await _createItem(tester, 'Orphan Sword');
      // Delete "Weapon" (first row → first delete icon) in the type manager.
      await _bootTo(tester, '/reference/item-types', find.text('Weapon'));
      await _tap(tester, find.byIcon(LucideIcons.x).first);
      await _tap(tester, find.text('Delete')); // confirm dialog
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Sword'), findsWidgets, reason: 'child should survive as a root');
      // Catalogue still renders the item under the promoted root.
      await _bootTo(tester, '/reference/items', find.text('Orphan Sword'));
      expect(find.text('Sword'), findsWidgets); // now a root filter chip
      await _tap(tester, find.text('Orphan Sword'));
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull);
    });

    testWidgets('deleting a rarity in use leaves the class rendering safely', (tester) async {
      await _createClass(tester, 'Rarityless', rarity: 'Epic');
      // Delete "Epic" (4th rarity row → 4th delete icon) — confirm the dialog.
      await _bootTo(tester, '/tools/lists?type=rarity', find.text('Epic'));
      await _tap(tester, find.byIcon(LucideIcons.x).at(3));
      await _tap(tester, find.text('Delete')); // confirm dialog (with usage count)
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Epic'), findsNothing);
      await _bootTo(tester, '/reference/classes', find.text('Rarityless'));
      await _tap(tester, find.text('Rarityless'));
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull, reason: 'class with a deleted rarity crashed');
    });
  });
}
