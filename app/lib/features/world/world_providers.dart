import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/database.dart';
import '../../data/providers.dart';

// Re-export the shared AsyncValue.dataOrNull helper for screens.
export '../../app/riverpod_ext.dart';

final locationsProvider =
    StreamProvider<List<Location>>((ref) => ref.watch(locationRepositoryProvider).watchAll());
final notablePeopleProvider =
    StreamProvider<List<NotablePerson>>((ref) => ref.watch(notablePersonRepositoryProvider).watchAll());

final locationProvider = StreamProvider.family<Location?, String>(
    (ref, id) => ref.watch(locationRepositoryProvider).watchById(id));
final personProvider = StreamProvider.family<NotablePerson?, String>(
    (ref, id) => ref.watch(notablePersonRepositoryProvider).watchById(id));

/// Flatten locations into a depth-ordered tree (roots first, children indented)
/// by walking `parent_id` (C13 — unlimited depth). Each entry is (location, depth).
/// A deleted parent PROMOTES its children to roots (C3 — mirrors the item-type
/// orphan rule in SettingsCache.childrenOf), and a visited guard plus a trailing
/// sweep guarantee every location renders even inside a parent cycle.
List<(Location, int)> locationTree(List<Location> all) {
  final ids = {for (final l in all) l.id};
  final byParent = <String?, List<Location>>{};
  for (final l in all) {
    // Dangling parent id → treat as a root.
    final key = (l.parentId != null && ids.contains(l.parentId)) ? l.parentId : null;
    (byParent[key] ??= []).add(l);
  }
  for (final list in byParent.values) {
    list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  }
  final out = <(Location, int)>[];
  final seen = <String>{};
  void walk(String? parent, int depth) {
    for (final l in byParent[parent] ?? const []) {
      if (!seen.add(l.id)) continue; // cycle guard
      out.add((l, depth));
      walk(l.id, depth + 1);
    }
  }

  walk(null, 0);
  // Cycles have no path from a root — surface their members as roots too.
  for (final l in all) {
    if (!seen.add(l.id)) continue;
    out.add((l, 0));
    walk(l.id, 1);
  }
  return out;
}
