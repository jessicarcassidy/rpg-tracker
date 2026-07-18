import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../models/enums.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;

/// Reference › Skills / Spells / Mechanics — one screen, filtered by [type]
/// (they share layout; only labels/colours/filters differ, C9).
class AbilitiesListScreen extends ConsumerStatefulWidget {
  const AbilitiesListScreen({super.key, required this.type});

  final AbilityType type;

  @override
  ConsumerState<AbilitiesListScreen> createState() => _AbilitiesListScreenState();
}

class _AbilitiesListScreenState extends ConsumerState<AbilitiesListScreen> {
  String _query = '';
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }
  String? _classFilter; // skill/spell
  MechanicSubtype? _subtypeFilter; // mechanic

  ({String title, String tag, Color color, String hint}) get _meta => switch (widget.type) {
        AbilityType.skill => (title: 'Skills', tag: 'internal', color: AppColors.skill, hint: 'Search skills…'),
        AbilityType.spell => (title: 'Spells', tag: 'cast', color: AppColors.spell, hint: 'Search spells…'),
        AbilityType.mechanic => (title: 'Mechanics', tag: 'environmental', color: AppColors.danger, hint: 'Search mechanics…'),
      };

  @override
  Widget build(BuildContext context) {
    final m = _meta;
    final all = (ref.watch(abilitiesProvider).dataOrNull ?? const <Ability>[]).where((a) => a.type == widget.type).toList();
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final q = _query.trim().toLowerCase();
    final isMech = widget.type == AbilityType.mechanic;
    final filtering = _query.isNotEmpty || _classFilter != null || _subtypeFilter != null;

    final list = all.where((a) {
      if (q.isNotEmpty && !a.name.toLowerCase().contains(q)) return false;
      if (_classFilter != null && a.classIds.isNotEmpty && !a.classIds.contains(_classFilter)) return false;
      if (_subtypeFilter != null && a.mechanicSubtype != _subtypeFilter) return false;
      return true;
    }).toList()
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => context.push('/reference/ability/new?type=${widget.type.name}'),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const WorldTopBar(backLabel: 'Reference'),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(children: [
              Text(m.title, style: AppText.screenTitle),
              const SizedBox(width: 8),
              Tag(m.tag, color: m.color, small: true),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DsSearchBar(controller: _search, hint: m.hint, icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: isMech
                ? filterRow('Type', [
                    DsFilterChip('All', active: _subtypeFilter == null, onTap: () => setState(() => _subtypeFilter = null)),
                    DsFilterChip('Trap', active: _subtypeFilter == MechanicSubtype.trap, onTap: () => setState(() => _subtypeFilter = MechanicSubtype.trap)),
                    DsFilterChip('Spawner', active: _subtypeFilter == MechanicSubtype.spawner, onTap: () => setState(() => _subtypeFilter = MechanicSubtype.spawner)),
                  ])
                : filterRow('Class', [
                    DsFilterChip('All', active: _classFilter == null, onTap: () => setState(() => _classFilter = null)),
                    for (final c in classes)
                      DsFilterChip(c.name, active: _classFilter == c.id, onTap: () => setState(() => _classFilter = c.id)),
                  ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(children: [
              Text(filtering ? '${list.length} of ${all.length} ${m.title.toLowerCase()}' : '${all.length} ${m.title.toLowerCase()}',
                  style: AppText.meta.copyWith(fontSize: 11)),
              const Spacer(),
              if (filtering)
                GestureDetector(
                  onTap: () => setState(() {
                    _classFilter = null;
                    _subtypeFilter = null;
                    _query = '';
                    _search.clear();
                  }),
                  child: Text('Clear filters', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent)),
                ),
            ]),
          ),
          Expanded(
            child: list.isEmpty
                ? Center(child: Text('No ${m.title.toLowerCase()} match these filters.', style: AppText.meta))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    itemCount: list.length,
                    itemBuilder: (context, i) => _row(context, list[i], m.color),
                  ),
          ),
        ]),
      ),
    );
  }

  Widget _row(BuildContext context, Ability a, Color color) {
    final passive = a.activation == Activation.passive;
    final cost = costSummary(a.baseRequirements.cost);
    return AbilityCard(
      name: a.name,
      kind: abilityKindOf(a.type),
      onTap: () => context.push('/reference/ability/${a.id}'),
      meta: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        if (a.description != null) Text('"${a.description}"', style: AppText.sub, maxLines: 2, overflow: TextOverflow.ellipsis),
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
            if (passive) Tag(a.toggleable ? 'Passive · toggleable' : 'Passive', color: color, small: true),
            if (a.mechanicSubtype != null) Tag(a.mechanicSubtype!.name, color: AppColors.danger, small: true),
            if (cost != null) Text(cost, style: AppText.meta),
          ]),
        ),
      ]),
    );
  }
}
