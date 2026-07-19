import 'package:collection/collection.dart';
import 'package:flutter/material.dart' hide Title;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../data/settings_cache.dart';
import '../../domain/stats.dart';
import '../../domain/formatters.dart';
import '../../domain/stat_engine.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_providers.dart' show locationsProvider;
import '../world/world_widgets.dart' show WorldTopBar;

/// Reference › Title Detail — modifiers (% first, then flat), a worked example,
/// where it's earned as an achievement (C20 reverse), and characters holding it.
class TitleDetailScreen extends ConsumerWidget {
  const TitleDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final titles = ref.watch(titlesProvider).dataOrNull ?? const <Title>[];
    final chars = ref.watch(charactersProvider).dataOrNull ?? const [];
    final classes = ref.watch(classesProvider).dataOrNull ?? const [];
    final locations = ref.watch(locationsProvider).dataOrNull ?? const [];
    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final title = titles.firstWhereOrNull((t) => t.id == id);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: title == null
            ? Center(child: Text('Title not found.', style: AppText.meta))
            : _body(context, title, chars, classes, locations, cache),
      ),
    );
  }

  Widget _body(BuildContext context, Title title, List<Character> chars, List<RpgClass> classes, List<Location> locations, SettingsCache? cache) {
    final achievementLocs = locations.where((l) => l.achievements.contains(title.id)).toList();
    final users = chars.where((c) => c.titleIds.contains(title.id)).toList();
    // Worked example against the first modified stat, if any.
    final exampleId = title.percentModifiers.keys.firstOrNull ?? title.flatModifiers.keys.firstOrNull;
    final exDef = exampleId == null ? null : statDefById(cache, exampleId);
    final exPct = exampleId == null ? 0.0 : (title.percentModifiers[exampleId] ?? 0);
    final exFlat = exampleId == null ? 0.0 : (title.flatModifiers[exampleId] ?? 0);
    // Compute the worked example through StatEngine (the single C7 implementation)
    // so it can't drift from the real calc: a level-1 character, base 100, this
    // title's modifiers; the engine owns the epsilon, finite guard, floor, clamp.
    final example = const StatEngine().calculate(
      base: const StatBlock({'_': 100}),
      growth: const StatBlock(),
      level: 1,
      percentMods: {'_': exPct},
      flatMods: {'_': exFlat},
    )['_'];
    String? className(String cid) => classes.firstWhereOrNull((c) => c.id == cid)?.name;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WorldTopBar(backLabel: 'Titles', onEdit: () => context.push('/reference/title/${title.id}/edit')),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            children: [
              Text(title.name, style: AppText.cinzel(20, color: AppColors.accent)),
              const SizedBox(height: 6),
              Wrap(spacing: 6, runSpacing: 6, children: [
                const Tag('Title', color: AppColors.accent),
                if (achievementLocs.isNotEmpty) const Tag('Achievement', color: AppColors.locColor),
              ]),

              if (achievementLocs.isNotEmpty) ...[
                const SizedBox(height: 14),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.locColor.withValues(alpha: 0.35)),
                    color: AppColors.locColor.withValues(alpha: 0.08),
                  ),
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                    Text(
                      'Earned as an achievement at ${achievementLocs.length} location${achievementLocs.length == 1 ? '' : 's'}',
                      style: AppText.meta.copyWith(color: AppColors.locColor),
                    ),
                    const SizedBox(height: 8),
                    for (final l in achievementLocs)
                      GestureDetector(
                        onTap: () => context.push('/world/location/${l.id}'),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(children: [
                            const Icon(LucideIcons.landmark, size: 15, color: AppColors.locColor),
                            const SizedBox(width: 8),
                            Expanded(child: Text(l.name, style: AppText.body.copyWith(color: AppColors.locColor))),
                            const Icon(LucideIcons.chevronRight, size: 15, color: AppColors.textMuted),
                          ]),
                        ),
                      ),
                  ]),
                ),
              ],

              if (title.percentModifiers.isNotEmpty) ...[
                _label('Percent modifiers', '(applied first)'),
                for (final e in title.percentModifiers.entries) _modLine(cache, e.key, '${signedPercent(e.value)}%'),
              ],
              if (title.flatModifiers.isNotEmpty) ...[
                _label('Flat modifiers', '(applied after percentages)'),
                for (final e in title.flatModifiers.entries) _modLine(cache, e.key, '${e.value >= 0 ? '+' : ''}${trimNum(e.value)}'),
              ],

              if (exDef != null && (exPct != 0 || exFlat != 0)) ...[
                const SizedBox(height: 12),
                AppCard(
                  child: Text.rich(TextSpan(style: AppText.sub, children: [
                    TextSpan(text: 'Example on 100 ${exDef.short}: '),
                    TextSpan(
                        text: '100 × ${trimNum(1 + exPct)}'
                            '${exFlat != 0 ? ' ${exFlat >= 0 ? '+' : '−'} ${trimNum(exFlat.abs())}' : ''} = '),
                    TextSpan(text: '$example ${exDef.short}', style: AppText.body.copyWith(color: exDef.color, fontWeight: FontWeight.w700)),
                  ])),
                ),
              ],

              if (users.isNotEmpty) ...[
                _label('Characters using this title (${users.length})', null),
                for (final u in users)
                  EntityRow(
                    lead: Avatar(u.name.isNotEmpty ? u.name.substring(0, 1).toUpperCase() : '?', color: AppColors.accentDim, size: AvatarSize.sm),
                    title: u.name,
                    sub: [?className(u.classId), 'T${u.currentTier} Lvl ${u.level}'].join(' · '),
                    onTap: () => context.push('/characters/${u.id}'),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _label(String t, String? trailing) => Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 8),
        child: SectionLabel(t, trailing: trailing == null ? null : Text(trailing, style: AppText.meta.copyWith(fontSize: 10))),
      );

  Widget _modLine(SettingsCache? cache, String statId, String value) {
    final def = statDefById(cache, statId);
    final color = def?.color ?? AppColors.text;
    return Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: AppCard(
          compact: true,
          child: Row(children: [
            Expanded(child: Text(def?.name ?? '(stat)', style: AppText.body.copyWith(color: color))),
            Text(value, style: AppText.body.copyWith(color: color, fontWeight: FontWeight.w700)),
          ]),
        ),
      );
  }
}
