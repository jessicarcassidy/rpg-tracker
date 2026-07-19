import 'package:collection/collection.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart' hide Title;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../domain/formatters.dart';
import '../../domain/stat_engine.dart';
import '../../domain/stats.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';

/// Create/edit a title. Percent modifiers are stored as a FRACTION (÷100 on save,
/// ×100 on load); same-stat rows of the same kind sum (matches StatEngine.mergeMods).
class TitleEditScreen extends ConsumerWidget {
  const TitleEditScreen({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return const _TitleForm(initial: null);
    final async = ref.watch(titlesProvider);
    final title = async.dataOrNull?.firstWhereOrNull((t) => t.id == id);
    if (async.isLoading) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (title == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Title not found.', style: AppText.meta)));
    }
    return _TitleForm(initial: title);
  }
}

typedef _Mod = ({String statId, TextEditingController ctrl, bool isPct});

/// "13.0" → "13", "12.5" → "12.5".
// (moved to domain/formatters.dart: trimNum)

class _TitleForm extends ConsumerStatefulWidget {
  const _TitleForm({required this.initial});
  final Title? initial;

  @override
  ConsumerState<_TitleForm> createState() => _TitleFormState();
}

class _TitleFormState extends ConsumerState<_TitleForm> with SaveGuard {
  static const _uuid = Uuid();

  late final TextEditingController _name;
  late final List<StatDef> _statDefs;
  late List<_Mod> _rows;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final t = widget.initial;
    _name = TextEditingController(text: t?.name ?? '');
    _statDefs = statDefsOf(ref.read(settingsCacheProvider).dataOrNull);
    _rows = [
      // Format WITHOUT rounding — rounding on load silently mutated fractional
      // modifiers (12.5% -> 13%) on the next save.
      for (final e in (t?.percentModifiers ?? const <String, double>{}).entries)
        (statId: e.key, ctrl: TextEditingController(text: trimNum(e.value * 100)), isPct: true),
      for (final e in (t?.flatModifiers ?? const <String, double>{}).entries)
        (statId: e.key, ctrl: TextEditingController(text: trimNum(e.value)), isPct: false),
    ];
  }

  @override
  void dispose() {
    _name.dispose();
    for (final r in _rows) {
      r.ctrl.dispose();
    }
    super.dispose();
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) return _toast('Give the title a name.');
    final percent = <String, double>{};
    final flat = <String, double>{};
    for (final r in _rows) {
      final v = double.tryParse(r.ctrl.text.trim());
      // Skip a parse failure / zero / a single non-finite input (309+-digit garbage);
      // the preview does the same, so they agree. A finite row that's huge is KEPT and
      // its same-stat SUM is clamped to ±kMaxStat by the converter on write (below).
      if (v == null || !v.isFinite || v == 0) continue;
      if (r.isPct) {
        percent[r.statId] = (percent[r.statId] ?? 0) + v / 100; // store as fraction; same-stat sums
      } else {
        flat[r.statId] = (flat[r.statId] ?? 0) + v;
      }
    }
    // An aggregate that overflows to Infinity is NOT dropped here (that made the
    // preview — which clamps through StatEngine — disagree with the saved value): the
    // converter clamps it to ±kMaxStat on write, matching the preview.
    final repo = ref.read(titleRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;
    String? createdId;
    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        name: _name.text.trim(),
        percentModifiers: percent,
        flatModifiers: flat,
        updatedAt: now,
      ));
    } else {
      createdId = _uuid.v4();
      await repo.upsert(TitlesCompanion.insert(
        id: createdId,
        name: _name.text.trim(),
        percentModifiers: Value(percent),
        flatModifiers: Value(flat),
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
        content: Text('Characters and location achievements referencing it will drop the link. This cannot be undone.',
            style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(titleRepositoryProvider).deleteById(widget.initial!.id);
    if (mounted) context.go('/reference/titles');
  }

  @override
  Widget build(BuildContext context) {
    // Live preview against the first defined stat.
    final previewDef = _statDefs.isEmpty ? null : _statDefs.first;
    double pvPct = 0, pvFlat = 0;
    if (previewDef != null) {
      for (final r in _rows) {
        if (r.statId != previewDef.id) continue;
        final pp = double.tryParse(r.ctrl.text.trim());
        final v = (pp != null && pp.isFinite) ? pp : 0.0;
        if (r.isPct) {
          pvPct += v / 100;
        } else {
          pvFlat += v;
        }
      }
    }
    // Compute the preview through StatEngine — the single C7 implementation — so
    // it can't drift from the real calc (previews disagreeing with the engine was
    // a recurring bug). A level-1 character, base 100, this title's summed mods;
    // the engine owns the epsilon, the finite guard, the floor and the 0-clamp.
    final finalVal = const StatEngine().calculate(
      base: const StatBlock({'_': 100}),
      growth: const StatBlock(),
      level: 1,
      percentMods: {'_': pvPct},
      flatMods: {'_': pvFlat},
    )['_'];
    final pvName = previewDef?.short ?? 'stat';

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
                Text(_isEdit ? 'Edit title' : 'New title', style: AppText.screenTitle),
                TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
              ]),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                children: [
                  DsTextField(label: 'Name', controller: _name, hint: 'Title name'),
                  Padding(
                    padding: const EdgeInsets.only(top: 16, bottom: 8),
                    child: SectionLabel('Stat modifiers',
                        trailing: Text('(% before flat, across all titles)', style: AppText.meta.copyWith(fontSize: 10))),
                  ),
                  for (var i = 0; i < _rows.length; i++) _modRow(i),
                  _addRow(),
                  const SizedBox(height: 10),
                  AppCard(
                    child: Text(
                      previewDef == null
                          ? 'Define stats in Tools › Manage lists to preview modifiers.'
                          : (pvPct == 0 && pvFlat == 0)
                              ? 'Preview: no $pvName modifiers — a 100 $pvName character stays 100 $pvName.'
                              : 'Preview on 100 $pvName: 100 × ${trimNum(1 + pvPct)}'
                                  '${pvFlat != 0 ? ' ${pvFlat >= 0 ? '+' : '−'} ${trimNum(pvFlat.abs())}' : ''} = $finalVal $pvName',
                      style: AppText.sub,
                    ),
                  ),
                  const SizedBox(height: 20),
                  AppButton(_isEdit ? 'Save changes' : 'Create', block: true, onPressed: () => guardSave(_save)),
                  if (_isEdit) ...[
                    const SizedBox(height: 10),
                    AppButton('Delete title', variant: AppButtonVariant.danger, block: true, onPressed: _delete),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _modRow(int i) {
    final row = _rows[i];
    final def = _statDefs.firstWhereOrNull((d) => d.id == row.statId);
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
              options: _statDefs.map((d) => d.name).toList(),
              onChanged: (n) {
                final picked = _statDefs.firstWhereOrNull((d) => d.name == n);
                if (picked == null) return;
                setState(() => _rows[i] = (statId: picked.id, ctrl: row.ctrl, isPct: row.isPct));
              },
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: TextField(
              controller: row.ctrl,
              keyboardType: const TextInputType.numberWithOptions(signed: true),
              // No length cap: a stored modifier can be up to ±kMaxStat (converter-
              // clamped), wider than a cap would allow — a cap would TRUNCATE it on
              // edit. Overflow safety lives in the converter (clamp on load) and
              // StatEngine (clamp output), never the field.
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.\-]'))],
              onChanged: (_) => setState(() {}),
              cursorColor: AppColors.accent,
              style: const TextStyle(fontSize: 13, color: AppColors.text),
              decoration: const InputDecoration(
                isDense: true,
                hintText: 'value',
                hintStyle: TextStyle(fontSize: 12, color: AppColors.textMuted),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 92,
            child: SegmentedToggle(
              segments: const ['%', 'Flat'],
              activeIndex: row.isPct ? 0 : 1,
              onChanged: (k) => setState(() => _rows[i] = (statId: row.statId, ctrl: row.ctrl, isPct: k == 0)),
            ),
          ),
          InkWell(
            onTap: () => setState(() {
              _rows[i].ctrl.dispose();
              _rows = [..._rows]..removeAt(i);
            }),
            borderRadius: BorderRadius.circular(6),
            child: const Padding(padding: EdgeInsets.all(4), child: Icon(LucideIcons.x, size: 15, color: AppColors.danger)),
          ),
        ]),
      ),
    );
  }

  Widget _addRow() => GestureDetector(
        onTap: _statDefs.isEmpty
            ? null
            : () => setState(() => _rows = [..._rows, (statId: _statDefs.first.id, ctrl: TextEditingController(text: '0'), isPct: true)]),
        behavior: HitTestBehavior.opaque,
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(vertical: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(10)),
          child: Text('+ Add modifier', style: AppText.body.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
        ),
      );
}
