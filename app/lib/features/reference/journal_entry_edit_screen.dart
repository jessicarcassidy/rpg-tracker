import 'package:collection/collection.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/reference_validator.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show personColor;
import 'journal_fonts.dart';
import 'journal_widgets.dart';

/// Create/edit a journal entry. Owns the entry's "hand" (C17): the font+size
/// stored as `style_override` only when it DIFFERS from the author's hand
/// (otherwise null → inherit, so the character's hand restyles it live).
class JournalEntryEditScreen extends ConsumerStatefulWidget {
  const JournalEntryEditScreen({super.key, required this.journalId, this.entryId});

  final String journalId;
  final String? entryId; // null = add

  @override
  ConsumerState<JournalEntryEditScreen> createState() => _JournalEntryEditScreenState();
}

class _JournalEntryEditScreenState extends ConsumerState<JournalEntryEditScreen> with SaveGuard {
  static const _uuid = Uuid();

  final _title = TextEditingController();
  final _date = TextEditingController();
  final _body = TextEditingController();
  final _free = TextEditingController(); // free-text author

  String? _authorId;
  bool _freeMode = false;
  bool _authorOpen = false;
  String? _bookId;
  String? _chapter;
  late String _fontId;
  late double _size;
  bool _styleTouched = false;
  bool _seeded = false;

  bool get _isAdd => widget.entryId == null;

  @override
  void dispose() {
    _title.dispose();
    _date.dispose();
    _body.dispose();
    _free.dispose();
    super.dispose();
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  WritingStyle? _authorStyle(List<Character> characters) =>
      _authorId == null ? null : characters.firstWhereOrNull((c) => c.id == _authorId)?.writingStyle;

  void _seed(Journal journal, List<Character> characters, JournalEntry? entry) {
    if (_seeded) return;
    _seeded = true;
    // The author must resolve to a LIVE character in this journal — membership in
    // the raw id list isn't enough (a character can be deleted). The displayed
    // author (built from this same filtered set) and the saved id must agree, or
    // Save writes a dead/null author while the screen showed a name.
    final liveIds = {for (final c in characters) c.id};
    final journalChars = journal.characterIds.where(liveIds.contains).toList();
    if (entry != null) {
      _title.text = entry.title ?? '';
      _date.text = entry.dateLabel ?? '';
      _body.text = entry.body;
      _authorId = journalChars.contains(entry.authorId) ? entry.authorId : null;
      _freeMode = entry.authorId == null && entry.authorName != null;
      _free.text = entry.authorName ?? '';
      _bookId = entry.bookId;
      _chapter = entry.chapter;
      final hand = effectiveHand(entry.styleOverride, _authorStyle(characters));
      _fontId = hand.font;
      _size = hand.size;
      // Only a REAL override counts as "touched" — else reassigning an inheriting
      // entry to a new author would bake the old author's hand as an override and
      // break C17 live-restyle, though the user never touched the style controls.
      _styleTouched = entry.styleOverride != null;
    } else {
      _authorId = journalChars.length == 1 ? journalChars.first : null;
      final hand = _authorStyle(characters) ?? defaultHand;
      _fontId = hand.font;
      _size = hand.size;
      _styleTouched = false;
    }
    // A single-character journal has exactly one possible author: if the stored
    // author didn't resolve (deleted), bind to that character so the display (the
    // non-interactive "single" branch) matches what Save persists.
    if (!_freeMode && _authorId == null && journalChars.length == 1) _authorId = journalChars.first;
  }

  Future<void> _save(List<Character> characters, List<JournalEntry> journalEntries, JournalEntry? entry) async {
    if (_body.text.trim().isEmpty) return _toast('Write something in the entry body.');
    // Resurrection guard (C16): the journal can be cascade-deleted while this
    // editor is open — saving would re-insert the entry as an invisible orphan.
    try {
      await ref.read(referenceValidatorProvider).validateJournalEntryParent(widget.journalId);
    } on ReferenceError catch (e) {
      if (!mounted) return;
      return _toast(e.message);
    }

    final authorId = _freeMode ? null : _authorId;
    final authorName = _freeMode ? (_free.text.trim().isEmpty ? null : _free.text.trim()) : null;

    // C17 inherit-vs-override: store an override only when it differs from the
    // author's effective hand, so updating the character's hand restyles this entry.
    final chosen = WritingStyle(font: _fontId, size: _size);
    final authorHand = (authorId == null ? null : characters.firstWhereOrNull((c) => c.id == authorId)?.writingStyle) ?? defaultHand;
    final override = sameHand(chosen, authorHand) ? null : chosen;

    final repo = ref.read(journalEntryRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;
    if (entry != null) {
      await repo.upsert(entry.copyWith(
        authorId: Value(authorId),
        authorName: Value(authorName),
        dateLabel: Value(_date.text.trim().isEmpty ? null : _date.text.trim()),
        bookId: Value(_bookId),
        chapter: Value(_chapter),
        title: Value(_title.text.trim().isEmpty ? null : _title.text.trim()),
        body: _body.text.trim(),
        styleOverride: Value(override),
        updatedAt: now,
      ));
    } else {
      final fresh = (await repo.getAll()).where((e) => e.journalId == widget.journalId).toList();
      final nextOrder = fresh.isEmpty ? 0 : (fresh.map((e) => e.order).reduce((a, b) => a > b ? a : b) + 1);
      await repo.upsert(JournalEntriesCompanion.insert(
        id: _uuid.v4(),
        journalId: widget.journalId,
        order: nextOrder,
        authorId: Value(authorId),
        authorName: Value(authorName),
        dateLabel: Value(_date.text.trim().isEmpty ? null : _date.text.trim()),
        bookId: Value(_bookId),
        chapter: Value(_chapter),
        title: Value(_title.text.trim().isEmpty ? null : _title.text.trim()),
        body: _body.text.trim(),
        styleOverride: Value(override),
        createdAt: now,
        updatedAt: now,
      ));
    }
    if (mounted) context.pop();
  }

  Future<void> _makeAuthorsHand(Character author) async {
    await ref.read(characterRepositoryProvider).upsert(
          author.copyWith(writingStyle: Value(WritingStyle(font: _fontId, size: _size)), updatedAt: DateTime.now().millisecondsSinceEpoch),
        );
    if (mounted) _toast("Saved as ${firstName(author.name)}'s hand.");
  }

  Future<void> _delete(JournalEntry entry) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Delete this entry?', style: AppText.name),
        content: Text('This cannot be undone.', style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(journalEntryRepositoryProvider).deleteById(entry.id);
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final journals = ref.watch(journalsProvider).dataOrNull ?? const [];
    final journal = journals.firstWhereOrNull((j) => j.id == widget.journalId);
    final charactersAsync = ref.watch(charactersProvider);
    final characters = charactersAsync.dataOrNull ?? const <Character>[];
    final booksAsync = ref.watch(booksProvider);
    final books = booksAsync.dataOrNull ?? const [];
    final allEntries = (ref.watch(journalEntriesProvider).dataOrNull ?? const <JournalEntry>[])
        .where((e) => e.journalId == widget.journalId)
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    final entry = _isAdd ? null : allEntries.firstWhereOrNull((e) => e.id == widget.entryId);

    if (journal == null || (!_isAdd && entry == null)) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Not found.', style: AppText.meta)));
    }
    // Never seed before the characters load — the author's hand would resolve to
    // the app default and Save would persist a wrong style_override (C17).
    if (!charactersAsync.hasValue) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    _seed(journal, characters, entry);

    final journalChars = journal.characterIds.map((id) => characters.firstWhereOrNull((c) => c.id == id)).whereType<Character>().toList();
    final page = entry != null ? allEntries.indexWhere((e) => e.id == entry.id) + 1 : allEntries.length + 1;
    final booksMap = {for (final b in books) b.title: b.chapters};
    final font = journalFontById(_fontId);

    final authorObj = _authorId == null ? null : characters.firstWhereOrNull((c) => c.id == _authorId);
    final authorHand = authorObj?.writingStyle ?? defaultHand;
    final chosen = WritingStyle(font: _fontId, size: _size);
    final isAuthorsHand = authorObj != null && sameHand(chosen, authorHand);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textDim))),
              Text(_isAdd ? 'New entry' : 'Edit entry', style: AppText.screenTitle),
              TextButton(onPressed: () => guardSave(() => _save(characters, allEntries, entry)), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
              children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(child: DsTextField(label: 'Title (optional)', controller: _title, hint: 'Entry title')),
                  const SizedBox(width: 8),
                  Container(
                    width: 72,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm), border: Border.all(color: AppColors.hairline)),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                      Text('PAGE', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
                      Padding(padding: const EdgeInsets.only(top: 2), child: Text('$page', style: AppText.cinzel(16, color: AppColors.textDim))),
                    ]),
                  ),
                ]),
                const SizedBox(height: 8),
                _dateField(),
                const SizedBox(height: 8),
                _authorField(journalChars),
                const SizedBox(height: 8),
                BookChapterPicker(
                  books: booksMap,
                  book: books.firstWhereOrNull((b) => b.id == _bookId)?.title,
                  missing: bookIdMissing(booksAsync, _bookId),
                  loading: !booksAsync.hasValue,
                  chapter: _chapter,
                  onChanged: (title, chapter) => setState(() {
                    // lastWhereOrNull matches booksMap's last-wins (no-op for unique titles).
                    _bookId = title == null ? null : books.lastWhereOrNull((b) => b.title == title)?.id;
                    _chapter = chapter;
                  }),
                ),
                const SizedBox(height: 8),
                const SectionLabel('Body'),
                Container(
                  decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(AppRadius.sm), border: Border.all(color: AppColors.hairline)),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  child: TextField(
                    controller: _body,
                    maxLines: 9,
                    minLines: 6,
                    cursorColor: AppColors.accent,
                    style: const TextStyle(fontFamily: 'EB Garamond', fontSize: 16, color: AppColors.text, height: 1.6),
                    decoration: const InputDecoration(isDense: true, border: InputBorder.none, contentPadding: EdgeInsets.zero, hintText: 'Write the entry…', hintStyle: TextStyle(color: AppColors.textMuted, fontFamily: 'Nunito', fontSize: 14)),
                  ),
                ),
                const SizedBox(height: 8),
                const SectionLabel('Reading style'),
                _readingStyle(font),
                if (authorObj != null && isAuthorsHand)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
                    child: Row(children: [
                      const Icon(LucideIcons.check, size: 13, color: AppColors.hp),
                      const SizedBox(width: 6),
                      Text.rich(TextSpan(style: AppText.meta.copyWith(fontSize: 11), children: [
                        const TextSpan(text: 'This is '),
                        TextSpan(text: firstName(authorObj.name), style: const TextStyle(color: AppColors.textDim, fontWeight: FontWeight.w700)),
                        const TextSpan(text: "’s hand."),
                      ])),
                    ]),
                  ),
                if (authorObj != null && !isAuthorsHand)
                  GestureDetector(
                    onTap: () => _makeAuthorsHand(authorObj),
                    behavior: HitTestBehavior.opaque,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(color: AppColors.tint(AppColors.accent, 0.12), borderRadius: BorderRadius.circular(AppRadius.sm), border: Border.all(color: AppColors.accentDim)),
                      child: Row(children: [
                        const Icon(LucideIcons.pencil, size: 14, color: AppColors.accent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text.rich(TextSpan(style: AppText.sub.copyWith(color: AppColors.text), children: [
                            const TextSpan(text: 'Make this '),
                            TextSpan(text: firstName(authorObj.name), style: const TextStyle(fontWeight: FontWeight.w700)),
                            const TextSpan(text: '’s hand — new entries by them default to it'),
                          ])),
                        ),
                      ]),
                    ),
                  ),
                const SizedBox(height: 12),
                AppButton(_isAdd ? 'Create' : 'Save', block: true, onPressed: () => guardSave(() => _save(characters, allEntries, entry))),
                if (!_isAdd && entry != null) ...[
                  const SizedBox(height: 10),
                  AppButton('Delete entry', variant: AppButtonVariant.danger, block: true, onPressed: () => _delete(entry)),
                ],
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _dateField() => Container(
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(AppRadius.sm), border: Border.all(color: AppColors.hairline)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text('DATE LABEL  (fluid — “After the siege”)', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
          TextField(
            controller: _date,
            cursorColor: AppColors.accent,
            style: const TextStyle(fontFamily: 'Caveat', fontSize: 20, color: AppColors.accent),
            decoration: const InputDecoration(isDense: true, border: InputBorder.none, contentPadding: EdgeInsets.only(top: 2), hintText: 'When, in your own words…', hintStyle: TextStyle(fontFamily: 'Nunito', fontSize: 14, color: AppColors.textMuted)),
          ),
        ]),
      );

  Widget _authorField(List<Character> journalChars) {
    final single = journalChars.length == 1 && !_freeMode;
    return Container(
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(AppRadius.sm), border: Border.all(color: _authorOpen ? AppColors.accentDim : AppColors.hairline)),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text('AUTHOR', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
        if (_freeMode)
          Row(children: [
            Expanded(
              child: TextField(
                controller: _free,
                autofocus: true,
                cursorColor: AppColors.accent,
                style: const TextStyle(fontSize: 14, color: AppColors.text),
                decoration: const InputDecoration(isDense: true, border: InputBorder.none, contentPadding: EdgeInsets.only(top: 2), hintText: 'Name…', hintStyle: TextStyle(fontSize: 14, color: AppColors.textMuted)),
              ),
            ),
            GestureDetector(
              onTap: () => setState(() {
                _freeMode = false;
                _authorId = journalChars.isNotEmpty ? journalChars.first.id : null;
                // Adopt the reassigned author's hand too (C17), matching the
                // dropdown path — else an inheriting entry keeps the wrong hand.
                if (!_styleTouched && journalChars.isNotEmpty) {
                  final h = journalChars.first.writingStyle ?? defaultHand;
                  _fontId = h.font;
                  _size = h.size;
                }
              }),
              child: const Icon(LucideIcons.x, size: 14, color: AppColors.textMuted),
            ),
          ])
        else if (single)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(children: [
              Container(width: 10, height: 10, decoration: BoxDecoration(color: personColor(journalChars.first.id), borderRadius: BorderRadius.circular(3))),
              const SizedBox(width: 8),
              Expanded(child: Text(journalChars.first.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.text))),
              Text('journal author', style: AppText.meta.copyWith(fontSize: 10)),
            ]),
          )
        else ...[
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _authorOpen = !_authorOpen),
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(children: [
                if (_authorId != null) ...[
                  Container(width: 10, height: 10, decoration: BoxDecoration(color: personColor(_authorId!), borderRadius: BorderRadius.circular(3))),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(journalChars.firstWhereOrNull((c) => c.id == _authorId)?.name ?? 'Choose an author',
                      style: TextStyle(fontSize: 14, color: _authorId != null ? AppColors.text : AppColors.textMuted, fontWeight: _authorId != null ? FontWeight.w600 : FontWeight.w400)),
                ),
                Text(_authorOpen ? '▾' : '›', style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
              ]),
            ),
          ),
          if (_authorOpen) ...[
            const Padding(padding: EdgeInsets.symmetric(vertical: 6), child: Divider(height: 1, color: AppColors.hairline)),
            for (final c in journalChars)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() {
                  _authorId = c.id;
                  _authorOpen = false;
                  if (!_styleTouched) {
                    final h = c.writingStyle ?? defaultHand;
                    _fontId = h.font;
                    _size = h.size;
                  }
                }),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: Row(children: [
                    Container(width: 10, height: 10, decoration: BoxDecoration(color: personColor(c.id), borderRadius: BorderRadius.circular(3))),
                    const SizedBox(width: 8),
                    Text(c.name, style: const TextStyle(fontSize: 13, color: AppColors.text)),
                  ]),
                ),
              ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() {
                _freeMode = true;
                _authorOpen = false;
                _authorId = null;
                _free.clear();
              }),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Text('Someone else…', style: AppText.body.copyWith(fontSize: 12, color: AppColors.accent)),
              ),
            ),
          ],
        ],
      ]),
    );
  }

  Widget _readingStyle(JournalFont font) => Container(
        decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(AppRadius.sm), border: Border.all(color: AppColors.hairline)),
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text('FONT  (reader view)', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
          const SizedBox(height: 6),
          SizedBox(
            height: 34,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final f in journalFonts)
                  Padding(
                    padding: const EdgeInsets.only(right: 5),
                    child: GestureDetector(
                      onTap: () => setState(() {
                        _fontId = f.id;
                        _styleTouched = true;
                      }),
                      child: Container(
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 11),
                        decoration: BoxDecoration(
                          color: _fontId == f.id ? AppColors.tint(AppColors.accent, 0.18) : AppColors.card,
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          border: Border.all(color: _fontId == f.id ? AppColors.accentDim : AppColors.hairline),
                        ),
                        child: Text(f.label, style: TextStyle(fontFamily: f.family, fontSize: 12, color: _fontId == f.id ? AppColors.accent : AppColors.textDim, fontWeight: _fontId == f.id ? FontWeight.w700 : FontWeight.w400)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(children: [
            Text('TEXT SIZE', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
            const Spacer(),
            Text('${_size.round()}px', style: AppText.meta.copyWith(fontSize: 10)),
          ]),
          Row(children: [
            const Text('A', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(activeTrackColor: AppColors.accent, thumbColor: AppColors.accent, inactiveTrackColor: AppColors.hairline, overlayShape: SliderComponentShape.noOverlay),
                child: Slider(min: 14, max: 24, divisions: 10, value: _size.clamp(14, 24), onChanged: (v) => setState(() {
                  _size = v;
                  _styleTouched = true;
                })),
              ),
            ),
            const Text('A', style: TextStyle(fontSize: 20, color: AppColors.textMuted)),
          ]),
          const Divider(height: 16, color: AppColors.hairline),
          Text('Whatever else is said of this night, let it be said the gate held.',
              style: TextStyle(fontFamily: font.family, fontSize: (_size * font.sizeAdj), color: AppColors.textDim, height: 1.5)),
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text('Applies to reader view. Plain text always uses the standard font.', style: AppText.meta.copyWith(fontSize: 10)),
          ),
        ]),
      );
}
