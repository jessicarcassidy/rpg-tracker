import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../characters/snapshot_service.dart';

/// Bottom-sheet form that freezes the character's current state into a snapshot
/// (C10). Reached from Character Detail and the Snapshots browser FAB.
Future<void> showSaveSnapshotSheet(BuildContext context, WidgetRef ref, Character character) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (_) => _SaveSnapshotForm(character: character),
  );
}

class _SaveSnapshotForm extends ConsumerStatefulWidget {
  const _SaveSnapshotForm({required this.character});
  final Character character;

  @override
  ConsumerState<_SaveSnapshotForm> createState() => _SaveSnapshotFormState();
}

class _SaveSnapshotFormState extends ConsumerState<_SaveSnapshotForm> {
  final _name = TextEditingController();
  final _notes = TextEditingController();
  String? _bookId;
  String? _chapter;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    // Default the book/chapter to where the character was introduced, if any.
    _bookId = widget.character.introducedBookId;
    _chapter = widget.character.introducedChapter;
  }

  @override
  void dispose() {
    _name.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return; // re-entry guard (no SaveGuard mixin on this sheet)
    setState(() => _saving = true);
    try {
      await ref.read(snapshotServiceProvider).saveSnapshot(
            widget.character,
            name: _name.text.trim().isEmpty ? null : _name.text.trim(),
            notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
            bookId: _bookId,
            chapter: _chapter,
          );
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Snapshot saved.')));
      }
    } catch (e) {
      // Never strand the sheet on "Saving…": reset and tell the user it failed.
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not save snapshot: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final booksAsync = ref.watch(booksProvider);
    final books = booksAsync.dataOrNull ?? const [];
    final booksMap = {for (final b in books) b.title: b.chapters};

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 22),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(color: AppColors.hairline, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          Text('Save snapshot', style: AppText.cinzel(18, color: AppColors.accent)),
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 14),
            child: Text('Freeze ${widget.character.name}’s current stats & gear as a permanent record.', style: AppText.sub),
          ),
          DsTextField(label: 'Name', controller: _name, hint: 'Snapshot name'),
          const SizedBox(height: 8),
          DsTextField(label: 'Notes', controller: _notes, hint: "What's happening at this moment?", maxLines: 4),
          const SizedBox(height: 8),
          BookChapterPicker(
            books: booksMap,
            book: books.firstWhereOrNull((b) => b.id == _bookId)?.title,
            missing: bookIdMissing(booksAsync, _bookId),
            loading: !booksAsync.hasValue,
            chapter: _chapter,
            onChanged: (title, chapter) => setState(() {
              // lastWhereOrNull matches booksMap's last-wins, so a duplicate title saves the id
              // of the SAME book whose chapters are shown (a no-op for unique titles).
              _bookId = title == null ? null : books.lastWhereOrNull((b) => b.title == title)?.id;
              _chapter = chapter;
            }),
          ),
          const SizedBox(height: 14),
          AppButton(_saving ? 'Saving…' : 'Save snapshot', block: true, onPressed: _saving ? null : _save),
        ]),
      ),
    );
  }
}
