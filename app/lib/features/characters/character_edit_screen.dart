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
import '../../domain/stat_engine.dart';
import '../../domain/stats.dart';
import '../../models/ability_cost.dart';
import '../../models/enums.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../world/world_providers.dart' show locationsProvider;
import 'character_providers.dart';
import 'character_subeditors.dart';
import 'snapshot_service.dart';

/// Create (`/characters/new`) or edit (`/characters/:id/edit`) a character. For
/// edit it loads the existing row first so the stateful form can seed itself once
/// and preserve the fields it doesn't expose (loot, home_history, places, …).
class CharacterEditScreen extends ConsumerWidget {
  const CharacterEditScreen({super.key, this.id});

  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return const _CharacterForm(initial: null);
    return switch (ref.watch(characterProvider(id!))) {
      AsyncData(:final value) => value == null
          ? const Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Not found.')))
          : _CharacterForm(initial: value),
      AsyncError(:final error) =>
        Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('$error', style: AppText.meta))),
      _ => const Scaffold(
          backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent))),
    };
  }
}

class _CharacterForm extends ConsumerStatefulWidget {
  const _CharacterForm({required this.initial});

  final Character? initial;

  @override
  ConsumerState<_CharacterForm> createState() => _CharacterFormState();
}

class _CharacterFormState extends ConsumerState<_CharacterForm> with SaveGuard {
  static const _uuid = Uuid();

  late final TextEditingController _name;
  late final List<StatDef> _statDefs;
  late final Map<String, TextEditingController> _stats; // keyed by stat id
  late final TextEditingController _tier;
  late final TextEditingController _level;
  late final TextEditingController _age;
  late final TextEditingController _gender;
  late final TextEditingController _height;
  late final TextEditingController _weight;

  late CharacterType _type;
  String? _classId;
  String? _speciesId;
  late List<String> _titleIds;
  late List<String> _equippedIds;
  late List<AssignedAbility> _roster;
  late List<HomeHistoryEntry> _homeHistory;
  late List<PlaceEvent> _places;
  late List<LootEntry> _loot;
  String? _introBookId;
  String? _introChapter;

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final c = widget.initial;
    final b = c?.baseStats ?? const StatBlock();
    _statDefs = statDefsOf(ref.read(settingsCacheProvider).dataOrNull);
    _name = TextEditingController(text: c?.name ?? '');
    _stats = {for (final d in _statDefs) d.id: TextEditingController(text: '${b[d.id]}')};
    _tier = TextEditingController(text: '${c?.currentTier ?? 1}');
    _level = TextEditingController(text: '${c?.level ?? 1}');
    final d = c?.demographics ?? const Demographics();
    _age = TextEditingController(text: d.age?.toString() ?? '');
    _gender = TextEditingController(text: d.gender ?? '');
    _height = TextEditingController(text: d.height ?? '');
    _weight = TextEditingController(text: d.weight ?? '');
    _type = c?.type ?? CharacterType.normal;
    _classId = c?.classId;
    _speciesId = c?.speciesId;
    _titleIds = [...?c?.titleIds];
    _equippedIds = [...?c?.equippedItems];
    _roster = [...?c?.abilities];
    _homeHistory = [...?c?.homeHistory];
    _places = [...?c?.places];
    _loot = [...?c?.loot];
    _introBookId = c?.introducedBookId;
    _introChapter = c?.introducedChapter;
  }

  @override
  void dispose() {
    for (final c in [_name, _tier, _level, _age, _gender, _height, _weight, ..._stats.values]) {
      c.dispose();
    }
    super.dispose();
  }

  int _int(String s, {int min = 0}) {
    final v = int.tryParse(s.trim()) ?? min;
    return v < min ? min : v;
  }

  // Preserve entries whose stat was deleted from the managed list (C3/C22) —
  // the grid only edits current stats; unknown ids must survive a re-save.
  StatBlock get _baseStats => StatBlock({
        ...?widget.initial?.baseStats.values,
        for (final d in _statDefs) d.id: _int(_stats[d.id]!.text),
      });

  Demographics get _demographics => Demographics(
        age: int.tryParse(_age.text.trim()),
        gender: _blank(_gender.text),
        height: _blank(_height.text),
        weight: _blank(_weight.text),
      );

  String? _blank(String s) => s.trim().isEmpty ? null : s.trim();

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) return _toast('Give the character a name.');
    if (_classId == null) return _toast('Pick a class.');


    final repo = ref.read(characterRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;

    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        name: _name.text.trim(),
        baseStats: _baseStats,
        currentTier: _int(_tier.text, min: 1),
        level: _int(_level.text, min: 1).clamp(1, 100), // level cap (C8)
        classId: _classId!,
        type: _type,
        speciesId: Value(_speciesId),
        titleIds: _titleIds,
        equippedItems: _equippedIds,
        abilities: _roster,
        demographics: _demographics,
        homeHistory: _homeHistory,
        places: _places,
        loot: _loot,
        introducedBookId: Value(_introBookId),
        introducedChapter: Value(_introChapter),
        updatedAt: now,
      ));
    } else {
      await repo.upsert(CharactersCompanion.insert(
        id: _uuid.v4(),
        name: _name.text.trim(),
        baseStats: _baseStats,
        classId: _classId!,
        createdAt: now,
        updatedAt: now,
        currentTier: Value(_int(_tier.text, min: 1)),
        level: Value(_int(_level.text, min: 1).clamp(1, 100)), // level cap (C8)
        type: Value(_type),
        speciesId: Value(_speciesId),
        titleIds: Value(_titleIds),
        equippedItems: Value(_equippedIds),
        abilities: Value(_roster),
        demographics: Value(_demographics),
        homeHistory: Value(_homeHistory),
        places: Value(_places),
        loot: Value(_loot),
        introducedBookId: Value(_introBookId),
        introducedChapter: Value(_introChapter),
      ));
    }
    if (mounted) context.pop();
  }

  Future<void> _confirmDelete() async {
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
            child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(characterRepositoryProvider).deleteById(widget.initial!.id);
    if (mounted) context.go('/characters');
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  /// Tier-up (C8) lives on the edit screen (mockup). Operates on the SAVED character.
  Future<void> _tierUp() async {
    final c = widget.initial;
    if (c == null) return;
    final next = c.currentTier + 1;
    final classes = ref.read(classesProvider).dataOrNull ?? const <RpgClass>[];
    final currentClass = classes.firstWhereOrNull((x) => x.id == c.classId);
    // Pre-fill for the base fields IF she changes class: the auto-rollup carries
    // her progress forward as a starting point she can edit.
    final rolled = const StatEngine().tierUpBase(oldBase: c.baseStats, growth: currentClass?.statGrowth ?? const StatBlock());

    final result = await showDialog<({String classId, StatBlock? baseOverride})>(
      context: context,
      builder: (ctx) => _TierUpDialog(
        nextTier: next,
        classes: classes,
        currentClassId: c.classId,
        statDefs: _statDefs,
        rolledBase: rolled,
      ),
    );
    if (result == null) return;
    await ref.read(snapshotServiceProvider).tierUp(
          c,
          // Only pass a class change if it actually differs; base override only
          // when the class changed (same class auto-rolls in the service).
          newClassId: result.classId == c.classId ? null : result.classId,
          baseOverride: result.baseOverride,
        );
    if (mounted) {
      _toast('${c.name} advanced to Tier $next.');
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final titles = ref.watch(titlesProvider).dataOrNull ?? const [];
    final items = ref.watch(itemsProvider).dataOrNull ?? const [];
    final abilities = ref.watch(abilitiesProvider).dataOrNull ?? const [];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final locations = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];
    final booksAsync = ref.watch(booksProvider);
    final books = booksAsync.dataOrNull ?? const <Book>[];
    final booksMap = {for (final b in books) b.title: b.chapters};
    final introBookTitle = _introBookId == null ? null : books.firstWhereOrNull((b) => b.id == _introBookId)?.title;

    final classNames = classes.map((c) => c.name).toList();
    final classIdByName = {for (final c in classes) c.name: c.id};
    final className = classes.firstWhereOrNull((c) => c.id == _classId)?.name;

    final speciesList = cache?.ofType(AppSettingType.species) ?? const [];
    final speciesNames = speciesList.map((s) => s.name).toList();
    final speciesIdByName = {for (final s in speciesList) s.name: s.id};
    final speciesName = _speciesId == null ? null : cache?.name(_speciesId);

    final titleIdByName = {for (final t in titles) t.name: t.id};
    final titleNameById = {for (final t in titles) t.id: t.name};
    const missingTitle = '(missing title)';
    final selectedTitleNames = danglingSafeSelected(_titleIds, titleNameById, missingTitle);

    // Any item can be equipped — item types are user-defined with no fixed
    // "Equipment" bucket (C4/C22). Stat bonuses from every equipped item apply (C7).
    final gearItems = items;
    final gearIdByName = {for (final i in gearItems) i.name: i.id};
    final itemNameById = {for (final i in items) i.id: i.name};

    final abilityById = {for (final a in abilities) a.id: a};
    final assignedIds = _roster.map((r) => r.abilityId).toSet();

    // Skills / Spells / Mechanics each get their own group + a dedicated adder (C9).
    Widget abilityGroup(String title, String addLabel, Color color, AbilityType type) {
      final roster = _roster.where((r) => abilityById[r.abilityId]?.type == type).toList();
      final assignable = abilities.where((a) => a.type == type && !assignedIds.contains(a.id)).toList();
      final idByName = {for (final a in assignable) a.name: a.id};
      final tagText = switch (type) {
        AbilityType.skill => 'internal',
        AbilityType.spell => 'cast',
        AbilityType.mechanic => 'environmental',
      };
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _label(title, trailing: Tag(tagText, color: color, small: true)),
          for (final a in roster) _rosterRow(a, abilityById[a.abilityId]),
          AddPicker(
            color: color,
            label: addLabel,
            options: assignable.map((a) => a.name).toList(),
            onPick: (name) {
              final aid = idByName[name];
              if (aid != null) setState(() => _roster = [..._roster, AssignedAbility(abilityId: aid)]);
            },
            createLabel: '+ Add new ${type.name}',
            onCreate: () async {
              final id = await context.push<String>('/reference/ability/new?type=${type.name}');
              if (id != null && mounted) setState(() => _roster = [..._roster, AssignedAbility(abilityId: id)]);
            },
          ),
        ],
      );
    }

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textDim))),
                  Text(_isEdit ? 'Edit character' : 'New character', style: AppText.screenTitle),
                  TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                children: [
                  DsTextField(label: 'Name', controller: _name, hint: 'Character name'),
                  const SizedBox(height: 12),
                  _label('Type'),
                  SegmentedToggle(
                    segments: const ['Normal', 'Dungeon Core'],
                    activeIndex: _type == CharacterType.dungeon_core ? 1 : 0,
                    activeColor: _type == CharacterType.dungeon_core ? AppColors.danger : AppColors.accent,
                    onChanged: (i) async {
                      final next = i == 1 ? CharacterType.dungeon_core : CharacterType.normal;
                      // C14: mechanics are core-only. Leaving core mode strips
                      // them (confirmed) — otherwise they'd survive invisibly
                      // and re-save forever.
                      final mechIds = {for (final a in abilities) if (a.type == AbilityType.mechanic) a.id};
                      final mechCount =
                          next == CharacterType.normal ? _roster.where((r) => mechIds.contains(r.abilityId)).length : 0;
                      if (mechCount > 0) {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: AppColors.surface,
                            title: Text('Switch to Normal?', style: AppText.name),
                            content: Text(
                                'Mechanics belong to dungeon cores — $mechCount assigned mechanic${mechCount == 1 ? '' : 's'} will be removed from this character.',
                                style: AppText.meta),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                              TextButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  child: Text('Remove & switch', style: AppText.body.copyWith(color: AppColors.danger))),
                            ],
                          ),
                        );
                        if (ok != true) return;
                        setState(() {
                          _roster = [for (final r in _roster) if (!mechIds.contains(r.abilityId)) r];
                          _type = next;
                        });
                        return;
                      }
                      setState(() => _type = next);
                    },
                  ),
                  const SizedBox(height: 12),
                  PickerField(
                    label: 'Class',
                    value: className,
                    color: AppColors.mp,
                    options: classNames,
                    onChanged: (name) => setState(() => _classId = classIdByName[name]),
                    createLabel: '+ Add new class',
                    onCreate: () async {
                      final id = await context.push<String>('/reference/class/new');
                      if (id != null && mounted) setState(() => _classId = id);
                    },
                  ),
                  const SizedBox(height: 12),
                  PickerField(
                    label: 'Species',
                    value: speciesName,
                    color: AppColors.hp,
                    options: speciesNames,
                    onChanged: (name) => setState(() => _speciesId = speciesIdByName[name]),
                    onCreateNamed: (name) async {
                      final id = await createManagedValue(
                          ref.read(appSettingRepositoryProvider), AppSettingType.species, name);
                      if (mounted) setState(() => _speciesId = id);
                    },
                    createLabel: '+ Add new species',
                    onCreate: () => context.push('/tools/lists?type=species'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(child: DsTextField(label: 'Tier', controller: _tier, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly])),
                      const SizedBox(width: 10),
                      Expanded(child: DsTextField(label: 'Level', controller: _level, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly])),
                    ],
                  ),
                  _label('Base stats'),
                  StatInputGrid(fields: [for (final d in _statDefs) (id: d.id, label: d.short, color: d.color)], controllers: _stats),
                  _label('Titles'),
                  MultiPickerField(
                    label: 'Titles',
                    selected: selectedTitleNames,
                    options: titles.map((t) => t.name).toList(),
                    onChanged: (names) =>
                        setState(() => _titleIds = reconcileDanglingSafe(names, _titleIds, titleNameById, titleIdByName, missingTitle)),
                    createLabel: '+ Add new title',
                    onCreate: () async {
                      final id = await context.push<String>('/reference/title/new');
                      if (id != null && mounted) setState(() => _titleIds = [..._titleIds, id]);
                    },
                  ),
                  _label('Equipment'),
                  for (final gid in _equippedIds) _equipRow(gid, itemNameById[gid] ?? '(missing item)'),
                  AddPicker(
                    color: AppColors.accent,
                    label: '+ Add equipment',
                    options: gearItems.where((i) => !_equippedIds.contains(i.id)).map((i) => i.name).toList(),
                    onPick: (name) {
                      final gid = gearIdByName[name];
                      if (gid != null) setState(() => _equippedIds = [..._equippedIds, gid]);
                    },
                    createLabel: '+ Add new item',
                    onCreate: () async {
                      final id = await context.push<String>('/reference/item/new');
                      if (id != null && mounted) setState(() => _equippedIds = [..._equippedIds, id]);
                    },
                  ),
                  abilityGroup('Skills', '+ Add skill', AppColors.skill, AbilityType.skill),
                  abilityGroup('Spells', '+ Add spell', AppColors.spell, AbilityType.spell),
                  if (_type == CharacterType.dungeon_core)
                    abilityGroup('Mechanics', '+ Add mechanic', AppColors.danger, AbilityType.mechanic),
                  // Mechanic-typed assignments on a NON-core character (an ability
                  // retyped after assignment): the partition above hides them and
                  // the core gate skips them — render visibly + removable so they
                  // aren't ghosts that re-save forever (C14/C18).
                  if (_type != CharacterType.dungeon_core &&
                      _roster.any((r) => abilityById[r.abilityId]?.type == AbilityType.mechanic)) ...[
                    _label('Mechanics (inactive)',
                        trailing: const Tag('needs a dungeon core', color: AppColors.textMuted, small: true)),
                    for (final a in _roster.where((r) => abilityById[r.abilityId]?.type == AbilityType.mechanic))
                      _rosterRow(a, abilityById[a.abilityId]),
                  ],
                  // Assignments whose ability was deleted (C3): the type partition
                  // above can't show them — render visibly + removable, never as
                  // invisible ghosts that re-save forever.
                  if (_roster.any((r) => abilityById[r.abilityId] == null)) ...[
                    _label('Missing abilities', trailing: const Tag('deleted from Reference', color: AppColors.textMuted, small: true)),
                    for (final a in _roster.where((r) => abilityById[r.abilityId] == null)) _rosterRow(a, null),
                  ],
                  _label('Demographics'),
                  Row(children: [
                    Expanded(child: DsTextField(label: 'Age', controller: _age, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly])),
                    const SizedBox(width: 10),
                    Expanded(child: DsTextField(label: 'Gender', controller: _gender)),
                  ]),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(child: DsTextField(label: 'Height', controller: _height)),
                    const SizedBox(width: 10),
                    Expanded(child: DsTextField(label: 'Weight', controller: _weight)),
                  ]),
                  _label('Introduced in'),
                  BookChapterPicker(
                    books: booksMap,
                    book: introBookTitle,
                    missing: bookIdMissing(booksAsync, _introBookId),
                    loading: !booksAsync.hasValue,
                    chapter: _introChapter,
                    onChanged: (title, chapter) => setState(() {
                      // lastWhereOrNull matches booksMap's last-wins (no-op for unique titles).
                      _introBookId = title == null ? null : books.lastWhereOrNull((b) => b.title == title)?.id;
                      _introChapter = chapter;
                    }),
                  ),
                  _label('Home history'),
                  HomeHistoryEditor(
                      value: _homeHistory, locations: locations, onChanged: (v) => setState(() => _homeHistory = v)),
                  _label('Loot / drops'),
                  LootEditor(value: _loot, items: items, onChanged: (v) => setState(() => _loot = v)),
                  const SizedBox(height: 20),
                  AppButton(_isEdit ? 'Save changes' : 'Create', block: true, onPressed: () => guardSave(_save)),
                  if (_isEdit) ...[
                    const SizedBox(height: 10),
                    // Tier-up is only offered at the level cap (C8): the rollup bakes a
                    // full 100 levels of growth, so advancing early would over-inflate
                    // the base. Below 100, show a discoverable locked state, not nothing.
                    if (widget.initial!.level >= 100)
                      AppButton('Tier up → Tier ${widget.initial!.currentTier + 1}',
                          variant: AppButtonVariant.secondary, block: true, onPressed: () => guardSave(_tierUp))
                    else
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.hairline),
                        ),
                        child: Text('Tier up unlocks at level 100  ·  now Lv ${widget.initial!.level}',
                            style: AppText.meta.copyWith(color: AppColors.textMuted)),
                      ),
                    const SizedBox(height: 10),
                    AppButton('Delete character', variant: AppButtonVariant.danger, block: true, onPressed: _confirmDelete),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String t, {Widget? trailing}) =>
      Padding(padding: const EdgeInsets.only(top: 16, bottom: 8), child: SectionLabel(t, trailing: trailing));

  Widget _equipRow(String id, String name) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: AppCard(
          compact: true,
          child: Row(children: [
            const EntityTile(color: AppColors.accent, child: Icon(LucideIcons.sword)),
            const SizedBox(width: 10),
            Expanded(child: Text(name, style: AppText.body.copyWith(fontWeight: FontWeight.w600))),
            InkWell(
              onTap: () => setState(() => _equippedIds = _equippedIds.where((x) => x != id).toList()),
              borderRadius: BorderRadius.circular(6),
              child: const Padding(padding: EdgeInsets.all(4), child: Icon(LucideIcons.x, size: 15, color: AppColors.danger)),
            ),
          ]),
        ),
      );

  Widget _rosterRow(AssignedAbility a, Ability? ability) {
    final type = ability?.type ?? AbilityType.skill;
    final kind = abilityKindOf(type);
    final color = switch (kind) {
      AbilityKind.skill => AppColors.skill,
      AbilityKind.spell => AppColors.spell,
      AbilityKind.mechanic => AppColors.danger,
    };
    void setLevel(int lvl) => setState(() => _roster = [
          for (final r in _roster) r.abilityId == a.abilityId ? r.copyWith(level: lvl.clamp(1, 999)) : r,
        ]);
    final over = a.costOverride;
    final curMana = over is SkillSpellCost ? over.mana?.amount : null;
    final curStam = over is SkillSpellCost ? over.stamina?.amount : null;
    void setCost(int? mana, int? stam) {
      // Seed each component PER-COMPONENT from the override IF it has that
      // component, else the ability's BASE cost (C14/C15). Seeding from the
      // override as a whole was wrong once an override existed: its un-edited
      // component is null, so editing the OTHER component created a fresh `fixed`
      // one instead of inheriting the base's recurring/interval structure. A blank
      // component still inherits base at display via effectiveCost().
      final over = a.costOverride is SkillSpellCost ? a.costOverride as SkillSpellCost : null;
      final base = ability?.baseRequirements.cost is SkillSpellCost ? ability!.baseRequirements.cost as SkillSpellCost : null;
      final manaSrc = over?.mana ?? base?.mana;
      final stamSrc = over?.stamina ?? base?.stamina;
      final cost = (mana == null && stam == null)
          ? null
          : SkillSpellCost(
              mana: mana != null
                  ? (manaSrc?.copyWith(amount: mana) ?? CostComponent(amount: mana, mode: CostMode.fixed))
                  : null,
              stamina: stam != null
                  ? (stamSrc?.copyWith(amount: stam) ?? CostComponent(amount: stam, mode: CostMode.fixed))
                  : null,
              // Never bake base cooldown into the override — there's no override-
              // cooldown UI, so cooldown always inherits the base live via effectiveCost.
              cooldown: over?.cooldown,
            );
      setState(() => _roster = [
            for (final r in _roster) r.abilityId == a.abilityId ? r.copyWith(costOverride: cost) : r,
          ]);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: AppCard(
        compact: true,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Row(
            children: [
              Container(width: 3, height: 22, color: color, margin: const EdgeInsets.only(right: 10)),
              Expanded(child: Text(ability?.name ?? '(missing)', style: AppText.body.copyWith(fontWeight: FontWeight.w600))),
              _step(LucideIcons.minus, () => setLevel(a.level - 1)),
              SizedBox(width: 34, child: Text('Lv ${a.level}', textAlign: TextAlign.center, style: AppText.meta)),
              _step(LucideIcons.plus, () => setLevel(a.level + 1)),
              const SizedBox(width: 4),
              _step(LucideIcons.x,
                  () => setState(() => _roster = _roster.where((r) => r.abilityId != a.abilityId).toList()),
                  color: AppColors.danger),
            ],
          ),
          // Cost override (skills/spells): blank inherits the ability's base cost.
          if (type == AbilityType.skill || type == AbilityType.spell) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.only(left: 13),
              child: Row(children: [
                Text('COST', style: AppText.meta.copyWith(fontSize: 9, letterSpacing: 1)),
                const SizedBox(width: 12),
                Expanded(child: _costField('Mana', curMana, ValueKey('${a.abilityId}m'), (v) => setCost(v, curStam))),
                if (type == AbilityType.skill) ...[
                  const SizedBox(width: 10),
                  Expanded(child: _costField('Stamina', curStam, ValueKey('${a.abilityId}s'), (v) => setCost(curMana, v))),
                ],
              ]),
            ),
          ],
        ]),
      ),
    );
  }

  Widget _costField(String hint, int? initial, Key key, ValueChanged<int?> onChanged) => TextFormField(
        key: key,
        initialValue: initial?.toString(),
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (v) => onChanged(int.tryParse(v.trim())),
        cursorColor: AppColors.accent,
        style: const TextStyle(fontSize: 12, color: AppColors.text),
        decoration: InputDecoration(
          isDense: true,
          hintText: '$hint (base)',
          hintStyle: const TextStyle(fontSize: 11, color: AppColors.textMuted),
          enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.hairline)),
        ),
      );

  Widget _step(IconData icon, VoidCallback onTap, {Color color = AppColors.textDim}) => InkWell(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        borderRadius: BorderRadius.circular(6),
        child: Padding(padding: const EdgeInsets.all(6), child: Icon(icon, size: 16, color: color)),
      );
}

/// The Tier Up flow (C8): confirm, optionally change class, and — when the class
/// changes — hand-enter the new tier's base stats (pre-filled with the auto-rollup
/// as an editable starting point). Same class returns `baseOverride: null` so the
/// service rolls up `old_base + growth×100` automatically. Returns null on cancel.
class _TierUpDialog extends StatefulWidget {
  const _TierUpDialog({
    required this.nextTier,
    required this.classes,
    required this.currentClassId,
    required this.statDefs,
    required this.rolledBase,
  });

  final int nextTier;
  final List<RpgClass> classes;
  final String currentClassId;
  final List<StatDef> statDefs;
  final StatBlock rolledBase;

  @override
  State<_TierUpDialog> createState() => _TierUpDialogState();
}

class _TierUpDialogState extends State<_TierUpDialog> {
  late String _classId;
  late final Map<String, TextEditingController> _base;

  @override
  void initState() {
    super.initState();
    _classId = widget.currentClassId;
    _base = {for (final d in widget.statDefs) d.id: TextEditingController(text: '${widget.rolledBase[d.id]}')};
  }

  @override
  void dispose() {
    for (final c in _base.values) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _classChanged => _classId != widget.currentClassId;

  StatBlock _enteredBase() => StatBlock({
        ...widget.rolledBase.values, // preserve deleted-stat keys (C3/C22)
        for (final d in widget.statDefs) d.id: int.tryParse(_base[d.id]!.text.trim()) ?? 0,
      });

  @override
  Widget build(BuildContext context) {
    final classNameById = {for (final c in widget.classes) c.id: c.name};
    final classIdByName = {for (final c in widget.classes) c.name: c.id};
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text('Tier up to Tier ${widget.nextTier}?', style: AppText.name),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _classChanged
                  ? "You're changing class — set the new tier's base stats below (pre-filled with the roll-up as a starting point). Resets to Level 1 and saves a snapshot of the tier you just finished. Can't be undone."
                  : "Rolls this tier's class growth into the base stats, resets to Level 1, and saves a snapshot of the current tier. Uses the saved character. Can't be undone.",
              style: AppText.meta,
            ),
            const SizedBox(height: 14),
            PickerField(
              label: 'Class',
              value: classNameById[_classId] ?? '(missing)',
              options: widget.classes.map((c) => c.name).toList(),
              onChanged: (n) => setState(() => _classId = classIdByName[n] ?? _classId),
            ),
            if (_classChanged) ...[
              const SizedBox(height: 16),
              const SectionLabel('New base stats (Level 1)'),
              const SizedBox(height: 8),
              StatInputGrid(
                fields: [for (final d in widget.statDefs) (id: d.id, label: d.short, color: d.color)],
                controllers: _base,
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        TextButton(
          onPressed: () => Navigator.pop(context, (classId: _classId, baseOverride: _classChanged ? _enteredBase() : null)),
          child: Text('Tier up', style: AppText.body.copyWith(color: AppColors.accent)),
        ),
      ],
    );
  }
}
