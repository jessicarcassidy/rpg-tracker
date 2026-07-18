import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../app/riverpod_ext.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../app/theme/hex.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/repositories.dart';
import '../../models/enums.dart';
import '../../widgets/widgets.dart';

/// Tools › Manage lists (C6/C11) — CRUD over the managed `app_settings` lookups.
/// Rarities carry a user-editable colour via an RGB picker; the rest are plain
/// name lists. Writes flow through the settings cache, so recolours are live.
class ManageListsScreen extends ConsumerStatefulWidget {
  const ManageListsScreen({super.key, this.initialType});

  /// Opens straight to this list's tab (deep-link from a picker's "+ Add new …").
  final AppSettingType? initialType;

  @override
  ConsumerState<ManageListsScreen> createState() => _ManageListsScreenState();
}

typedef _Tab = ({String label, AppSettingType type, bool colored});

class _ManageListsScreenState extends ConsumerState<ManageListsScreen> {
  static const _uuid = Uuid();
  static const _tabs = <_Tab>[
    (label: 'Stats', type: AppSettingType.stat, colored: true),
    (label: 'Rarities', type: AppSettingType.rarity, colored: true),
    (label: 'Materials', type: AppSettingType.material, colored: false),
    (label: 'Location types', type: AppSettingType.location_type, colored: false),
    (label: 'Species', type: AppSettingType.species, colored: false),
    (label: 'Series', type: AppSettingType.series, colored: false),
    (label: 'Occupations', type: AppSettingType.occupations, colored: false),
  ];

  // New stats auto-pick the next palette colour (matches domain/stats fallback),
  // so a fresh stat is coloured without the user having to open the picker.
  static const _statPalette = ['#E05656', '#E0894A', '#4ABA7A', '#C9A84C', '#5B8DEE', '#7F77DD', '#1D9E75', '#D96BA0'];

  late _Tab _tab;
  String? _colorEditId; // rarity whose picker is open
  int _r = 136, _g = 136, _b = 136;
  final _add = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tab = _tabs.firstWhere((t) => t.type == widget.initialType, orElse: () => _tabs.first);
  }

  @override
  void dispose() {
    _add.dispose();
    super.dispose();
  }

  Repository<AppSetting> get _repo => ref.read(appSettingRepositoryProvider);

  // Renames are buffered per row and committed on done/tap-outside — a write per
  // keystroke persisted every intermediate prefix (and rebuilt the cache each time).
  final _pendingNames = <String, String>{};

  void _bufferRename(AppSetting s, String v) => _pendingNames[s.id] = v;

  // Every single-field commit RE-READS the row first: upsert is insertOrReplace
  // (whole-row), so committing the abbrev from a stale build-time row would
  // otherwise revert a name just committed by the sibling field (and vice-versa).
  Future<void> _commitRename(AppSetting s) async {
    final v = _pendingNames.remove(s.id);
    if (v == null) return;
    final name = v.trim();
    final fresh = await _repo.getById(s.id) ?? s;
    if (name.isEmpty || name == fresh.name) return;
    await _repo.upsert(fresh.copyWith(name: name, updatedAt: DateTime.now().millisecondsSinceEpoch));
  }

  // Abbrev is buffered like the name (was a full-row upsert + cache rebuild PER
  // keystroke, which also raced the rename — the later write reverted the other).
  final _pendingAbbrev = <String, String>{};
  void _bufferAbbrev(AppSetting s, String v) => _pendingAbbrev[s.id] = v;

  Future<void> _commitAbbrev(AppSetting s) async {
    final v = _pendingAbbrev.remove(s.id);
    if (v == null) return;
    final code = v.trim();
    final next = code.isEmpty ? null : code.toUpperCase();
    final fresh = await _repo.getById(s.id) ?? s;
    if (next == fresh.abbrev) return;
    await _repo.upsert(fresh.copyWith(abbrev: Value(next), updatedAt: DateTime.now().millisecondsSinceEpoch));
  }

  /// Persist any buffered name/abbrev for [s] and return the FRESH row. Row
  /// actions (colour/reorder) must call this first: they copyWith a build-time
  /// row, so writing without flushing would clobber a just-typed rename with the
  /// stale old name (onTapOutside commits the rename on pointer-down, the action
  /// wrote the stale row on pointer-up).
  Future<AppSetting> _flushAndRefresh(AppSetting s) async {
    await _commitRename(s);
    await _commitAbbrev(s);
    return await _repo.getById(s.id) ?? s;
  }

  /// Fire-and-forget flush of every buffered edit — for hardware/gesture back,
  /// which triggers neither onFieldSubmitted nor onTapOutside (dispose can't await).
  void _flushAllPending() {
    // Capture the repo BEFORE the async gap: this runs on pop, so `ref.read`
    // inside the .then callback could fire after the widget is disposed and throw,
    // dropping the write. The repo instance holds the db directly and survives.
    final repo = _repo;
    for (final id in {..._pendingNames.keys, ..._pendingAbbrev.keys}) {
      // Fold name + abbrev into ONE write per row: running _commitRename and
      // _commitAbbrev separately here (both fired by the same pop) could interleave
      // their re-read/write and lose one under insertOrReplace.
      final n = _pendingNames.remove(id);
      final ab = _pendingAbbrev.remove(id);
      repo.getById(id).then((row) {
        if (row == null) return;
        var next = row;
        if (n != null && n.trim().isNotEmpty && n.trim() != row.name) next = next.copyWith(name: n.trim());
        if (ab != null) {
          final code = ab.trim().isEmpty ? null : ab.trim().toUpperCase();
          if (code != row.abbrev) next = next.copyWith(abbrev: Value(code));
        }
        if (next != row) repo.upsert(next.copyWith(updatedAt: DateTime.now().millisecondsSinceEpoch));
      });
    }
  }

  Future<void> _saveColor(AppSetting s) async {
    final fresh = await _flushAndRefresh(s);
    await _repo.upsert(fresh.copyWith(color: Value(_rgbToHex(_r, _g, _b)), updatedAt: DateTime.now().millisecondsSinceEpoch));
    if (!mounted) return;
    setState(() => _colorEditId = null);
  }

  String _autoCode(String name) {
    final n = name.trim();
    return n.length >= 3 ? n.substring(0, 3).toUpperCase() : n.toUpperCase();
  }

  /// How many records reference this managed value (best-effort, by type).
  Future<int> _usageCount(AppSetting s) async {
    final chars = await ref.read(characterRepositoryProvider).getAll();
    switch (s.type) {
      case AppSettingType.stat:
        final classes = await ref.read(classRepositoryProvider).getAll();
        final titles = await ref.read(titleRepositoryProvider).getAll();
        final items = await ref.read(itemRepositoryProvider).getAll();
        final abilities = await ref.read(abilityRepositoryProvider).getAll();
        return chars.where((c) => c.baseStats.values.containsKey(s.id)).length +
            classes.where((c) => c.statGrowth.values.containsKey(s.id)).length +
            titles.where((t) => t.percentModifiers.containsKey(s.id) || t.flatModifiers.containsKey(s.id)).length +
            items.where((i) => i.percentBonuses.containsKey(s.id) || i.flatBonuses.containsKey(s.id)).length +
            // Ability min-stat gates reference stats too (C15) — omitting them made
            // a gate-only stat report "Nothing references it" before deletion.
            abilities.where((a) => a.baseRequirements.minStats.any((m) => m.stat == s.id)).length;
      case AppSettingType.rarity:
        final classes = await ref.read(classRepositoryProvider).getAll();
        final items = await ref.read(itemRepositoryProvider).getAll();
        return classes.where((c) => c.rarityId == s.id).length + items.where((i) => i.rarityId == s.id).length;
      case AppSettingType.material:
        return (await ref.read(itemRepositoryProvider).getAll()).where((i) => i.materialId == s.id).length;
      case AppSettingType.location_type:
        return (await ref.read(locationRepositoryProvider).getAll()).where((l) => l.locationTypeId == s.id).length;
      case AppSettingType.species:
        final people = await ref.read(notablePersonRepositoryProvider).getAll();
        final locations = await ref.read(locationRepositoryProvider).getAll();
        return chars.where((c) => c.speciesId == s.id).length +
            people.where((p) => p.speciesId == s.id).length +
            locations.where((l) => l.demographics.containsKey(s.id)).length;
      case AppSettingType.series:
        return (await ref.read(bookRepositoryProvider).getAll()).where((b) => b.seriesId == s.id).length;
      case AppSettingType.occupations:
        return (await ref.read(notablePersonRepositoryProvider).getAll()).where((p) => p.occupationId == s.id).length;
      case AppSettingType.item_type:
        return (await ref.read(itemRepositoryProvider).getAll())
            .where((i) => i.itemTypeId == s.id || i.itemTypeTags.contains(s.id))
            .length;
    }
  }

  /// Destructive + previously one mis-tap: confirm, with a live usage count.
  Future<void> _delete(AppSetting s) async {
    final used = await _usageCount(s);
    if (!mounted) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Delete ${s.name}?', style: AppText.name),
        content: Text(
          used == 0
              ? 'Nothing references it. This cannot be undone.'
              : '$used record${used == 1 ? '' : 's'} reference${used == 1 ? 's' : ''} it and will show "(missing)". '
                  'A re-created value gets a new identity, so the links do not come back. This cannot be undone.',
          style: AppText.meta,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await _repo.deleteById(s.id);
    if (!mounted) return;
    if (_colorEditId == s.id) setState(() => _colorEditId = null);
  }

  Future<void> _addValue(List<AppSetting> rows) async {
    final name = _add.text.trim();
    if (name.isEmpty) return;
    if (rows.any((r) => r.name.toLowerCase() == name.toLowerCase())) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('"$name" already exists.')));
      return;
    }
    final maxSort = rows.isEmpty ? -1 : rows.map((r) => r.sortOrder).reduce((a, b) => a > b ? a : b);
    final now = DateTime.now().millisecondsSinceEpoch;
    final newColor = _tab.type == AppSettingType.stat
        ? _statPalette[rows.length % _statPalette.length]
        : (_tab.colored ? '#888888' : null);
    await _repo.upsert(AppSettingsCompanion.insert(
      id: _uuid.v4(),
      type: _tab.type,
      name: name,
      color: Value(newColor),
      sortOrder: Value(maxSort + 1),
      createdAt: now,
      updatedAt: now,
    ));
    if (!mounted) return;
    _add.clear();
    setState(() {});
  }

  Future<void> _move(List<AppSetting> rows, int i, int dir) async {
    final j = i + dir;
    if (j < 0 || j >= rows.length) return;
    // Flush buffered renames first, then re-read: reorder rewrites full rows, so
    // stale build-time copies would revert a just-typed rename.
    for (final r in rows) {
      await _commitRename(r);
      await _commitAbbrev(r);
    }
    final byId = {for (final r in await _repo.getAll()) r.id: r};
    // Rewrite CONTIGUOUS sortOrders across the displayed list — swapping the two
    // rows' stored values was a no-op whenever they tied (inline-created rows
    // historically all landed on 0).
    final next = [for (final r in rows) byId[r.id] ?? r];
    next.insert(j, next.removeAt(i));
    final now = DateTime.now().millisecondsSinceEpoch;
    for (var k = 0; k < next.length; k++) {
      if (next[k].sortOrder != k) await _repo.upsert(next[k].copyWith(sortOrder: k, updatedAt: now));
    }
  }

  @override
  Widget build(BuildContext context) {
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final rows = [...(cache?.ofType(_tab.type) ?? const <AppSetting>[])]
      ..sort((a, b) => a.sortOrder != b.sortOrder ? a.sortOrder.compareTo(b.sortOrder) : a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    return PopScope(
      // Gesture/hardware back fires neither onFieldSubmitted nor onTapOutside —
      // persist any buffered rename/abbrev so it isn't silently lost.
      onPopInvokedWithResult: (didPop, _) => _flushAllPending(),
      child: Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              TextButton(
                onPressed: () => context.pop(),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(LucideIcons.chevronLeft, size: 16, color: AppColors.textDim),
                  Text('Tools', style: AppText.body.copyWith(color: AppColors.textDim)),
                ]),
              ),
              Text('Manage lists', style: AppText.screenTitle),
              TextButton(onPressed: () => context.pop(), child: Text('Done', style: AppText.body.copyWith(color: AppColors.accent))),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: filterRow('Lists', [
              for (final t in _tabs)
                DsFilterChip(t.label, active: t.type == _tab.type, onTap: () => setState(() {
                      _tab = t;
                      _colorEditId = null;
                    })),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
            child: Text(
                '${rows.length} ${_tab.label.toLowerCase()}'
                '${_tab.type == AppSettingType.stat ? ' · swatch = colour, box = short code (auto if blank)' : _tab.colored ? ' · tap a swatch to recolour' : ''}',
                style: AppText.meta.copyWith(fontSize: 11)),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              children: [
                for (var i = 0; i < rows.length; i++) _row(rows, i),
                const SizedBox(height: 8),
                _addRow(rows),
              ],
            ),
          ),
        ]),
      ),
      ),
    );
  }

  Widget _row(List<AppSetting> rows, int i) {
    final s = rows[i];
    final open = _colorEditId == s.id;
    final swatch = hexToColor(s.color) ?? AppColors.textMuted;
    return Column(children: [
      Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: open ? AppColors.accentDim : Colors.transparent),
        ),
        child: Row(children: [
          if (_tab.colored)
            GestureDetector(
              onTap: () => setState(() {
                if (open) {
                  _colorEditId = null;
                } else {
                  _colorEditId = s.id;
                  final (r, g, b) = _hexToRgb(s.color);
                  _r = r;
                  _g = g;
                  _b = b;
                }
              }),
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: open ? Color.fromARGB(255, _r, _g, _b) : swatch,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white24, width: 2),
                ),
              ),
            ),
          if (_tab.colored) const SizedBox(width: 10),
          Expanded(
            child: TextFormField(
              key: ValueKey('nm${s.id}'),
              initialValue: s.name,
              onChanged: (v) => _bufferRename(s, v),
              onFieldSubmitted: (_) => _commitRename(s),
              onTapOutside: (_) {
                _commitRename(s);
                FocusManager.instance.primaryFocus?.unfocus();
              },
              cursorColor: AppColors.accent,
              style: AppText.body.copyWith(fontWeight: FontWeight.w600),
              decoration: const InputDecoration(isDense: true, border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 8)),
            ),
          ),
          if (_tab.type == AppSettingType.stat) ...[
            const SizedBox(width: 6),
            SizedBox(
              width: 56,
              child: TextFormField(
                key: ValueKey('ab${s.id}'),
                initialValue: s.abbrev ?? '',
                onChanged: (v) => _bufferAbbrev(s, v),
                onFieldSubmitted: (_) => _commitAbbrev(s),
                onTapOutside: (_) {
                  _commitAbbrev(s);
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                textAlign: TextAlign.center,
                textCapitalization: TextCapitalization.characters,
                cursorColor: AppColors.accent,
                style: AppText.meta.copyWith(fontWeight: FontWeight.w700, letterSpacing: 0.5, color: swatch),
                decoration: InputDecoration(
                  isDense: true,
                  hintText: _autoCode(s.name),
                  hintStyle: AppText.meta.copyWith(color: AppColors.textMuted),
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
                  focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.accent)),
                ),
              ),
            ),
            const SizedBox(width: 4),
          ],
          _iconBtn(LucideIcons.chevronUp, i > 0 ? AppColors.textMuted : AppColors.hairline, i > 0 ? () => _move(rows, i, -1) : null),
          _iconBtn(LucideIcons.chevronDown, i < rows.length - 1 ? AppColors.textMuted : AppColors.hairline, i < rows.length - 1 ? () => _move(rows, i, 1) : null),
          _iconBtn(LucideIcons.x, AppColors.danger, () => _delete(s)),
        ]),
      ),
      if (open) _rgbPicker(s),
    ]);
  }

  Widget _rgbPicker(AppSetting s) {
    final current = Color.fromARGB(255, _r, _g, _b);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AppCard(
        surface: true,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text('RGB COLOUR PICKER', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
          const SizedBox(height: 8),
          Container(height: 56, decoration: BoxDecoration(color: current, borderRadius: BorderRadius.circular(10))),
          const SizedBox(height: 10),
          _slider('R', _r, const Color(0xFFE05656), (v) => setState(() => _r = v)),
          _slider('G', _g, const Color(0xFF4ABA7A), (v) => setState(() => _g = v)),
          _slider('B', _b, const Color(0xFF5B8DEE), (v) => setState(() => _b = v)),
          const SizedBox(height: 4),
          Row(children: [
            Container(width: 34, height: 34, decoration: BoxDecoration(color: current, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.white24, width: 2))),
            const SizedBox(width: 10),
            Text(_rgbToHex(_r, _g, _b), style: AppText.body.copyWith(color: AppColors.textDim, fontFeatures: const [])),
            const Spacer(),
            AppButton('Save colour', onPressed: () => _saveColor(s)),
          ]),
        ]),
      ),
    );
  }

  Widget _slider(String label, int value, Color color, ValueChanged<int> onChanged) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(children: [
          SizedBox(width: 16, child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color))),
          Expanded(
            child: SliderTheme(
              data: SliderThemeData(activeTrackColor: color, thumbColor: Colors.white, inactiveTrackColor: AppColors.hairline, overlayShape: SliderComponentShape.noOverlay),
              child: Slider(min: 0, max: 255, divisions: 255, value: value.toDouble(), onChanged: (v) => onChanged(v.round())),
            ),
          ),
          SizedBox(width: 30, child: Text('$value', textAlign: TextAlign.right, style: AppText.meta.copyWith(fontSize: 11))),
        ]),
      );

  Widget _addRow(List<AppSetting> rows) => Row(children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(AppRadius.sm), border: Border.all(color: AppColors.hairline)),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: TextField(
              controller: _add,
              onSubmitted: (_) => _addValue(rows),
              cursorColor: AppColors.accent,
              style: AppText.body,
              decoration: InputDecoration(isDense: true, border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 12), hintText: 'New ${_tab.label.toLowerCase().replaceAll(RegExp(r's$'), '')}…', hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14)),
            ),
          ),
        ),
        const SizedBox(width: 8),
        AppButton('Add', onPressed: () => _addValue(rows)),
      ]);

  Widget _iconBtn(IconData icon, Color color, VoidCallback? onTap) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 6), child: Icon(icon, size: 16, color: color)),
      );

  (int, int, int) _hexToRgb(String? hex) {
    final h = (hex ?? '#888888').replaceAll('#', '');
    if (h.length < 6) return (136, 136, 136);
    int p(int a) => int.tryParse(h.substring(a, a + 2), radix: 16) ?? 136;
    return (p(0), p(2), p(4));
  }

  String _rgbToHex(int r, int g, int b) =>
      '#${[r, g, b].map((v) => v.clamp(0, 255).toRadixString(16).padLeft(2, '0')).join().toUpperCase()}';
}
