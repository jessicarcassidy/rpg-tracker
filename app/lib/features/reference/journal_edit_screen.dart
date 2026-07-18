import 'package:collection/collection.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';

/// Create/edit a journal — title, its character(s) (M:N, C16), and a description.
class JournalEditScreen extends ConsumerWidget {
  const JournalEditScreen({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return const _JournalForm(initial: null);
    final async = ref.watch(journalsProvider);
    final journal = async.dataOrNull?.firstWhereOrNull((j) => j.id == id);
    if (async.isLoading && journal == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (journal == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Journal not found.', style: AppText.meta)));
    }
    return _JournalForm(initial: journal);
  }
}

class _JournalForm extends ConsumerStatefulWidget {
  const _JournalForm({required this.initial});
  final Journal? initial;

  @override
  ConsumerState<_JournalForm> createState() => _JournalFormState();
}

class _JournalFormState extends ConsumerState<_JournalForm> with SaveGuard {
  static const _uuid = Uuid();

  final _title = TextEditingController();
  final _desc = TextEditingController();
  late List<String> _charIds;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    _title.text = widget.initial?.title ?? '';
    _desc.text = widget.initial?.description ?? '';
    _charIds = [...?widget.initial?.characterIds];
  }

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _save() async {
    if (_title.text.trim().isEmpty) return _toast('Give the journal a title.');
    final repo = ref.read(journalRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;
    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        title: _title.text.trim(),
        characterIds: _charIds,
        description: Value(_desc.text.trim().isEmpty ? null : _desc.text.trim()),
        updatedAt: now,
      ));
    } else {
      await repo.upsert(JournalsCompanion.insert(
        id: _uuid.v4(),
        title: _title.text.trim(),
        characterIds: Value(_charIds),
        description: Value(_desc.text.trim().isEmpty ? null : _desc.text.trim()),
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
        content: Text('This deletes the journal. Its entries are removed too. This cannot be undone.', style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    // Cascade at the DATA layer in one transaction (C16) — a UI provider cache
    // may not be loaded yet, which used to strand orphaned entries.
    await deleteJournalCascade(ref.read(databaseProvider), widget.initial!.id);
    if (mounted) context.go('/reference/journals');
  }

  @override
  Widget build(BuildContext context) {
    final characters = ref.watch(charactersProvider).dataOrNull ?? const [];
    final names = characters.map((c) => c.name).toList();
    const missingChar = '(missing character)';
    final charNameById = {for (final c in characters) c.id: c.name};
    final charIdByName = {for (final c in characters) c.name: c.id};
    final selectedNames = danglingSafeSelected(_charIds, charNameById, missingChar);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textDim))),
              Text(_isEdit ? 'Edit journal' : 'New journal', style: AppText.screenTitle),
              TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
              children: [
                DsTextField(label: 'Title', controller: _title, hint: 'Journal title'),
                Padding(
                  padding: const EdgeInsets.only(top: 16, bottom: 4),
                  child: SectionLabel('Characters (${_charIds.length})'),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('A journal can belong to one or several characters.', style: AppText.meta.copyWith(fontSize: 10)),
                ),
                MultiPickerField(
                  label: 'Characters',
                  selected: selectedNames,
                  placeholder: '+ Add character',
                  options: names,
                  onChanged: (sel) => setState(() =>
                      _charIds = reconcileDanglingSafe(sel, _charIds, charNameById, charIdByName, missingChar)),
                ),
                const SizedBox(height: 8),
                DsTextField(label: 'Description (optional)', controller: _desc, hint: 'What is this journal about?', maxLines: 3),
                const SizedBox(height: 20),
                AppButton(_isEdit ? 'Save changes' : 'Create', block: true, onPressed: () => guardSave(_save)),
                if (_isEdit) ...[
                  const SizedBox(height: 10),
                  AppButton('Delete journal', variant: AppButtonVariant.danger, block: true, onPressed: _delete),
                ],
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
