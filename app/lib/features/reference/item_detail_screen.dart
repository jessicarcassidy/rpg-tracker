import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../domain/formatters.dart';
import '../../domain/stats.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_providers.dart' show locationsProvider;
import '../world/world_widgets.dart' show WorldTopBar;
import 'items_widgets.dart';

/// Reference › Item Detail — read-only. Every section renders only when it has a
/// value (C11); the type path collapses to "Top · Leaf" and taps open the full
/// breadcrumb. "Equipped by / found in" is a reverse lookup over characters +
/// location loot.
class ItemDetailScreen extends ConsumerStatefulWidget {
  const ItemDetailScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends ConsumerState<ItemDetailScreen> {
  bool _typeExpanded = false;

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(itemsProvider).dataOrNull ?? const <Item>[];
    final item = items.firstWhereOrNull((i) => i.id == widget.id);
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final chars = ref.watch(charactersProvider).dataOrNull ?? const [];
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final locations = ref.watch(locationsProvider).dataOrNull ?? const [];
    final booksAsync = ref.watch(booksProvider);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: item == null
            ? Center(child: Text('Item not found.', style: AppText.meta))
            : _body(context, item, cache, chars, classes, locations, booksAsync),
      ),
    );
  }

  Widget _body(BuildContext context, Item item, SettingsCache? cache, List<Character> chars, List<RpgClass> classes,
      List<Location> locations, AsyncValue<List<Book>> booksAsync) {
    final rarityColor = hexToColor(cache?.color(item.rarityId)) ?? AppColors.textMuted;
    final rarityName = cache?.name(item.rarityId);
    final catColor = itemCategoryColor(cache, item.itemTypeId);
    final ancestry = cache?.ancestry(item.itemTypeId) ?? const [];
    final catName = ancestry.isEmpty ? null : ancestry.first.name;

    final equippedBy = chars.where((c) => c.equippedItems.contains(item.id)).toList();
    final foundIn = locations.where((l) => l.loot.any((e) => e.itemRef == item.id)).toList();

    final bookTitle = resolveBookTitle(booksAsync, item.introducedIn?.bookId);
    final introText = [?bookTitle, ?item.introducedIn?.chapter].join(' · ');
    // C11: redundant tags are allowed but DE-DUPED at display — drop repeats and
    // any tag already on the primary type's ancestry path.
    final ancestryIds = {for (final a in ancestry) a.id};
    final tags = {...item.itemTypeTags}.where((t) => !ancestryIds.contains(t)).toList();

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      WorldTopBar(backLabel: 'Items', onEdit: () => context.push('/reference/item/${item.id}/edit')),
      Expanded(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
          children: [
            Text(item.name, style: AppText.cinzel(20, color: AppColors.accent)),
            const SizedBox(height: 6),
            Row(children: [
              if (rarityName != null) ...[RarityBadge(rarityName, color: rarityColor), const SizedBox(width: 8)],
              if (catName != null) Text(catName, style: AppText.sub.copyWith(color: catColor, fontWeight: FontWeight.w600)),
            ]),

            // ---- type breadcrumb (collapsed Top · Leaf, tap to expand) ----
            if (ancestry.isNotEmpty) ...[
              const SizedBox(height: 14),
              _typeCard(cache, item, ancestry, catColor),
            ] else ...[
              // Primary type deleted (C3): show "(missing type)" rather than
              // dropping the card, as the type-manager's delete dialog promises.
              const SizedBox(height: 14),
              AppCard(
                compact: true,
                child: Row(children: [
                  const EntityTile(color: AppColors.textMuted, child: Icon(LucideIcons.helpCircle, size: 18, color: AppColors.textMuted)),
                  const SizedBox(width: 10),
                  Text('(missing type)', style: AppText.body.copyWith(color: AppColors.textMuted)),
                ]),
              ),
            ],

            if (tags.isNotEmpty) ...[
              _label('Tags'),
              Wrap(spacing: 6, runSpacing: 6, children: [
                for (final t in tags) _tagPill(cache?.breadcrumb(t) ?? '?'),
              ]),
            ],

            if (item.materialId != null) ...[
              _label('Material'),
              _infoRow('Crafted from', cache?.name(item.materialId) ?? '?', AppColors.text),
            ],

            if (item.duration != null) ...[
              _label('Duration'),
              _infoRow('Effect lasts', formatDuration(item.duration!), AppColors.hp),
            ],

            if (item.effectNote?.isNotEmpty == true) ...[
              _label('Effect'),
              AppCard(child: Text(item.effectNote!, style: AppText.sub.copyWith(color: AppColors.textDim, height: 1.5))),
            ],

            if (item.percentBonuses.isNotEmpty || item.flatBonuses.isNotEmpty) ...[
              _label('Bonuses'),
              if (item.percentBonuses.isNotEmpty) ...[
                _subLabel('Percent (applied first)'),
                _chips(cache, item.percentBonuses, pct: true),
              ],
              if (item.flatBonuses.isNotEmpty) ...[
                if (item.percentBonuses.isNotEmpty) const SizedBox(height: 8),
                _subLabel('Flat'),
                _chips(cache, item.flatBonuses, pct: false),
              ],
            ],

            if (item.description?.isNotEmpty == true) ...[
              _label('Description'),
              AppCard(child: Text('"${item.description}"', style: AppText.sub.copyWith(color: AppColors.textDim, height: 1.5))),
            ],
            if (introText.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                // A deleted book still renders '(missing book)' (C3); a still-loading
                // catalog shows the chapter alone. Gated on non-empty so a book-only
                // ref never flashes a bare 'Introduced in:' before the catalog loads.
                child: IntroPill('Introduced in: $introText'),
              ),

            if (equippedBy.isNotEmpty || foundIn.isNotEmpty) ...[
              _label('Equipped by / found in (${equippedBy.length + foundIn.length})'),
              for (final c in equippedBy)
                EntityRow(
                  lead: Avatar(c.name.isNotEmpty ? c.name.substring(0, 1).toUpperCase() : '?', color: rarityColor, size: AvatarSize.sm),
                  title: c.name,
                  sub: ['Equipped', ?classes.firstWhereOrNull((cl) => cl.id == c.classId)?.name, 'T${c.currentTier} Lvl ${c.level}'].join(' · '),
                  onTap: () => context.push('/characters/${c.id}'),
                ),
              for (final l in foundIn)
                EntityRow(
                  lead: EntityTile(color: AppColors.locColor, child: const Icon(LucideIcons.mapPin, size: 18, color: AppColors.locColor)),
                  title: l.name,
                  sub: ['Found in', ?cache?.name(l.locationTypeId)].join(' · '),
                  onTap: () => context.push('/world/location/${l.id}'),
                ),
            ],
          ],
        ),
      ),
    ]);
  }

  Widget _typeCard(SettingsCache? cache, Item item, List<AppSetting> ancestry, Color catColor) {
    final expandable = ancestry.length > 2;
    final collapsed = '${ancestry.first.name} · ${ancestry.last.name}';
    return AppCard(
      compact: true,
      onTap: expandable ? () => setState(() => _typeExpanded = !_typeExpanded) : null,
      child: Row(children: [
        EntityTile(color: catColor, child: Icon(itemTypeIcon(cache, item.itemTypeId), size: 18, color: catColor)),
        const SizedBox(width: 10),
        Expanded(
          child: (_typeExpanded || !expandable)
              ? _fullPath(ancestry, catColor)
              : Text(collapsed, style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
        ),
        if (expandable)
          Icon(_typeExpanded ? LucideIcons.chevronUp : LucideIcons.chevronDown, size: 16, color: AppColors.textMuted),
      ]),
    );
  }

  Widget _fullPath(List<AppSetting> segs, Color leafColor) => Text.rich(TextSpan(children: [
        for (var i = 0; i < segs.length; i++) ...[
          if (i > 0) const TextSpan(text: '  ›  ', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
          TextSpan(
            text: segs[i].name,
            style: TextStyle(
              fontSize: 13,
              color: i == segs.length - 1 ? AppColors.text : AppColors.textDim,
              fontWeight: i == segs.length - 1 ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ],
      ]));

  Widget _chips(SettingsCache? cache, Map<String, double> bonuses, {required bool pct}) => Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final e in bonuses.entries)
            Builder(builder: (_) {
              final def = statDefById(cache, e.key);
              final color = def?.color ?? AppColors.text;
              final val = pct ? '${trimNum(e.value * 100)}%' : trimNum(e.value);
              final sign = e.value >= 0 ? '+' : '';
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(color: AppColors.tint(color, 0.15), borderRadius: BorderRadius.circular(AppRadius.tag)),
                child: Text('${def?.short ?? '?'} $sign$val',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color)),
              );
            }),
        ],
      );

  Widget _infoRow(String label, String value, Color valueColor) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: AppCard(
          compact: true,
          child: Row(children: [
            Expanded(child: Text(label, style: AppText.sub)),
            Text(value, style: AppText.body.copyWith(color: valueColor, fontWeight: FontWeight.w600)),
          ]),
        ),
      );

  Widget _tagPill(String label) => DashedBorder(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          child: Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textDim)),
        ),
      );

  Widget _label(String t) => Padding(padding: const EdgeInsets.only(top: 18, bottom: 8), child: SectionLabel(t));

  Widget _subLabel(String t) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(t, style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 0.5)),
      );
}
