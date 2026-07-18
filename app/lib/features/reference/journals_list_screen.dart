import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar, personColor;
import 'journal_widgets.dart';

/// Reference › Journals — character journals (M:N), each a book of entries (C16).
class JournalsListScreen extends ConsumerStatefulWidget {
  const JournalsListScreen({super.key});

  @override
  ConsumerState<JournalsListScreen> createState() => _JournalsListScreenState();
}

class _JournalsListScreenState extends ConsumerState<JournalsListScreen> {
  String _query = '';
  String? _char; // character id; null = All

  @override
  Widget build(BuildContext context) {
    final journals = ref.watch(journalsProvider).dataOrNull ?? const [];
    final characters = ref.watch(charactersProvider).dataOrNull ?? const [];
    final entries = ref.watch(journalEntriesProvider).dataOrNull ?? const [];
    final q = _query.trim().toLowerCase();
    final filtering = _query.isNotEmpty || _char != null;

    String nameOf(String id) => characters.firstWhereOrNull((c) => c.id == id)?.name ?? '(missing)';
    int entryCount(String jid) => entries.where((e) => e.journalId == jid).length;

    // Characters that own at least one journal (for the filter row).
    final charIds = {for (final j in journals) ...j.characterIds}.toList()
      ..sort((a, b) => nameOf(a).toLowerCase().compareTo(nameOf(b).toLowerCase()));

    final visible = journals.where((j) {
      if (_char != null && !j.characterIds.contains(_char)) return false;
      if (q.isNotEmpty && !j.title.toLowerCase().contains(q) && !j.characterIds.any((id) => nameOf(id).toLowerCase().contains(q))) {
        return false;
      }
      return true;
    }).toList()
      ..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => context.push('/reference/journal/new'),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const WorldTopBar(backLabel: 'Reference'),
          Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 8), child: Text('Journals', style: AppText.screenTitle)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DsSearchBar(hint: 'Search journals…', icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
          ),
          const SizedBox(height: 12),
          if (charIds.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: filterRow('Char', [
                DsFilterChip('All', active: _char == null, onTap: () => setState(() => _char = null)),
                for (final id in charIds) DsFilterChip(firstName(nameOf(id)), active: _char == id, onTap: () => setState(() => _char = id)),
              ]),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(children: [
              Text('${visible.length} journal${visible.length == 1 ? '' : 's'}', style: AppText.meta.copyWith(fontSize: 11)),
              const Spacer(),
              if (filtering)
                GestureDetector(
                  onTap: () => setState(() {
                    _char = null;
                    _query = '';
                  }),
                  child: Text('Clear filters', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent)),
                ),
            ]),
          ),
          Expanded(
            child: visible.isEmpty
                ? Center(child: Text('No journals match these filters.', style: AppText.meta))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    itemCount: visible.length,
                    itemBuilder: (context, i) => _journalCard(context, visible[i], nameOf, entryCount(visible[i].id)),
                  ),
          ),
        ]),
      ),
    );
  }

  Widget _journalCard(BuildContext context, Journal j, String Function(String) nameOf, int count) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: AppCard(
          onTap: () => context.push('/reference/journal/${j.id}'),
          child: Row(children: [
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: AppColors.tint(AppColors.accent, 0.15), borderRadius: BorderRadius.circular(AppRadius.sm)),
              child: const Icon(LucideIcons.notebookPen, size: 18, color: AppColors.accent),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Row(children: [
                  Expanded(child: Text(j.title, style: AppText.cinzel(14, color: AppColors.text), maxLines: 1, overflow: TextOverflow.ellipsis)),
                  const SizedBox(width: 8),
                  Text('$count ${count == 1 ? 'entry' : 'entries'}', style: AppText.meta.copyWith(fontSize: 10)),
                ]),
                if (j.characterIds.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Wrap(spacing: 5, runSpacing: 5, children: [
                      for (final id in j.characterIds) authorTag(firstName(nameOf(id)), personColor(id)),
                    ]),
                  ),
              ]),
            ),
          ]),
        ),
      );
}
