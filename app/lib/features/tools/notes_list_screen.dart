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
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;

/// Tools › Notes — freeform notes, optionally tied to a book/chapter (C16).
class NotesListScreen extends ConsumerStatefulWidget {
  const NotesListScreen({super.key});

  @override
  ConsumerState<NotesListScreen> createState() => _NotesListScreenState();
}

class _NotesListScreenState extends ConsumerState<NotesListScreen> {
  String _query = '';
  bool _generalOnly = false;
  String? _book; // book id; null = All

  @override
  Widget build(BuildContext context) {
    final notes = ref.watch(notesProvider).dataOrNull ?? const [];
    final books = ref.watch(booksProvider).dataOrNull ?? const [];
    final q = _query.trim().toLowerCase();
    String? bookTitle(String? id) => books.firstWhereOrNull((b) => b.id == id)?.title;

    final visible = notes.where((n) {
      if (_generalOnly && n.bookId != null) return false;
      if (_book != null && n.bookId != _book) return false;
      if (q.isNotEmpty && !('${n.title ?? ''} ${n.body}'.toLowerCase().contains(q))) return false;
      return true;
    }).toList()
      ..sort((a, b) {
        if ((a.date == null) != (b.date == null)) return a.date == null ? 1 : -1; // dated first
        if (a.date != null && b.date != null) return b.date!.compareTo(a.date!); // newest
        return b.createdAt.compareTo(a.createdAt);
      });

    final bookIds = {for (final n in notes) n.bookId}.whereType<String>().toList();
    final filtering = _query.isNotEmpty || _generalOnly || _book != null;

    return Scaffold(
      backgroundColor: AppColors.bg,
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bg,
        onPressed: () => context.push('/tools/note/new'),
        child: const Icon(LucideIcons.plus),
      ),
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const WorldTopBar(backLabel: 'Tools'),
          Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 8), child: Text('Notes', style: AppText.screenTitle)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DsSearchBar(hint: 'Search notes…', icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(children: [
              filterRow('Scope', [
                DsFilterChip('All', active: !_generalOnly, onTap: () => setState(() => _generalOnly = false)),
                DsFilterChip('General', active: _generalOnly, onTap: () => setState(() {
                      _generalOnly = true;
                      _book = null;
                    })),
              ]),
              if (bookIds.isNotEmpty && !_generalOnly)
                filterRow('Book', [
                  DsFilterChip('All', active: _book == null, onTap: () => setState(() => _book = null)),
                  for (final id in bookIds) DsFilterChip(bookTitle(id) ?? '?', active: _book == id, onTap: () => setState(() => _book = id)),
                ]),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(children: [
              Text('${visible.length} note${visible.length == 1 ? '' : 's'}', style: AppText.meta.copyWith(fontSize: 11)),
              const Spacer(),
              if (filtering)
                GestureDetector(
                  onTap: () => setState(() {
                    _generalOnly = false;
                    _book = null;
                    _query = '';
                  }),
                  child: Text('Clear filters', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent)),
                ),
            ]),
          ),
          Expanded(
            child: visible.isEmpty
                ? Center(child: Text(notes.isEmpty ? 'No notes yet.\nTap + to jot one down.' : 'No notes match these filters.', textAlign: TextAlign.center, style: AppText.meta))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                    itemCount: visible.length,
                    itemBuilder: (context, i) => _noteCard(context, visible[i], bookTitle(visible[i].bookId)),
                  ),
          ),
        ]),
      ),
    );
  }

  Widget _noteCard(BuildContext context, Note n, String? book) {
    final hasTitle = n.title?.trim().isNotEmpty == true;
    final snippet = hasTitle
        ? n.title!
        : (n.body.trim().isEmpty ? 'Untitled note' : (n.body.trim().length > 60 ? '${n.body.trim().substring(0, 60)}…' : n.body.trim()));
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        onTap: () => context.push('/tools/note/${n.id}'),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Text(snippet,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.body.copyWith(
                    fontWeight: FontWeight.w600,
                    fontStyle: hasTitle ? FontStyle.normal : FontStyle.italic,
                    color: hasTitle ? AppColors.text : AppColors.textDim,
                  )),
            ),
            if (n.date != null) ...[
              const SizedBox(width: 8),
              Text(DateFormat('MMM d').format(n.date!), style: AppText.meta.copyWith(fontSize: 10)),
            ],
          ]),
          if (book != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(color: AppColors.tint(AppColors.locColor, 0.15), borderRadius: BorderRadius.circular(AppRadius.pill)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(LucideIcons.book, size: 11, color: AppColors.locColor),
                  const SizedBox(width: 5),
                  Text('$book${n.chapter != null ? ' · ${n.chapter}' : ''}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.locColor)),
                ]),
              ),
            ),
        ]),
      ),
    );
  }
}
