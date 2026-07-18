import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar, personColor;
import 'journal_widgets.dart';

/// Reference › Journal detail — the journal's ordered entries (aged-paper cards).
/// Page number is DERIVED from position (C16), preserved through filtering.
class JournalDetailScreen extends ConsumerStatefulWidget {
  const JournalDetailScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<JournalDetailScreen> createState() => _JournalDetailScreenState();
}

class _JournalDetailScreenState extends ConsumerState<JournalDetailScreen> {
  String _query = '';
  String? _author; // author key (id or name); null = All
  String? _book; // book id; null = All

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(journalsProvider);
    final journal = async.dataOrNull?.firstWhereOrNull((j) => j.id == widget.id);
    if (async.isLoading && journal == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (journal == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Journal not found.', style: AppText.meta)));
    }

    final characters = ref.watch(charactersProvider).dataOrNull ?? const [];
    final books = ref.watch(booksProvider).dataOrNull ?? const [];
    final allEntries = (ref.watch(journalEntriesProvider).dataOrNull ?? const <JournalEntry>[])
        .where((e) => e.journalId == journal.id)
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));

    String authorName(JournalEntry e) =>
        e.authorId != null ? (characters.firstWhereOrNull((c) => c.id == e.authorId)?.name ?? '(missing)') : (e.authorName ?? 'Unknown');
    String authorKey(JournalEntry e) => e.authorId ?? e.authorName ?? '';
    Color authorColor(JournalEntry e) => personColor(authorKey(e));
    String? bookTitle(String? id) => books.firstWhereOrNull((b) => b.id == id)?.title;

    // Page = canonical position (1-based) in the full ordered list; kept through filters.
    final paged = [for (var i = 0; i < allEntries.length; i++) (e: allEntries[i], page: i + 1)];
    final q = _query.trim().toLowerCase();
    final filtering = _query.isNotEmpty || _author != null || _book != null;
    final visible = paged.where((r) {
      if (_author != null && authorKey(r.e) != _author) return false;
      if (_book != null && r.e.bookId != _book) return false;
      if (q.isNotEmpty && !('${r.e.title ?? ''} ${r.e.body} ${r.e.dateLabel ?? ''}'.toLowerCase().contains(q))) return false;
      return true;
    }).toList();

    final authorKeys = {for (final e in allEntries) authorKey(e)}.where((k) => k.isNotEmpty).toList();
    final bookIds = {for (final e in allEntries) e.bookId}.whereType<String>().toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          WorldTopBar(backLabel: 'Journals', onEdit: () => context.push('/reference/journal/${journal.id}/edit')),
          Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 4), child: Text(journal.title, style: AppText.screenTitle)),
          if (journal.characterIds.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Wrap(spacing: 6, runSpacing: 6, children: [
                for (final id in journal.characterIds)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => context.push('/characters/$id'),
                    child: authorTag(firstName(characters.firstWhereOrNull((c) => c.id == id)?.name ?? '?'), personColor(id)),
                  ),
              ]),
            ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              children: [
                DsSearchBar(hint: 'Search entries, dates…', icon: const Icon(LucideIcons.search), onChanged: (v) => setState(() => _query = v)),
                const SizedBox(height: 10),
                if (authorKeys.length > 1)
                  filterRow('Author', [
                    DsFilterChip('All', active: _author == null, onTap: () => setState(() => _author = null)),
                    for (final k in authorKeys)
                      DsFilterChip(firstName(allEntries.firstWhere((e) => authorKey(e) == k).let((e) => authorName(e))),
                          active: _author == k, onTap: () => setState(() => _author = k)),
                  ]),
                if (bookIds.isNotEmpty)
                  filterRow('Book', [
                    DsFilterChip('All', active: _book == null, onTap: () => setState(() => _book = null)),
                    for (final id in bookIds) DsFilterChip(bookTitle(id) ?? '?', active: _book == id, onTap: () => setState(() => _book = id)),
                  ]),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(children: [
                    Text('${visible.length} of ${allEntries.length} entries', style: AppText.meta.copyWith(fontSize: 11)),
                    const Spacer(),
                    if (filtering)
                      GestureDetector(
                        onTap: () => setState(() {
                          _author = null;
                          _book = null;
                          _query = '';
                        }),
                        child: Text('Clear filters', style: AppText.meta.copyWith(fontSize: 11, color: AppColors.accent)),
                      ),
                  ]),
                ),
                for (final r in visible)
                  _entryCard(
                    context,
                    journal.id,
                    r.e,
                    r.page,
                    authorName(r.e),
                    authorColor(r.e),
                    bookTitle(r.e.bookId),
                  ),
                if (visible.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: Text('No entries match these filters.', style: AppText.meta)),
                  ),
                _addEntryButton(context, journal.id),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _entryCard(BuildContext context, String jid, JournalEntry e, int page, String author, Color color, String? book) {
    return GestureDetector(
      onTap: () => context.push('/reference/journal/$jid/entry/${e.id}'),
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.fromLTRB(15, 14, 15, 13),
        decoration: BoxDecoration(
          gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Paper.bg2, Paper.bg]),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Paper.edge),
          boxShadow: const [BoxShadow(color: Color(0x59000000), blurRadius: 8, offset: Offset(0, 2))],
        ),
        child: Stack(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Padding(
              padding: const EdgeInsets.only(right: 34),
              child: Text(e.title?.isNotEmpty == true ? e.title! : '(untitled)',
                  style: AppText.cinzel(16, color: Paper.ink).copyWith(fontWeight: FontWeight.w700, height: 1.2)),
            ),
            if (e.dateLabel?.isNotEmpty == true)
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Text(e.dateLabel!, style: const TextStyle(fontFamily: 'Caveat', fontSize: 20, color: AppColors.accent, height: 1)),
              ),
            Padding(
              padding: const EdgeInsets.only(top: 7, bottom: 8),
              child: Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
                Text('by ${firstName(author)}', style: const TextStyle(fontSize: 11, color: Paper.inkMuted)),
                if (book != null) _bookPill(book, e.chapter),
              ]),
            ),
            Text(e.body,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12.5, color: Paper.inkDim, height: 1.55)),
          ]),
          Positioned(top: -14, right: -15, child: _FoldedCorner(page: page)),
        ]),
      ),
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

  Widget _addEntryButton(BuildContext context, String jid) => GestureDetector(
        onTap: () => context.push('/reference/journal/$jid/entry/new'),
        behavior: HitTestBehavior.opaque,
        child: Container(
          margin: const EdgeInsets.only(top: 4),
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.tint(AppColors.accent, 0.05),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Paper.edge, style: BorderStyle.solid),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(LucideIcons.plus, size: 15, color: AppColors.accent),
            const SizedBox(width: 6),
            Text('Add entry', style: AppText.body.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
          ]),
        ),
      );
}

/// The folded top-right page corner carrying the derived page number.
class _FoldedCorner extends StatelessWidget {
  const _FoldedCorner({required this.page});
  final int page;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Stack(children: [
        ClipPath(
          clipper: _TriClipper(),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [AppColors.tint(AppColors.accent, 0.22), AppColors.tint(AppColors.accent, 0.04)],
              ),
            ),
          ),
        ),
        Positioned(top: 16, right: 6, child: Text('$page', style: AppText.cinzel(11, color: AppColors.accent))),
      ]),
    );
  }
}

class _TriClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) => Path()
    ..moveTo(size.width, 0)
    ..lineTo(0, 0)
    ..lineTo(size.width, size.height)
    ..close();

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

extension _Let<T> on T {
  R let<R>(R Function(T) f) => f(this);
}
