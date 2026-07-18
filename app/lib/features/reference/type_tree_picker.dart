import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/settings_cache.dart';
import '../../models/enums.dart';

/// The item-type tree flattened pre-order (roots first, each followed by its
/// descendants), with the depth for indentation. Only `item_type` nodes; orphan
/// nodes (parent missing) surface as roots so nothing is ever hidden. (C11)
List<({AppSetting node, int depth})> flattenItemTypes(SettingsCache cache) {
  final all = cache.ofType(AppSettingType.item_type); // already sortOrder-sorted
  final ids = {for (final n in all) n.id};
  final byParent = <String?, List<AppSetting>>{};
  for (final n in all) {
    final key = (n.parentId != null && ids.contains(n.parentId)) ? n.parentId : null;
    (byParent[key] ??= []).add(n);
  }
  final out = <({AppSetting node, int depth})>[];
  void walk(String? parent, int depth) {
    for (final n in byParent[parent] ?? const []) {
      out.add((node: n, depth: depth));
      walk(n.id, depth + 1);
    }
  }
  walk(null, 0);
  return out;
}

/// Single-select breadcrumb tree picker (Edit Item · primary type). Returns the
/// chosen node id, or null if dismissed. Source: Edit Item `TreePicker`.
Future<String?> showTypeTreeSheet(BuildContext context, SettingsCache cache, {String? selected}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColors.surface,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
    builder: (ctx) => _TreeSheet(cache: cache, selected: selected == null ? const {} : {selected}, multi: false),
  );
}

/// Multi-select variant (Edit Item · tags). Returns the chosen node ids, or null
/// if dismissed.
Future<List<String>?> showTypeTreeMultiSheet(BuildContext context, SettingsCache cache, {required List<String> selected}) {
  return showModalBottomSheet<List<String>>(
    context: context,
    backgroundColor: AppColors.surface,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
    builder: (ctx) => _TreeSheet(cache: cache, selected: selected.toSet(), multi: true),
  );
}

class _TreeSheet extends StatefulWidget {
  const _TreeSheet({required this.cache, required this.selected, required this.multi});
  final SettingsCache cache;
  final Set<String> selected;
  final bool multi;

  @override
  State<_TreeSheet> createState() => _TreeSheetState();
}

class _TreeSheetState extends State<_TreeSheet> {
  final Set<String> _sel = {};

  @override
  void initState() {
    super.initState();
    _sel.addAll(widget.selected);
  }

  @override
  Widget build(BuildContext context) {
    final rows = flattenItemTypes(widget.cache);
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.8),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 8, 6),
            child: Row(children: [
              Text(widget.multi ? 'Choose tags' : 'Choose a type', style: AppText.cinzel(16, color: AppColors.accent)),
              const Spacer(),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(LucideIcons.x, size: 18, color: AppColors.textDim),
              ),
            ]),
          ),
          if (rows.isEmpty)
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 20, 16, 28),
              child: Text('No item types yet — add some in the item-type manager.',
                  style: TextStyle(fontSize: 13, color: AppColors.textMuted)),
            )
          else
            Flexible(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 8),
                itemCount: rows.length,
                itemBuilder: (context, i) => _row(rows[i].node, rows[i].depth),
              ),
            ),
          // Grow/edit the tree without leaving the flow (the router outlives the sheet).
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
            child: TextButton.icon(
              onPressed: () {
                final router = GoRouter.of(context);
                Navigator.pop(context);
                router.push('/reference/item-types');
              },
              icon: const Icon(LucideIcons.settings2, size: 14, color: AppColors.textDim),
              label: Text('Manage item types', style: AppText.body.copyWith(color: AppColors.textDim)),
            ),
          ),
          if (widget.multi)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: AppColors.accent, foregroundColor: AppColors.bg),
                  onPressed: () => Navigator.pop(context, _sel.toList()),
                  child: const Text('Done'),
                ),
              ),
            ),
        ]),
      ),
    );
  }

  Widget _row(AppSetting node, int depth) {
    final on = _sel.contains(node.id);
    final segs = widget.cache.ancestry(node.id).map((a) => a.name).toList();
    return InkWell(
      onTap: () {
        if (widget.multi) {
          setState(() => on ? _sel.remove(node.id) : _sel.add(node.id));
        } else {
          Navigator.pop(context, node.id);
        }
      },
      child: Container(
        color: on ? AppColors.tint(AppColors.accent, 0.16) : Colors.transparent,
        padding: EdgeInsets.only(left: 10 + depth * 16, right: 14, top: 11, bottom: 11),
        child: Row(children: [
          Expanded(child: _breadcrumb(segs)),
          if (on) const Icon(LucideIcons.check, size: 16, color: AppColors.accent),
        ]),
      ),
    );
  }

  // Full path with muted ancestors and a coloured leaf (matches the mockup).
  Widget _breadcrumb(List<String> segs) {
    if (segs.isEmpty) return const SizedBox.shrink();
    return Text.rich(
      TextSpan(children: [
        for (var i = 0; i < segs.length; i++) ...[
          if (i > 0) const TextSpan(text: '  ›  ', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
          TextSpan(
            text: segs[i],
            style: TextStyle(
              fontSize: 13,
              color: i == segs.length - 1 ? AppColors.locColor : AppColors.textDim,
              fontWeight: i == segs.length - 1 ? FontWeight.w700 : FontWeight.w400,
            ),
          ),
        ],
      ]),
    );
  }
}
