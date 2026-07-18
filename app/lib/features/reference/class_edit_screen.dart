import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../domain/stats.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';

/// Create (`/reference/class/new`) or edit (`/reference/class/:id/edit`) a class.
class ClassEditScreen extends ConsumerWidget {
  const ClassEditScreen({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return const _ClassForm(initial: null);
    final async = ref.watch(classesProvider);
    final cls = async.dataOrNull?.firstWhereOrNull((c) => c.id == id);
    if (async.isLoading) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (cls == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Class not found.', style: AppText.meta)));
    }
    return _ClassForm(initial: cls);
  }
}

class _ClassForm extends ConsumerStatefulWidget {
  const _ClassForm({required this.initial});
  final RpgClass? initial;

  @override
  ConsumerState<_ClassForm> createState() => _ClassFormState();
}

class _ClassFormState extends ConsumerState<_ClassForm> with SaveGuard {
  static const _uuid = Uuid();

  late final TextEditingController _name;
  late final List<StatDef> _statDefs;
  late final Map<String, TextEditingController> _growth; // keyed by stat id
  String? _rarityId;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final c = widget.initial;
    _name = TextEditingController(text: c?.name ?? '');
    final g = c?.statGrowth ?? const StatBlock();
    _statDefs = statDefsOf(ref.read(settingsCacheProvider).dataOrNull);
    _growth = {for (final d in _statDefs) d.id: TextEditingController(text: '${g[d.id]}')};
    _rarityId = c?.rarityId;
  }

  @override
  void dispose() {
    _name.dispose();
    for (final c in _growth.values) {
      c.dispose();
    }
    super.dispose();
  }

  int _int(String s) => int.tryParse(s.trim()) ?? 0;

  // Preserve growth entries for stats deleted from the managed list (C3/C22).
  StatBlock get _statGrowth => StatBlock({
        ...?widget.initial?.statGrowth.values,
        for (final d in _statDefs) d.id: _int(_growth[d.id]!.text),
      });

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) return _toast('Give the class a name.');
    if (_rarityId == null) return _toast('Pick a rarity.');

    final repo = ref.read(classRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;
    String? createdId;
    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        name: _name.text.trim(),
        statGrowth: _statGrowth,
        rarityId: _rarityId!,
        updatedAt: now,
      ));
    } else {
      createdId = _uuid.v4();
      await repo.upsert(ClassesCompanion.insert(
        id: createdId,
        name: _name.text.trim(),
        statGrowth: _statGrowth,
        rarityId: _rarityId!,
        createdAt: now,
        updatedAt: now,
      ));
    }
    if (mounted) context.pop(createdId); // returns the new id so a picker can auto-select
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Delete ${widget.initial!.name}?', style: AppText.name),
        content: Text('Characters using this class will show "(missing)". This cannot be undone.', style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(classRepositoryProvider).deleteById(widget.initial!.id);
    if (mounted) context.go('/reference/classes');
  }

  @override
  Widget build(BuildContext context) {
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final rarities = cache?.ofType(AppSettingType.rarity) ?? const [];
    final rarityIdByName = {for (final r in rarities) r.name: r.id};
    final rc = _rarityId == null ? AppColors.accentDim : (hexToColor(cache?.color(_rarityId)) ?? AppColors.accentDim);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textDim))),
                Text(_isEdit ? 'Edit class' : 'New class', style: AppText.screenTitle),
                TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
              ]),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                children: [
                  DsTextField(label: 'Name', controller: _name, hint: 'Class name'),
                  const SizedBox(height: 12),
                  PickerField(
                    label: 'Rarity',
                    value: cache?.name(_rarityId),
                    color: rc,
                    options: rarities.map((r) => r.name).toList(),
                    onChanged: (n) => setState(() => _rarityId = rarityIdByName[n]),
                    createLabel: '+ Add new rarity',
                    onCreate: () => context.push('/tools/lists?type=rarity'),
                  ),
                  Padding(padding: const EdgeInsets.only(top: 16, bottom: 8), child: const SectionLabel('Stat growth per level')),
                  StatInputGrid(fields: [for (final d in _statDefs) (id: d.id, label: d.short, color: d.color)], controllers: _growth),
                  const SizedBox(height: 20),
                  AppButton(_isEdit ? 'Save changes' : 'Create', block: true, onPressed: () => guardSave(_save)),
                  if (_isEdit) ...[
                    const SizedBox(height: 10),
                    AppButton('Delete class', variant: AppButtonVariant.danger, block: true, onPressed: _delete),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
