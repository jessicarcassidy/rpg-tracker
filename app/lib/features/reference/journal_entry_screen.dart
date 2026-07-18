import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../models/value_objects.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show personColor;
import 'journal_fonts.dart';
import 'journal_widgets.dart';

/// Reference › Journal entry READER (C17). A PageView over the journal's ordered
/// entries (swipe / arrows / dots), each rendered in its effective "hand".
/// Reader vs Plain is session-only, Reader always the default.
class JournalEntryScreen extends ConsumerStatefulWidget {
  const JournalEntryScreen({super.key, required this.journalId, required this.entryId});

  final String journalId;
  final String entryId;

  @override
  ConsumerState<JournalEntryScreen> createState() => _JournalEntryScreenState();
}

class _JournalEntryScreenState extends ConsumerState<JournalEntryScreen> {
  PageController? _pc;
  int _index = 0;
  bool _reader = true; // session default (C17)

  @override
  void dispose() {
    _pc?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final characters = ref.watch(charactersProvider).dataOrNull ?? const [];
    final books = ref.watch(booksProvider).dataOrNull ?? const [];
    final entries = (ref.watch(journalEntriesProvider).dataOrNull ?? const <JournalEntry>[])
        .where((e) => e.journalId == widget.journalId)
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));

    if (entries.isEmpty) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Entry not found.', style: AppText.meta)));
    }
    // Seed the PageController at the tapped entry, once.
    if (_pc == null) {
      _index = entries.indexWhere((e) => e.id == widget.entryId);
      if (_index < 0) _index = 0;
      _pc = PageController(initialPage: _index);
    }
    // The list can shrink underneath us (deleting the current last entry from the
    // pushed editor rebuilds this screen) — clamp so entries[_index] can't throw.
    if (_index >= entries.length) {
      _index = entries.length - 1;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && (_pc?.hasClients ?? false)) _pc!.jumpToPage(_index);
      });
    }
    final total = entries.length;

    WritingStyle? authorStyle(JournalEntry e) =>
        e.authorId == null ? null : characters.firstWhereOrNull((c) => c.id == e.authorId)?.writingStyle;
    String authorName(JournalEntry e) =>
        e.authorId != null ? (characters.firstWhereOrNull((c) => c.id == e.authorId)?.name ?? '(missing)') : (e.authorName ?? 'Unknown');
    String? bookTitle(String? id) => books.firstWhereOrNull((b) => b.id == id)?.title;

    void move(int dir) {
      final next = _index + dir;
      if (next < 0 || next >= total) return;
      _pc!.animateToPage(next, duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
    }

    final current = entries[_index];
    return Scaffold(
      backgroundColor: _reader ? Paper.bg : AppColors.bg,
      body: SafeArea(
        child: Column(children: [
          // Minimal top bar — the entry is the star.
          Container(
            height: 40,
            color: _reader ? Paper.bg2 : AppColors.bg,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              IconButton(
                icon: Icon(LucideIcons.chevronLeft, size: 18, color: _reader ? Paper.inkMuted : AppColors.textMuted),
                onPressed: () => context.pop(),
                visualDensity: VisualDensity.compact,
              ),
              Row(children: [
                IconButton(
                  icon: Icon(_reader ? LucideIcons.bookOpen : LucideIcons.book, size: 18, color: _reader ? AppColors.accent : AppColors.textMuted),
                  tooltip: _reader ? 'Reader — tap for plain text' : 'Plain text — tap for reader',
                  onPressed: () => setState(() => _reader = !_reader),
                  visualDensity: VisualDensity.compact,
                ),
                IconButton(
                  icon: Icon(LucideIcons.pencil, size: 16, color: _reader ? Paper.inkMuted : AppColors.textMuted),
                  onPressed: () => context.push('/reference/journal/${widget.journalId}/entry/${current.id}/edit'),
                  visualDensity: VisualDensity.compact,
                ),
              ]),
            ]),
          ),
          Expanded(
            child: PageView.builder(
              controller: _pc,
              itemCount: total,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (context, i) {
                final e = entries[i];
                final hand = effectiveHand(e.styleOverride, authorStyle(e));
                return _reader
                    ? _ReaderPage(entry: e, page: i + 1, hand: hand, author: authorName(e), authorColor: personColor(e.authorId ?? e.authorName ?? ''), book: bookTitle(e.bookId))
                    : _PlainPage(entry: e, page: i + 1, hand: hand, author: authorName(e), authorColor: personColor(e.authorId ?? e.authorName ?? ''), book: bookTitle(e.bookId));
              },
            ),
          ),
          // Prev · dots · Next
          Container(
            color: _reader ? Paper.bg : AppColors.bg,
            padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              _arrow('Prev', -1, _index == 0, () => move(-1)),
              Row(mainAxisSize: MainAxisSize.min, children: [
                for (var i = 0; i < total; i++)
                  GestureDetector(
                    onTap: () => _pc!.animateToPage(i, duration: const Duration(milliseconds: 220), curve: Curves.easeOut),
                    child: Container(
                      width: 6,
                      height: 6,
                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == _index ? AppColors.accent : AppColors.textMuted.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
              ]),
              _arrow('Next', 1, _index == total - 1, () => move(1)),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _arrow(String label, int dir, bool disabled, VoidCallback onTap) {
    final color = disabled ? AppColors.textMuted : AppColors.accent;
    return GestureDetector(
      onTap: disabled ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Opacity(
        opacity: disabled ? 0.35 : 1,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (dir < 0) Icon(LucideIcons.chevronLeft, size: 16, color: color),
            Text(label, style: AppText.cinzel(12, color: color).copyWith(fontWeight: FontWeight.w700)),
            if (dir > 0) Icon(LucideIcons.chevronRight, size: 16, color: color),
          ]),
        ),
      ),
    );
  }
}

/// The aged-paper reading page.
class _ReaderPage extends StatelessWidget {
  const _ReaderPage({required this.entry, required this.page, required this.hand, required this.author, required this.authorColor, required this.book});

  final JournalEntry entry;
  final int page;
  final WritingStyle hand;
  final String author;
  final Color authorColor;
  final String? book;

  @override
  Widget build(BuildContext context) {
    final font = journalFontById(hand.font);
    final size = (hand.size * font.sizeAdj).round().toDouble();
    final titleFamily = font.isHand ? font.family : 'Cinzel';
    final dateFamily = font.isHand ? font.family : 'Caveat';
    final body = entry.body.trim();
    final first = body.isEmpty ? '' : body.substring(0, 1);
    final rest = body.isEmpty ? '' : body.substring(1);

    return SingleChildScrollView(
      child: Container(
        constraints: BoxConstraints(minHeight: MediaQuery.sizeOf(context).height * 0.6),
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        decoration: BoxDecoration(
          gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Paper.bg2, Paper.bg]),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Paper.edge),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.end, children: [
            if (entry.dateLabel?.isNotEmpty == true)
              Expanded(child: Text(entry.dateLabel!, style: TextStyle(fontFamily: dateFamily, fontWeight: FontWeight.w700, fontSize: size * 1.5, color: AppColors.accent, height: 1)))
            else
              const Spacer(),
            Text('Page $page', style: AppText.cinzel(12, color: Paper.inkMuted)),
          ]),
          if (entry.title?.isNotEmpty == true)
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 6),
              child: Text(entry.title!, style: TextStyle(fontFamily: titleFamily, fontWeight: FontWeight.w700, fontSize: size * 1.3, color: Paper.ink, height: 1.2)),
            ),
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text(author, style: TextStyle(fontSize: 12, color: authorColor, fontWeight: FontWeight.w700)),
              if (book != null) _bookPill(book!, entry.chapter),
            ]),
          ),
          Container(height: 1, margin: const EdgeInsets.only(bottom: 16), decoration: const BoxDecoration(gradient: LinearGradient(colors: [Paper.edge, Colors.transparent]))),
          Text.rich(TextSpan(children: [
            WidgetSpan(
              alignment: PlaceholderAlignment.top,
              child: Padding(
                padding: const EdgeInsets.only(right: 8, top: 2),
                child: Text(first, style: AppText.cinzel(size * 2.7, color: AppColors.accent).copyWith(height: 0.86)),
              ),
            ),
            TextSpan(text: rest, style: TextStyle(fontFamily: font.family, fontSize: size, color: Paper.inkDim, height: 1.72)),
          ])),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text('— ${firstName(author)}', style: TextStyle(fontFamily: dateFamily, fontSize: size * 1.15, color: Paper.inkMuted)),
            ),
          ),
        ]),
      ),
    );
  }
}

/// Plain, high-legibility mode — standard app font, no decoration.
class _PlainPage extends StatelessWidget {
  const _PlainPage({required this.entry, required this.page, required this.hand, required this.author, required this.authorColor, required this.book});

  final JournalEntry entry;
  final int page;
  final WritingStyle hand;
  final String author;
  final Color authorColor;
  final String? book;

  @override
  Widget build(BuildContext context) {
    final size = hand.size;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(entry.dateLabel ?? '', style: AppText.meta.copyWith(fontSize: 13)),
          Text('Page $page', style: AppText.meta.copyWith(fontSize: 11)),
        ]),
        if (entry.title?.isNotEmpty == true)
          Padding(padding: const EdgeInsets.only(top: 2, bottom: 6), child: Text(entry.title!, style: AppText.cinzel(19, color: AppColors.text).copyWith(height: 1.25))),
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Wrap(spacing: 8, runSpacing: 4, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Text(author, style: TextStyle(fontSize: 12, color: authorColor, fontWeight: FontWeight.w700)),
            if (book != null) _bookPill(book!, entry.chapter),
          ]),
        ),
        Text(entry.body, style: TextStyle(fontFamily: 'Nunito', fontSize: size, color: AppColors.textDim, height: 1.7)),
        Padding(
          padding: const EdgeInsets.only(top: 18),
          child: Align(alignment: Alignment.centerRight, child: Text('— ${firstName(author)}', style: TextStyle(fontFamily: 'Nunito', fontSize: size, color: AppColors.textMuted))),
        ),
      ]),
    );
  }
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
