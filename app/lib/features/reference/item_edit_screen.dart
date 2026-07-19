import 'package:collection/collection.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../domain/formatters.dart';
import '../../domain/stats.dart';
import '../../models/ability_cost.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import 'items_widgets.dart';
import 'type_tree_picker.dart';

/// A repeating stat+value bonus row (flat or percent). Percent values are entered
/// as whole numbers and stored as a FRACTION (÷100) so they merge with title
/// percent modifiers at the same scale (C7 / computeCharacterStats).
typedef _BonusRow = ({String statId, TextEditingController ctrl});

/// "8.0" → "8", "7.5" → "7.5".
// (moved to domain/formatters.dart: trimNum)

/// Create (`/reference/item/new`) or edit (`/reference/item/:id/edit`) an item.
/// Every field group shows for every item (user decision); the read-only detail
/// hides empty sections. Items are one unified catalogue (C4/C11).
class ItemEditScreen extends ConsumerWidget {
  const ItemEditScreen({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return const _ItemForm(initial: null);
    final async = ref.watch(itemsProvider);
    final item = async.dataOrNull?.firstWhereOrNull((i) => i.id == id);
    if (async.isLoading && item == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (item == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Item not found.', style: AppText.meta)));
    }
    return _ItemForm(initial: item);
  }
}

class _ItemForm extends ConsumerStatefulWidget {
  const _ItemForm({required this.initial});
  final Item? initial;

  @override
  ConsumerState<_ItemForm> createState() => _ItemFormState();
}

class _ItemFormState extends ConsumerState<_ItemForm> with SaveGuard {
  static const _uuid = Uuid();

  late final TextEditingController _name;
  late final TextEditingController _desc;
  late final TextEditingController _effect;
  late final TextEditingController _dur;
  String _durUnit = 'sec';

  String? _typeId;
  List<String> _tags = [];
  String? _rarityId;
  String? _materialId;
  String? _introBookId;
  String? _introChapter;

  late List<_BonusRow> _flat;
  late List<_BonusRow> _pct;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final it = widget.initial;
    _name = TextEditingController(text: it?.name ?? '');
    _desc = TextEditingController(text: it?.description ?? '');
    _effect = TextEditingController(text: it?.effectNote ?? '');
    _dur = TextEditingController(text: it?.duration != null ? '${it!.duration!.value}' : '');
    _durUnit = it?.duration?.unit.name ?? 'sec';
    _typeId = it?.itemTypeId;
    _tags = [...?it?.itemTypeTags];
    _rarityId = it?.rarityId;
    _materialId = it?.materialId;
    _introBookId = it?.introducedIn?.bookId;
    _introChapter = it?.introducedIn?.chapter;
    // Format WITHOUT rounding — see title_edit; fractional bonuses must survive
    // an open-and-resave untouched.
    _flat = [
      for (final e in (it?.flatBonuses ?? const <String, double>{}).entries)
        (statId: e.key, ctrl: TextEditingController(text: trimNum(e.value))),
    ];
    _pct = [
      for (final e in (it?.percentBonuses ?? const <String, double>{}).entries)
        (statId: e.key, ctrl: TextEditingController(text: trimNum(e.value * 100))),
    ];
  }

  @override
  void dispose() {
    for (final c in [_name, _desc, _effect, _dur]) {
      c.dispose();
    }
    for (final r in [..._flat, ..._pct]) {
      r.ctrl.dispose();
    }
    super.dispose();
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Map<String, double> _collect(List<_BonusRow> rows, {required bool pct}) {
    final out = <String, double>{};
    for (final r in rows) {
      final v = double.tryParse(r.ctrl.text.trim());
      // Skip a parse failure / zero / a single non-finite input (309+-digit garbage);
      // a finite huge row is KEPT and the same-stat SUM is clamped to ±kMaxStat by the
      // converter on write. Only garbage is dropped — valid rows are preserved.
      if (v == null || !v.isFinite || v == 0) continue;
      out[r.statId] = (out[r.statId] ?? 0) + (pct ? v / 100 : v); // same-stat rows sum
    }
    // Overflowed aggregates are clamped to ±kMaxStat by the converter on write (NOT
    // dropped here — that disagreed with the preview, which clamps via StatEngine).
    return out;
  }

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) return _toast('Give the item a name.');
    if (_typeId == null) return _toast('Pick a primary type.');

    final durVal = int.tryParse(_dur.text.trim()) ?? 0;
    final duration = durVal > 0 ? DurationVal(value: durVal, unit: DurationUnit.values.byName(_durUnit)) : null;
    final intro = _introBookId == null ? null : BookRef(bookId: _introBookId!, chapter: _introChapter);
    final repo = ref.read(itemRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;
    String? createdId;
    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        name: _name.text.trim(),
        itemTypeId: _typeId!,
        itemTypeTags: _tags,
        materialId: Value(_materialId),
        rarityId: Value(_rarityId),
        flatBonuses: _collect(_flat, pct: false),
        percentBonuses: _collect(_pct, pct: true),
        duration: Value(duration),
        effectNote: Value(_effect.text.trim().isEmpty ? null : _effect.text.trim()),
        description: Value(_desc.text.trim().isEmpty ? null : _desc.text.trim()),
        introducedIn: Value(intro),
        updatedAt: now,
      ));
    } else {
      createdId = _uuid.v4();
      await repo.upsert(ItemsCompanion.insert(
        id: createdId,
        name: _name.text.trim(),
        itemTypeId: _typeId!,
        itemTypeTags: Value(_tags),
        materialId: Value(_materialId),
        rarityId: Value(_rarityId),
        flatBonuses: Value(_collect(_flat, pct: false)),
        percentBonuses: Value(_collect(_pct, pct: true)),
        duration: Value(duration),
        effectNote: Value(_effect.text.trim().isEmpty ? null : _effect.text.trim()),
        description: Value(_desc.text.trim().isEmpty ? null : _desc.text.trim()),
        introducedIn: Value(intro),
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
        content: Text('Characters equipping this item will show "(missing)". This cannot be undone.', style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(itemRepositoryProvider).deleteById(widget.initial!.id);
    if (mounted) context.go('/reference/items');
  }

  @override
  Widget build(BuildContext context) {
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final booksAsync = ref.watch(booksProvider);
    final books = booksAsync.dataOrNull ?? const [];
    final rarities = cache?.ofType(AppSettingType.rarity) ?? const [];
    final materials = cache?.ofType(AppSettingType.material) ?? const [];
    final rarityIdByName = {for (final r in rarities) r.name: r.id};
    final materialIdByName = {for (final m in materials) m.name: m.id};
    final rc = _rarityId == null ? AppColors.accentDim : (hexToColor(cache?.color(_rarityId)) ?? AppColors.accentDim);
    final booksMap = {for (final b in books) b.title: b.chapters};

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textDim))),
              Text(_isEdit ? 'Edit item' : 'New item', style: AppText.screenTitle),
              TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
              children: [
                DsTextField(label: 'Name', controller: _name, hint: 'Item name'),
                const SizedBox(height: 12),
                _typeField(cache),
                const SizedBox(height: 12),
                _tagsField(cache),
                const SizedBox(height: 12),
                PickerField(
                  label: 'Rarity',
                  value: _rarityId == null ? null : (cache?.name(_rarityId) ?? '(missing)'),
                  placeholder: 'Choose rarity',
                  color: rc,
                  options: rarities.map((r) => r.name).toList(),
                  onChanged: (n) => setState(() => _rarityId = rarityIdByName[n]),
                  onClear: () => setState(() => _rarityId = null),
                  createLabel: '+ Add new rarity',
                  onCreate: () => context.push('/tools/lists?type=rarity'),
                ),
                const SizedBox(height: 12),
                DsTextField(label: 'Description', controller: _desc, hint: 'A short description…', maxLines: 3),
                _sectionLabel('Introduced in', '(optional)'),
                BookChapterPicker(
                  books: booksMap,
                  book: books.firstWhereOrNull((b) => b.id == _introBookId)?.title,
                  missing: bookIdMissing(booksAsync, _introBookId),
                  loading: !booksAsync.hasValue,
                  chapter: _introChapter,
                  onChanged: (title, chapter) => setState(() {
                    // lastWhereOrNull matches booksMap's last-wins (no-op for unique titles).
                    _introBookId = title == null ? null : books.lastWhereOrNull((b) => b.title == title)?.id;
                    _introChapter = chapter;
                  }),
                ),
                const SizedBox(height: 12),
                PickerField(
                  label: 'Material',
                  value: _materialId == null ? null : (cache?.name(_materialId) ?? '(missing)'),
                  placeholder: 'Choose material',
                  color: AppColors.text,
                  options: materials.map((m) => m.name).toList(),
                  onChanged: (n) => setState(() => _materialId = materialIdByName[n]),
                  onClear: () => setState(() => _materialId = null),
                  onCreateNamed: (name) async {
                    final mid = await createManagedValue(ref.read(appSettingRepositoryProvider), AppSettingType.material, name);
                    if (mounted) setState(() => _materialId = mid);
                  },
                  createLabel: '+ Add new material',
                  onCreate: () => context.push('/tools/lists?type=material'),
                ),
                const SizedBox(height: 12),
                _durationField(),
                const SizedBox(height: 12),
                DsTextField(label: 'Effect', controller: _effect, hint: 'e.g. Restores 50 HP', maxLines: 2),
                _sectionLabel('Flat bonuses', null),
                _bonuses(cache, _flat, pct: false),
                _sectionLabel('Percent bonuses', null),
                _bonuses(cache, _pct, pct: true),
                const SizedBox(height: 20),
                AppButton(_isEdit ? 'Save changes' : 'Create', block: true, onPressed: () => guardSave(_save)),
                if (_isEdit) ...[
                  const SizedBox(height: 10),
                  AppButton('Delete item', variant: AppButtonVariant.danger, block: true, onPressed: _delete),
                ],
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _sectionLabel(String t, String? trailing) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 8),
        child: SectionLabel(t, trailing: trailing == null ? null : Text(trailing, style: AppText.meta.copyWith(fontSize: 10))),
      );

  Widget _typeField(SettingsCache? cache) => FieldShell(
        label: 'Primary type',
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: cache == null
              ? null
              : () async {
                  final picked = await showTypeTreeSheet(context, cache, selected: _typeId);
                  if (picked != null && mounted) setState(() => _typeId = picked);
                },
          child: Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Row(children: [
              Expanded(
                child: Text(
                  _typeId == null ? 'Choose a type' : (cache?.breadcrumb(_typeId!) ?? '?'),
                  style: TextStyle(fontSize: 14, color: _typeId == null ? AppColors.textMuted : AppColors.locColor),
                ),
              ),
              const Text('›', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
            ]),
          ),
        ),
      );

  Widget _tagsField(SettingsCache? cache) => FieldShell(
        label: 'Tags',
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          if (_tags.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Wrap(spacing: 6, runSpacing: 6, children: [
                for (final t in _tags) _tagPill(cache?.breadcrumb(t) ?? '?', () => setState(() => _tags = _tags.where((x) => x != t).toList())),
              ]),
            ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: cache == null
                ? null
                : () async {
                    final picked = await showTypeTreeMultiSheet(context, cache, selected: _tags);
                    if (picked != null && mounted) setState(() => _tags = picked);
                  },
            child: Padding(
              padding: EdgeInsets.only(top: _tags.isNotEmpty ? 8 : 2),
              child: Row(children: [
                Expanded(
                    child: Text(_tags.isEmpty ? 'Add tags' : '+ Edit tags',
                        style: const TextStyle(fontSize: 13, color: AppColors.accent))),
                const Text('›', style: TextStyle(color: AppColors.textMuted, fontSize: 13)),
              ]),
            ),
          ),
        ]),
      );

  // Cross-branch role tag: dashed-border pill of the full path (C11).
  Widget _tagPill(String label, VoidCallback onRemove) => DashedBorder(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
          child: Row(mainAxisSize: MainAxisSize.min, spacing: 6, children: [
            Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textDim)),
            GestureDetector(onTap: onRemove, child: const Icon(LucideIcons.x, size: 11, color: AppColors.textMuted)),
          ]),
        ),
      );

  Widget _durationField() => FieldShell(
        label: 'Duration (optional)',
        child: DurationField(
          valueController: _dur,
          unit: _durUnit,
          onUnitChanged: (u) => setState(() => _durUnit = u ?? 'sec'),
        ),
      );

  Widget _bonuses(SettingsCache? cache, List<_BonusRow> rows, {required bool pct}) {
    final defs = statDefsOf(cache);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (var i = 0; i < rows.length; i++) _bonusRow(defs, rows, i, pct: pct),
      if (defs.isNotEmpty)
        GestureDetector(
          onTap: () => setState(() {
            final used = rows.map((r) => r.statId).toSet();
            final def = defs.firstWhereOrNull((d) => !used.contains(d.id)) ?? defs.first;
            (pct ? _pct : _flat).add((statId: def.id, ctrl: TextEditingController(text: '0')));
          }),
          behavior: HitTestBehavior.opaque,
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(vertical: 12),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(10)),
            child: Text('+ Add bonus', style: AppText.body.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
          ),
        ),
    ]);
  }

  Widget _bonusRow(List<StatDef> defs, List<_BonusRow> rows, int i, {required bool pct}) {
    final row = rows[i];
    final def = defs.firstWhereOrNull((d) => d.id == row.statId);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        surface: true,
        child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(
            flex: 4,
            child: PickerField(
              label: 'Stat',
              value: def?.name ?? '(stat)',
              color: def?.color ?? AppColors.text,
              options: defs.map((d) => d.name).toList(),
              onChanged: (n) {
                final picked = defs.firstWhereOrNull((d) => d.name == n);
                if (picked == null) return;
                setState(() => rows[i] = (statId: picked.id, ctrl: row.ctrl));
              },
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: TextField(
              controller: row.ctrl,
              keyboardType: const TextInputType.numberWithOptions(signed: true),
              // No length cap (shared rationale with title modifiers): a converter-
              // clamped bonus can exceed a cap's width, so a cap would TRUNCATE it on
              // edit. Safety is at the converter (clamp on load) + StatEngine.
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.\-]'))],
              cursorColor: AppColors.accent,
              style: const TextStyle(fontSize: 13, color: AppColors.text),
              decoration: InputDecoration(
                isDense: true,
                hintText: 'value',
                suffixText: pct ? '%' : null,
                hintStyle: const TextStyle(fontSize: 12, color: AppColors.textMuted),
                enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
              ),
            ),
          ),
          InkWell(
            onTap: () => setState(() {
              row.ctrl.dispose();
              (pct ? _pct : _flat).removeAt(i);
            }),
            borderRadius: BorderRadius.circular(6),
            child: const Padding(padding: EdgeInsets.all(4), child: Icon(LucideIcons.x, size: 15, color: AppColors.danger)),
          ),
        ]),
      ),
    );
  }
}
