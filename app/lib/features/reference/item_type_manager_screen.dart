import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../app/riverpod_ext.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/repositories.dart';
import '../../data/settings_cache.dart';
import '../../models/enums.dart';
import 'icon_picker.dart';
import 'items_widgets.dart';
import 'type_tree_picker.dart';

/// Reference › Item types — the tree manager (C11). Add roots/children, rename,
/// reorder within siblings, assign a Lucide icon (Option B), delete. Deleting a
/// node with children promotes them to roots (no data lost).
class ItemTypeManagerScreen extends ConsumerStatefulWidget {
  const ItemTypeManagerScreen({super.key});

  @override
  ConsumerState<ItemTypeManagerScreen> createState() => _ItemTypeManagerScreenState();
}

class _ItemTypeManagerScreenState extends ConsumerState<ItemTypeManagerScreen> {
  static const _uuid = Uuid();

  Repository<AppSetting> get _repo => ref.read(appSettingRepositoryProvider);
  int get _now => DateTime.now().millisecondsSinceEpoch;

  int _nextSort(Iterable<AppSetting> siblings) =>
      siblings.isEmpty ? 0 : siblings.map((n) => n.sortOrder).reduce((a, b) => a > b ? a : b) + 1;

  Future<void> _addRoot() async {
    final roots = ref.read(settingsCacheProvider).dataOrNull?.childrenOf(null).where((n) => n.type == AppSettingType.item_type) ?? const <AppSetting>[];
    await _create(null, _nextSort(roots));
  }

  Future<void> _addChild(AppSetting parent) async {
    final kids = ref.read(settingsCacheProvider).dataOrNull?.childrenOf(parent.id) ?? const <AppSetting>[];
    await _create(parent.id, _nextSort(kids));
  }

  Future<void> _create(String? parentId, int sort) async {
    await _repo.upsert(AppSettingsCompanion.insert(
      id: _uuid.v4(),
      type: AppSettingType.item_type,
      name: 'New type',
      parentId: Value(parentId),
      sortOrder: Value(sort),
      createdAt: _now,
      updatedAt: _now,
    ));
  }

  // Buffered rename, committed on done/tap-outside (a write per keystroke
  // persisted every prefix — clearing a field could strand a 1-char name).
  final _pendingNames = <String, String>{};

  void _bufferRename(AppSetting s, String v) => _pendingNames[s.id] = v;

  Future<void> _commitRename(AppSetting s) async {
    final v = _pendingNames.remove(s.id);
    if (v == null) return;
    final name = v.trim();
    // Re-read first: upsert is insertOrReplace, so committing the name from a
    // stale build-time row would revert a just-changed icon/sortOrder on the row.
    final fresh = await _repo.getById(s.id) ?? s;
    if (name.isEmpty || name == fresh.name) return;
    await _repo.upsert(fresh.copyWith(name: name, updatedAt: _now));
  }

  /// Persist a buffered rename for [s] and return the fresh row — icon/reorder
  /// copyWith a build-time row, so writing without flushing reverts a just-typed
  /// rename (onTapOutside commits on pointer-down, the action wrote on pointer-up).
  Future<AppSetting> _flushAndRefresh(AppSetting s) async {
    await _commitRename(s);
    return await _repo.getById(s.id) ?? s;
  }

  void _flushAllPending() {
    // Capture the repo before the async gap (runs on pop; ref.read post-dispose throws).
    final repo = _repo;
    for (final id in _pendingNames.keys.toList()) {
      final v = _pendingNames.remove(id);
      repo.getById(id).then((row) {
        if (row == null || v == null) return;
        final name = v.trim();
        if (name.isEmpty || name == row.name) return;
        repo.upsert(row.copyWith(name: name, updatedAt: _now));
      });
    }
  }

  Future<void> _pickIcon(AppSetting s) async {
    final picked = await showIconPickerSheet(context, selected: s.icon);
    if (picked == null) return; // dismissed
    final fresh = await _flushAndRefresh(s);
    await _repo.upsert(fresh.copyWith(icon: Value(picked.isEmpty ? null : picked), updatedAt: _now));
  }

  Future<void> _move(List<AppSetting> siblings, AppSetting node, int dir) async {
    final i = siblings.indexWhere((n) => n.id == node.id);
    final j = i + dir;
    if (j < 0 || j >= siblings.length) return;
    for (final n in siblings) {
      await _commitRename(n);
    }
    final byId = {for (final r in await _repo.getAll()) r.id: r};
    // Contiguous rewrite across the sibling set — value-swaps no-op on ties.
    final next = [for (final n in siblings) byId[n.id] ?? n];
    next.insert(j, next.removeAt(i));
    for (var k = 0; k < next.length; k++) {
      if (next[k].sortOrder != k) await _repo.upsert(next[k].copyWith(sortOrder: k, updatedAt: _now));
    }
  }

  Future<void> _delete(AppSetting s, bool hasKids) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Delete ${s.name}?', style: AppText.name),
        content: Text(
            hasKids
                ? 'Its sub-types become top-level types, and items using it will show "(missing)". This cannot be undone.'
                : 'Items using this type will show "(missing)". This cannot be undone.',
            style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    // Actually reparent children to the root (as the dialog promises) — the read
    // path only *displays* orphans as roots; leaving their parentId pointing at
    // the deleted row broke sibling/reorder (they'd reorder within a phantom
    // group). Resequence them after the existing roots so sort orders don't tie.
    final cache = ref.read(settingsCacheProvider).dataOrNull;
    final kids = cache?.childrenOf(s.id).where((n) => n.type == AppSettingType.item_type).toList() ?? const [];
    if (kids.isNotEmpty) {
      final roots = cache?.childrenOf(null).where((n) => n.type == AppSettingType.item_type) ?? const <AppSetting>[];
      var sort = _nextSort(roots);
      for (final k in kids) {
        // Re-read before reparenting: upsert is insertOrReplace, so a stale cache
        // row would clobber concurrent edits (same reason _move/_pickIcon re-read).
        final fresh = await _repo.getById(k.id) ?? k;
        await _repo.upsert(fresh.copyWith(parentId: const Value(null), sortOrder: sort++, updatedAt: _now));
      }
    }
    await _repo.deleteById(s.id);
  }

  @override
  Widget build(BuildContext context) {
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final rows = cache == null ? const <({AppSetting node, int depth})>[] : flattenItemTypes(cache);

    return PopScope(
      onPopInvokedWithResult: (didPop, _) => _flushAllPending(),
      child: Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              TextButton(
                onPressed: () => context.pop(),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(LucideIcons.chevronLeft, size: 16, color: AppColors.textDim),
                  Text('Back', style: AppText.body.copyWith(color: AppColors.textDim)),
                ]),
              ),
              Text('Item types', style: AppText.screenTitle),
              TextButton(onPressed: () => context.pop(), child: Text('Done', style: AppText.body.copyWith(color: AppColors.accent))),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text('${rows.length} type${rows.length == 1 ? '' : 's'} · tap the icon tile to set a symbol', style: AppText.meta.copyWith(fontSize: 11)),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              children: [
                for (final r in rows) _row(cache!, r.node, r.depth),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: _addRoot,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
                    child: Text('+ Add top-level type', style: AppText.body.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
        ]),
      ),
      ),
    );
  }

  Widget _row(SettingsCache cache, AppSetting s, int depth) {
    final siblings = [...cache.childrenOf(s.parentId).where((n) => n.type == AppSettingType.item_type)]
      ..sort((a, b) => a.sortOrder != b.sortOrder ? a.sortOrder.compareTo(b.sortOrder) : a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    final idx = siblings.indexWhere((n) => n.id == s.id);
    final hasKids = cache.childrenOf(s.id).any((n) => n.type == AppSettingType.item_type);
    return Container(
      margin: EdgeInsets.only(left: depth * 18.0, bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
      child: Row(children: [
        GestureDetector(
          onTap: () => _pickIcon(s),
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(color: AppColors.tint(AppColors.accent, 0.14), borderRadius: BorderRadius.circular(8)),
            child: Icon(itemTypeIcon(cache, s.id), size: 17, color: AppColors.accent),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextFormField(
            key: ValueKey('nm${s.id}'),
            initialValue: s.name,
            onChanged: (v) => _bufferRename(s, v),
            onFieldSubmitted: (_) => _commitRename(s),
            onTapOutside: (_) {
              _commitRename(s);
              FocusManager.instance.primaryFocus?.unfocus();
            },
            cursorColor: AppColors.accent,
            style: AppText.body.copyWith(fontWeight: FontWeight.w600),
            decoration: const InputDecoration(isDense: true, border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 8)),
          ),
        ),
        _btn(LucideIcons.chevronUp, idx > 0 ? AppColors.textMuted : AppColors.hairline, idx > 0 ? () => _move(siblings, s, -1) : null),
        _btn(LucideIcons.chevronDown, idx < siblings.length - 1 ? AppColors.textMuted : AppColors.hairline,
            idx < siblings.length - 1 ? () => _move(siblings, s, 1) : null),
        _btn(LucideIcons.plus, AppColors.accent, () => _addChild(s)),
        _btn(LucideIcons.x, AppColors.danger, () => _delete(s, hasKids)),
      ]),
    );
  }

  Widget _btn(IconData icon, Color color, VoidCallback? onTap) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 6), child: Icon(icon, size: 16, color: color)),
      );
}
