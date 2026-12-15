import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/bible_database_helper.dart';
import '../../domain/models/bible_book.dart';
import '../../domain/models/bible_verse.dart';
import '../../domain/models/bible_bookmark.dart';
import '../../domain/models/bible_highlight.dart';
import '../../domain/models/bible_note.dart';
import '../../domain/models/reading_history.dart';

// Selected Book Provider (Default: Genesis)
final selectedBookProvider = StateProvider<BibleBook>((ref) {
  return BibleDatabaseHelper.allBooks.first;
});

// Selected Chapter Provider (Default: 1)
final selectedChapterProvider = StateProvider<int>((ref) => 1);

// Selected Translation Provider (KJV / WEB, Default: KJV)
final selectedTranslationProvider = StateProvider<String>((ref) => 'KJV');

// Scripture Reader Font Size Provider (Range: 14.0 - 28.0, Default: 18.0)
final readerFontSizeProvider = StateProvider<double>((ref) => 18.0);

// Reading Theme Mode Provider ('light', 'sepia', 'dark', Default: 'light')
final readerThemeModeProvider = StateProvider<String>((ref) => 'light');

// Set of Selected Verse numbers in active reader
final selectedVersesProvider = StateProvider<Set<int>>((ref) => <int>{});

// Search Query Provider
final bibleSearchQueryProvider = StateProvider<String>((ref) => '');

// Verses for Current Selection
final currentVersesProvider = Provider<List<BibleVerse>>((ref) {
  final book = ref.watch(selectedBookProvider);
  final chapter = ref.watch(selectedChapterProvider);
  final translation = ref.watch(selectedTranslationProvider);

  return BibleDatabaseHelper.instance.getVerses(book.id, chapter, translation);
});

// Search Results Provider
final bibleSearchResultsProvider = Provider<List<BibleVerse>>((ref) {
  final query = ref.watch(bibleSearchQueryProvider);
  final translation = ref.watch(selectedTranslationProvider);
  if (query.trim().isEmpty) return [];
  return BibleDatabaseHelper.instance.searchVerses(query, translation);
});

// Bookmarks List Notifier
class BookmarksNotifier extends StateNotifier<List<BibleBookmark>> {
  BookmarksNotifier() : super([]) {
    loadBookmarks();
  }

  Future<void> loadBookmarks() async {
    final list = await BibleDatabaseHelper.instance.getBookmarks();
    state = list;
  }

  Future<void> addBookmark(BibleBookmark bookmark) async {
    await BibleDatabaseHelper.instance.addBookmark(bookmark);
    await loadBookmarks();
  }

  Future<void> removeBookmark(String id) async {
    await BibleDatabaseHelper.instance.removeBookmark(id);
    await loadBookmarks();
  }
}

final userBookmarksProvider =
    StateNotifierProvider<BookmarksNotifier, List<BibleBookmark>>((ref) {
  return BookmarksNotifier();
});

// Highlights List Notifier
class HighlightsNotifier extends StateNotifier<List<BibleHighlight>> {
  HighlightsNotifier() : super([]) {
    loadHighlights();
  }

  Future<void> loadHighlights() async {
    final list = await BibleDatabaseHelper.instance.getAllHighlights();
    state = list;
  }

  Future<void> addHighlight(BibleHighlight highlight) async {
    await BibleDatabaseHelper.instance.addHighlight(highlight);
    await loadHighlights();
  }

  Future<void> removeHighlight(String id) async {
    await BibleDatabaseHelper.instance.removeHighlight(id);
    await loadHighlights();
  }
}

final userHighlightsProvider =
    StateNotifierProvider<HighlightsNotifier, List<BibleHighlight>>((ref) {
  return HighlightsNotifier();
});

// Notes List Notifier
class NotesNotifier extends StateNotifier<List<BibleNote>> {
  NotesNotifier() : super([]) {
    loadNotes();
  }

  Future<void> loadNotes() async {
    final list = await BibleDatabaseHelper.instance.getAllNotes();
    state = list;
  }

  Future<void> saveNote(BibleNote note) async {
    await BibleDatabaseHelper.instance.saveNote(note);
    await loadNotes();
  }

  Future<void> removeNote(String id) async {
    await BibleDatabaseHelper.instance.removeNote(id);
    await loadNotes();
  }
}

final userNotesProvider =
    StateNotifierProvider<NotesNotifier, List<BibleNote>>((ref) {
  return NotesNotifier();
});

// Reading History Notifier
class HistoryNotifier extends StateNotifier<List<ReadingHistory>> {
  HistoryNotifier() : super([]) {
    loadHistory();
  }

  Future<void> loadHistory() async {
    final list = await BibleDatabaseHelper.instance.getReadingHistory();
    state = list;
  }

  Future<void> addHistory(BibleBook book, int chapter) async {
    final entry = ReadingHistory(
      id: '${book.id}_$chapter',
      bookId: book.id,
      bookName: book.name,
      chapter: chapter,
      readAt: DateTime.now(),
    );
    await BibleDatabaseHelper.instance.addReadingHistory(entry);
    await loadHistory();
  }
}

final userHistoryProvider =
    StateNotifierProvider<HistoryNotifier, List<ReadingHistory>>((ref) {
  return HistoryNotifier();
});
