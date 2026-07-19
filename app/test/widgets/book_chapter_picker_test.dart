import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rpg_tracker/widgets/book_chapter_picker.dart';

/// BookChapterPicker behavior across its FOUR book states. The load-bearing
/// invariant: onChanged(book, chapter) with book==null means "clear the book id"
/// to every caller — so a dangling book's chapter must NOT be independently
/// editable (that path fires onChanged(null, chapter) and destroys the reference).
Widget _host(Widget child) => MaterialApp(home: Scaffold(body: Center(child: child)));

void main() {
  group('BookChapterPicker — dangling (missing) book', () {
    testWidgets('shows the orphan chapter read-only; tapping it never fires onChanged', (tester) async {
      var fired = false;
      await tester.pumpWidget(_host(BookChapterPicker(
        books: const {},
        book: null,
        chapter: 'Chapter 5',
        missing: true,
        onChanged: (b, c) => fired = true,
      )));

      expect(find.text('(missing book)'), findsOneWidget);
      expect(find.text('Chapter 5'), findsOneWidget); // visible, not hidden
      expect(find.text('Pick a book first'), findsNothing);

      await tester.tap(find.text('Chapter 5'));
      await tester.pumpAndSettle();
      // The editor must not open — if it did, committing a custom chapter would fire
      // onChanged(null, chapter) and clear the book id. (This assertion is what fails
      // on the old "chapter editable when missing" bug; onChanged fires only on
      // commit, so checking `fired` after a single tap alone would NOT catch it.)
      expect(find.text('Custom…'), findsNothing, reason: 'a dangling chapter must be read-only, not an open editor');
      expect(fired, isFalse);
    });

    testWidgets('chapter editor auto-closes if the book becomes dangling MID-EDIT (no clear)', (tester) async {
      var fired = false;
      Widget build(bool missing, String? book) => _host(BookChapterPicker(
            books: const {
              'Dawn': ['Ch1', 'Ch2']
            },
            book: book,
            chapter: null,
            missing: missing,
            onChanged: (b, c) => fired = true,
          ));
      // Present book: open the chapter editor.
      await tester.pumpWidget(build(false, 'Dawn'));
      await tester.tap(find.text('Choose a chapter'));
      await tester.pumpAndSettle();
      expect(find.text('Custom…'), findsOneWidget); // editor is open

      // The books stream now reports this book deleted → rebuild as dangling. The
      // retained _open state must NOT keep the editor (and its onChanged(null,…)
      // commit path) rendered.
      await tester.pumpWidget(build(true, null));
      await tester.pumpAndSettle();
      expect(find.text('Custom…'), findsNothing, reason: 'editor must force-close when the book goes dangling');
      expect(fired, isFalse);
    });

    testWidgets('book → None clears the whole reference (onChanged(null, null))', (tester) async {
      String? gotBook = 'x', gotChapter = 'x';
      var fired = false;
      await tester.pumpWidget(_host(BookChapterPicker(
        books: const {},
        book: null,
        chapter: 'Chapter 5',
        missing: true,
        onChanged: (b, c) {
          fired = true;
          gotBook = b;
          gotChapter = c;
        },
      )));

      await tester.tap(find.text('(missing book)')); // open the book dropdown
      await tester.pumpAndSettle();
      await tester.tap(find.text('None'));
      await tester.pumpAndSettle();

      expect(fired, isTrue);
      expect(gotBook, isNull);
      expect(gotChapter, isNull); // both cleared — the orphan is gone
    });
  });

  group('BookChapterPicker — other states', () {
    testWidgets('present book: chapter is editable (dropdown opens)', (tester) async {
      await tester.pumpWidget(_host(BookChapterPicker(
        books: const {
          'Dawn': ['Ch1', 'Ch2']
        },
        book: 'Dawn',
        chapter: null,
        onChanged: (b, c) {},
      )));

      expect(find.text('Choose a chapter'), findsOneWidget);
      await tester.tap(find.text('Choose a chapter'));
      await tester.pumpAndSettle();
      expect(find.text('Ch1'), findsOneWidget); // options revealed → editable
    });

    testWidgets('book dropdown force-closes if the catalog re-enters loading MID-EDIT', (tester) async {
      var fired = false;
      Widget build(bool loading, String? book) => _host(BookChapterPicker(
            books: loading
                ? const {}
                : const {
                    'Dawn': ['Ch1']
                  },
            book: book,
            chapter: null,
            loading: loading,
            onChanged: (b, c) => fired = true,
          ));
      await tester.pumpWidget(build(false, 'Dawn'));
      await tester.tap(find.text('Dawn').first); // open the book dropdown
      await tester.pumpAndSettle();
      expect(find.text('None'), findsOneWidget); // dropdown open

      await tester.pumpWidget(build(true, null)); // provider re-enters loading
      await tester.pumpAndSettle();
      expect(find.text('None'), findsNothing, reason: 'book dropdown must close when loading — its None row could clear the id');
      expect(fired, isFalse);
    });

    testWidgets('loading: book shows … and is inert (no accidental clear)', (tester) async {
      var fired = false;
      await tester.pumpWidget(_host(BookChapterPicker(
        books: const {},
        book: null,
        chapter: null,
        loading: true,
        onChanged: (b, c) => fired = true,
      )));

      expect(find.text('…'), findsWidgets);
      await tester.tap(find.text('…').first);
      await tester.pumpAndSettle();
      expect(fired, isFalse);
    });

    testWidgets('none: shows None + Pick a book first', (tester) async {
      await tester.pumpWidget(_host(BookChapterPicker(
        books: const {},
        book: null,
        chapter: null,
        onChanged: (b, c) {},
      )));
      expect(find.text('None'), findsOneWidget);
      expect(find.text('Pick a book first'), findsOneWidget);
    });
  });
}
