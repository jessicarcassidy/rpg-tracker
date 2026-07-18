import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/domain/stats.dart';

/// StatDef.short: user-defined stats derive a 3-letter code from the name, or use
/// the custom `abbrev` override when set (C7 stats are user-defined + editable).
void main() {
  StatDef def(String name, [String? abbrev]) => StatDef(id: 'x', name: name, color: Colors.red, abbrevOverride: abbrev);

  group('StatDef.short', () {
    test('auto-derives the first 3 letters, uppercased', () {
      expect(def('Strength').short, 'STR');
      expect(def('Constitution').short, 'CON');
      expect(def('Will').short, 'WIL'); // 4 letters → first 3
      expect(def('Hp').short, 'HP'); // < 3 letters → whole name
    });

    test('custom override wins and is uppercased', () {
      expect(def('Constitution', 'VIT').short, 'VIT');
      expect(def('Mana', 'mp').short, 'MP');
    });

    test('blank/whitespace override falls back to auto-derive', () {
      expect(def('Agility', '').short, 'AGI');
      expect(def('Agility', '   ').short, 'AGI');
    });
  });
}
