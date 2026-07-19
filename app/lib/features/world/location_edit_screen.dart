import 'package:collection/collection.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart' hide Title;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/reference_validator.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart' show bookIdMissing, booksProvider, itemsProvider, titlesProvider;
import '../characters/character_subeditors.dart' show DemographicsEditor, LootEditor;
import 'world_providers.dart';

/// Create (`/world/location/new`) or edit (`/world/location/:id/edit`) a location.
class LocationEditScreen extends ConsumerWidget {
  const LocationEditScreen({super.key, this.id, this.parentId});

  final String? id;
  final String? parentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return _LocationForm(initial: null, initialParentId: parentId);
    return switch (ref.watch(locationProvider(id!))) {
      AsyncData(:final value) => value == null
          ? const Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Not found.')))
          : _LocationForm(initial: value),
      _ => const Scaffold(
          backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent))),
    };
  }
}

class _LocationForm extends ConsumerStatefulWidget {
  const _LocationForm({required this.initial, this.initialParentId});
  final Location? initial;
  final String? initialParentId;

  @override
  ConsumerState<_LocationForm> createState() => _LocationFormState();
}

class _LocationFormState extends ConsumerState<_LocationForm> with SaveGuard {
  static const _uuid = Uuid();

  late final TextEditingController _name;
  late final TextEditingController _pop;
  late final TextEditingController _desc;
  String? _typeId;
  String? _parentId;
  String? _introBookId;
  String? _introChapter;
  late List<String> _achievements;
  late List<LootEntry> _loot;
  late Map<String, double> _demo;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final l = widget.initial;
    _name = TextEditingController(text: l?.name ?? '');
    _pop = TextEditingController(text: l?.population?.toString() ?? '');
    _desc = TextEditingController(text: l?.description ?? '');
    _typeId = l?.locationTypeId;
    _parentId = l?.parentId ?? widget.initialParentId;
    _introBookId = l?.introducedIn?.bookId;
    _introChapter = l?.introducedIn?.chapter;
    _achievements = [...?l?.achievements];
    _loot = [...?l?.loot];
    _demo = Map.of(l?.demographics ?? const {});
  }

  @override
  void dispose() {
    _name.dispose();
    _pop.dispose();
    _desc.dispose();
    super.dispose();
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) return _toast('Give the location a name.');
    if (_typeId == null) return _toast('Pick a location type.');
    // C13 acyclic invariant only — a preserved/dangling parent is allowed (the
    // read path promotes orphans to roots), so we do NOT reject on existence.
    try {
      await ref.read(referenceValidatorProvider).validateLocationAcyclic(parentId: _parentId, selfId: widget.initial?.id);
    } on ReferenceError catch (e) {
      if (!mounted) return;
      return _toast(e.message);
    }
    if (!mounted) return; // the acyclic check awaited a query; guard the context below

    final repo = ref.read(locationRepositoryProvider);
    // Reject an unparseable population instead of silently saving null (a typo
    // like "12,000" would otherwise destroy the value with no feedback).
    if (_pop.text.trim().isNotEmpty && int.tryParse(_pop.text.trim()) == null) {
      return _toast('Population must be a whole number (digits only).');
    }
    final now = DateTime.now().millisecondsSinceEpoch;
    final intro = _introBookId == null ? null : BookRef(bookId: _introBookId!, chapter: _introChapter);
    final pop = int.tryParse(_pop.text.trim());
    final desc = _desc.text.trim().isEmpty ? null : _desc.text.trim();

    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        name: _name.text.trim(),
        locationTypeId: _typeId!,
        parentId: Value(_parentId),
        population: Value(pop),
        description: Value(desc),
        achievements: _achievements,
        loot: _loot,
        demographics: _demo,
        introducedIn: Value(intro),
        updatedAt: now,
      ));
    } else {
      await repo.upsert(LocationsCompanion.insert(
        id: _uuid.v4(),
        name: _name.text.trim(),
        locationTypeId: _typeId!,
        createdAt: now,
        updatedAt: now,
        parentId: Value(_parentId),
        population: Value(pop),
        description: Value(desc),
        achievements: Value(_achievements),
        loot: Value(_loot),
        demographics: Value(_demo),
        introducedIn: Value(intro),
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
    await ref.read(locationRepositoryProvider).deleteById(widget.initial!.id);
    if (mounted) context.go('/world');
  }

  @override
  Widget build(BuildContext context) {
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final locations = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];
    final titles = ref.watch(titlesProvider).dataOrNull ?? const [];
    final items = ref.watch(itemsProvider).dataOrNull ?? const [];
    final booksAsync = ref.watch(booksProvider);
    final books = booksAsync.dataOrNull ?? const <Book>[];

    final types = cache?.ofType(AppSettingType.location_type) ?? const [];
    final typeIdByName = {for (final t in types) t.name: t.id};
    // A location can't be its own parent — nor a descendant of itself (a cycle
    // would orphan the whole subtree out of the World tree, C13).
    final descendants = <String>{};
    if (widget.initial != null) {
      final childrenOf = <String?, List<Location>>{};
      for (final l in locations) {
        (childrenOf[l.parentId] ??= []).add(l);
      }
      void collect(String id) {
        for (final c in childrenOf[id] ?? const <Location>[]) {
          if (descendants.add(c.id)) collect(c.id);
        }
      }

      collect(widget.initial!.id);
    }
    final parents =
        locations.where((l) => l.id != widget.initial?.id && !descendants.contains(l.id)).toList();
    final parentIdByName = {for (final p in parents) p.name: p.id};
    final titleIdByName = {for (final t in titles) t.name: t.id};
    final titleNameById = {for (final t in titles) t.id: t.name};
    final booksMap = {for (final b in books) b.title: b.chapters};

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
                Text(_isEdit ? 'Edit location' : 'New location', style: AppText.screenTitle),
                TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
              ]),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                children: [
                  DsTextField(label: 'Name', controller: _name, hint: 'Location name'),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(
                      child: PickerField(
                        label: 'Type',
                        value: cache?.name(_typeId),
                        color: AppColors.locColor,
                        options: types.map((t) => t.name).toList(),
                        onChanged: (n) => setState(() => _typeId = typeIdByName[n]),
                        onCreateNamed: (name) async {
                          final id = await createManagedValue(
                              ref.read(appSettingRepositoryProvider), AppSettingType.location_type, name);
                          if (mounted) setState(() => _typeId = id);
                        },
                        createLabel: '+ Add new type',
                        onCreate: () => context.push('/tools/lists?type=location_type'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: DsTextField(label: 'Population', controller: _pop, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly])),
                  ]),
                  const SizedBox(height: 12),
                  PickerField(
                    label: 'Parent location',
                    // A location id never lives in the app-settings cache — resolve from
                    // locations, and show "(missing)" for a deleted parent (C3).
                    value: _parentId == null
                        ? null
                        : (locations.firstWhereOrNull((l) => l.id == _parentId)?.name ?? '(missing)'),
                    color: AppColors.locColor,
                    options: ['None (top-level)', ...parents.map((p) => p.name)],
                    onChanged: (n) => setState(() => _parentId = n == 'None (top-level)' ? null : parentIdByName[n]),
                  ),
                  const SizedBox(height: 12),
                  DsTextField(label: 'Description', controller: _desc, hint: 'What is this place like?'),
                  label('Demographics'),
                  DemographicsEditor(
                    value: _demo,
                    species: (cache?.ofType(AppSettingType.species) ?? const [])
                        .map((s) => (id: s.id, name: s.name))
                        .toList(),
                    onChanged: (v) => setState(() => _demo = v),
                    onCreateSpecies: (name) =>
                        createManagedValue(ref.read(appSettingRepositoryProvider), AppSettingType.species, name),
                  ),
                  label('Achievements'),
                  MultiPickerField(
                    label: 'Achievement titles',
                    selected: danglingSafeSelected(_achievements, titleNameById, '(missing title)'),
                    options: titles.map((t) => t.name).toList(),
                    onChanged: (names) => setState(() => _achievements =
                        reconcileDanglingSafe(names, _achievements, titleNameById, titleIdByName, '(missing title)')),
                    createLabel: '+ Add new title',
                    onCreate: () async {
                      final id = await context.push<String>('/reference/title/new');
                      if (id != null && mounted) setState(() => _achievements = [..._achievements, id]);
                    },
                  ),
                  label('Loot'),
                  LootEditor(value: _loot, items: items, onChanged: (v) => setState(() => _loot = v)),
                  label('Introduced in'),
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
                  const SizedBox(height: 20),
                  AppButton(_isEdit ? 'Save location' : 'Create', block: true, onPressed: () => guardSave(_save)),
                  if (_isEdit) ...[
                    const SizedBox(height: 10),
                    AppButton('Delete location', variant: AppButtonVariant.danger, block: true, onPressed: _delete),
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
