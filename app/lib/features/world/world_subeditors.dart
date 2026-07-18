import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';

const _uuid = Uuid();

/// Editor for a notable person's ordered `location_ids` route (C3): each stop is
/// a location + note; ≤1 is `current`.
class RouteEditor extends StatefulWidget {
  const RouteEditor({super.key, required this.value, required this.locations, required this.onChanged});

  final List<RouteStop> value;
  final List<Location> locations;
  final ValueChanged<List<RouteStop>> onChanged;

  @override
  State<RouteEditor> createState() => _RouteEditorState();
}

class _RouteEditorState extends State<RouteEditor> {
  late List<String> _ids = [for (final _ in widget.value) _uuid.v4()];

  void _set(int i, RouteStop e) {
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
    widget.onChanged([...widget.value, RouteStop(locationId: widget.locations.first.id)]);
  }

  void _remove(int i) {
    setState(() => _ids = [..._ids]..removeAt(i));
    widget.onChanged([...widget.value]..removeAt(i));
  }

  @override
  Widget build(BuildContext context) {
    final names = widget.locations.map((l) => l.name).toList();
    final idByName = {for (final l in widget.locations) l.name: l.id};
    final nameById = {for (final l in widget.locations) l.id: l.name};

    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var i = 0; i < widget.value.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: AppCard(
            surface: true,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () => _remove(i),
                  borderRadius: BorderRadius.circular(6),
                  child: const Padding(padding: EdgeInsets.all(4), child: Icon(LucideIcons.x, size: 15, color: AppColors.danger)),
                ),
              ),
              Row(children: [
                SizedBox(width: 28, child: Text('${i + 1}', style: AppText.cinzel(14, color: AppColors.textMuted))),
                Expanded(
                  child: PickerField(
                    label: 'Stop',
                    value: nameById[widget.value[i].locationId] ?? '(missing)',
                    color: AppColors.locColor,
                    options: names,
                    onChanged: (n) =>
                        _set(i, widget.value[i].copyWith(locationId: idByName[n] ?? widget.value[i].locationId)),
                    createLabel: '+ Add new location',
                    onCreate: () => context.push('/world/location/new'),
                  ),
                ),
              ]),
              TextFormField(
                key: ValueKey('${_ids[i]}n'),
                initialValue: widget.value[i].note,
                onChanged: (v) => _set(i, widget.value[i].copyWith(note: v.trim().isEmpty ? null : v.trim())),
                cursorColor: AppColors.accent,
                style: const TextStyle(fontSize: 13, color: AppColors.text),
                decoration: const InputDecoration(
                  isDense: true,
                  hintText: 'Note (e.g. "sells rare silks here")',
                  hintStyle: TextStyle(fontSize: 13, color: AppColors.textMuted),
                  enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
                ),
              ),
              const SizedBox(height: 6),
              InkWell(
                onTap: () => _set(i, widget.value[i].copyWith(current: !widget.value[i].current)),
                child: Row(children: [
                  Icon(widget.value[i].current ? LucideIcons.circleCheck : LucideIcons.circle,
                      size: 16, color: widget.value[i].current ? AppColors.accent : AppColors.textMuted),
                  const SizedBox(width: 6),
                  Text('Currently here', style: AppText.meta),
                ]),
              ),
            ]),
          ),
        ),
      AppButton('+ Add stop',
          variant: AppButtonVariant.secondary, block: true, onPressed: widget.locations.isEmpty ? null : _add),
    ]);
  }
}
