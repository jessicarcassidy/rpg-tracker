import 'package:flutter/material.dart' hide Title;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../models/enums.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import 'reference_widgets.dart';

/// One reference category (hub card + add-sheet row). `route` null = not built yet.
typedef _Cat = ({String label, IconData icon, Color color, String sub, String? route, int? count});

/// Ref tab root — a HUB (C16): category launchers + cross-type search + an
/// "Add to Reference" sheet. Classes + Titles are live; the rest land as built.
class ReferenceScreen extends ConsumerStatefulWidget {
  const ReferenceScreen({super.key});

  @override
  ConsumerState<ReferenceScreen> createState() => _ReferenceScreenState();
}

class _ReferenceScreenState extends ConsumerState<ReferenceScreen> {
  String _query = '';

  void _soon(String label) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$label — coming as we build out Reference.')));

  String _abilityCat(AbilityType t) => switch (t) {
        AbilityType.skill => 'Skill',
        AbilityType.spell => 'Spell',
        AbilityType.mechanic => 'Mechanic',
      };

  /// Naive 's'-stripping rendered "Classes" as "Classe".
  String _singular(String label) => switch (label) {
        'Classes' => 'Class',
        'Abilities' => 'Ability',
        _ => label.endsWith('s') ? label.substring(0, label.length - 1) : label,
      };

  Color _catColor(String cat) => switch (cat) {
        'Class' => AppColors.mp,
        'Skill' => AppColors.skill,
        'Spell' => AppColors.spell,
        'Mechanic' => AppColors.danger,
        'Book' => AppColors.locColor,
        'Journal' => AppColors.hp,
        'Item' => AppColors.statEnd,
        _ => AppColors.accent, // Title + others
      };

  @override
  Widget build(BuildContext context) {
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final titles = ref.watch(titlesProvider).dataOrNull ?? const [];
    final abilities = ref.watch(abilitiesProvider).dataOrNull ?? const [];
    final books = ref.watch(booksProvider).dataOrNull ?? const [];
    final journals = ref.watch(journalsProvider).dataOrNull ?? const [];
    final items = ref.watch(itemsProvider).dataOrNull ?? const [];
    final q = _query.trim().toLowerCase();
    int abilityCount(AbilityType t) => abilities.where((a) => a.type == t).length;

    final cats = <_Cat>[
      (label: 'Classes', icon: LucideIcons.bookMarked, color: AppColors.mp, sub: 'Archetypes with stat growth + rarity', route: '/reference/classes', count: classes.length),
      (label: 'Titles', icon: LucideIcons.crown, color: AppColors.accent, sub: 'Honorifics with stat modifiers', route: '/reference/titles', count: titles.length),
      (label: 'Items', icon: LucideIcons.boxes, color: AppColors.statEnd, sub: 'Equipment, consumables, plants, and more', route: '/reference/items', count: items.length),
      (label: 'Skills', icon: LucideIcons.sparkles, color: AppColors.skill, sub: 'Internal abilities and innate powers', route: '/reference/skills', count: abilityCount(AbilityType.skill)),
      (label: 'Spells', icon: LucideIcons.wandSparkles, color: AppColors.spell, sub: 'Cast magic and external powers', route: '/reference/spells', count: abilityCount(AbilityType.spell)),
      (label: 'Mechanics', icon: LucideIcons.zap, color: AppColors.danger, sub: 'Traps & spawners for dungeons', route: '/reference/mechanics', count: abilityCount(AbilityType.mechanic)),
      (label: 'Books', icon: LucideIcons.book, color: AppColors.locColor, sub: 'Series, chapters, and sources', route: '/reference/books', count: books.length),
      (label: 'Journals', icon: LucideIcons.notebookPen, color: AppColors.hp, sub: 'Character journals and entries', route: '/reference/journals', count: journals.length),
    ];

    // Cross-type search (Classes + Titles for now).
    final hits = <({String cat, String name, String route})>[
      for (final c in classes.where((c) => c.name.toLowerCase().contains(q)))
        (cat: 'Class', name: c.name, route: '/reference/class/${c.id}'),
      for (final t in titles.where((t) => t.name.toLowerCase().contains(q)))
        (cat: 'Title', name: t.name, route: '/reference/title/${t.id}'),
      for (final a in abilities.where((a) => a.name.toLowerCase().contains(q)))
        (cat: _abilityCat(a.type), name: a.name, route: '/reference/ability/${a.id}'),
      for (final b in books.where((b) => b.title.toLowerCase().contains(q)))
        (cat: 'Book', name: b.title, route: '/reference/book/${b.id}'),
      for (final j in journals.where((j) => j.title.toLowerCase().contains(q)))
        (cat: 'Journal', name: j.title, route: '/reference/journal/${j.id}'),
      for (final it in items.where((it) => it.name.toLowerCase().contains(q)))
        (cat: 'Item', name: it.name, route: '/reference/item/${it.id}'),
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => _addSheet(context, cats),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 8), child: Text('Reference', style: AppText.screenTitle)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DsSearchBar(
                hint: 'Search all reference data…', icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: q.isEmpty
                ? ListView(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    children: [for (final c in cats) _catCard(context, c)],
                  )
                : (hits.isEmpty
                    ? Center(child: Text('No reference data matches "$_query".', style: AppText.meta))
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text('${hits.length} result${hits.length == 1 ? '' : 's'}', style: AppText.meta.copyWith(fontSize: 11)),
                          ),
                          for (final h in hits)
                            EntityRow(
                              title: h.name,
                              titleBadge: Tag(h.cat, color: _catColor(h.cat), small: true),
                              onTap: () => context.push(h.route),
                            ),
                        ],
                      )),
          ),
        ]),
      ),
    );
  }

  Widget _catCard(BuildContext context, _Cat c) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: AppCard(
          onTap: () => c.route != null ? context.push(c.route!) : _soon(c.label),
          child: Row(children: [
            SolidIconTile(c.icon, color: c.color),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(c.label, style: AppText.cinzel(14, color: AppColors.text)),
                Text(c.sub, style: AppText.sub),
              ]),
            ),
            if (c.count != null)
              Text('${c.count} ${c.label.toLowerCase()}', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent))
            else
              Text('soon', style: AppText.meta.copyWith(fontSize: 10, color: AppColors.textMuted)),
          ]),
        ),
      );

  void _addSheet(BuildContext context, List<_Cat> cats) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text('Add to Reference', style: AppText.cinzel(17, color: AppColors.accent)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text('What would you like to create?', style: AppText.sub),
          ),
          for (final c in cats)
            InkWell(
              onTap: () {
                Navigator.pop(ctx);
                switch (c.label) {
                  case 'Classes':
                    context.push('/reference/class/new');
                  case 'Titles':
                    context.push('/reference/title/new');
                  case 'Items':
                    context.push('/reference/item/new');
                  case 'Skills':
                    context.push('/reference/ability/new?type=skill');
                  case 'Spells':
                    context.push('/reference/ability/new?type=spell');
                  case 'Mechanics':
                    context.push('/reference/ability/new?type=mechanic');
                  case 'Books':
                    context.push('/reference/book/new');
                  case 'Journals':
                    context.push('/reference/journal/new');
                  default:
                    _soon(c.label);
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(children: [
                  SolidIconTile(c.icon, color: c.color, size: 36),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                      Text(_singular(c.label), style: AppText.cinzel(14, color: AppColors.text)),
                      Text(c.sub, style: AppText.sub),
                    ]),
                  ),
                  const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.textMuted),
                ]),
              ),
            ),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }
}
