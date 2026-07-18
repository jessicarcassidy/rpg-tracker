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
import '../../models/enums.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';

/// Create/edit a book. Owns the canonical [chapters] list the book+chapter
/// picker draws from everywhere else (C16). Series is a managed list.
class BookEditScreen extends ConsumerWidget {
  const BookEditScreen({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return const _BookForm(initial: null);
    final async = ref.watch(booksProvider);
    final book = async.dataOrNull?.firstWhereOrNull((b) => b.id == id);
    if (async.isLoading && book == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (book == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Book not found.', style: AppText.meta)));
    }
    return _BookForm(initial: book);
  }
}

class _BookForm extends ConsumerStatefulWidget {
  const _BookForm({required this.initial});
  final Book? initial;

  @override
  ConsumerState<_BookForm> createState() => _BookFormState();
}

class _BookFormState extends ConsumerState<_BookForm> with SaveGuard {
  static const _uuid = Uuid();

  final _title = TextEditingController();
  final _author = TextEditingController();
  final _order = TextEditingController();
  final _desc = TextEditingController();
  String? _seriesId;
  List<TextEditingController> _chapters = [];

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final b = widget.initial;
    _title.text = b?.title ?? '';
    _author.text = b?.author ?? '';
    _order.text = b?.orderInSeries?.toString() ?? '';
    _desc.text = b?.description ?? '';
    _seriesId = b?.seriesId;
    _chapters = [for (final c in b?.chapters ?? const <String>[]) TextEditingController(text: c)];
  }

  @override
  void dispose() {
    for (final c in [_title, _author, _order, _desc, ..._chapters]) {
      c.dispose();
    }
    super.dispose();
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _save() async {
    if (_title.text.trim().isEmpty) return _toast('Give the book a title.');

    final chapters = [for (final c in _chapters) c.text.trim()].where((s) => s.isNotEmpty).toList();
    final repo = ref.read(bookRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;
    final order = int.tryParse(_order.text.trim());
    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        title: _title.text.trim(),
        seriesId: Value(_seriesId),
        author: Value(_author.text.trim().isEmpty ? null : _author.text.trim()),
        orderInSeries: Value(order),
        description: Value(_desc.text.trim().isEmpty ? null : _desc.text.trim()),
        chapters: chapters,
        updatedAt: now,
      ));
    } else {
      await repo.upsert(BooksCompanion.insert(
        id: _uuid.v4(),
        title: _title.text.trim(),
        seriesId: Value(_seriesId),
        author: Value(_author.text.trim().isEmpty ? null : _author.text.trim()),
        orderInSeries: Value(order),
        description: Value(_desc.text.trim().isEmpty ? null : _desc.text.trim()),
        chapters: Value(chapters),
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
        title: Text('Delete ${widget.initial!.title}?', style: AppText.name),
        content: Text('References to this book (introduced-in tags, notes, journal entries) will drop the link. This cannot be undone.',
            style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(bookRepositoryProvider).deleteById(widget.initial!.id);
    if (mounted) context.go('/reference/books');
  }

  void _moveChapter(int i, int dir) {
    final j = i + dir;
    if (j < 0 || j >= _chapters.length) return;
    setState(() {
      final next = [..._chapters];
      final tmp = next[i];
      next[i] = next[j];
      next[j] = tmp;
      _chapters = next;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final seriesList = cache?.ofType(AppSettingType.series) ?? const [];
    final seriesNames = seriesList.map((s) => s.name).toList();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textDim))),
              Text(_isEdit ? 'Edit book' : 'New book', style: AppText.screenTitle),
              TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
              children: [
                DsTextField(label: 'Title', controller: _title, hint: 'Book title'),
                const SizedBox(height: 8),
                PickerField(
                  label: 'Series',
                  value: _seriesId == null ? null : (cache?.name(_seriesId) ?? '(missing)'),
                  placeholder: 'Choose a series',
                  color: AppColors.locColor,
                  options: seriesNames,
                  onChanged: (n) => setState(() => _seriesId = seriesList.firstWhereOrNull((s) => s.name == n)?.id),
                  onClear: () => setState(() => _seriesId = null),
                  createLabel: '+ Add new series',
                  onCreate: () => context.push('/tools/lists?type=series'),
                  onCreateNamed: (name) async {
                    final id = await createManagedValue(ref.read(appSettingRepositoryProvider), AppSettingType.series, name);
                    if (mounted) setState(() => _seriesId = id);
                  },
                ),
                const SizedBox(height: 8),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(flex: 2, child: DsTextField(label: 'Author (optional)', controller: _author, hint: 'Author name')),
                  const SizedBox(width: 8),
                  Expanded(flex: 1, child: DsTextField(label: 'Order', controller: _order, hint: '#', keyboardType: TextInputType.number)),
                ]),
                const SizedBox(height: 8),
                DsTextField(label: 'Description (optional)', controller: _desc, hint: 'What is this book about?', maxLines: 3),
                Padding(
                  padding: const EdgeInsets.only(top: 16, bottom: 4),
                  child: SectionLabel('Chapters (${_chapters.length})'),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('The canonical chapter list — used by every book+chapter tag', style: AppText.meta.copyWith(fontSize: 10)),
                ),
                for (var i = 0; i < _chapters.length; i++) _chapterRow(i),
                _addBtn('+ Add chapter', () => setState(() => _chapters = [..._chapters, TextEditingController()])),
                const SizedBox(height: 16),
                AppButton(_isEdit ? 'Save changes' : 'Create', block: true, onPressed: () => guardSave(_save)),
                if (_isEdit) ...[
                  const SizedBox(height: 10),
                  AppButton('Delete book', variant: AppButtonVariant.danger, block: true, onPressed: _delete),
                ],
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _chapterRow(int i) {
    final canUp = i > 0;
    final canDown = i < _chapters.length - 1;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
        child: Row(children: [
          const Icon(LucideIcons.gripVertical, size: 14, color: AppColors.textMuted),
          const SizedBox(width: 8),
          SizedBox(width: 16, child: Text('${i + 1}', style: AppText.cinzel(12, color: AppColors.textMuted))),
          Expanded(
            child: TextField(
              controller: _chapters[i],
              cursorColor: AppColors.accent,
              style: const TextStyle(fontSize: 14, color: AppColors.text),
              decoration: const InputDecoration(isDense: true, border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 8), hintText: 'Chapter name', hintStyle: TextStyle(fontSize: 14, color: AppColors.textMuted)),
            ),
          ),
          _iconBtn(LucideIcons.chevronUp, canUp ? AppColors.textMuted : AppColors.hairline, canUp ? () => _moveChapter(i, -1) : null),
          _iconBtn(LucideIcons.chevronDown, canDown ? AppColors.textMuted : AppColors.hairline, canDown ? () => _moveChapter(i, 1) : null),
          InkWell(
            onTap: () => setState(() {
              _chapters[i].dispose();
              _chapters = [..._chapters]..removeAt(i);
            }),
            borderRadius: BorderRadius.circular(6),
            child: const Padding(padding: EdgeInsets.all(4), child: Icon(LucideIcons.x, size: 15, color: AppColors.danger)),
          ),
        ]),
      ),
    );
  }

  Widget _iconBtn(IconData icon, Color color, VoidCallback? onTap) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4), child: Icon(icon, size: 16, color: color)),
      );

  Widget _addBtn(String label, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          margin: const EdgeInsets.only(top: 2, bottom: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
          child: Text(label, style: AppText.body.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
        ),
      );
}
