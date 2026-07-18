import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../domain/formatters.dart';
import '../../domain/stat_engine.dart';
import '../../models/ability_cost.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/ability_card.dart' show AbilityKind;

// Re-export the shared AsyncValue.dataOrNull helper so screens importing this
// file keep working.
export '../../app/riverpod_ext.dart';

// --- reactive reads (feature-scoped; promoted to shared providers in M5) ---

final charactersProvider =
    StreamProvider<List<Character>>((ref) => ref.watch(characterRepositoryProvider).watchAll());
final classesProvider =
    StreamProvider<List<RpgClass>>((ref) => ref.watch(classRepositoryProvider).watchAll());
final titlesProvider = StreamProvider<List<Title>>((ref) => ref.watch(titleRepositoryProvider).watchAll());
final itemsProvider = StreamProvider<List<Item>>((ref) => ref.watch(itemRepositoryProvider).watchAll());
final abilitiesProvider =
    StreamProvider<List<Ability>>((ref) => ref.watch(abilityRepositoryProvider).watchAll());
final booksProvider = StreamProvider<List<Book>>((ref) => ref.watch(bookRepositoryProvider).watchAll());
final journalsProvider = StreamProvider<List<Journal>>((ref) => ref.watch(journalRepositoryProvider).watchAll());
final journalEntriesProvider =
    StreamProvider<List<JournalEntry>>((ref) => ref.watch(journalEntryRepositoryProvider).watchAll());
final snapshotsProvider =
    StreamProvider<List<Snapshot>>((ref) => ref.watch(snapshotRepositoryProvider).watchAll());
final notesProvider = StreamProvider<List<Note>>((ref) => ref.watch(noteRepositoryProvider).watchAll());

final characterProvider = StreamProvider.family<Character?, String>(
    (ref, id) => ref.watch(characterRepositoryProvider).watchById(id));

// --- stat calculation (C7) over the loaded rows ---

/// Final stats via the engine: base + growth×(level−1) → ×Σ% → +Σflat, summing all
/// titles + all equipped gear (C7). Missing refs contribute nothing.
StatBlock computeCharacterStats({
  required Character character,
  required List<RpgClass> classes,
  required List<Title> titles,
  required List<Item> items,
  StatEngine engine = const StatEngine(),
}) {
  RpgClass? cls;
  for (final c in classes) {
    if (c.id == character.classId) {
      cls = c;
      break;
    }
  }
  final charTitles = titles.where((t) => character.titleIds.contains(t.id)).toList();
  final gear = items.where((i) => character.equippedItems.contains(i.id)).toList();

  return engine.calculate(
    base: character.baseStats,
    growth: cls?.statGrowth ?? const StatBlock(),
    level: character.level,
    percentMods: StatEngine.mergeMods([
      for (final t in charTitles) t.percentModifiers,
      for (final g in gear) g.percentBonuses,
    ]),
    flatMods: StatEngine.mergeMods([
      for (final t in charTitles) t.flatModifiers,
      for (final g in gear) g.flatBonuses,
    ]),
  );
}

// --- display helpers ---

int statTotal(StatBlock s) => s.total;

AbilityKind abilityKindOf(AbilityType t) => switch (t) {
      AbilityType.skill => AbilityKind.skill,
      AbilityType.spell => AbilityKind.spell,
      AbilityType.mechanic => AbilityKind.mechanic,
    };

/// A short cost line for an ability card, e.g. "Mana 15", "Stamina 5 / sec · CD
/// 30 sec", "Placement 200 · Upkeep 10 / day". Null when there's no cost.
String? costSummary(AbilityCost? cost) {
  String comp(String label, CostComponent c) =>
      c.mode == CostMode.recurring && c.interval != null
          ? '$label ${c.amount} ${formatInterval(c.interval!)}'
          : '$label ${c.amount}';

  final parts = switch (cost) {
    null => const <String>[],
    UnknownCost() => const ['(unknown cost)'],
    SkillSpellCost(:final mana, :final stamina, :final cooldown) => [
        if (mana != null) comp('Mana', mana),
        if (stamina != null) comp('Stamina', stamina),
        if (cooldown != null) 'CD ${formatDuration(cooldown)}',
      ],
    TrapCost(:final placement, :final upkeep, :final cooldown) => [
        'Placement $placement',
        'Upkeep ${upkeep.amount} ${formatInterval(upkeep.interval)}',
        if (cooldown != null) 'CD ${formatDuration(cooldown)}',
      ],
    SpawnerCost(:final levels, :final upkeepInterval, :final cooldown) => [
        'Levels 1–${levels.length}',
        if (levels.isNotEmpty) 'Upkeep ${levels.first.upkeep} ${formatInterval(upkeepInterval)}',
        if (cooldown != null) 'CD ${formatDuration(cooldown)}',
      ],
  };

  return parts.isEmpty ? null : parts.join(' · ');
}
