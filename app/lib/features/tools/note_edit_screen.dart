import 'package:collection/collection.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';

/// Create/edit a note (C16) — optional title, book/chapter, real calendar date
/// (with a Today button), and a required body.
class NoteEditScreen extends ConsumerWidget {
  const NoteEditScreen({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return const _NoteForm(initial: null);
    final async = ref.watch(notesProvider);
    final note = async.dataOrNull?.firstWhereOrNull((n) => n.id == id);
    if (async.isLoading && note == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (note == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Note not found.', style: AppText.meta)));
    }
    return _NoteForm(initial: note);
  }
}

class _NoteForm extends ConsumerStatefulWidget {
  const _NoteForm({required this.initial});
  final Note? initial;

  @override
  ConsumerState<_NoteForm> createState() => _NoteFormState();
}

class _NoteFormState extends ConsumerState<_NoteForm> with SaveGuard {
  static const _uuid = Uuid();

  final _title = TextEditingController();
  final _body = TextEditingController();
  String? _bookId;
  String? _chapter;
  DateTime? _date;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    _title.text = widget.initial?.title ?? '';
    _body.text = widget.initial?.body ?? '';
    _bookId = widget.initial?.bookId;
    _chapter = widget.initial?.chapter;
    _date = widget.initial?.date;
  }

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? now,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    if (_body.text.trim().isEmpty) return _toast('A note needs a body.');
    final repo = ref.read(noteRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;
    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        title: Value(_title.text.trim().isEmpty ? null : _title.text.trim()),
        bookId: Value(_bookId),
        chapter: Value(_chapter),
        date: Value(_date),
        body: _body.text.trim(),
        updatedAt: now,
      ));
    } else {
      await repo.upsert(NotesCompanion.insert(
        id: _uuid.v4(),
        title: Value(_title.text.trim().isEmpty ? null : _title.text.trim()),
        bookId: Value(_bookId),
        chapter: Value(_chapter),
        date: Value(_date),
        body: _body.text.trim(),
        createdAt: now,
        updatedAt: now,
      ));
    }
    if (mounted) context.pop();
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Delete this note?', style: AppText.name),
        content: Text('This cannot be undone.', style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(noteRepositoryProvider).deleteById(widget.initial!.id);
    if (mounted) context.go('/tools/notes');
  }

  @override
  Widget build(BuildContext context) {
    final booksAsync = ref.watch(booksProvider);
    final books = booksAsync.dataOrNull ?? const [];
    final booksMap = {for (final b in books) b.title: b.chapters};

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textDim))),
              Text(_isEdit ? 'Edit note' : 'New note', style: AppText.screenTitle),
              TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
              children: [
                DsTextField(label: 'Title (optional)', controller: _title, hint: 'Untitled note'),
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
                _dateField(),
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
                    style: const TextStyle(fontSize: 14, color: AppColors.text, height: 1.5),
                    decoration: const InputDecoration(isDense: true, border: InputBorder.none, contentPadding: EdgeInsets.zero, hintText: 'Write your note…', hintStyle: TextStyle(color: AppColors.textMuted, fontSize: 14)),
                  ),
                ),
                const SizedBox(height: 16),
                AppButton(_isEdit ? 'Save changes' : 'Create', block: true, onPressed: () => guardSave(_save)),
                if (_isEdit) ...[
                  const SizedBox(height: 10),
                  AppButton('Delete note', variant: AppButtonVariant.danger, block: true, onPressed: _delete),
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
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text('DATE  (optional)', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Row(children: [
              Expanded(
                child: GestureDetector(
                  onTap: _pickDate,
                  behavior: HitTestBehavior.opaque,
                  child: Text(_date != null ? DateFormat('MMM d, y').format(_date!) : 'No date',
                      style: TextStyle(fontSize: 14, color: _date != null ? AppColors.text : AppColors.textMuted, fontWeight: _date != null ? FontWeight.w600 : FontWeight.w400)),
                ),
              ),
              if (_date != null)
                GestureDetector(
                  onTap: () => setState(() => _date = null),
                  child: const Padding(padding: EdgeInsets.symmetric(horizontal: 6), child: Icon(LucideIcons.x, size: 14, color: AppColors.textMuted)),
                ),
              GestureDetector(
                onTap: () => setState(() => _date = DateTime.now()),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.tint(AppColors.accent, 0.14), borderRadius: BorderRadius.circular(8), border: Border.all(color: AppColors.accentDim)),
                  child: Text('Today', style: AppText.body.copyWith(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.accent)),
                ),
              ),
            ]),
          ),
        ]),
      );
}
