import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';

/// Reusable book + chapter reference picker (a canonical chapter from the book's
/// list, or a custom one-off). Chapter stays disabled until a book is chosen;
/// both optional. Source: the `BookChapterPicker` embedded in note / journal /
/// character / snapshot forms (convention 16).
class BookChapterPicker extends StatefulWidget {
  final Map<String, List<String>> books; // book title -> canonical chapters
  final String? book;
  final String? chapter;
  /// The stored book id doesn't resolve (deleted). Shows "(missing book)" muted; the
  /// chapter is shown READ-ONLY (visible so it isn't hidden, but not independently
  /// editable — editing it would fire onChanged(null,…) and clear the id). Clear the
  /// whole orphaned reference via the book → None option.
  final bool missing;
  /// The book catalog hasn't loaded yet. A set-but-unresolved book then shows '…',
  /// never 'None', so a stray tap can't clear a still-loading valid selection.
  final bool loading;
  final void Function(String? book, String? chapter)? onChanged;

  const BookChapterPicker(
      {super.key,
      required this.books,
      this.book,
      this.chapter,
      this.missing = false,
      this.loading = false,
      this.onChanged});

  @override
  State<BookChapterPicker> createState() => _BookChapterPickerState();
}

class _BookChapterPickerState extends State<BookChapterPicker> {
  String? _open; // 'book' | 'chapter' | null
  bool _custom = false;
  final _customCtl = TextEditingController();

  @override
  void dispose() {
    _customCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Four distinct states that must NOT collapse together: loading (catalog not in
    // yet), none (no book), present (resolved), dangling (id set but deleted).
    // Chapter is EDITABLE only for a PRESENT book. For a dangling book widget.book is
    // null, so any chapter commit would fire onChanged(null, chapter) — which every
    // caller reads as "clear the book id", silently destroying the dangling reference
    // (C3). So a dangling book shows its chapter READ-ONLY (visible, and clearable via
    // the book → None option), never independently editable.
    final chapterEditable = widget.book != null && !widget.loading;
    final chapters = widget.book != null ? (widget.books[widget.book] ?? const <String>[]) : const <String>[];
    final chapterIsCustom = widget.chapter != null && widget.book != null && !chapters.contains(widget.chapter);
    final chapterText = widget.loading
        ? '…'
        : chapterEditable
            ? '${widget.chapter ?? 'Choose a chapter'}${chapterIsCustom ? ' (custom)' : ''}'
            : widget.missing
                ? (widget.chapter ?? 'No chapter') // dangling: orphan chapter, read-only
                : 'Pick a book first'; // none

    return Column(mainAxisSize: MainAxisSize.min, children: [
      _shell(
        label: 'Book',
        // Force-closed while loading (same as the chapter shell): an open book
        // dropdown when the provider re-enters loading must not keep its 'None' row
        // (the only row while books is empty) able to fire onChanged(null, null).
        open: !widget.loading && _open == 'book',
        // Loading → '…' (never 'None' for a set-but-unresolved book); dangling →
        // '(missing book)'; otherwise the resolved title or 'None'.
        valueText: widget.loading ? '…' : (widget.missing ? '(missing book)' : (widget.book ?? 'None')),
        valueColor: (widget.book != null && !widget.missing && !widget.loading) ? AppColors.locColor : AppColors.textMuted,
        onTap: widget.loading ? null : () => setState(() => _open = _open == 'book' ? null : 'book'),
        openChild: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
          _optionRow('None', widget.book == null && !widget.missing && !widget.loading, () {
            widget.onChanged?.call(null, null);
            setState(() {
              _open = null;
              _custom = false;
            });
          }),
          for (final b in widget.books.keys)
            _optionRow(b, widget.book == b, () {
              widget.onChanged?.call(b, null);
              setState(() {
                _open = null;
                _custom = false;
              });
            }),
        ]),
      ),
      Opacity(
        opacity: chapterEditable ? 1 : 0.55,
        child: _shell(
          label: 'Chapter',
          // Force-closed when not editable: if the dropdown/custom field is open when
          // the books stream reports this book's deletion (chapterEditable flips
          // false), openChild must NOT render — else its commit path fires
          // onChanged(widget.book == null, chapter) and clears the book id.
          open: chapterEditable && _open == 'chapter',
          valueText: chapterText,
          valueColor: widget.chapter != null ? AppColors.text : AppColors.textMuted,
          onTap: chapterEditable ? () => setState(() => _open = _open == 'chapter' ? null : 'chapter') : null,
          openChild: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
            for (final ch in chapters)
              _optionRow(ch, widget.chapter == ch, () {
                widget.onChanged?.call(widget.book, ch);
                setState(() {
                  _open = null;
                  _custom = false;
                });
              }),
            if (!_custom)
              _optionRow('Custom…', false, () => setState(() => _custom = true), accent: true)
            else
              Padding(padding: const EdgeInsets.only(top: 4), child: _customField()),
          ]),
        ),
      ),
    ]);
  }

  Widget _shell({
    required String label,
    required bool open,
    required String valueText,
    required Color valueColor,
    VoidCallback? onTap,
    required Widget openChild,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: open ? AppColors.accentDim : AppColors.hairline),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text(label.toUpperCase(), style: const TextStyle(fontSize: 10, letterSpacing: 1, color: AppColors.textMuted)),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(children: [
              Expanded(child: Text(valueText, style: TextStyle(fontSize: 14, color: valueColor))),
              Text(open ? '▾' : '›', style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
            ]),
          ),
        ),
        if (open) Padding(padding: const EdgeInsets.only(top: 6), child: openChild),
      ]),
    );
  }

  Widget _optionRow(String text, bool selected, VoidCallback onTap, {bool accent = false}) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: accent || selected ? AppColors.accent : AppColors.text,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ),
      );

  Widget _customField() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9),
        decoration: BoxDecoration(
          color: AppColors.bg,
          borderRadius: BorderRadius.circular(AppRadius.tag),
          border: Border.all(color: AppColors.hairline),
        ),
        child: TextField(
          controller: _customCtl,
          autofocus: true,
          cursorColor: AppColors.accent,
          style: const TextStyle(fontSize: 13, color: AppColors.text),
          decoration: const InputDecoration(
            isDense: true,
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 8),
            hintText: 'Type a chapter…',
            hintStyle: TextStyle(fontSize: 13, color: AppColors.textMuted),
          ),
          // Commit on tap-outside too (incl. tapping the screen's Save button),
          // not only the keyboard "done" key — otherwise a typed custom chapter
          // is silently lost when the user saves without dismissing the keyboard.
          onTapOutside: (_) {
            final v = _customCtl.text.trim();
            if (v.isNotEmpty) widget.onChanged?.call(widget.book, v);
            FocusManager.instance.primaryFocus?.unfocus();
          },
          onSubmitted: (v) {
            if (v.trim().isNotEmpty) {
              widget.onChanged?.call(widget.book, v.trim());
              setState(() {
                _open = null;
                _custom = false;
              });
            }
          },
        ),
      );
}
