import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';
import '../../app/theme/app_text.dart';
import '../../data/local/database.dart';
import '../../data/providers.dart';
import '../../widgets/widgets.dart';
import '../characters/character_providers.dart';
import '../world/world_providers.dart' show locationsProvider;
import '../world/world_widgets.dart' show WorldTopBar;

/// Reference › Book detail. The chapter list is edited INLINE here (persisted)
/// as well as in Edit Book — it's the canonical list every book+chapter tag
/// draws from (C16), so quick edits live on the detail screen too.
class BookDetailScreen extends ConsumerStatefulWidget {
  const BookDetailScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<BookDetailScreen> createState() => _BookDetailScreenState();
}

class _BookDetailScreenState extends ConsumerState<BookDetailScreen> {
  List<TextEditingController>? _chapters; // local editing copy of the canonical list
  List<String> _lastSeen = const []; // the provider's chapters as of our last build
  int _pendingWrites = 0;

  @override
  void dispose() {
    if (_chapters != null) {
      for (final c in _chapters!) {
        c.dispose();
      }
    }
    super.dispose();
  }

  /// (Re)build the controllers from [chapters]. Old controllers are disposed
  /// post-frame — their TextFields detach during this same rebuild.
  void _seed(List<String> chapters) {
    final old = _chapters;
    _chapters = [for (final c in chapters) TextEditingController(text: c)];
    _lastSeen = List.of(chapters);
    if (old != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        for (final c in old) {
          c.dispose();
        }
      });
    }
  }

  List<String> get _currentChapters =>
      [for (final c in _chapters!) c.text.trim()].where((s) => s.isNotEmpty).toList();

  Future<void> _persist(Book book) async {
    final chapters = _currentChapters;
    _pendingWrites++;
    try {
      await ref
          .read(bookRepositoryProvider)
          .upsert(book.copyWith(chapters: chapters, updatedAt: DateTime.now().millisecondsSinceEpoch));
    } catch (e) {
      // Don't let a failed write get silently reverted by the resync — tell the
      // user; their typed text stays in the field to retry.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not save chapters: $e')));
      }
    } finally {
      _pendingWrites--;
    }
  }

  void _move(Book book, int i, int dir) {
    final j = i + dir;
    if (j < 0 || j >= _chapters!.length) return;
    setState(() {
      final tmp = _chapters![i];
      _chapters![i] = _chapters![j];
      _chapters![j] = tmp;
    });
    _persist(book);
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(booksProvider);
    final book = async.dataOrNull?.firstWhereOrNull((b) => b.id == widget.id);
    if (async.isLoading && book == null) {
      return const Scaffold(backgroundColor: AppColors.bg, body: Center(child: CircularProgressIndicator(color: AppColors.accent)));
    }
    if (book == null) {
      return Scaffold(backgroundColor: AppColors.bg, body: Center(child: Text('Book not found.', style: AppText.meta)));
    }
    if (_chapters == null) {
      _seed(book.chapters);
    } else if (_pendingWrites == 0 && !listEquals(book.chapters, _lastSeen)) {
      // The provider emitted a NEW chapter list since our last build. Reseed only
      // if it also differs from what the fields currently show — that's a genuine
      // external change (Edit Book, C16). If it matches the fields, it's just our
      // own successful write echoing back, so don't reseed (which would steal
      // focus and drop keystrokes mid-typing). Either way, catch up _lastSeen so
      // the pre-echo gap (provider still on the OLD value) can't reseed to stale.
      if (!listEquals(book.chapters, _currentChapters)) _seed(book.chapters);
      _lastSeen = List.of(book.chapters);
    }

    final cache = ref.watch(settingsCacheProvider).dataOrNull;
    final series = cache?.name(book.seriesId);
    final characters = ref.watch(charactersProvider).dataOrNull ?? const [];
    final locations = ref.watch(locationsProvider).dataOrNull ?? const [];
    final refChars = characters.where((c) => c.introducedBookId == book.id).toList();
    final refLocs = locations.where((l) => l.introducedIn?.bookId == book.id).toList();
    final refCount = refChars.length + refLocs.length;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          WorldTopBar(backLabel: 'Books', onEdit: () => context.push('/reference/book/${book.id}/edit')),
          Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 4), child: Text(book.title, style: AppText.screenTitle)),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Wrap(spacing: 8, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
              if (series != null) Tag(series, color: AppColors.locColor),
              if (book.author != null) Text('by ${book.author}', style: AppText.sub),
            ]),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              children: [
                if (book.description != null && book.description!.trim().isNotEmpty)
                  AppCard(child: Text(book.description!, style: AppText.sub.copyWith(color: AppColors.textDim, height: 1.5))),
                SectionLabel('Chapters (${_chapters!.length})'),
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('Canonical order · used by every book+chapter tag', style: AppText.meta.copyWith(fontSize: 10)),
                ),
                for (var i = 0; i < _chapters!.length; i++) _chapterRow(book, i),
                _addBtn('+ Add chapter', () {
                  setState(() => _chapters!.add(TextEditingController(text: 'New chapter')));
                  _persist(book);
                }),
                if (refCount > 0) ...[
                  SectionLabel('Referenced by ($refCount)'),
                  for (final c in refChars)
                    EntityRow(
                      lead: Avatar(c.name.isEmpty ? '?' : c.name.characters.first, size: AvatarSize.sm),
                      title: c.name,
                      sub: 'Introduced here',
                      trailing: const Icon(Icons.chevron_right, size: 18, color: AppColors.textMuted),
                      onTap: () => context.push('/characters/${c.id}'),
                    ),
                  for (final l in refLocs)
                    EntityRow(
                      lead: Avatar(l.name.isEmpty ? '?' : l.name.characters.first, size: AvatarSize.sm, color: AppColors.locColor),
                      title: l.name,
                      sub: 'Introduced here',
                      trailing: const Icon(Icons.chevron_right, size: 18, color: AppColors.textMuted),
                      onTap: () => context.push('/world/location/${l.id}'),
                    ),
                ],
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _chapterRow(Book book, int i) {
    final canUp = i > 0;
    final canDown = i < _chapters!.length - 1;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(AppRadius.sm)),
        child: Row(children: [
          const Icon(LucideIcons.gripVertical, size: 14, color: AppColors.textMuted),
          const SizedBox(width: 8),
          SizedBox(width: 16, child: Text('${i + 1}', style: AppText.cinzel(12, color: AppColors.textMuted))),
          Expanded(
            child: TextField(
              controller: _chapters![i],
              cursorColor: AppColors.accent,
              style: const TextStyle(fontSize: 14, color: AppColors.text),
              onChanged: (_) => _persist(book),
              decoration: const InputDecoration(isDense: true, border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 8), hintText: 'Chapter name', hintStyle: TextStyle(fontSize: 14, color: AppColors.textMuted)),
            ),
          ),
          _iconBtn(LucideIcons.chevronUp, canUp ? AppColors.textMuted : AppColors.hairline, canUp ? () => _move(book, i, -1) : null),
          _iconBtn(LucideIcons.chevronDown, canDown ? AppColors.textMuted : AppColors.hairline, canDown ? () => _move(book, i, 1) : null),
          InkWell(
            onTap: () {
              setState(() {
                _chapters![i].dispose();
                _chapters!.removeAt(i);
              });
              _persist(book);
            },
            borderRadius: BorderRadius.circular(6),
            child: const Padding(padding: EdgeInsets.all(4), child: Icon(LucideIcons.x, size: 15, color: AppColors.danger)),
          ),
        ]),
      ),
    );
  }

  Widget _iconBtn(IconData icon, Color color, VoidCallback? onTap) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4), child: Icon(icon, size: 16, color: color)),
      );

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
