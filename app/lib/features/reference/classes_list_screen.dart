import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../models/enums.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;
import 'reference_widgets.dart';

/// Reference › Classes — browse/search/filter classes. Search → RARITY / SORT
/// filter rows → count → rows → FAB (C UI convention).
class ClassesListScreen extends ConsumerStatefulWidget {
  const ClassesListScreen({super.key});

  @override
  ConsumerState<ClassesListScreen> createState() => _ClassesListScreenState();
}

class _ClassesListScreenState extends ConsumerState<ClassesListScreen> {
  String _query = '';
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }
  String? _rarityFilter; // rarity id
  String _sort = 'name'; // name | rarity

  @override
  Widget build(BuildContext context) {
    final classes = ref.watch(classesProvider).dataOrNull ?? const <RpgClass>[];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final rarities = cache?.ofType(AppSettingType.rarity) ?? const [];
    final rarityOrder = {for (var i = 0; i < rarities.length; i++) rarities[i].id: i};
    final q = _query.trim().toLowerCase();
    final filtering = _rarityFilter != null || _sort != 'name' || q.isNotEmpty;

    final list = classes.where((c) {
      if (_rarityFilter != null && c.rarityId != _rarityFilter) return false;
      if (q.isNotEmpty && !c.name.toLowerCase().contains(q)) return false;
      return true;
    }).toList()
      ..sort((a, b) => _sort == 'rarity'
          ? (rarityOrder[b.rarityId] ?? 0).compareTo(rarityOrder[a.rarityId] ?? 0)
          : a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => context.push('/reference/class/new'),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const WorldTopBar(backLabel: 'Reference'),
          Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 8), child: Text('Classes', style: AppText.screenTitle)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DsSearchBar(
                controller: _search,
                hint: 'Search classes…', icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (rarities.isNotEmpty)
                filterRow('Rarity', [
                  DsFilterChip('All', active: _rarityFilter == null, onTap: () => setState(() => _rarityFilter = null)),
                  for (final r in rarities)
                    DsFilterChip(r.name, active: _rarityFilter == r.id, onTap: () => setState(() => _rarityFilter = r.id)),
                ]),
              filterRow('Sort', [
                DsFilterChip('Name', active: _sort == 'name', onTap: () => setState(() => _sort = 'name')),
                DsFilterChip('Rarity', active: _sort == 'rarity', onTap: () => setState(() => _sort = 'rarity')),
              ]),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(children: [
              Text(
                filtering
                    ? '${list.length} of ${classes.length} classes'
                    : '${classes.length} ${classes.length == 1 ? 'class' : 'classes'}',
                style: AppText.meta.copyWith(fontSize: 11),
              ),
              const Spacer(),
              if (filtering)
                GestureDetector(
                  onTap: () => setState(() {
                    _rarityFilter = null;
                    _sort = 'name';
                    _query = '';
                    _search.clear();
                  }),
                  child: Text('Clear filters', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent)),
                ),
            ]),
          ),
          Expanded(
            child: list.isEmpty
                ? Center(child: Text('No classes match these filters.', style: AppText.meta))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final c = list[i];
                      final rc = hexToColor(cache?.color(c.rarityId)) ?? AppColors.accentDim;
                      final rname = cache?.name(c.rarityId);
                      final total = c.statGrowth.total;
                      return EntityRow(
                        lead: const SolidIconTile(LucideIcons.bookMarked, color: AppColors.mp, size: 36),
                        title: c.name,
                        titleBadge: rname != null ? Tag(rname, color: rc, small: true) : null,
                        sub: '+$total/lvl total growth',
                        onTap: () => context.push('/reference/class/${c.id}'),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }
}
