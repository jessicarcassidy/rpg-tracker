import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart' show charactersProvider;
import 'world_providers.dart';
import 'world_subeditors.dart';

/// Create (`/world/person/new`) or edit (`/world/person/:id/edit`) a notable person.
class PersonEditScreen extends ConsumerWidget {
  const PersonEditScreen({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return const _PersonForm(initial: null);
    return switch (ref.watch(personProvider(id!))) {
      AsyncData(:final value) => value == null
          ? const Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Not found.')))
          : _PersonForm(initial: value),
      _ => const Scaffold(
          backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent))),
    };
  }
}

class _PersonForm extends ConsumerStatefulWidget {
  const _PersonForm({required this.initial});
  final NotablePerson? initial;

  @override
  ConsumerState<_PersonForm> createState() => _PersonFormState();
}

class _PersonFormState extends ConsumerState<_PersonForm> with SaveGuard {
  static const _uuid = Uuid();

  late final TextEditingController _name;
  late final TextEditingController _desc;
  late final TextEditingController _age;
  late final TextEditingController _gender;
  late final TextEditingController _height;
  late final TextEditingController _weight;
  String? _occupationId;
  String? _speciesId;
  String? _characterId;
  late List<RouteStop> _route;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final p = widget.initial;
    final d = p?.demographics ?? const Demographics();
    _name = TextEditingController(text: p?.name ?? '');
    _desc = TextEditingController(text: p?.description ?? '');
    _age = TextEditingController(text: d.age?.toString() ?? '');
    _gender = TextEditingController(text: d.gender ?? '');
    _height = TextEditingController(text: d.height ?? '');
    _weight = TextEditingController(text: d.weight ?? '');
    _occupationId = p?.occupationId;
    _speciesId = p?.speciesId;
    _characterId = p?.characterId;
    _route = [...?p?.locationIds];
  }

  @override
  void dispose() {
    for (final c in [_name, _desc, _age, _gender, _height, _weight]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _blank(String s) => s.trim().isEmpty ? null : s.trim();

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Give the person a name.')));
      return;
    }
    if (_age.text.trim().isNotEmpty && int.tryParse(_age.text.trim()) == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Age must be a whole number (digits only).')));
      return;
    }
    final repo = ref.read(notablePersonRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;
    final demo = Demographics(
      age: int.tryParse(_age.text.trim()),
      gender: _blank(_gender.text),
      height: _blank(_height.text),
      weight: _blank(_weight.text),
    );

    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        name: _name.text.trim(),
        occupationId: Value(_occupationId),
        description: Value(_blank(_desc.text)),
        speciesId: Value(_speciesId),
        demographics: demo,
        locationIds: _route,
        characterId: Value(_characterId),
        updatedAt: now,
      ));
    } else {
      await repo.upsert(NotablePeopleCompanion.insert(
        id: _uuid.v4(),
        name: _name.text.trim(),
        createdAt: now,
        updatedAt: now,
        occupationId: Value(_occupationId),
        description: Value(_blank(_desc.text)),
        speciesId: Value(_speciesId),
        demographics: Value(demo),
        locationIds: Value(_route),
        characterId: Value(_characterId),
      ));
    }
    if (mounted) context.pop();
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Delete ${widget.initial!.name}?', style: AppText.name),
        content: Text('This cannot be undone.', style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(notablePersonRepositoryProvider).deleteById(widget.initial!.id);
    if (mounted) context.go('/world');
  }

  @override
  Widget build(BuildContext context) {
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final locations = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];
    final chars = ref.watch(charactersProvider).dataOrNull ?? const <Character>[];

    final occ = cache?.ofType(AppSettingType.occupations) ?? const [];
    final occIdByName = {for (final o in occ) o.name: o.id};
    final species = cache?.ofType(AppSettingType.species) ?? const [];
    final speciesIdByName = {for (final s in species) s.name: s.id};
    final charIdByName = {for (final c in chars) c.name: c.id};
    final charNameById = {for (final c in chars) c.id: c.name};

    Widget label(String t) => Padding(padding: const EdgeInsets.only(top: 16, bottom: 8), child: SectionLabel(t));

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
                Text(_isEdit ? 'Edit notable person' : 'New notable person', style: AppText.screenTitle),
                TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
              ]),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                children: [
                  DsTextField(label: 'Name', controller: _name, hint: 'Person name'),
                  const SizedBox(height: 12),
                  PickerField(
                    label: 'Occupation',
                    value: _occupationId == null ? null : (cache?.name(_occupationId) ?? '(missing)'),
                    color: AppColors.text,
                    options: occ.map((o) => o.name).toList(),
                    onChanged: (n) => setState(() => _occupationId = occIdByName[n]),
                    onClear: () => setState(() => _occupationId = null),
                    onCreateNamed: (name) async {
                      final id = await createManagedValue(
                          ref.read(appSettingRepositoryProvider), AppSettingType.occupations, name);
                      if (mounted) setState(() => _occupationId = id);
                    },
                    createLabel: '+ Add new occupation',
                    onCreate: () => context.push('/tools/lists?type=occupations'),
                  ),
                  label('Demographics'),
                  Row(children: [
                    Expanded(
                      child: PickerField(
                        label: 'Species',
                        value: _speciesId == null ? null : (cache?.name(_speciesId) ?? '(missing)'),
                        color: AppColors.hp,
                        options: species.map((s) => s.name).toList(),
                        onChanged: (n) => setState(() => _speciesId = speciesIdByName[n]),
                        onClear: () => setState(() => _speciesId = null),
                        onCreateNamed: (name) async {
                          final id = await createManagedValue(
                              ref.read(appSettingRepositoryProvider), AppSettingType.species, name);
                          if (mounted) setState(() => _speciesId = id);
                        },
                        createLabel: '+ Add new species',
                        onCreate: () => context.push('/tools/lists?type=species'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: DsTextField(label: 'Age', controller: _age, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly])),
                  ]),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(child: DsTextField(label: 'Gender', controller: _gender)),
                    const SizedBox(width: 10),
                    Expanded(child: DsTextField(label: 'Height', controller: _height)),
                  ]),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(child: DsTextField(label: 'Weight', controller: _weight)),
                    const SizedBox(width: 10),
                    const Expanded(child: SizedBox()),
                  ]),
                  label('Description'),
                  DsTextField(label: 'Description', controller: _desc, hint: 'A short description…', maxLines: 3),
                  label('Locations'),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text('One for a fixed person, several for a traveler — order = route. Mark where they are now.',
                        style: AppText.meta),
                  ),
                  RouteEditor(value: _route, locations: locations, onChanged: (v) => setState(() => _route = v)),
                  label('Linked character'),
                  PickerField(
                    label: 'Character sheet (optional)',
                    value: _characterId == null ? null : (charNameById[_characterId] ?? '(missing)'),
                    color: AppColors.accentDim,
                    options: chars.map((c) => c.name).toList(),
                    onChanged: (n) => setState(() => _characterId = charIdByName[n]),
                    onClear: () => setState(() => _characterId = null),
                    onCreate: () => context.push('/characters/new'),
                    createLabel: '+ Create new character',
                  ),
                  const SizedBox(height: 20),
                  AppButton(_isEdit ? 'Save changes' : 'Create', block: true, onPressed: () => guardSave(_save)),
                  if (_isEdit) ...[
                    const SizedBox(height: 10),
                    AppButton('Delete person', variant: AppButtonVariant.danger, block: true, onPressed: _delete),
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
