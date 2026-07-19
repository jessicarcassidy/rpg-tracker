import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../domain/formatters.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';

const _uuid = Uuid();

/// A removable card wrapping one editor row.
class _RowCard extends StatelessWidget {
  const _RowCard({required this.child, required this.onRemove});
  final Widget child;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: AppCard(
          surface: true,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: onRemove,
                borderRadius: BorderRadius.circular(6),
                child: const Padding(padding: EdgeInsets.all(4), child: Icon(LucideIcons.x, size: 15, color: AppColors.danger)),
              ),
            ),
            child,
          ]),
        ),
      );
}

Widget _noteField(String? initial, String hint, ValueChanged<String?> onChanged, {Key? key}) => TextFormField(
      key: key,
      initialValue: initial,
      onChanged: (v) => onChanged(v.trim().isEmpty ? null : v.trim()),
      cursorColor: AppColors.accent,
      style: const TextStyle(fontSize: 13, color: AppColors.text),
      decoration: InputDecoration(
        isDense: true,
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13, color: AppColors.textMuted),
        border: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
        enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
      ),
    );

Widget _numField(int? initial, String hint, ValueChanged<int?> onChanged, {Key? key}) => TextFormField(
      key: key,
      initialValue: initial?.toString(),
      keyboardType: TextInputType.number,
      onChanged: (v) => onChanged(int.tryParse(v.trim())),
      cursorColor: AppColors.accent,
      style: const TextStyle(fontSize: 13, color: AppColors.text),
      decoration: InputDecoration(
        isDense: true,
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13, color: AppColors.textMuted),
        border: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
        enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
      ),
    );

/// Decimal-tolerant percent field: "12.5" stays 12.5 (the old int parse silently
/// CLEARED fractional values); invalid text keeps the last valid value.
Widget _decField(double? initial, String hint, ValueChanged<double?> onChanged, {Key? key}) => TextFormField(
      key: key,
      initialValue: initial == null ? null : _fmtNum(initial),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      // Digits + one dot only: blocks "Infinity"/"NaN", which double.tryParse accepts
      // and which then throw in jsonEncode / _fmtNum on save. No length cap: a
      // converter-clamped value can exceed a cap's width, so a cap would TRUNCATE it
      // on edit; the parse guard below + the converter clamp bound the value instead.
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
      onChanged: (v) {
        final t = v.trim();
        if (t.isEmpty) return onChanged(null);
        final parsed = double.tryParse(t);
        if (parsed != null && parsed.isFinite) onChanged(parsed); // parse failure/non-finite: keep last valid
      },
      cursorColor: AppColors.accent,
      style: const TextStyle(fontSize: 13, color: AppColors.text),
      decoration: InputDecoration(
        isDense: true,
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13, color: AppColors.textMuted),
        border: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
        enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
      ),
    );

/// "12.0" → "12", "12.5" → "12.5". Guards non-finite (round()/'$v' on Infinity
/// would throw / print "Infinity") — the input cap makes this a seatbelt.
String _fmtNum(double v) => !v.isFinite ? '0' : (v == v.roundToDouble() ? '${v.round()}' : '$v');

Widget _addButton(String label, VoidCallback? onTap) =>
    AppButton(label, variant: AppButtonVariant.secondary, block: true, onPressed: onTap);

// --- Home history (C3) ---

class HomeHistoryEditor extends StatefulWidget {
  const HomeHistoryEditor({super.key, required this.value, required this.locations, required this.onChanged});

  final List<HomeHistoryEntry> value;
  final List<Location> locations;
  final ValueChanged<List<HomeHistoryEntry>> onChanged;

  @override
  State<HomeHistoryEditor> createState() => _HomeHistoryEditorState();
}

class _HomeHistoryEditorState extends State<HomeHistoryEditor> {
  late List<String> _ids = [for (final _ in widget.value) _uuid.v4()];

  void _set(int i, HomeHistoryEntry e) {
    final list = [...widget.value];
    if (e.current) {
      for (var j = 0; j < list.length; j++) {
        if (j != i && list[j].current) list[j] = list[j].copyWith(current: false);
      }
    }
    list[i] = e;
    widget.onChanged(list);
  }

  void _add() {
    setState(() => _ids = [..._ids, _uuid.v4()]);
    widget.onChanged([
      ...widget.value,
      HomeHistoryEntry(locationId: widget.locations.first.id, current: widget.value.every((e) => !e.current)),
    ]);
  }

  void _remove(int i) {
    final wasCurrent = widget.value[i].current;
    final next = [...widget.value]..removeAt(i);
    // "Exactly one current" (C3 convention): removing the current home promotes
    // the first remaining one instead of leaving zero.
    if (wasCurrent && next.isNotEmpty) {
      next[0] = next[0].copyWith(current: true);
    }
    setState(() => _ids = [..._ids]..removeAt(i));
    widget.onChanged(next);
  }

  @override
  Widget build(BuildContext context) {
    final names = widget.locations.map((l) => l.name).toList();
    final idByName = {for (final l in widget.locations) l.name: l.id};
    final nameById = {for (final l in widget.locations) l.id: l.name};

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < widget.value.length; i++)
        _RowCard(
          onRemove: () => _remove(i),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            PickerField(
              label: 'Location',
              value: nameById[widget.value[i].locationId],
              color: AppColors.locColor,
              options: names,
              onChanged: (n) => _set(i, widget.value[i].copyWith(locationId: idByName[n] ?? widget.value[i].locationId)),
              createLabel: '+ Add new location',
              onCreate: () => context.push('/world/location/new'),
            ),
            const SizedBox(height: 6),
            Row(children: [
              Expanded(
                  child: _numField(widget.value[i].tier, 'Tier',
                      (v) => _set(i, widget.value[i].copyWith(tier: v)),
                      key: ValueKey('${_ids[i]}t'))),
              const SizedBox(width: 12),
              Expanded(
                  child: _numField(widget.value[i].level, 'Level',
                      (v) => _set(i, widget.value[i].copyWith(level: v)),
                      key: ValueKey('${_ids[i]}l'))),
            ]),
            _noteField(widget.value[i].note, 'Note (e.g. "Moved here after the Siege")',
                (v) => _set(i, widget.value[i].copyWith(note: v)),
                key: ValueKey('${_ids[i]}n')),
            const SizedBox(height: 6),
            InkWell(
              // Radio-style: exactly one current home — selecting a row clears
              // the others; the current row can't be toggled off into "none".
              onTap: widget.value[i].current
                  ? null
                  : () => widget.onChanged([
                        for (var j = 0; j < widget.value.length; j++)
                          widget.value[j].copyWith(current: j == i),
                      ]),
              child: Row(children: [
                Icon(widget.value[i].current ? LucideIcons.circleCheck : LucideIcons.circle,
                    size: 16, color: widget.value[i].current ? AppColors.accent : AppColors.textMuted),
                const SizedBox(width: 6),
                Text('Current home', style: AppText.meta),
              ]),
            ),
          ]),
        ),
      _addButton('+ Add home', widget.locations.isEmpty ? null : _add),
    ]);
  }
}

// --- Places / movement trace (C19) ---

class PlacesEditor extends StatefulWidget {
  const PlacesEditor({super.key, required this.value, required this.locations, required this.onChanged});

  final List<PlaceEvent> value;
  final List<Location> locations;
  final ValueChanged<List<PlaceEvent>> onChanged;

  @override
  State<PlacesEditor> createState() => _PlacesEditorState();
}

class _PlacesEditorState extends State<PlacesEditor> {
  late List<String> _ids = [for (final _ in widget.value) _uuid.v4()];

  void _set(int i, PlaceEvent e) {
    final list = [...widget.value]..[i] = e;
    widget.onChanged(list);
  }

  void _add() {
    setState(() => _ids = [..._ids, _uuid.v4()]);
    widget.onChanged([
      ...widget.value,
      PlaceEvent(locationId: widget.locations.first.id, kind: PlaceKind.visit, seq: widget.value.length),
    ]);
  }

  void _remove(int i) {
    setState(() => _ids = [..._ids]..removeAt(i));
    // renumber seq
    final list = [...widget.value]..removeAt(i);
    widget.onChanged([for (var j = 0; j < list.length; j++) list[j].copyWith(seq: j)]);
  }

  @override
  Widget build(BuildContext context) {
    final names = widget.locations.map((l) => l.name).toList();
    final idByName = {for (final l in widget.locations) l.name: l.id};
    final nameById = {for (final l in widget.locations) l.id: l.name};

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < widget.value.length; i++)
        _RowCard(
          onRemove: () => _remove(i),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Row(children: [
              SizedBox(width: 28, child: Text('${i + 1}', style: AppText.cinzel(14, color: AppColors.textMuted))),
              Expanded(
                child: PickerField(
                  label: 'Place',
                  value: nameById[widget.value[i].locationId],
                  color: AppColors.locColor,
                  options: names,
                  onChanged: (n) => _set(i, widget.value[i].copyWith(locationId: idByName[n] ?? widget.value[i].locationId)),
                  createLabel: '+ Add new location',
                  onCreate: () => context.push('/world/location/new'),
                ),
              ),
            ]),
            const SizedBox(height: 8),
            SegmentedToggle(
              segments: const ['Visit', 'Home'],
              activeIndex: widget.value[i].kind == PlaceKind.home ? 1 : 0,
              onChanged: (k) => _set(i, widget.value[i].copyWith(kind: k == 1 ? PlaceKind.home : PlaceKind.visit)),
            ),
            _noteField(widget.value[i].note, 'Note', (v) => _set(i, widget.value[i].copyWith(note: v)),
                key: ValueKey('${_ids[i]}n')),
          ]),
        ),
      _addButton('+ Add stop', widget.locations.isEmpty ? null : _add),
    ]);
  }
}

// --- Location demographics (species → percentage) ---

class DemographicsEditor extends StatefulWidget {
  const DemographicsEditor({
    super.key,
    required this.value,
    required this.species,
    required this.onChanged,
    this.onCreateSpecies,
  });

  final Map<String, double> value; // speciesId → percent
  final List<({String id, String name})> species;
  final ValueChanged<Map<String, double>> onChanged;
  final Future<String> Function(String name)? onCreateSpecies;

  @override
  State<DemographicsEditor> createState() => _DemographicsEditorState();
}

class _DemographicsEditorState extends State<DemographicsEditor> {
  late List<MapEntry<String, double>> _rows = widget.value.entries.toList();
  late List<String> _ids = [for (final _ in _rows) _uuid.v4()];

  void _emit() => widget.onChanged({for (final e in _rows) e.key: e.value});

  void _setSpecies(int i, String id) {
    setState(() => _rows[i] = MapEntry(id, _rows[i].value));
    _emit();
  }

  void _setPct(int i, double v) {
    _rows[i] = MapEntry(_rows[i].key, v < 0 ? 0 : v); // negative weights render garbage arcs
    _emit();
  }

  void _remove(int i) {
    setState(() {
      _rows = [..._rows]..removeAt(i);
      _ids = [..._ids]..removeAt(i);
    });
    _emit();
  }

  void _add() {
    // One row per species — a map can't hold duplicates, and last-wins used to
    // silently drop rows on save.
    final used = {for (final r in _rows) r.key};
    final free = widget.species.where((sp) => !used.contains(sp.id)).toList();
    if (free.isEmpty) return;
    setState(() {
      _rows = [..._rows, MapEntry(free.first.id, 0)];
      _ids = [..._ids, _uuid.v4()];
    });
    _emit();
  }

  @override
  Widget build(BuildContext context) {
    final idByName = {for (final s in widget.species) s.name: s.id};
    final nameById = {for (final s in widget.species) s.id: s.name};
    final total = _rows.fold<double>(0, (a, e) => a + e.value);

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < _rows.length; i++)
        _RowCard(
          onRemove: () => _remove(i),
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Expanded(
              flex: 3,
              child: PickerField(
                label: 'Species',
                value: nameById[_rows[i].key],
                color: AppColors.hp,
                // A species already used by another row is not offered again.
                options: [
                  for (final sp in widget.species)
                    if (sp.id == _rows[i].key || !_rows.any((r) => r.key == sp.id)) sp.name,
                ],
                onChanged: (n) => _setSpecies(i, idByName[n] ?? _rows[i].key),
                onCreateNamed: widget.onCreateSpecies == null
                    ? null
                    : (name) async {
                        final id = await widget.onCreateSpecies!(name);
                        if (mounted) _setSpecies(i, id);
                      },
                createLabel: '+ Add new species',
                onCreate: () => context.push('/tools/lists?type=species'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: _numField(_rows[i].value.round(), '%', (v) => _setPct(i, (v ?? 0).toDouble()),
                  key: ValueKey('${_ids[i]}p')),
            ),
          ]),
        ),
      if (_rows.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text('Total: ${total.isFinite ? trimNum(total) : '0'}%',
              // trimNum shows the REAL value; green only when it rounds to exactly 100
              // (tolerance 5e-5 matches trimNum's 4-dp display), so a genuine sub-percent
              // gap like 99.96 reads as 99.96 and NOT a green 100%.
              style: AppText.meta.copyWith(
                  color: total.isFinite && (total - 100).abs() < 5e-5 ? AppColors.hp : AppColors.textMuted)),
        ),
      _addButton('+ Add species',
          widget.species.isEmpty || _rows.length >= widget.species.length ? null : _add),
    ]);
  }
}

// --- Loot / creature drops (C12) ---

class LootEditor extends StatefulWidget {
  const LootEditor({super.key, required this.value, required this.items, required this.onChanged});

  final List<LootEntry> value;
  final List<Item> items;
  final ValueChanged<List<LootEntry>> onChanged;

  @override
  State<LootEditor> createState() => _LootEditorState();
}

class _LootEditorState extends State<LootEditor> {
  late List<String> _ids = [for (final _ in widget.value) _uuid.v4()];

  void _set(int i, LootEntry e) => widget.onChanged([...widget.value]..[i] = e);

  void _add() {
    setState(() => _ids = [..._ids, _uuid.v4()]);
    widget.onChanged([...widget.value, LootEntry(itemRef: widget.items.isNotEmpty ? widget.items.first.id : '')]);
  }

  void _remove(int i) {
    setState(() => _ids = [..._ids]..removeAt(i));
    widget.onChanged([...widget.value]..removeAt(i));
  }

  @override
  Widget build(BuildContext context) {
    final names = widget.items.map((it) => it.name).toList();
    final idByName = {for (final it in widget.items) it.name: it.id};
    final nameById = {for (final it in widget.items) it.id: it.name};

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < widget.value.length; i++)
        _RowCard(
          onRemove: () => _remove(i),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            PickerField(
              label: 'Item',
              value: nameById[widget.value[i].itemRef] ?? widget.value[i].itemRef,
              color: AppColors.accent,
              options: names,
              onChanged: (n) => _set(i, widget.value[i].copyWith(itemRef: idByName[n] ?? widget.value[i].itemRef)),
              createLabel: '+ Add new item',
              onCreate: () => context.push('/reference/item/new'),
            ),
            _noteField(widget.value[i].note, 'Note (optional)',
                (v) => _set(i, widget.value[i].copyWith(note: v)),
                key: ValueKey('${_ids[i]}n')),
            const SizedBox(height: 6),
            _decField(widget.value[i].dropChance, 'Drop %',
                (v) => _set(i, widget.value[i].copyWith(dropChance: v)),
                key: ValueKey('${_ids[i]}d')),
          ]),
        ),
      _addButton('+ Add loot', widget.items.isEmpty ? null : _add),
    ]);
  }
}
