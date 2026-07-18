import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../domain/formatters.dart';
import '../../domain/stats.dart';
import '../../models/ability_cost.dart';
import '../../models/enums.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;

/// Reference › Ability detail (skill / spell / mechanic share this screen).
/// Spawner costs render the REAL stored per-level table via a stepper (not a
/// linear formula); mechanics list the dungeon cores that "know" them (C13/C14)
/// rather than a location.
class AbilityDetailScreen extends ConsumerStatefulWidget {
  const AbilityDetailScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<AbilityDetailScreen> createState() => _AbilityDetailScreenState();
}

class _AbilityDetailScreenState extends ConsumerState<AbilityDetailScreen> {
  int _level = 1; // spawner cost stepper

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(abilitiesProvider);
    final ability = async.dataOrNull?.firstWhereOrNull((a) => a.id == widget.id);
    if (async.isLoading && ability == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (ability == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Ability not found.', style: AppText.meta)));
    }

    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final characters = ref.watch(charactersProvider).dataOrNull ?? const [];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final isMech = ability.type == AbilityType.mechanic;
    final accent = switch (ability.type) {
      AbilityType.skill => AppColors.skill,
      AbilityType.spell => AppColors.spell,
      AbilityType.mechanic => AppColors.danger,
    };
    final tagLabel = switch (ability.type) {
      AbilityType.skill => 'Skill — internal',
      AbilityType.spell => 'Spell — cast',
      AbilityType.mechanic => 'Mechanic — environmental',
    };
    final backLabel = switch (ability.type) {
      AbilityType.skill => 'Skills',
      AbilityType.spell => 'Spells',
      AbilityType.mechanic => 'Mechanics',
    };

    final cost = ability.baseRequirements.cost;
    final knownBy = characters.where((c) => c.abilities.any((a) => a.abilityId == ability.id)).toList();

    // Requirement/Mechanics grid cells: cooldown (if any) + min-stats (skill/spell only).
    final cells = <({String k, String v})>[
      if (_cooldownOf(cost) case final cd?) (k: 'Cooldown', v: formatDuration(cd)),
      if (!isMech)
        for (final m in ability.baseRequirements.minStats) (k: 'Min ${statDefById(cache, m.stat)?.short ?? '?'}', v: '${m.value}'),
    ];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          WorldTopBar(backLabel: backLabel, onEdit: () => context.push('/reference/ability/${ability.id}/edit')),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: Text(ability.name, style: AppText.screenTitle),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Wrap(spacing: 6, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Tag(tagLabel, color: accent),
              if (ability.mechanicSubtype != null) Tag(_subtypeLabel(ability.mechanicSubtype!), color: AppColors.danger, small: true),
              if (ability.activation == Activation.passive)
                Tag(ability.toggleable ? 'Passive · toggleable' : 'Passive', color: AppColors.textDim, small: true),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              children: [
                if (ability.description != null && ability.description!.trim().isNotEmpty)
                  _accentCard(accent, Text('"${ability.description}"', style: AppText.sub.copyWith(color: AppColors.textDim, height: 1.5))),
                const SectionLabel('Cost'),
                _costCard(cost),
                if (cells.isNotEmpty) ...[
                  SectionLabel(isMech ? 'Mechanics' : 'Requirements'),
                  _cellsGrid(cells),
                ],
                if (!isMech) ...[
                  const SectionLabel('Usable by classes'),
                  _classes(context, ability, classes),
                ],
                SectionLabel('Known by (${knownBy.length})'),
                if (knownBy.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(isMech ? 'No dungeon core knows this mechanic yet.' : 'No character has learned this yet.', style: AppText.sub),
                  )
                else
                  for (final c in knownBy) _knownRow(context, c, classes),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  // --- cost rendering ---

  Widget _costCard(AbilityCost? cost) => switch (cost) {
        SpawnerCost c => _spawnerCard(c),
        TrapCost c => _card([
            _costLine('Placement', c.placement, 'mana', AppColors.mp, note: 'one-time'),
            _costLine('Upkeep', c.upkeep.amount, 'mana ${formatInterval(c.upkeep.interval)}', AppColors.mp),
          ]),
        SkillSpellCost c => _card(_skillSpellLines(c)),
        UnknownCost() =>
          _card([Text('(unknown cost)', style: AppText.body.copyWith(color: AppColors.textMuted, fontWeight: FontWeight.w600))]),
        null => _card([Text('No cost', style: AppText.body.copyWith(color: AppColors.textMuted, fontWeight: FontWeight.w600))]),
      };

  List<Widget> _skillSpellLines(SkillSpellCost c) {
    final lines = <Widget>[
      if (c.mana case final m?) _costLine(null, m.amount, 'mana${_perOf(m)}', AppColors.mp),
      if (c.stamina case final s?) _costLine(null, s.amount, 'stamina${_perOf(s)}', AppColors.hp),
    ];
    if (lines.isEmpty) {
      return [Text('No cost', style: AppText.body.copyWith(color: AppColors.textMuted, fontWeight: FontWeight.w600))];
    }
    return lines;
  }

  Widget _spawnerCard(SpawnerCost c) {
    final maxLevel = c.levels.length;
    final hi = maxLevel < 1 ? 1 : maxLevel;
    final lvl = _level.clamp(1, hi);
    final row = c.levels.firstWhereOrNull((l) => l.level == lvl) ?? (c.levels.isNotEmpty ? c.levels[lvl - 1] : null);
    return _card([
      // Level stepper — a spawner's costs are per-level (C15).
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(children: [
          Expanded(child: Text('LEVEL', style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1))),
          _stepBtn('−', () => setState(() => _level = (lvl - 1).clamp(1, hi))),
          SizedBox(width: 34, child: Text('$lvl', textAlign: TextAlign.center, style: AppText.cinzel(15))),
          _stepBtn('+', () => setState(() => _level = (lvl + 1).clamp(1, hi))),
          Padding(padding: const EdgeInsets.only(left: 6), child: Text('of $maxLevel', style: AppText.meta.copyWith(fontSize: 10))),
        ]),
      ),
      const Divider(height: 1, color: AppColors.hairline),
      const SizedBox(height: 8),
      if (row == null)
        Text('No levels defined', style: AppText.body.copyWith(color: AppColors.textMuted, fontWeight: FontWeight.w600))
      else ...[
        _costLine(lvl == 1 ? 'Reach Lvl 1' : 'Upgrade to Lvl $lvl', row.upgradeCost, 'mana', AppColors.mp,
            note: lvl == 1 ? 'base' : null),
        _costLine('Upkeep', row.upkeep, 'mana ${formatInterval(c.upkeepInterval)}', AppColors.mp),
      ],
    ]);
  }

  // A "Label: <amount> unit · note" cost line matching the mockup.
  Widget _costLine(String? label, int amount, String unit, Color color, {String? note}) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Text.rich(TextSpan(children: [
          if (label != null) TextSpan(text: '$label: ', style: AppText.body.copyWith(color: AppColors.textMuted, fontWeight: FontWeight.w600)),
          TextSpan(text: '$amount', style: AppText.cinzel(16, color: color).copyWith(fontWeight: FontWeight.w700)),
          TextSpan(text: ' $unit', style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 14)),
          if (note != null) TextSpan(text: ' · $note', style: AppText.meta.copyWith(fontSize: 11)),
        ])),
      );

  String _perOf(CostComponent c) =>
      c.mode == CostMode.recurring && c.interval != null ? ' ${formatInterval(c.interval!)}' : '';

  Widget _stepBtn(String glyph, VoidCallback onTap) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppColors.hairline),
          ),
          child: Text(glyph, style: const TextStyle(fontSize: 15, color: AppColors.textDim)),
        ),
      );

  // --- containers / grids ---

  Widget _card(List<Widget> children) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: children),
      );

  Widget _accentCard(Color accent, Widget child) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Container(width: 3, color: accent),
              Expanded(
                child: Container(
                  color: AppColors.card,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: child,
                ),
              ),
            ]),
          ),
        ),
      );

  Widget _cellsGrid(List<({String k, String v})> cells) {
    final rows = <Widget>[];
    for (var i = 0; i < cells.length; i += 2) {
      rows.add(Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(child: _cell(cells[i])),
            const SizedBox(width: 8),
            Expanded(child: i + 1 < cells.length ? _cell(cells[i + 1]) : const SizedBox()),
          ]),
        ),
      ));
    }
    return Column(children: rows);
  }

  Widget _cell(({String k, String v}) c) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Text(c.k.toUpperCase(), style: AppText.meta.copyWith(fontSize: 10, letterSpacing: 1)),
          Padding(padding: const EdgeInsets.only(top: 2), child: Text(c.v, style: AppText.cinzel(15))),
        ]),
      );

  Widget _classes(BuildContext context, Ability ability, List<RpgClass> classes) {
    if (ability.classIds.isEmpty) {
      return Padding(padding: const EdgeInsets.symmetric(vertical: 2), child: Text('Usable by all classes', style: AppText.sub));
    }
    final refs = ability.classIds.map((id) => (id: id, name: classes.firstWhereOrNull((c) => c.id == id)?.name)).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Wrap(spacing: 6, runSpacing: 6, children: [
        for (final r in refs)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: r.name == null ? null : () => context.push('/reference/class/${r.id}'),
            child: Tag(r.name ?? '(missing)', color: AppColors.mp),
          ),
      ]),
      Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Text('restricted to ${refs.length} class${refs.length == 1 ? '' : 'es'}', style: AppText.meta.copyWith(fontSize: 10)),
      ),
    ]);
  }

  Widget _knownRow(BuildContext context, Character c, List<RpgClass> classes) {
    final cls = classes.firstWhereOrNull((x) => x.id == c.classId)?.name;
    final sub = [?cls, 'T${c.currentTier} Lvl ${c.level}'].join(' · ');
    return EntityRow(
      lead: Avatar(c.name.isEmpty ? '?' : c.name.characters.first, size: AvatarSize.sm),
      title: c.name,
      sub: sub,
      trailing: const Icon(Icons.chevron_right, size: 18, color: AppColors.textMuted),
      onTap: () => context.push('/characters/${c.id}'),
    );
  }

  DurationVal? _cooldownOf(AbilityCost? c) => switch (c) {
        SkillSpellCost(:final cooldown) => cooldown,
        TrapCost(:final cooldown) => cooldown,
        SpawnerCost(:final cooldown) => cooldown,
        UnknownCost() || null => null,
      };

  String _subtypeLabel(MechanicSubtype s) => switch (s) { MechanicSubtype.trap => 'Trap', MechanicSubtype.spawner => 'Spawner' };
}
