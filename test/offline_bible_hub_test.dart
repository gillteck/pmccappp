import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pmccapp2/core/theme/pmcc_theme.dart';
import 'package:pmccapp2/features/bible/data/bible_database_helper.dart';
import 'package:pmccapp2/features/bible/domain/models/bible_bookmark.dart';
import 'package:pmccapp2/features/bible/domain/models/bible_highlight.dart';
import 'package:pmccapp2/features/bible/domain/models/bible_note.dart';
import 'package:pmccapp2/features/bible/presentation/bible_screen.dart';

void main() {
  group('BibleDatabaseHelper Unit Tests', () {
    final dbHelper = BibleDatabaseHelper.instance;

    test('All 66 books are present in database helper', () {
      final books = dbHelper.getBooks();
      expect(books.length, equals(66));

      final otBooks = dbHelper.getBooks(testament: 'OT');
      expect(otBooks.length, equals(39));

      final ntBooks = dbHelper.getBooks(testament: 'NT');
      expect(ntBooks.length, equals(27));
    });

    test('Book filter by query works correctly', () {
      final genesis = dbHelper.getBooks(query: 'Genesis');
      expect(genesis.length, equals(1));
      expect(genesis.first.name, equals('Genesis'));

      final john = dbHelper.getBooks(query: 'John');
      expect(john.length, greaterThanOrEqualTo(3)); // John, 1 John, 2 John, 3 John
    });

    test('getVerses returns key pre-seeded verses for KJV and WEB', () {
      final genVersesKJV = dbHelper.getVerses('GEN', 1, 'KJV');
      expect(genVersesKJV.first.text, contains('In the beginning God created'));

      final genVersesWEB = dbHelper.getVerses('GEN', 1, 'WEB');
      expect(genVersesWEB.length, greaterThanOrEqualTo(5));

      final psalm23 = dbHelper.getVerses('PSA', 23, 'KJV');
      expect(psalm23.first.text, equals('The LORD is my shepherd; I shall not want.'));
    });

    test('Full-text scripture search returns matching verses', () {
      final searchResult = dbHelper.searchVerses('shepherd', 'KJV');
      expect(searchResult.isNotEmpty, isTrue);
      expect(searchResult.first.text, contains('shepherd'));
    });

    test('Bookmarks, Highlights, Notes CRUD operations', () async {
      final bookmark = BibleBookmark(
        id: 'GEN_1_1',
        bookId: 'GEN',
        bookName: 'Genesis',
        chapter: 1,
        verse: 1,
        verseText: 'In the beginning God created the heaven and the earth.',
        createdAt: DateTime.now(),
      );
      await dbHelper.addBookmark(bookmark);
      final bookmarks = await dbHelper.getBookmarks();
      expect(bookmarks.any((b) => b.id == 'GEN_1_1'), isTrue);

      final highlight = BibleHighlight(
        id: 'PSA_23_1',
        bookId: 'PSA',
        bookName: 'Psalms',
        chapter: 23,
        verse: 1,
        verseText: 'The LORD is my shepherd',
        colorHex: '0xFF00BCD4',
        createdAt: DateTime.now(),
      );
      await dbHelper.addHighlight(highlight);
      final highlights = await dbHelper.getAllHighlights();
      expect(highlights.any((h) => h.id == 'PSA_23_1'), isTrue);

      final note = BibleNote(
        id: 'MAT_5_3',
        bookId: 'MAT',
        bookName: 'Matthew',
        chapter: 5,
        verse: 3,
        verseText: 'Blessed are the poor in spirit',
        noteText: 'Great beatitude reflection',
        createdAt: DateTime.now(),
      );
      await dbHelper.saveNote(note);
      final notes = await dbHelper.getAllNotes();
      expect(notes.any((n) => n.id == 'MAT_5_3'), isTrue);
    });
  });

  group('BibleScreen Widget Tests', () {
    Widget createBibleTestWidget() {
      return MaterialApp(
        theme: PMCCTheme.lightTheme,
        home: const ProviderScope(
          child: BibleScreen(),
        ),
      );
    }

    testWidgets('BibleScreen renders header with default Genesis 1 and KJV translation', (WidgetTester tester) async {
      await tester.pumpWidget(createBibleTestWidget());
      await tester.pumpAndSettle();

      expect(find.text('Genesis 1'), findsWidgets);
      expect(find.text('KJV'), findsOneWidget);
      expect(
        find.byWidgetPredicate((w) => w is RichText && w.text.toPlainText().contains('In the beginning God created')),
        findsWidgets,
      );
    });

    testWidgets('Tapping translation switcher changes translation to WEB', (WidgetTester tester) async {
      await tester.pumpWidget(createBibleTestWidget());
      await tester.pumpAndSettle();

      await tester.tap(find.text('KJV'));
      await tester.pumpAndSettle();

      expect(find.text('WEB'), findsOneWidget);
    });
  });
}
