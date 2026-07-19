import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../domain/formatters.dart';
import '../../domain/stats.dart';
import '../../models/enums.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;
import 'items_widgets.dart';

/// Reference › Items Catalogue (C4/C11). Search + a progressive hierarchy
/// drill-down (one chip tier per chosen level); filtering is hierarchy-aware
/// (a category matches all its descendants).
class ItemsListScreen extends ConsumerStatefulWidget {
  const ItemsListScreen({super.key});

  @override
  ConsumerState<ItemsListScreen> createState() => _ItemsListScreenState();
}

class _ItemsListScreenState extends ConsumerState<ItemsListScreen> {
  String _query = '';
  List<String> _path = []; // chosen type ids, root → deepest

  List<AppSetting> _children(SettingsCache cache, String? parent) =>
      cache.childrenOf(parent).where((n) => n.type == AppSettingType.item_type).toList();

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(itemsProvider).dataOrNull ?? const <Item>[];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final q = _query.trim().toLowerCase();

    // Build the visible drill-down tiers: roots, then each chosen node's children.
    final tiers = <List<AppSetting>>[];
    if (cache != null) {
      tiers.add(_children(cache, null));
      for (final id in _path) {
        final kids = _children(cache, id);
        if (kids.isEmpty) break;
        tiers.add(kids);
      }
    }

    final activeType = _path.isEmpty ? null : _path.last;
    final visible = items.where((it) {
      // Hierarchy-aware match on the primary type OR any cross-branch tag (C11) —
      // tags exist precisely so an item surfaces under a category off its primary
      // branch; filtering on the primary id alone made them do nothing.
      if (activeType != null &&
          cache != null &&
          !cache.itemMatchesType(it.itemTypeId, activeType) &&
          !it.itemTypeTags.any((t) => cache.itemMatchesType(t, activeType))) {
        return false;
      }
      if (q.isNotEmpty && !it.name.toLowerCase().contains(q)) return false;
      return true;
    }).toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    final leafName = activeType == null ? null : cache?.name(activeType);

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => context.push('/reference/item/new'),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const WorldTopBar(backLabel: 'Reference'),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(children: [
              Text('Items', style: AppText.screenTitle),
              const Spacer(),
              GestureDetector(
                onTap: () => context.push('/reference/item-types'),
                behavior: HitTestBehavior.opaque,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(LucideIcons.settings2, size: 14, color: AppColors.textDim),
                  const SizedBox(width: 4),
                  Text('Types', style: AppText.body.copyWith(color: AppColors.textDim)),
                ]),
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DsSearchBar(hint: 'Search items…', icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
          ),
          const SizedBox(height: 10),
          if (cache != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(children: [
                for (var t = 0; t < tiers.length; t++)
                  if (tiers[t].isNotEmpty)
                    filterRow(t == 0 ? 'Type' : '', [
                      if (t == 0) DsFilterChip('All', active: _path.isEmpty, onTap: () => setState(() => _path = [])),
                      for (final n in tiers[t])
                        DsFilterChip(
                          n.name,
                          active: t < _path.length && _path[t] == n.id,
                          onTap: () => setState(() {
                            if (t < _path.length && _path[t] == n.id) {
                              _path = _path.sublist(0, t); // tap active → clear from here down
                            } else {
                              _path = [..._path.sublist(0, t), n.id];
                            }
                          }),
                        ),
                    ]),
              ]),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Text(
              leafName == null ? '${visible.length} item${visible.length == 1 ? '' : 's'}' : '${visible.length} in $leafName',
              style: AppText.meta.copyWith(fontSize: 11),
            ),
          ),
          Expanded(
            child: visible.isEmpty
                ? Center(
                    child: Text(items.isEmpty ? 'No items yet.\nTap + to add one.' : 'No items in this category.',
                        textAlign: TextAlign.center, style: AppText.meta))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    itemCount: visible.length,
                    itemBuilder: (context, i) => _itemRow(cache, visible[i]),
                  ),
          ),
        ]),
      ),
    );
  }

  Widget _itemRow(SettingsCache? cache, Item item) {
    final catColor = itemCategoryColor(cache, item.itemTypeId);
    final rarityColor = hexToColor(cache?.color(item.rarityId)) ?? AppColors.textMuted;
    final rarityName = cache?.name(item.rarityId);
    return EntityRow(
      lead: EntityTile(color: catColor, size: 36, child: Icon(itemTypeIcon(cache, item.itemTypeId), size: 18, color: catColor)),
      title: item.name,
      sub: _summary(cache, item),
      trailing: rarityName == null ? null : RarityBadge(rarityName, color: rarityColor),
      onTap: () => context.push('/reference/item/${item.id}'),
    );
  }

  String _summary(SettingsCache? cache, Item item) {
    final parts = <String>[];
    final anc = cache?.ancestry(item.itemTypeId) ?? const [];
    if (anc.isNotEmpty) parts.add(anc.length > 1 ? '${anc.first.name} · ${anc.last.name}' : anc.first.name);
    final bonus = _bonusSummary(cache, item);
    if (bonus != null) {
      parts.add(bonus);
    } else if (item.duration != null) {
      parts.add(formatDuration(item.duration!));
    } else if (item.effectNote?.isNotEmpty == true) {
      parts.add('effect');
    }
    return parts.join(' · ');
  }

  String? _bonusSummary(SettingsCache? cache, Item item) {
    final bits = <String>[
      for (final e in item.percentBonuses.entries) '${statDefById(cache, e.key)?.short ?? '?'} ${signedPercent(e.value)}%',
      for (final e in item.flatBonuses.entries) '${statDefById(cache, e.key)?.short ?? '?'} ${e.value >= 0 ? '+' : ''}${trimNum(e.value)}',
    ];
    if (bits.isEmpty) return null;
    return bits.take(2).join(' · ');
  }
}
