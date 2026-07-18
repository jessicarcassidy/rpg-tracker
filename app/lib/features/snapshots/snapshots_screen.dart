import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../domain/stats.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;
import 'save_snapshot_sheet.dart';

/// Snaps tab — the filterable snapshots browser (C10). When [characterId] is
/// set, it's a pushed drill-down scoped to one character (from "History ›").
class SnapshotsScreen extends ConsumerStatefulWidget {
  const SnapshotsScreen({super.key, this.characterId});

  final String? characterId;

  @override
  ConsumerState<SnapshotsScreen> createState() => _SnapshotsScreenState();
}

class _SnapshotsScreenState extends ConsumerState<SnapshotsScreen> {
  String _query = '';
  SnapshotType? _type; // null = All
  String? _char; // character id; null = All
  String? _book; // book id, or '' = No book; null = All
  String _sort = 'Newest';

  bool get _scoped => widget.characterId != null;

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(snapshotsProvider).dataOrNull ?? const [];
    final characters = ref.watch(charactersProvider).dataOrNull ?? const [];
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final books = ref.watch(booksProvider).dataOrNull ?? const [];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final q = _query.trim().toLowerCase();

    String charName(String id) => characters.firstWhereOrNull((c) => c.id == id)?.name ?? '(missing)';
    String? bookTitle(String? id) => books.firstWhereOrNull((b) => b.id == id)?.title;
    String meta(Snapshot s) {
      final cls = classes.firstWhereOrNull((c) => c.id == s.classId);
      final rarity = cls == null ? null : cache?.name(cls.rarityId);
      final clsStr = cls == null ? '' : '${cls.name}${rarity != null ? ' ($rarity)' : ''} · ';
      return '${charName(s.characterId)} · ${clsStr}T${s.tier} Lvl ${s.level}';
    }

    final scopeChar = _scoped ? widget.characterId : _char;
    final visible = all.where((s) {
      if (scopeChar != null && s.characterId != scopeChar) return false;
      if (_type != null && s.type != _type) return false;
      if (_book != null && (_book!.isEmpty ? s.bookId != null : s.bookId != _book)) return false;
      if (q.isNotEmpty && !('${s.name ?? ''} ${s.notes ?? ''} ${charName(s.characterId)}'.toLowerCase().contains(q))) return false;
      return true;
    }).toList()
      ..sort((a, b) => switch (_sort) {
            'Oldest' => a.createdAt.compareTo(b.createdAt),
            'Character' => charName(a.characterId).toLowerCase() != charName(b.characterId).toLowerCase()
                ? charName(a.characterId).toLowerCase().compareTo(charName(b.characterId).toLowerCase())
                : b.createdAt.compareTo(a.createdAt),
            _ => b.createdAt.compareTo(a.createdAt), // Newest
          });

    final charIds = {for (final s in all) s.characterId}.toList()
      ..sort((a, b) => charName(a).toLowerCase().compareTo(charName(b).toLowerCase()));
    final bookIds = {for (final s in all) s.bookId}.whereType<String>().toList();
    final filtering = _query.isNotEmpty || _type != null || _char != null || _book != null || _sort != 'Newest';

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => _startSave(characters),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (_scoped) ...[
            const WorldTopBar(backLabel: 'Character'),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text('${charName(widget.characterId!)}’s snapshots', style: AppText.screenTitle),
            ),
          ] else
            Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 8), child: Text('Snapshots', style: AppText.screenTitle)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DsSearchBar(hint: 'Search by name, notes, character…', icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(children: [
              filterRow('Type', [
                DsFilterChip('All', active: _type == null, onTap: () => setState(() => _type = null)),
                DsFilterChip('Tier', active: _type == SnapshotType.tier_completion, onTap: () => setState(() => _type = SnapshotType.tier_completion)),
                DsFilterChip('Manual', active: _type == SnapshotType.manual, onTap: () => setState(() => _type = SnapshotType.manual)),
              ]),
              if (!_scoped && charIds.length > 1)
                filterRow('Char', [
                  DsFilterChip('All', active: _char == null, onTap: () => setState(() => _char = null)),
                  for (final id in charIds) DsFilterChip(charName(id).split(' ').first, active: _char == id, onTap: () => setState(() => _char = id)),
                ]),
              if (bookIds.isNotEmpty)
                filterRow('Book', [
                  DsFilterChip('All', active: _book == null, onTap: () => setState(() => _book = null)),
                  DsFilterChip('No book', active: _book == '', onTap: () => setState(() => _book = '')),
                  for (final id in bookIds) DsFilterChip(bookTitle(id) ?? '?', active: _book == id, onTap: () => setState(() => _book = id)),
                ]),
              filterRow('Sort', [
                for (final s in ['Newest', 'Oldest', 'Character'])
                  DsFilterChip(s, active: _sort == s, onTap: () => setState(() => _sort = s)),
              ]),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(children: [
              Text('${visible.length} snapshot${visible.length == 1 ? '' : 's'}', style: AppText.meta.copyWith(fontSize: 11)),
              const Spacer(),
              if (filtering)
                GestureDetector(
                  onTap: () => setState(() {
                    _type = null;
                    _char = null;
                    _book = null;
                    _sort = 'Newest';
                    _query = '';
                  }),
                  child: Text('Clear filters', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent)),
                ),
            ]),
          ),
          Expanded(
            child: visible.isEmpty
                ? Center(child: Text(all.isEmpty ? 'No snapshots yet.\nSave one from a character.' : 'No snapshots match these filters.', textAlign: TextAlign.center, style: AppText.meta))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    itemCount: visible.length,
                    itemBuilder: (context, i) => _card(context, visible[i], meta(visible[i]), bookTitle(visible[i].bookId), cache),
                  ),
          ),
        ]),
      ),
    );
  }

  Widget _card(BuildContext context, Snapshot s, String meta, String? book, SettingsCache? cache) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: AppCard(
          onTap: () => context.push('/snapshots/${s.id}'),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Row(children: [
              _typeBadge(s.type),
              const Spacer(),
              Text(DateFormat('MMM d').format(DateTime.fromMillisecondsSinceEpoch(s.createdAt)), style: AppText.meta.copyWith(fontSize: 10)),
            ]),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(s.name?.isNotEmpty == true ? s.name! : (s.type == SnapshotType.tier_completion ? 'Tier ${s.tier} completed' : 'Snapshot'),
                  style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
            ),
            Padding(padding: const EdgeInsets.only(top: 2), child: Text(meta, style: AppText.meta.copyWith(fontSize: 10))),
            if (book != null) Padding(padding: const EdgeInsets.only(top: 5), child: _bookPill(book, s.chapter)),
            Padding(padding: const EdgeInsets.only(top: 5), child: _statLine(s.snapshotData.calculatedStats, cache)),
          ]),
        ),
      );

  // Frozen cells (C10): render the CAPTURED stats, not the live list — a stat
  // added after capture must not appear as a phantom 0 on old snapshot cards.
  Widget _statLine(StatBlock st, SettingsCache? cache) => Wrap(
      spacing: 10, runSpacing: 2, children: [for (final c in statCellsFrozen(cache, st)) _stat(c.label, c.value, c.color)]);

  Widget _stat(String k, int v, Color c) => Text('$k $v', style: TextStyle(fontSize: 10, color: c, fontWeight: FontWeight.w600));

  Widget _typeBadge(SnapshotType t) {
    final tier = t == SnapshotType.tier_completion;
    final color = tier ? AppColors.hp : AppColors.spell;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: AppColors.tint(color, 0.15), borderRadius: BorderRadius.circular(AppRadius.tag)),
      child: Text(tier ? 'Tier completion' : 'Manual', style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: color)),
    );
  }

  Widget _bookPill(String book, String? chapter) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(color: AppColors.tint(AppColors.accent, 0.14), borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(LucideIcons.book, size: 10, color: AppColors.accent),
          const SizedBox(width: 4),
          Text(chapter != null ? '$book · $chapter' : book, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.accent)),
        ]),
      );

  Future<void> _startSave(List<Character> characters) async {
    if (_scoped) {
      final c = characters.firstWhereOrNull((c) => c.id == widget.characterId);
      if (c != null) await showSaveSnapshotSheet(context, ref, c);
      return;
    }
    if (characters.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Create a character first.')));
      return;
    }
    final picked = await showModalBottomSheet<Character>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(padding: const EdgeInsets.fromLTRB(16, 16, 16, 8), child: Text('Snapshot which character?', style: AppText.cinzel(16, color: AppColors.accent))),
          for (final c in characters)
            ListTile(
              leading: Avatar(c.name.isEmpty ? '?' : c.name.characters.first, size: AvatarSize.sm),
              title: Text(c.name, style: AppText.body),
              onTap: () => Navigator.pop(ctx, c),
            ),
          const SizedBox(height: 8),
        ]),
      ),
    );
    if (picked != null && mounted) await showSaveSnapshotSheet(context, ref, picked);
  }
}
