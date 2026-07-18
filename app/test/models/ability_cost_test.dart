import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/models/ability_cost.dart';
import 'package:rpg_tracker/models/enums.dart';

/// Golden JSON round-trips for the 3-shape [AbilityCost] union (C15) — the
/// serialization backbone the plan flags as the most bug-prone code. These lock
/// the discriminator (`subtype`) and the canonical snake_case key shapes.
void main() {
  group('AbilityCost round-trips', () {
    test('skill/spell — mixed fixed + recurring, with cooldown', () {
      const cost = AbilityCost.skillSpell(
        mana: CostComponent(amount: 25, mode: CostMode.fixed),
        stamina: CostComponent(
          amount: 5,
          mode: CostMode.recurring,
          interval: DurationVal(value: 1, unit: DurationUnit.sec),
        ),
        cooldown: DurationVal(value: 2, unit: DurationUnit.sec),
      );
      final json = cost.toJson();
      expect(json['subtype'], 'skill_spell');
      expect((json['stamina'] as Map)['interval'], {'value': 1, 'unit': 'sec'});
      expect(AbilityCost.fromJson(json), cost);
    });

    test('trap — placement + recurring upkeep, no level', () {
      const cost = AbilityCost.trap(
        placement: 200,
        upkeep: RecurringCost(amount: 10, interval: DurationVal(value: 1, unit: DurationUnit.day)),
        cooldown: DurationVal(value: 30, unit: DurationUnit.sec),
      );
      final json = cost.toJson();
      expect(json['subtype'], 'trap');
      expect(json['placement'], 200);
      expect(cost, isA<TrapCost>());
      expect(AbilityCost.fromJson(json), cost);
    });

    test('spawner — per-level cost table + shared upkeep interval', () {
      const cost = AbilityCost.spawner(
        levels: [
          SpawnerLevel(level: 1, upgradeCost: 0, upkeep: 10),
          SpawnerLevel(level: 2, upgradeCost: 150, upkeep: 20),
        ],
        upkeepInterval: DurationVal(value: 1, unit: DurationUnit.day),
        cooldown: DurationVal(value: 1, unit: DurationUnit.min),
      );
      final json = cost.toJson();
      expect(json['subtype'], 'spawner');
      expect(json['upkeep_interval'], {'value': 1, 'unit': 'day'});
      expect((json['levels'] as List).first, {'level': 1, 'upgrade_cost': 0, 'upkeep': 10});
      expect(AbilityCost.fromJson(json), cost);
    });

    test('an unrecognized subtype degrades to UnknownCost instead of throwing', () {
      // A future app version (Phase-2 sync) may write new cost shapes; the
      // fallback keeps Drift converters from bricking whole list screens.
      final cost = AbilityCost.fromJson(const {'subtype': 'ritual_v9', 'weird': 1});
      expect(cost, isA<UnknownCost>());
      final req = AbilityRequirements.fromJson(const {
        'min_stats': [],
        'cost': {'subtype': 'something_new'},
      });
      expect(req.cost, isA<UnknownCost>());
    });

    test('spell is mana-only (stamina null survives round-trip)', () {
      const cost = AbilityCost.skillSpell(mana: CostComponent(amount: 15, mode: CostMode.fixed));
      final round = AbilityCost.fromJson(cost.toJson());
      expect(round, cost);
      expect((round as SkillSpellCost).stamina, isNull);
    });

    test('base_requirements container — universal min_stats + cost', () {
      const req = AbilityRequirements(
        minStats: [MinStat(stat: 'intel', value: 50), MinStat(stat: 'wis', value: 30)],
        cost: AbilityCost.skillSpell(mana: CostComponent(amount: 15, mode: CostMode.fixed)),
      );
      final json = req.toJson();
      expect(json['min_stats'], [
        {'stat': 'intel', 'value': 50},
        {'stat': 'wis', 'value': 30},
      ]);
      expect(AbilityRequirements.fromJson(json), req);
    });
  });

  group('MinStat', () {
    test('stat is an opaque user-defined id, stored verbatim', () {
      // No enum, no 3-letter coercion — whatever id the stat has round-trips.
      expect(const MinStat(stat: 'intel', value: 1).toJson()['stat'], 'intel');
      expect(const MinStat(stat: 'con', value: 1).toJson()['stat'], 'con');
      expect(MinStat.fromJson(const {'stat': 'wil', 'value': 3}), const MinStat(stat: 'wil', value: 3));
    });
  });
}
