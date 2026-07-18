import 'package:collection/collection.dart';
import 'package:flutter/material.dart' hide Title;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../domain/stats.dart';
import '../../domain/formatters.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';

/// Read-only frozen character view for one snapshot (C10 — immutable). Renders
/// from `snapshot_data` (calculated stats, gear, abilities) as it was at capture.
class SnapshotDetailScreen extends ConsumerWidget {
  const SnapshotDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(snapshotsProvider);
    final snap = async.dataOrNull?.firstWhereOrNull((s) => s.id == id);
    if (async.isLoading && snap == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (snap == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Snapshot not found.', style: AppText.meta)));
    }

    final characters = ref.watch(charactersProvider).dataOrNull ?? const [];
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final titles = ref.watch(titlesProvider).dataOrNull ?? const [];
    final items = ref.watch(itemsProvider).dataOrNull ?? const [];
    final abilities = ref.watch(abilitiesProvider).dataOrNull ?? const [];
    final books = ref.watch(booksProvider).dataOrNull ?? const [];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final data = snap.snapshotData;

    final charName = characters.firstWhereOrNull((c) => c.id == snap.characterId)?.name ?? '(unknown)';
    final cls = classes.firstWhereOrNull((c) => c.id == snap.classId);
    final rarity = cls == null ? null : cache?.name(cls.rarityId);
    // Frozen record (C10): render every captured title id — a deleted one as
    // '(missing title)' rather than vanishing from history.
    final titleNames = data.titleIds.map((tid) => titles.firstWhereOrNull((t) => t.id == tid)?.name ?? '(missing title)').toList();
    final bookTitle = snap.bookId == null ? null : (books.firstWhereOrNull((b) => b.id == snap.bookId)?.title ?? '(missing book)');

    final abilityById = {for (final a in abilities) a.id: a};
    final skills = data.abilities.where((a) => abilityById[a.abilityId]?.type == AbilityType.skill).toList();
    final spells = data.abilities.where((a) => abilityById[a.abilityId]?.type == AbilityType.spell).toList();
    final mechanics = data.abilities.where((a) => abilityById[a.abilityId]?.type == AbilityType.mechanic).toList();
    // The snapshot is the immutable record (C10): every stored ref renders even
    // if the catalog row was deleted since (C3) — missing gear keeps a row.
    final missingAbilities = data.abilities.where((a) => abilityById[a.abilityId] == null).toList();
    final gear = data.equippedItems.map((iid) => items.firstWhereOrNull((i) => i.id == iid)).toList();
    final calc = data.calculatedStats;

    final tierBadge = snap.type == SnapshotType.tier_completion;
    final badgeColor = tierBadge ? AppColors.hp : AppColors.spell;

    return Scaffold(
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
                  Text('Snapshots', style: AppText.body.copyWith(color: AppColors.textDim)),
                ]),
              ),
              TextButton(onPressed: () => _delete(context, ref, snap), child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
            child: Text(snap.name?.isNotEmpty == true ? snap.name! : (tierBadge ? 'Tier ${snap.tier} completed' : 'Snapshot'), style: AppText.cinzel(16, color: AppColors.accent)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: AppColors.tint(badgeColor, 0.15), borderRadius: BorderRadius.circular(AppRadius.tag)),
                child: Text(tierBadge ? 'Tier completion' : 'Manual', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: badgeColor)),
              ),
              const SizedBox(width: 8),
              Text(DateFormat('MMMM d, y').format(DateTime.fromMillisecondsSinceEpoch(snap.createdAt)), style: AppText.sub),
              const Spacer(),
              const Icon(LucideIcons.lock, size: 11, color: AppColors.textMuted),
              const SizedBox(width: 4),
              Text('Frozen', style: AppText.meta.copyWith(fontSize: 10)),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              children: [
                AppCard(
                  compact: true,
                  child: Row(spacing: 12, children: [
                    TierRing(tier: snap.tier),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                        Text('$charName · ${cls?.name ?? '(class)'}${rarity != null ? ' ($rarity)' : ''} · Lvl ${snap.level}',
                            style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
                        if (titleNames.isNotEmpty)
                          Padding(padding: const EdgeInsets.only(top: 2), child: Text('Title: ${titleNames.join(', ')}', style: AppText.sub)),
                        if (bookTitle != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(color: AppColors.tint(AppColors.accent, 0.14), borderRadius: BorderRadius.circular(20)),
                              child: Row(mainAxisSize: MainAxisSize.min, children: [
                                const Icon(LucideIcons.book, size: 10, color: AppColors.accent),
                                const SizedBox(width: 4),
                                Flexible(child: Text('$bookTitle${snap.chapter != null ? ' · ${snap.chapter}' : ''}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.accent))),
                              ]),
                            ),
                          ),
                      ]),
                    ),
                  ]),
                ),
                _label('Stats at time of snapshot'),
                StatGrid(cells: statCellsFrozen(cache, calc), total: calc.total),
                if (gear.isNotEmpty) ...[
                  _label('Equipment at time (${gear.length})'),
                  for (final g in gear) _gearRow(g, cache),
                ],
                if (skills.isNotEmpty) ...[
                  _label('Skills (${skills.length})', trailing: const Tag('internal', color: AppColors.skill, small: true)),
                  for (final a in skills) _abilityCard(a, abilityById[a.abilityId]),
                ],
                if (spells.isNotEmpty) ...[
                  _label('Spells (${spells.length})', trailing: const Tag('cast', color: AppColors.spell, small: true)),
                  for (final a in spells) _abilityCard(a, abilityById[a.abilityId]),
                ],
                if (mechanics.isNotEmpty) ...[
                  _label('Mechanics (${mechanics.length})', trailing: const Tag('environmental', color: AppColors.danger, small: true)),
                  for (final a in mechanics) _abilityCard(a, abilityById[a.abilityId]),
                ],
                if (missingAbilities.isNotEmpty) ...[
                  _label('Missing abilities (${missingAbilities.length})',
                      trailing: const Tag('deleted from Reference', color: AppColors.textMuted, small: true)),
                  for (final a in missingAbilities) _abilityCard(a, null),
                ],
                if (snap.notes?.isNotEmpty == true) ...[
                  _label('Notes'),
                  AppCard(child: Text('"${snap.notes}"', style: AppText.sub.copyWith(color: AppColors.textDim, height: 1.5))),
                ],
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _label(String text, {Widget? trailing}) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 8),
        child: SectionLabel(text, trailing: trailing),
      );

  Widget _gearRow(Item? item, SettingsCache? cache) {
    if (item == null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: AppCard(
          compact: true,
          child: Row(children: [
            Expanded(child: Text('(missing item)', style: AppText.body.copyWith(color: AppColors.textMuted))),
            Text('deleted from Items', style: AppText.meta.copyWith(fontSize: 10)),
          ]),
        ),
      );
    }
    final rarityColor = hexToColor(cache?.color(item.rarityId)) ?? AppColors.textMuted;
    final rarityName = cache?.name(item.rarityId);
    final type = cache?.breadcrumb(item.itemTypeId);
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: AppCard(
        compact: true,
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text(item.name, style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
              if (type != null && type.isNotEmpty) Text(type, style: AppText.sub),
            ]),
          ),
          if (rarityName != null) RarityBadge(rarityName, color: rarityColor),
        ]),
      ),
    );
  }

  Widget _abilityCard(AssignedAbility assigned, Ability? ability) {
    final cost = effectiveCost(assigned.costOverride, ability?.baseRequirements.cost);
    final passive = ability?.activation == Activation.passive;
    final kindColor = switch (ability?.type) {
      AbilityType.spell => AppColors.spell,
      AbilityType.mechanic => AppColors.danger,
      _ => AppColors.skill,
    };
    final costStr = costSummary(cost);
    final metaChildren = <Widget>[
      if (passive) Tag(ability!.toggleable ? 'Passive · toggleable' : 'Passive', color: kindColor, small: true),
      if (costStr != null) Text(costStr, style: AppText.meta),
    ];
    return AbilityCard(
      name: ability?.name ?? '(missing ability)',
      kind: abilityKindOf(ability?.type ?? AbilityType.skill),
      nameTrailing: Tag('Lv ${assigned.level}', color: AppColors.textMuted, small: true),
      meta: metaChildren.isEmpty ? null : Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: metaChildren),
    );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref, Snapshot snap) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Delete this snapshot?', style: AppText.name),
        content: Text('Snapshots are permanent records. This cannot be undone.', style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(snapshotRepositoryProvider).deleteById(snap.id);
    if (context.mounted) context.pop();
  }
}
