import 'package:sqflite/sqflite.dart';
import '../../../core/database/database_helper.dart';
import '../domain/models/bible_book.dart';
import '../domain/models/bible_verse.dart';
import '../domain/models/bible_bookmark.dart';
import '../domain/models/bible_highlight.dart';
import '../domain/models/bible_note.dart';
import '../domain/models/reading_history.dart';
import 'bible_database_helper.dart';

class BibleRepository {
  final DatabaseHelper _dbHelper;

  BibleRepository({DatabaseHelper? dbHelper})
      : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  // Books lookup
  List<BibleBook> getBooks({String? testament, String? query}) {
    return BibleDatabaseHelper.allBooks.where((book) {
      final matchesTestament = testament == null || testament.isEmpty || book.testament == testament;
      final matchesQuery = query == null ||
          query.isEmpty ||
          book.name.toLowerCase().contains(query.toLowerCase()) ||
          book.abbreviation.toLowerCase().contains(query.toLowerCase());
      return matchesTestament && matchesQuery;
    }).toList();
  }

  // Verses lookup
  Future<List<BibleVerse>> getVerses(String bookId, int chapter, String translation) async {
    final book = BibleDatabaseHelper.allBooks.firstWhere((b) => b.id == bookId, orElse: () => BibleDatabaseHelper.allBooks.first);

    final maps = await _dbHelper.query(
      'bible_verses',
      where: 'book_name = ? AND chapter = ? AND translation = ?',
      whereArgs: [book.name, chapter, translation],
      orderBy: 'verse ASC',
    );

    if (maps.isNotEmpty) {
      return maps.map((m) {
        return BibleVerse(
          id: (m['id'] as String?) ?? '${bookId}_${chapter}_${m['verse']}_$translation',
          bookId: bookId,
          bookName: (m['book_name'] as String?) ?? book.name,
          chapter: (m['chapter'] as int?) ?? chapter,
          verse: (m['verse'] as int?) ?? 1,
          text: (m['text'] as String?) ?? '',
          translation: (m['translation'] as String?) ?? translation,
        );
      }).toList();
    }

    // Fallback to BibleDatabaseHelper pre-seeded generator
    return BibleDatabaseHelper.instance.getVerses(bookId, chapter, translation);
  }

  // Offline Verse Search using parameterized SQL queries
  Future<List<BibleVerse>> searchVerses(String query, String translation) async {
    if (query.trim().isEmpty) return [];

    final q = query.trim();
    final param = '%$q%';

    final maps = await _dbHelper.rawQuery(
      'SELECT * FROM bible_verses WHERE (text LIKE ? OR book_name LIKE ?) AND translation = ? ORDER BY book_number ASC, chapter ASC, verse ASC',
      [param, param, translation],
    );

    if (maps.isNotEmpty) {
      return maps.map((m) {
        final bName = m['book_name'] as String;
        final book = BibleDatabaseHelper.allBooks.firstWhere(
          (b) => b.name.toLowerCase() == bName.toLowerCase(),
          orElse: () => BibleDatabaseHelper.allBooks.first,
        );
        return BibleVerse(
          id: (m['id'] as String?) ?? '${book.id}_${m['chapter']}_${m['verse']}_$translation',
          bookId: book.id,
          bookName: bName,
          chapter: m['chapter'] as int,
          verse: m['verse'] as int,
          text: m['text'] as String,
          translation: (m['translation'] as String?) ?? translation,
        );
      }).toList();
    }

    // Fallback search
    return BibleDatabaseHelper.instance.searchVerses(query, translation);
  }

  // Bookmarks CRUD
  Future<void> addBookmark(BibleBookmark bookmark) async {
    await _dbHelper.insert(
      'bible_bookmarks',
      bookmark.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeBookmark(String id) async {
    await _dbHelper.delete(
      'bible_bookmarks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<bool> isBookmarked(String bookName, int chapter, int verse, {String translation = 'KJV'}) async {
    final maps = await _dbHelper.query(
      'bible_bookmarks',
      where: 'book_name = ? AND chapter = ? AND verse = ? AND translation = ?',
      whereArgs: [bookName, chapter, verse, translation],
    );
    if (maps.isNotEmpty) return true;

    // Fallback check by ID
    final mapsById = await _dbHelper.query(
      'bible_bookmarks',
      where: 'id = ?',
      whereArgs: ['${bookName}_${chapter}_$verse'],
    );
    return mapsById.isNotEmpty;
  }

  Future<List<BibleBookmark>> getBookmarks() async {
    final maps = await _dbHelper.query(
      'bible_bookmarks',
      orderBy: 'created_at DESC',
    );
    return maps.map((m) => BibleBookmark.fromMap(m)).toList();
  }

  Future<List<BibleBookmark>> getPendingSyncBookmarks() async {
    final maps = await _dbHelper.query(
      'bible_bookmarks',
      where: 'sync_status = ?',
      whereArgs: ['pending'],
    );
    return maps.map((m) => BibleBookmark.fromMap(m)).toList();
  }

  // Highlights CRUD
  Future<void> addHighlight(BibleHighlight highlight) async {
    await _dbHelper.insert(
      'bible_highlights',
      highlight.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeHighlight(String id) async {
    await _dbHelper.delete(
      'bible_highlights',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<BibleHighlight>> getHighlightsForChapter(String bookName, int chapter) async {
    final maps = await _dbHelper.query(
      'bible_highlights',
      where: 'book_name = ? AND chapter = ?',
      whereArgs: [bookName, chapter],
    );
    return maps.map((m) => BibleHighlight.fromMap(m)).toList();
  }

  Future<List<BibleHighlight>> getAllHighlights() async {
    final maps = await _dbHelper.query(
      'bible_highlights',
      orderBy: 'created_at DESC',
    );
    return maps.map((m) => BibleHighlight.fromMap(m)).toList();
  }

  Future<List<BibleHighlight>> getPendingSyncHighlights() async {
    final maps = await _dbHelper.query(
      'bible_highlights',
      where: 'sync_status = ?',
      whereArgs: ['pending'],
    );
    return maps.map((m) => BibleHighlight.fromMap(m)).toList();
  }

  // Notes CRUD
  Future<void> saveNote(BibleNote note) async {
    await _dbHelper.insert(
      'bible_notes',
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeNote(String id) async {
    await _dbHelper.delete(
      'bible_notes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<BibleNote>> getAllNotes() async {
    final maps = await _dbHelper.query(
      'bible_notes',
      orderBy: 'created_at DESC',
    );
    return maps.map((m) => BibleNote.fromMap(m)).toList();
  }

  Future<List<BibleNote>> getNotesForVerse(String bookName, int chapter, int verse) async {
    final maps = await _dbHelper.query(
      'bible_notes',
      where: 'book_name = ? AND chapter = ? AND verse = ?',
      whereArgs: [bookName, chapter, verse],
    );
    return maps.map((m) => BibleNote.fromMap(m)).toList();
  }

  Future<List<BibleNote>> getPendingSyncNotes() async {
    final maps = await _dbHelper.query(
      'bible_notes',
      where: 'sync_status = ?',
      whereArgs: ['pending'],
    );
    return maps.map((m) => BibleNote.fromMap(m)).toList();
  }

  // Reading History CRUD
  Future<void> addReadingHistory(ReadingHistory history) async {
    await _dbHelper.insert(
      'reading_history',
      history.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<ReadingHistory>> getReadingHistory() async {
    final maps = await _dbHelper.query(
      'reading_history',
      orderBy: 'last_read_at DESC',
      limit: 50,
    );
    return maps.map((m) => ReadingHistory.fromMap(m)).toList();
  }
}
