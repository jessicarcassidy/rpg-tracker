import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../characters/character_providers.dart';
import '../world/world_widgets.dart' show WorldTopBar;

/// Tools › Note detail (read view).
class NoteDetailScreen extends ConsumerWidget {
  const NoteDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(notesProvider);
    final note = async.dataOrNull?.firstWhereOrNull((n) => n.id == id);
    if (async.isLoading && note == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (note == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Note not found.', style: AppText.meta)));
    }
    final books = ref.watch(booksProvider).dataOrNull ?? const [];
    final book = books.firstWhereOrNull((b) => b.id == note.bookId)?.title;
    final hasTitle = note.title?.trim().isNotEmpty == true;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          WorldTopBar(backLabel: 'Notes', onEdit: () => context.push('/tools/note/${note.id}/edit')),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: Text(hasTitle ? note.title! : 'Untitled note',
                style: hasTitle ? AppText.screenTitle : AppText.screenTitle.copyWith(fontStyle: FontStyle.italic, color: AppColors.textDim)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Wrap(spacing: 8, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
              if (note.date != null) Text(DateFormat('MMMM d, y').format(note.date!), style: AppText.sub),
              if (book != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.tint(AppColors.locColor, 0.15), borderRadius: BorderRadius.circular(AppRadius.pill)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(LucideIcons.book, size: 11, color: AppColors.locColor),
                    const SizedBox(width: 5),
                    Text('$book${note.chapter != null ? ' · ${note.chapter}' : ''}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.locColor)),
                  ]),
                ),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
              children: [
                if (note.body.trim().isEmpty)
                  Text('(no body)', style: AppText.meta)
                else
                  Text(note.body, style: AppText.body.copyWith(color: AppColors.textDim, height: 1.6)),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}
