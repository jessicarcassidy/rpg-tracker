import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../models/value_objects.dart';
import '../../widgets/widgets.dart';
import '../world/world_providers.dart' show locationsProvider;
import 'character_providers.dart';
import 'character_subeditors.dart';

/// Dedicated Places-Visited editor (C19) — the mockup keeps this off the main
/// character form (Edit Places.html). Reached from the Places Visited view.
class EditPlacesScreen extends ConsumerStatefulWidget {
  const EditPlacesScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<EditPlacesScreen> createState() => _EditPlacesScreenState();
}

class _EditPlacesScreenState extends ConsumerState<EditPlacesScreen> with SaveGuard {
  List<PlaceEvent>? _places;
  Character? _char;

  Future<void> _save() async {
    final c = _char;
    if (c == null) return;
    await ref.read(characterRepositoryProvider).upsert(
          c.copyWith(places: _places ?? const [], updatedAt: DateTime.now().millisecondsSinceEpoch),
        );
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(characterProvider(widget.id));
    final locations = ref.watch(locationsProvider).dataOrNull ?? const <Location>[];

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: switch (async) {
          AsyncData(:final value) => value == null
              ? Center(child: Text('Not found.', style: AppText.meta))
              : _form(context, value, locations),
          _ => const Center(child: CircularProgressIndicator(color: AppColors.accent)),
        },
      ),
    );
  }

  Widget _form(BuildContext context, Character c, List<Location> locations) {
    // Always adopt the LATEST row — freezing the first emission meant _save
    // wrote a stale full character back over newer edits. Only places[] is ours.
    _char = c;
    _places ??= [...c.places];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            TextButton(onPressed: () => context.pop(), child: Text('Cancel', style: AppText.body.copyWith(color: AppColors.textDim))),
            Text('Edit places', style: AppText.screenTitle),
            TextButton(onPressed: () => guardSave(_save), child: Text('Save', style: AppText.body.copyWith(color: AppColors.accent))),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text('${c.name} · the sequential trace of everywhere they go — the same place can repeat.',
              style: AppText.meta),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
            children: [
              PlacesEditor(value: _places!, locations: locations, onChanged: (v) => setState(() => _places = v)),
              const SizedBox(height: 20),
              AppButton('Save places', block: true, onPressed: () => guardSave(_save)),
            ],
          ),
        ),
      ],
    );
  }
}
