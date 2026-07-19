import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/data/local/database.dart';
import 'package:rpg_tracker/features/characters/character_providers.dart';

/// Book-reference resolution (fix batch 6). The load guard keys on the async
/// hasValue state, NOT list-emptiness: a legitimately EMPTY-but-loaded catalog
/// (after the last book is deleted) must flag a stale id as missing, while a
/// still-loading catalog must NOT — otherwise a valid ref flashes '(missing book)'
/// or a dangling ref silently re-saves as a plausible 'None'.
void main() {
  const book1 = Book(id: 'b1', createdAt: 0, updatedAt: 0, syncStatus: 0, title: 'Dawn', chapters: []);
  const loading = AsyncLoading<List<Book>>();
  const loadedEmpty = AsyncData<List<Book>>([]);
  const loadedOne = AsyncData<List<Book>>([book1]);

  group('resolveBookTitle', () {
    test('still loading → null (no "(missing book)" flash), regardless of id', () {
      expect(resolveBookTitle(loading, 'b1'), isNull);
      expect(resolveBookTitle(loading, null), isNull);
    });

    test('loaded + id found → the title', () {
      expect(resolveBookTitle(loadedOne, 'b1'), 'Dawn');
    });

    test('loaded + dangling id → "(missing book)" (incl. the empty-catalog case)', () {
      expect(resolveBookTitle(loadedOne, 'gone'), '(missing book)');
      expect(resolveBookTitle(loadedEmpty, 'b1'), '(missing book)');
    });

    test('null id → null even when loaded', () {
      expect(resolveBookTitle(loadedOne, null), isNull);
      expect(resolveBookTitle(loadedEmpty, null), isNull);
    });
  });

  group('bookIdMissing', () {
    test('still loading → false (never flag during load)', () {
      expect(bookIdMissing(loading, 'b1'), isFalse);
    });

    test('loaded-but-empty catalog + set id → true (the isNotEmpty bug this replaced)', () {
      expect(bookIdMissing(loadedEmpty, 'b1'), isTrue);
    });

    test('loaded + id present → false', () {
      expect(bookIdMissing(loadedOne, 'b1'), isFalse);
    });

    test('loaded + dangling id → true', () {
      expect(bookIdMissing(loadedOne, 'gone'), isTrue);
    });

    test('null id → false', () {
      expect(bookIdMissing(loadedOne, null), isFalse);
      expect(bookIdMissing(loadedEmpty, null), isFalse);
    });

    test('a real book TITLED "(missing book)" is NOT dangling (scans by id, not sentinel string)', () {
      const sentinelTitled =
          Book(id: 'sb', createdAt: 0, updatedAt: 0, syncStatus: 0, title: '(missing book)', chapters: []);
      const loaded = AsyncData<List<Book>>([sentinelTitled]);
      expect(bookIdMissing(loaded, 'sb'), isFalse); // found by id → not dangling
      expect(resolveBookTitle(loaded, 'sb'), '(missing book)'); // its title just happens to match
    });
  });
}
