import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../app/theme/app_colors.dart';
import '../app/theme/app_dimens.dart';
import 'fields.dart';

/// Small inline search input used inside the pickers' open dropdowns.
class _MiniSearch extends StatelessWidget {
  final ValueChanged<String> onChanged;
  const _MiniSearch({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 9),
      decoration: BoxDecoration(
        color: AppColors.bg,
        borderRadius: BorderRadius.circular(AppRadius.tag),
        border: Border.all(color: AppColors.hairline),
      ),
      child: TextField(
        autofocus: true,
        onChanged: onChanged,
        cursorColor: AppColors.accent,
        style: const TextStyle(fontSize: 13, color: AppColors.text),
        decoration: const InputDecoration(
          isDense: true,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 8),
          hintText: 'Search…',
          hintStyle: TextStyle(fontSize: 13, color: AppColors.textMuted),
        ),
      ),
    );
  }
}

Widget _optionText(String o, bool selected, Color selColor) => Text(
      o,
      style: TextStyle(
        fontSize: 13,
        color: selected ? selColor : AppColors.text,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
      ),
    );

/// The accent "+ Add new …" / "+ Create …" row shared by the pickers.
Widget _createRow(String label, VoidCallback onTap) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Text(label, style: const TextStyle(fontSize: 13, color: AppColors.accent, fontWeight: FontWeight.w600)),
      ),
    );

/// Single-select searchable dropdown field (Class, Species).
/// Source: Edit Character `PickerField`.
class PickerField extends StatefulWidget {
  final String label;
  final String? value;
  final String placeholder;
  final Color color;
  final List<String> options;
  final ValueChanged<String>? onChanged;

  /// "+ Create new…" affordance in the dropdown. [onCreate] navigates to a full
  /// create screen (entities like character/location); [onCreateNamed] inline-creates
  /// a managed-list value from the typed search text (species/occupation/type…).
  final VoidCallback? onCreate;
  final String createLabel;
  final ValueChanged<String>? onCreateNamed;

  /// When set, an optional field: a "None" row clears the selection back to null
  /// (onChanged only ever passes a real option, so it can't express "unset").
  final VoidCallback? onClear;

  const PickerField({
    super.key,
    required this.label,
    this.value,
    this.placeholder = 'Choose',
    this.color = AppColors.text,
    required this.options,
    this.onChanged,
    this.onCreate,
    this.createLabel = '+ Create new…',
    this.onCreateNamed,
    this.onClear,
  });

  @override
  State<PickerField> createState() => _PickerFieldState();
}

class _PickerFieldState extends State<PickerField> {
  bool _open = false;
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final matches = widget.options.where((o) => o.toLowerCase().contains(_q.trim().toLowerCase())).toList();
    return FieldShell(
      label: widget.label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() {
              _open = !_open;
              _q = '';
            }),
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Row(children: [
                Expanded(
                  child: Text(widget.value ?? widget.placeholder,
                      style: TextStyle(fontSize: 14, color: widget.value != null ? widget.color : AppColors.textMuted)),
                ),
                Text(_open ? '▾' : '›', style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
              ]),
            ),
          ),
          if (_open) ...[
            const Padding(padding: EdgeInsets.symmetric(vertical: 6), child: Divider(height: 1, color: AppColors.hairline)),
            if (widget.options.length > 6) _MiniSearch(onChanged: (v) => setState(() => _q = v)),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 168),
              child: SingleChildScrollView(
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  if (widget.onClear != null && widget.value != null && _q.trim().isEmpty)
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        widget.onClear!();
                        setState(() => _open = false);
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                        child: Text('None', style: TextStyle(fontSize: 14, color: AppColors.textMuted, fontStyle: FontStyle.italic)),
                      ),
                    ),
                  for (final o in matches)
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        widget.onChanged?.call(o);
                        setState(() => _open = false);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                        child: _optionText(o, widget.value == o, widget.color),
                      ),
                    ),
                  if (matches.isEmpty && widget.onCreateNamed == null)
                    const Padding(padding: EdgeInsets.all(6), child: Text('No matches.', style: TextStyle(fontSize: 12, color: AppColors.textMuted))),
                  if (widget.onCreateNamed != null &&
                      _q.trim().isNotEmpty &&
                      !widget.options.any((o) => o.toLowerCase() == _q.trim().toLowerCase()))
                    _createRow('+ Create "${_q.trim()}"', () {
                      widget.onCreateNamed!(_q.trim());
                      setState(() => _open = false);
                    }),
                  if (widget.onCreate != null)
                    _createRow(widget.createLabel, () {
                      setState(() => _open = false);
                      widget.onCreate!();
                    }),
                ]),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Multi-select field (Titles) — removable chips + an "add" list. Controlled:
/// pass `selected`, receive the new list via `onChanged`.
/// Source: Edit Character `MultiPickerField`.
/// Dangling-safe bridge for the name-based [MultiPickerField] (C3). Every stored
/// id becomes a chip: a live id shows its name, a deleted id shows [missingLabel]
/// and stays REMOVABLE — instead of being silently purged the instant the user
/// touches the picker (the old `names.map(idByName).nonNulls` rebuilt the id list
/// from visible names only, dropping every unresolved ref).
List<String> danglingSafeSelected(List<String> ids, Map<String, String> nameById, String missingLabel) =>
    [for (final id in ids) nameById[id] ?? missingLabel];

/// Inverse of [danglingSafeSelected]: map the labels the picker returns back to
/// ids, preserving as many dangling ids as there are surviving [missingLabel]
/// chips (they're interchangeable, so which specific one survives doesn't matter).
List<String> reconcileDanglingSafe(
  List<String> returnedLabels,
  List<String> currentIds,
  Map<String, String> nameById,
  Map<String, String> idByName,
  String missingLabel,
) {
  final dangling = currentIds.where((id) => !nameById.containsKey(id)).toList();
  final kept = <String>[];
  var missingKept = 0;
  for (final label in returnedLabels) {
    // Match a REAL option first: a live entry legitimately named exactly like the
    // "(missing …)" sentinel must map to its id, not be counted as dangling.
    final id = idByName[label];
    if (id != null) {
      kept.add(id);
    } else if (label == missingLabel) {
      missingKept++;
    }
  }
  kept.addAll(dangling.take(missingKept));
  return kept;
}

class MultiPickerField extends StatefulWidget {
  final String label;
  final List<String> selected;
  final Color color;
  final String placeholder;
  final List<String> options;
  final ValueChanged<List<String>>? onChanged;

  /// "+ Add new …" affordance that navigates to a full create screen. Always
  /// shown at the bottom of the open list (so an empty list isn't a dead end).
  final VoidCallback? onCreate;
  final String createLabel;

  const MultiPickerField({
    super.key,
    required this.label,
    required this.selected,
    this.color = AppColors.accent,
    this.placeholder = 'Add',
    required this.options,
    this.onChanged,
    this.onCreate,
    this.createLabel = '+ Create new…',
  });

  @override
  State<MultiPickerField> createState() => _MultiPickerFieldState();
}

class _MultiPickerFieldState extends State<MultiPickerField> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final available = widget.options.where((o) => !widget.selected.contains(o)).toList();
    return FieldShell(
      label: widget.label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.selected.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Wrap(spacing: 6, runSpacing: 6, children: [for (var i = 0; i < widget.selected.length; i++) _chip(i, widget.selected[i])]),
            ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: EdgeInsets.only(top: widget.selected.isNotEmpty ? 8 : 2),
              child: Row(children: [
                Expanded(
                  child: Text(widget.selected.isNotEmpty ? '+ Add another' : widget.placeholder,
                      style: const TextStyle(fontSize: 13, color: AppColors.accent)),
                ),
                Text(_open ? '▾' : '›', style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
              ]),
            ),
          ),
          if (_open) ...[
            const Padding(padding: EdgeInsets.symmetric(vertical: 6), child: Divider(height: 1, color: AppColors.hairline)),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 168),
              child: SingleChildScrollView(
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  if (available.isEmpty && widget.onCreate == null)
                    const Padding(padding: EdgeInsets.all(6), child: Text('All added.', style: TextStyle(fontSize: 12, color: AppColors.textMuted))),
                  for (final o in available)
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        widget.onChanged?.call([...widget.selected, o]);
                        setState(() => _open = false);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                        child: Text(o, style: const TextStyle(fontSize: 13, color: AppColors.text)),
                      ),
                    ),
                  if (widget.onCreate != null)
                    _createRow(widget.createLabel, () {
                      setState(() => _open = false);
                      widget.onCreate!();
                    }),
                ]),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _chip(int index, String t) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(color: AppColors.tint(widget.color, 0.16), borderRadius: BorderRadius.circular(AppRadius.pill)),
        child: Row(mainAxisSize: MainAxisSize.min, spacing: 5, children: [
          Text(t, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: widget.color)),
          GestureDetector(
            // Remove by INDEX, not value: dangling entries share the "(missing …)"
            // label, so a by-value remove would drop EVERY missing ref at once.
            onTap: () => widget.onChanged?.call([...widget.selected]..removeAt(index)),
            child: Icon(LucideIcons.x, size: 11, color: widget.color),
          ),
        ]),
      );
}

/// Tap-to-open searchable chooser — a "+ Add …" row that expands into a list of
/// not-yet-added options (no pre-filling). Source: Edit Character `AddPicker`.
class AddPicker extends StatefulWidget {
  final Color color;
  final String label; // e.g. "+ Add skill"
  final List<String> options;
  final ValueChanged<String>? onPick;

  /// "+ Add new …" affordance in the open chooser that navigates to a full create
  /// screen. Always shown at the bottom, so an empty chooser is never a dead end.
  final VoidCallback? onCreate;
  final String createLabel;

  const AddPicker({
    super.key,
    this.color = AppColors.accent,
    required this.label,
    required this.options,
    this.onPick,
    this.onCreate,
    this.createLabel = '+ Create new…',
  });

  @override
  State<AddPicker> createState() => _AddPickerState();
}

class _AddPickerState extends State<AddPicker> {
  bool _open = false;
  String _q = '';

  @override
  Widget build(BuildContext context) {
    if (!_open) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() {
          _open = true;
          _q = '';
        }),
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
          child: Text(widget.label, style: TextStyle(fontSize: 13, color: widget.color)),
        ),
      );
    }
    final matches = widget.options.where((o) => o.toLowerCase().contains(_q.trim().toLowerCase())).toList();
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.hairline),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('CHOOSE', style: TextStyle(fontSize: 10, letterSpacing: 1, color: AppColors.textMuted)),
            GestureDetector(
              onTap: () => setState(() => _open = false),
              child: const Text('cancel', style: TextStyle(fontSize: 10, color: AppColors.danger)),
            ),
          ]),
        ),
        _MiniSearch(onChanged: (v) => setState(() => _q = v)),
        ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 168),
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (widget.options.isEmpty && widget.onCreate == null)
                const Padding(padding: EdgeInsets.all(6), child: Text('All added.', style: TextStyle(fontSize: 12, color: AppColors.textMuted)))
              else if (matches.isEmpty && widget.onCreate == null)
                const Padding(padding: EdgeInsets.all(6), child: Text('No matches.', style: TextStyle(fontSize: 12, color: AppColors.textMuted))),
              for (final o in matches)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    widget.onPick?.call(o);
                    setState(() => _open = false);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    child: Text(o, style: const TextStyle(fontSize: 13, color: AppColors.text)),
                  ),
                ),
              if (widget.onCreate != null)
                _createRow(widget.createLabel, () {
                  setState(() => _open = false);
                  widget.onCreate!();
                }),
            ]),
          ),
        ),
      ]),
    );
  }
}
