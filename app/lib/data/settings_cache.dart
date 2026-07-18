import '../models/enums.dart';
import 'local/database.dart';

/// The in-memory `app_settings` cache (C6) — the ONE resolver for every
/// rarity/material/type/species/... lookup, so nothing does a per-render query.
/// Built once at startup from all rows and rebuilt on any settings write (the
/// invalidate-on-write rule). Also owns the hierarchy-aware `item_type` tree
/// walk (C11). Entities store IDs; this turns them into names/colors/breadcrumbs.
class SettingsCache {
  SettingsCache(List<AppSetting> rows) {
    _index(rows);
  }

  /// Empty cache (before the first load) — resolvers no-op safely.
  SettingsCache.empty();

  final Map<String, AppSetting> _byId = {};
  final Map<AppSettingType, List<AppSetting>> _byType = {};

  void _index(List<AppSetting> rows) {
    _byId.clear();
    _byType.clear();
    final sorted = [...rows]..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    for (final r in sorted) {
      _byId[r.id] = r;
      (_byType[r.type] ??= []).add(r);
    }
  }

  // --- basic resolution ---

  AppSetting? byId(String? id) => id == null ? null : _byId[id];

  /// Rows of a type, in `sort_order`.
  List<AppSetting> ofType(AppSettingType type) => _byType[type] ?? const [];

  /// Display name for an entity's stored id (null-safe — returns null on a miss
  /// so callers can render "(missing)" rather than crash on an orphan, C3).
  String? name(String? id) => byId(id)?.name;

  /// Rarity color for an id (only rarities carry one).
  String? color(String? id) => byId(id)?.color;

  // --- item_type tree (C11) ---

  /// Direct children of an `item_type` node (or the roots when [parentId] null).
  /// Roots include ORPHANS — nodes whose parent was deleted (C3: dangling refs
  /// must degrade gracefully, so a deleted parent promotes its children).
  List<AppSetting> childrenOf(String? parentId) => parentId == null
      ? ofType(AppSettingType.item_type).where((s) => s.parentId == null || !_byId.containsKey(s.parentId)).toList()
      : ofType(AppSettingType.item_type).where((s) => s.parentId == parentId).toList();

  /// Ancestry root→leaf, INCLUSIVE, by walking `parent_id`. Cycle-guarded.
  /// Ancestry is derived, never stored (C11), so re-parenting updates paths free.
  List<AppSetting> ancestry(String id) {
    final out = <AppSetting>[];
    final seen = <String>{};
    var cur = _byId[id];
    while (cur != null && seen.add(cur.id)) {
      out.add(cur);
      cur = cur.parentId == null ? null : _byId[cur.parentId!];
    }
    return out.reversed.toList();
  }

  /// Arrow-separated breadcrumb, e.g. "Weapon › Sword › Greatsword" (C11).
  String breadcrumb(String id, {String separator = ' › '}) {
    final path = ancestry(id);
    // A non-resolving id (deleted type) must read "(missing)" per C3, not "" —
    // an empty breadcrumb rendered as a blank pill / no label at call sites.
    return path.isEmpty ? '(missing)' : path.map((s) => s.name).join(separator);
  }

  /// Every descendant id of a node (exclusive of itself) — powers hierarchy-aware
  /// filtering, where matching a category matches all its descendants (C11).
  Set<String> descendantIds(String id) {
    final out = <String>{};
    void walk(String parentId) {
      for (final child in childrenOf(parentId)) {
        if (out.add(child.id)) walk(child.id);
      }
    }

    walk(id);
    return out;
  }

  /// Hierarchy-aware match (C11): is [itemTypeId] the same as [filterTypeId] or a
  /// descendant of it? So filtering "Weapon" also matches a "Greatsword" item.
  bool itemMatchesType(String itemTypeId, String filterTypeId) =>
      itemTypeId == filterTypeId || descendantIds(filterTypeId).contains(itemTypeId);
}
