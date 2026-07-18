import 'package:flutter/material.dart' hide Title;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;
import 'reference_widgets.dart';

/// Reference › Titles — browse/search/sort honorifics (stat modifiers, no rarity).
class TitlesListScreen extends ConsumerStatefulWidget {
  const TitlesListScreen({super.key});

  @override
  ConsumerState<TitlesListScreen> createState() => _TitlesListScreenState();
}

class _TitlesListScreenState extends ConsumerState<TitlesListScreen> {
  String _query = '';
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }
  String _sort = 'name'; // name | recent

  @override
  Widget build(BuildContext context) {
    final titles = ref.watch(titlesProvider).dataOrNull ?? const <Title>[];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final q = _query.trim().toLowerCase();
    final filtering = _sort != 'name' || q.isNotEmpty;

    final list = titles.where((t) => q.isEmpty || t.name.toLowerCase().contains(q)).toList()
      ..sort((a, b) => _sort == 'recent'
          ? b.createdAt.compareTo(a.createdAt)
          : a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => context.push('/reference/title/new'),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const WorldTopBar(backLabel: 'Reference'),
          Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 8), child: Text('Titles', style: AppText.screenTitle)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DsSearchBar(
                controller: _search,
                hint: 'Search titles…', icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: filterRow('Sort', [
              DsFilterChip('Name', active: _sort == 'name', onTap: () => setState(() => _sort = 'name')),
              DsFilterChip('Recently added', active: _sort == 'recent', onTap: () => setState(() => _sort = 'recent')),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(children: [
              Text(
                  filtering
                      ? '${list.length} of ${titles.length} titles'
                      : '${titles.length} ${titles.length == 1 ? 'title' : 'titles'}',
                  style: AppText.meta.copyWith(fontSize: 11)),
              const Spacer(),
              if (filtering)
                GestureDetector(
                  onTap: () => setState(() {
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
                ? Center(child: Text('No titles match your search.', style: AppText.meta))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    itemCount: list.length,
                    itemBuilder: (context, i) {
                      final t = list[i];
                      return EntityRow(
                        lead: const SolidIconTile(LucideIcons.crown, color: AppColors.accent, size: 36),
                        title: t.name,
                        sub: titleModifierSummary(cache, t.percentModifiers, t.flatModifiers),
                        onTap: () => context.push('/reference/title/${t.id}'),
                      );
                    },
                  ),
          ),
        ]),
      ),
    );
  }
}
