import 'package:collection/collection.dart';
import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../domain/stats.dart';
import '../../models/ability_cost.dart';
import '../../models/enums.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';

/// Create/edit a skill, spell, or mechanic. The cost editor branches by type +
/// mechanic subtype (skill/spell mana+stamina · trap placement+upkeep · spawner
/// per-level table), writing the sealed [AbilityCost] union (C15).
class AbilityEditScreen extends ConsumerWidget {
  const AbilityEditScreen({super.key, this.id, this.initialType});

  final String? id;
  final AbilityType? initialType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (id == null) return _AbilityForm(initial: null, initialType: initialType ?? AbilityType.skill);
    final async = ref.watch(abilitiesProvider);
    final ability = async.dataOrNull?.firstWhereOrNull((a) => a.id == id);
    if (async.isLoading && ability == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (ability == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Ability not found.', style: AppText.meta)));
    }
    return _AbilityForm(initial: ability, initialType: ability.type);
  }
}

typedef _LevelRow = ({TextEditingController upgrade, TextEditingController upkeep});
typedef _MinRow = ({String statId, TextEditingController value});

class _AbilityForm extends ConsumerStatefulWidget {
  const _AbilityForm({required this.initial, required this.initialType});
  final Ability? initial;
  final AbilityType initialType;

  @override
  ConsumerState<_AbilityForm> createState() => _AbilityFormState();
}

class _AbilityFormState extends ConsumerState<_AbilityForm> with SaveGuard {
  static const _uuid = Uuid();
  late final List<StatDef> _statDefs;

  late AbilityType _type;
  late MechanicSubtype _subtype;
  late Activation _activation;
  late bool _toggleable;
  late List<String> _classIds;

  final _name = TextEditingController();
  final _desc = TextEditingController();

  // skill/spell resources
  final _mana = TextEditingController();
  CostMode _manaMode = CostMode.fixed;
  final _manaInt = TextEditingController(text: '1');
  String _manaUnit = 'sec';
  final _stamina = TextEditingController();
  CostMode _staminaMode = CostMode.fixed;
  final _staminaInt = TextEditingController(text: '1');
  String _staminaUnit = 'sec';

  // trap
  final _placement = TextEditingController();
  final _upkeep = TextEditingController();
  final _upkeepInt = TextEditingController(text: '1');
  String _upkeepUnit = 'day';

  // spawner
  List<_LevelRow> _levels = [];
  final _spawnerInt = TextEditingController(text: '1');
  String _spawnerUnit = 'day';

  // shared cooldown
  final _cooldown = TextEditingController();
  String _cooldownUnit = 'sec';

  // skill/spell min-stat gates (uniform list)
  List<_MinRow> _minRows = [];

  bool get _isEdit => widget.initial != null;
  bool get _isSpell => _type == AbilityType.spell;
  bool get _isMech => _type == AbilityType.mechanic;
  bool get _isSkill => _type == AbilityType.skill;

  @override
  void initState() {
    super.initState();
    final a = widget.initial;
    _statDefs = statDefsOf(ref.read(settingsCacheProvider).dataOrNull);
    _type = widget.initialType;
    _subtype = a?.mechanicSubtype ?? MechanicSubtype.trap;
    _activation = a?.activation ?? Activation.active;
    _toggleable = a?.toggleable ?? false;
    _classIds = [...?a?.classIds];
    _name.text = a?.name ?? '';
    _desc.text = a?.description ?? '';

    final cost = a?.baseRequirements.cost;
    switch (cost) {
      case SkillSpellCost(:final mana, :final stamina, :final cooldown):
        _loadComponent(mana, _mana, (m) => _manaMode = m, _manaInt, (u) => _manaUnit = u);
        _loadComponent(stamina, _stamina, (m) => _staminaMode = m, _staminaInt, (u) => _staminaUnit = u);
        _loadCooldown(cooldown);
      case TrapCost(:final placement, :final upkeep, :final cooldown):
        _placement.text = '$placement';
        _upkeep.text = '${upkeep.amount}';
        _upkeepInt.text = '${upkeep.interval.value}';
        _upkeepUnit = upkeep.interval.unit.name;
        _loadCooldown(cooldown);
      case SpawnerCost(:final levels, :final upkeepInterval, :final cooldown):
        _levels = [
          for (final l in levels)
            (upgrade: TextEditingController(text: '${l.upgradeCost}'), upkeep: TextEditingController(text: '${l.upkeep}')),
        ];
        _spawnerInt.text = '${upkeepInterval.value}';
        _spawnerUnit = upkeepInterval.unit.name;
        _loadCooldown(cooldown);
      case UnknownCost():
      case null:
        break;
    }
    if (_levels.isEmpty) {
      _levels = [(upgrade: TextEditingController(text: '0'), upkeep: TextEditingController())];
    }
    _minRows = [
      for (final m in a?.baseRequirements.minStats ?? const <MinStat>[])
        (statId: m.stat, value: TextEditingController(text: '${m.value}')),
    ];
  }

  void _loadComponent(CostComponent? c, TextEditingController amt, void Function(CostMode) setMode, TextEditingController intv,
      void Function(String) setUnit) {
    if (c == null) return;
    amt.text = '${c.amount}';
    setMode(c.mode);
    if (c.interval != null) {
      intv.text = '${c.interval!.value}';
      setUnit(c.interval!.unit.name);
    }
  }

  void _loadCooldown(DurationVal? cd) {
    if (cd == null) return;
    _cooldown.text = '${cd.value}';
    _cooldownUnit = cd.unit.name;
  }

  @override
  void dispose() {
    for (final c in [_name, _desc, _mana, _manaInt, _stamina, _staminaInt, _placement, _upkeep, _upkeepInt, _spawnerInt, _cooldown]) {
      c.dispose();
    }
    for (final l in _levels) {
      l.upgrade.dispose();
      l.upkeep.dispose();
    }
    for (final m in _minRows) {
      m.value.dispose();
    }
    super.dispose();
  }

  void _toast(String m) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));

  DurationUnit _unit(String s) => DurationUnit.values.firstWhere((u) => u.name == s, orElse: () => DurationUnit.sec);
  int? _int(TextEditingController c) {
    final v = int.tryParse(c.text.trim());
    return (v == null || v == 0) ? null : v;
  }

  CostComponent? _component(TextEditingController amt, CostMode mode, TextEditingController intv, String unit) {
    final a = _int(amt);
    if (a == null) return null;
    return CostComponent(
      amount: a,
      mode: mode,
      interval: mode == CostMode.recurring ? DurationVal(value: int.tryParse(intv.text.trim()) ?? 1, unit: _unit(unit)) : null,
    );
  }

  bool get _costSet => _int(_mana) != null || (_isSkill && _int(_stamina) != null);

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) return _toast('Give the ability a name.');

    final cd = _int(_cooldown) == null ? null : DurationVal(value: _int(_cooldown)!, unit: _unit(_cooldownUnit));
    final AbilityCost? cost;
    if (_isMech) {
      if (_subtype == MechanicSubtype.spawner) {
        cost = AbilityCost.spawner(
          levels: [
            for (var i = 0; i < _levels.length; i++)
              SpawnerLevel(
                level: i + 1,
                upgradeCost: int.tryParse(_levels[i].upgrade.text.trim()) ?? 0, // level 1 included — C15 has no free-level-1 rule
                upkeep: int.tryParse(_levels[i].upkeep.text.trim()) ?? 0,
              ),
          ],
          upkeepInterval: DurationVal(value: int.tryParse(_spawnerInt.text.trim()) ?? 1, unit: _unit(_spawnerUnit)),
          cooldown: cd,
        );
      } else {
        cost = AbilityCost.trap(
          placement: int.tryParse(_placement.text.trim()) ?? 0,
          upkeep: RecurringCost(
            amount: int.tryParse(_upkeep.text.trim()) ?? 0,
            interval: DurationVal(value: int.tryParse(_upkeepInt.text.trim()) ?? 1, unit: _unit(_upkeepUnit)),
          ),
          cooldown: cd,
        );
      }
    } else {
      final mana = _component(_mana, _manaMode, _manaInt, _manaUnit);
      final stamina = _isSkill ? _component(_stamina, _staminaMode, _staminaInt, _staminaUnit) : null;
      cost = (mana == null && stamina == null && cd == null) ? null : AbilityCost.skillSpell(mana: mana, stamina: stamina, cooldown: cd);
    }

    final minStats = _isMech
        ? const <MinStat>[]
        : [for (final m in _minRows) if (_int(m.value) != null) MinStat(stat: m.statId, value: _int(m.value)!)];

    final req = AbilityRequirements(minStats: minStats, cost: cost);
    final activation = _isSkill ? _activation : Activation.active;
    final toggleable = _isSkill && _activation == Activation.passive && _costSet && _toggleable;

    final repo = ref.read(abilityRepositoryProvider);
    final now = DateTime.now().millisecondsSinceEpoch;
    String? createdId;
    if (_isEdit) {
      await repo.upsert(widget.initial!.copyWith(
        name: _name.text.trim(),
        description: Value(_desc.text.trim().isEmpty ? null : _desc.text.trim()),
        type: _type,
        activation: activation,
        toggleable: toggleable,
        mechanicSubtype: Value(_isMech ? _subtype : null),
        baseRequirements: req,
        classIds: _isMech ? const [] : _classIds,
        updatedAt: now,
      ));
    } else {
      createdId = _uuid.v4();
      await repo.upsert(AbilitiesCompanion.insert(
        id: createdId,
        name: _name.text.trim(),
        type: _type,
        description: Value(_desc.text.trim().isEmpty ? null : _desc.text.trim()),
        activation: Value(activation),
        toggleable: Value(toggleable),
        mechanicSubtype: Value(_isMech ? _subtype : null),
        baseRequirements: Value(req),
        classIds: Value(_isMech ? const [] : _classIds),
        createdAt: now,
        updatedAt: now,
      ));
    }
    if (mounted) context.pop(createdId); // returns the new id so the roster picker can auto-add
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text('Delete ${widget.initial!.name}?', style: AppText.name),
        content: Text('Characters that have this assigned will drop it. This cannot be undone.', style: AppText.meta),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text('Delete', style: AppText.body.copyWith(color: AppColors.danger))),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(abilityRepositoryProvider).deleteById(widget.initial!.id);
    final back = switch (_type) {
      AbilityType.skill => '/reference/skills',
      AbilityType.spell => '/reference/spells',
      AbilityType.mechanic => '/reference/mechanics',
    };
    if (mounted) context.go(back);
  }

  Color get _accent => switch (_type) {
        AbilityType.skill => AppColors.skill,
        AbilityType.spell => AppColors.spell,
        AbilityType.mechanic => AppColors.danger,
      };
  String get _word => switch (_type) { AbilityType.skill => 'skill', AbilityType.spell => 'spell', AbilityType.mechanic => 'mechanic' };

  @override
  Widget build(BuildContext context) {
    final allClasses = ref.watch(classesProvider).dataOrNull ?? const [];
    final classNames = allClasses.map((c) => c.name).toList();
    const missingClass = '(missing class)';
    final classNameById = {for (final c in allClasses) c.id: c.name};
    final classIdByName = {for (final c in allClasses) c.name: c.id};
    final selectedNames = danglingSafeSelected(_classIds, classNameById, missingClass);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textDim))),
              Text(_isEdit ? 'Edit ability' : 'New ability', style: AppText.screenTitle),
              TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
              children: [
                const SectionLabel('Type'),
                SegmentedToggle(
                  segments: const ['Skill', 'Spell', 'Mechanic'],
                  activeIndex: _type.index,
                  activeColor: _accent,
                  onChanged: (i) => setState(() {
                    _type = AbilityType.values[i];
                    if (!_isSkill) {
                      _activation = Activation.active;
                      _toggleable = false;
                    }
                  }),
                ),
                if (_isMech) ...[
                  const SizedBox(height: 12),
                  const SectionLabel('Mechanic subtype'),
                  SegmentedToggle(
                    segments: const ['Trap', 'Spawner'],
                    activeIndex: _subtype.index,
                    activeColor: AppColors.danger,
                    onChanged: (i) => setState(() => _subtype = MechanicSubtype.values[i]),
                  ),
                ],
                const SizedBox(height: 12),
                DsTextField(label: 'Name', controller: _name, hint: 'Ability name'),
                const SizedBox(height: 8),
                DsTextField(label: 'Description', controller: _desc, hint: 'What does it do?', maxLines: 2),
                if (_isSkill) ...[
                  const SizedBox(height: 16),
                  const SectionLabel('Activation'),
                  SegmentedToggle(
                    segments: const ['Active', 'Passive'],
                    activeIndex: _activation.index,
                    onChanged: (i) => setState(() => _activation = Activation.values[i]),
                  ),
                  if (_activation == Activation.passive && _costSet) ...[
                    const SizedBox(height: 8),
                    _toggleableRow(),
                  ],
                ],
                const SizedBox(height: 16),
                const SectionLabel('Base requirements'),
                ..._costEditor(),
                const SizedBox(height: 8),
                _fieldLabel('Cooldown'),
                DurationField(valueController: _cooldown, unit: _cooldownUnit, onUnitChanged: (u) => setState(() => _cooldownUnit = u ?? 'sec')),
                if (!_isMech) ...[
                  const SizedBox(height: 16),
                  SectionLabel('Usable by classes', trailing: Text('(empty = all classes)', style: AppText.meta.copyWith(fontSize: 10))),
                  MultiPickerField(
                    label: 'Classes',
                    selected: selectedNames,
                    color: AppColors.mp,
                    placeholder: '+ Restrict to classes',
                    options: classNames,
                    onChanged: (names) => setState(() =>
                        _classIds = reconcileDanglingSafe(names, _classIds, classNameById, classIdByName, missingClass)),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      _classIds.isEmpty
                          ? 'No classes selected — ALL classes can use this $_word'
                          : '${_classIds.length} selected — only these classes can use this $_word',
                      style: AppText.meta.copyWith(fontSize: 10),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                AppButton(_isEdit ? 'Save changes' : 'Create', block: true, onPressed: () => guardSave(_save)),
                if (_isEdit) ...[
                  const SizedBox(height: 10),
                  AppButton('Delete ability', variant: AppButtonVariant.danger, block: true, onPressed: _delete),
                ],
              ],
            ),
          ),
        ]),
      ),
    );
  }

  // --- cost editor branches ---

  List<Widget> _costEditor() {
    if (_isMech) {
      return _subtype == MechanicSubtype.spawner ? _spawnerEditor() : _trapEditor();
    }
    return [
      _costRow(label: 'Mana cost', labelColor: _isSpell ? null : AppColors.mp, amount: _mana, mode: _manaMode,
          onMode: (m) => setState(() => _manaMode = m), intervalValue: _manaInt, intervalUnit: _manaUnit,
          onIntervalUnit: (u) => setState(() => _manaUnit = u ?? 'sec')),
      if (_isSkill) ...[
        const SizedBox(height: 8),
        _costRow(label: 'Stamina cost', labelColor: AppColors.hp, amount: _stamina, mode: _staminaMode,
            onMode: (m) => setState(() => _staminaMode = m), intervalValue: _staminaInt, intervalUnit: _staminaUnit,
            onIntervalUnit: (u) => setState(() => _staminaUnit = u ?? 'sec')),
      ],
      const SizedBox(height: 12),
      _fieldLabel('Minimum stats'),
      for (var i = 0; i < _minRows.length; i++) _minRow(i),
      if (_statDefs.isNotEmpty)
        _addBtn('+ Add requirement', () => setState(() {
              final used = _minRows.map((r) => r.statId).toSet();
              final def = _statDefs.firstWhereOrNull((d) => !used.contains(d.id)) ?? _statDefs.first;
              _minRows = [..._minRows, (statId: def.id, value: TextEditingController())];
            })),
    ];
  }

  List<Widget> _trapEditor() => [
        _numBox(label: 'Placement cost', controller: _placement, labelColor: AppColors.mp),
        const SizedBox(height: 8),
        _costRow(label: 'Upkeep', labelColor: AppColors.mp, amount: _upkeep, mode: CostMode.recurring, onMode: (_) {},
            showToggle: false, intervalValue: _upkeepInt, intervalUnit: _upkeepUnit, onIntervalUnit: (u) => setState(() => _upkeepUnit = u ?? 'day')),
      ];

  List<Widget> _spawnerEditor() => [
        _fieldLabel('Upkeep interval'),
        DurationField(valueController: _spawnerInt, unit: _spawnerUnit, onUnitChanged: (u) => setState(() => _spawnerUnit = u ?? 'day')),
        const SizedBox(height: 12),
        _fieldLabel('Per-level costs'),
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 4),
          child: Row(children: [
            SizedBox(width: 42, child: Text('LVL', style: AppText.meta.copyWith(fontSize: 9, letterSpacing: 1))),
            Expanded(child: Text('UPGRADE COST', style: AppText.meta.copyWith(fontSize: 9, letterSpacing: 1))),
            Expanded(child: Text('UPKEEP', style: AppText.meta.copyWith(fontSize: 9, letterSpacing: 1))),
            const SizedBox(width: 26),
          ]),
        ),
        for (var i = 0; i < _levels.length; i++) _levelRow(i),
        _addBtn('+ Add level', () => setState(() => _levels = [..._levels, (upgrade: TextEditingController(), upkeep: TextEditingController())])),
      ];

  // --- small building blocks ---

  Widget _toggleableRow() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(color: AppColors.hairline),
        ),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text('Toggleable', style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
              Text('Passive with a cost can be toggled on/off', style: AppText.meta.copyWith(fontSize: 10)),
            ]),
          ),
          Switch(
            value: _toggleable,
            activeThumbColor: AppColors.bg,
            activeTrackColor: AppColors.accent,
            onChanged: (v) => setState(() => _toggleable = v),
          ),
        ]),
      );

  Widget _fieldLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(text.toUpperCase(), style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
      );

  BoxDecoration get _boxDec => BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.sm),
        border: Border.all(color: AppColors.hairline),
      );

  Widget _numField(TextEditingController controller, {String hint = '0', TextAlign align = TextAlign.start}) => TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: (_) => setState(() {}),
        textAlign: align,
        cursorColor: AppColors.accent,
        style: const TextStyle(fontSize: 14, color: AppColors.text),
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
          hintText: hint,
          hintStyle: const TextStyle(fontSize: 14, color: AppColors.textMuted),
        ),
      );

  Widget _numBox({required String label, required TextEditingController controller, Color? labelColor}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: _boxDec,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text(label.toUpperCase(),
              style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1, color: labelColor ?? AppColors.textMuted, fontWeight: labelColor != null ? FontWeight.w700 : FontWeight.w400)),
          Padding(padding: const EdgeInsets.only(top: 2), child: _numField(controller)),
        ]),
      );

  Widget _costRow({
    required String label,
    Color? labelColor,
    required TextEditingController amount,
    required CostMode mode,
    required ValueChanged<CostMode> onMode,
    bool showToggle = true,
    required TextEditingController intervalValue,
    required String intervalUnit,
    required ValueChanged<String?> onIntervalUnit,
  }) {
    final recurring = mode == CostMode.recurring;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: _boxDec,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
        Text(label.toUpperCase(),
            style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1, color: labelColor ?? AppColors.textMuted, fontWeight: labelColor != null ? FontWeight.w700 : FontWeight.w400)),
        Padding(padding: const EdgeInsets.only(top: 2), child: _numField(amount)),
        if (showToggle) ...[
          const SizedBox(height: 8),
          SegmentedToggle(
            segments: const ['Fixed', 'Recurring'],
            activeIndex: recurring ? 1 : 0,
            onChanged: (i) => onMode(i == 0 ? CostMode.fixed : CostMode.recurring),
          ),
        ],
        if (recurring) ...[
          const SizedBox(height: 8),
          Row(children: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text('EVERY', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
            ),
            Expanded(child: DurationField(valueController: intervalValue, unit: intervalUnit, onUnitChanged: onIntervalUnit)),
          ]),
        ],
      ]),
    );
  }

  Widget _minRow(int i) {
    final row = _minRows[i];
    final def = _statDefs.firstWhereOrNull((d) => d.id == row.statId);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(
          child: PickerField(
            label: 'Min stat',
            value: def?.name ?? '(stat)',
            color: def?.color ?? AppColors.text,
            options: _statDefs.map((d) => d.name).toList(),
            onChanged: (n) {
              final picked = _statDefs.firstWhereOrNull((d) => d.name == n);
              if (picked == null) return;
              setState(() => _minRows[i] = (statId: picked.id, value: row.value));
            },
          ),
        ),
        const SizedBox(width: 8),
        Container(width: 64, padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12), decoration: _boxDec, child: _numField(row.value, align: TextAlign.center)),
        InkWell(
          onTap: () => setState(() {
            _minRows[i].value.dispose();
            _minRows = [..._minRows]..removeAt(i);
          }),
          borderRadius: BorderRadius.circular(6),
          child: const Padding(padding: EdgeInsets.all(6), child: Icon(LucideIcons.x, size: 15, color: AppColors.danger)),
        ),
      ]),
    );
  }

  Widget _levelRow(int i) {
    final row = _levels[i];
    final canRemove = _levels.length > 1;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(children: [
        SizedBox(width: 42, child: Text('${i + 1}', textAlign: TextAlign.center, style: AppText.cinzel(14, color: AppColors.accent))),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.hairline),
            ),
            child: _numField(row.upgrade, align: TextAlign.center),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(6), border: Border.all(color: AppColors.hairline)),
            child: _numField(row.upkeep, align: TextAlign.center),
          ),
        ),
        SizedBox(
          width: 26,
          child: InkWell(
            onTap: canRemove
                ? () => setState(() {
                      _levels[i].upgrade.dispose();
                      _levels[i].upkeep.dispose();
                      _levels = [..._levels]..removeAt(i);
                    })
                : null,
            child: Icon(LucideIcons.x, size: 15, color: canRemove ? AppColors.danger : AppColors.hairline),
          ),
        ),
      ]),
    );
  }

  Widget _addBtn(String label, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          margin: const EdgeInsets.only(top: 2, bottom: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
          child: Text(label, style: AppText.body.copyWith(color: AppColors.accent, fontWeight: FontWeight.w600)),
        ),
      );
}
