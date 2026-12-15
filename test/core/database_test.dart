import 'package:flutter_test/flutter_test.dart';
import 'package:pmccapp2/core/database/database_helper.dart';
import 'package:pmccapp2/core/database/preferences_repository.dart';
import 'package:pmccapp2/features/bible/data/bible_repository.dart';
import 'package:pmccapp2/features/bible/domain/models/bible_bookmark.dart';
import 'package:pmccapp2/features/bible/domain/models/bible_highlight.dart';
import 'package:pmccapp2/features/bible/domain/models/bible_note.dart';
import 'package:pmccapp2/features/bible/domain/models/reading_history.dart';
import 'package:pmccapp2/features/prayer/data/prayer_repository.dart';
import 'package:pmccapp2/features/prayer/domain/models/prayer_request_model.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late DatabaseHelper dbHelper;
  late PreferencesRepository prefsRepo;
  late BibleRepository bibleRepo;
  late PrayerRepository prayerRepo;

  setUp(() {
    dbHelper = DatabaseHelper.instance;
    prefsRepo = PreferencesRepository(dbHelper: dbHelper);
    bibleRepo = BibleRepository(dbHelper: dbHelper);
    prayerRepo = PrayerRepository(dbHelper: dbHelper);
  });

  group('Core Database Architecture & Helper Tests', () {
    test('Database singleton instance initializes correctly', () async {
      expect(dbHelper, isNotNull);
      final db = await dbHelper.database;
      // In test runner without sqflite_common_ffi, database gracefully uses memory fallback or opens DB
      expect(dbHelper.isWebFallback || db != null, isTrue);
    });

    test('User Preferences CRUD & persistence via PreferencesRepository', () async {
      await prefsRepo.setPreference('custom_key', 'custom_value');
      final val = await prefsRepo.getPreference('custom_key');
      expect(val, equals('custom_value'));

      // Test specialized getters/setters
      await prefsRepo.setFontSize(18.5);
      final fontSize = await prefsRepo.getFontSize();
      expect(fontSize, equals(18.5));

      await prefsRepo.setThemeMode('dark');
      final themeMode = await prefsRepo.getThemeMode();
      expect(themeMode, equals('dark'));

      await prefsRepo.setNotificationsEnabled(false);
      final notifsEnabled = await prefsRepo.getNotificationsEnabled();
      expect(notifsEnabled, isFalse);

      final allPrefs = await prefsRepo.getAllPreferences();
      expect(allPrefs.containsKey('custom_key'), isTrue);

      await prefsRepo.removePreference('custom_key');
      final removed = await prefsRepo.getPreference('custom_key');
      expect(removed, null);
    });

    test('Bible Verses insert and parameterized offline search', () async {
      final verses = await bibleRepo.getVerses('GEN', 1, 'KJV');
      expect(verses.isNotEmpty, isTrue);

      final searchResults = await bibleRepo.searchVerses('beginning', 'KJV');
      expect(searchResults.isNotEmpty, isTrue);
      expect(searchResults.first.text.toLowerCase(), contains('beginning'));
    });

    test('Bible Bookmarks CRUD & Sync Status tracking', () async {
      final bookmark = BibleBookmark(
        id: 'uuid_bm_101',
        translation: 'KJV',
        bookId: 'GEN',
        bookName: 'Genesis',
        chapter: 1,
        verse: 1,
        verseText: 'In the beginning God created the heaven and the earth.',
        createdAt: DateTime.now(),
        syncStatus: 'pending',
      );

      await bibleRepo.addBookmark(bookmark);
      final isBookmarked = await bibleRepo.isBookmarked('Genesis', 1, 1, translation: 'KJV');
      expect(isBookmarked, isTrue);

      final bookmarks = await bibleRepo.getBookmarks();
      expect(bookmarks.any((b) => b.id == 'uuid_bm_101'), isTrue);

      final pending = await bibleRepo.getPendingSyncBookmarks();
      expect(pending.any((b) => b.id == 'uuid_bm_101'), isTrue);

      await bibleRepo.removeBookmark('uuid_bm_101');
      final bookmarksAfter = await bibleRepo.getBookmarks();
      expect(bookmarksAfter.any((b) => b.id == 'uuid_bm_101'), isFalse);
    });

    test('Bible Highlights CRUD & Chapter filtering', () async {
      final highlight = BibleHighlight(
        id: 'uuid_hl_202',
        translation: 'KJV',
        bookId: 'PSA',
        bookName: 'Psalms',
        chapter: 23,
        verse: 1,
        verseText: 'The LORD is my shepherd',
        colorHex: '0xFFFFD700',
        createdAt: DateTime.now(),
        syncStatus: 'pending',
      );

      await bibleRepo.addHighlight(highlight);
      final list = await bibleRepo.getHighlightsForChapter('Psalms', 23);
      expect(list.any((h) => h.id == 'uuid_hl_202'), isTrue);

      final pendingHl = await bibleRepo.getPendingSyncHighlights();
      expect(pendingHl.any((h) => h.id == 'uuid_hl_202'), isTrue);

      await bibleRepo.removeHighlight('uuid_hl_202');
      final allHl = await bibleRepo.getAllHighlights();
      expect(allHl.any((h) => h.id == 'uuid_hl_202'), isFalse);
    });

    test('Bible Notes CRUD & Verse query', () async {
      final note = BibleNote(
        id: 'uuid_note_303',
        translation: 'KJV',
        bookId: 'JHN',
        bookName: 'John',
        chapter: 3,
        verse: 16,
        verseText: 'For God so loved the world...',
        noteText: 'The core message of salvation.',
        createdAt: DateTime.now(),
        syncStatus: 'pending',
      );

      await bibleRepo.saveNote(note);
      final notesForVerse = await bibleRepo.getNotesForVerse('John', 3, 16);
      expect(notesForVerse.any((n) => n.id == 'uuid_note_303'), isTrue);

      final pendingNotes = await bibleRepo.getPendingSyncNotes();
      expect(pendingNotes.any((n) => n.id == 'uuid_note_303'), isTrue);

      await bibleRepo.removeNote('uuid_note_303');
      final allNotes = await bibleRepo.getAllNotes();
      expect(allNotes.any((n) => n.id == 'uuid_note_303'), isFalse);
    });

    test('Reading History CRUD & Scroll position tracking', () async {
      final entry = ReadingHistory(
        id: 'hist_404',
        bookId: 'ROM',
        bookName: 'Romans',
        chapter: 8,
        scrollPosition: 0.45,
        readAt: DateTime.now(),
      );

      await bibleRepo.addReadingHistory(entry);
      final historyList = await bibleRepo.getReadingHistory();
      expect(historyList.any((h) => h.id == 'hist_404'), isTrue);
      expect(historyList.firstWhere((h) => h.id == 'hist_404').scrollPosition, equals(0.45));
    });

    test('Prayer Request Offline CRUD, Increments & Sync Status tracking', () async {
      final prayer = PrayerRequestModel(
        id: 'pr_test_505',
        title: 'Healing for Community',
        category: 'Healing',
        requestText: 'Praying for divine health and restoration for our local church members.',
        isAnonymous: false,
        prayedCount: 10,
        createdAt: DateTime.now(),
        syncStatus: 'pending',
        authorName: 'Bro. David',
      );

      await prayerRepo.createPrayerRequest(prayer);
      final prayers = await prayerRepo.getPrayerRequests(category: 'Healing');
      expect(prayers.any((p) => p.id == 'pr_test_505'), isTrue);

      await prayerRepo.incrementPrayedCount('pr_test_505');
      final updatedPrayers = await prayerRepo.getPrayerRequests(category: 'Healing');
      final updatedItem = updatedPrayers.firstWhere((p) => p.id == 'pr_test_505');
      expect(updatedItem.prayedCount, equals(11));

      final pendingPrayers = await prayerRepo.getPendingSyncRequests();
      expect(pendingPrayers.any((p) => p.id == 'pr_test_505'), isTrue);

      await prayerRepo.updateSyncStatus('pr_test_505', 'synced');
      final pendingAfterSync = await prayerRepo.getPendingSyncRequests();
      expect(pendingAfterSync.any((p) => p.id == 'pr_test_505'), isFalse);

      await prayerRepo.deletePrayerRequest('pr_test_505');
      final prayersAfterDelete = await prayerRepo.getPrayerRequests();
      expect(prayersAfterDelete.any((p) => p.id == 'pr_test_505'), isFalse);
    });
  });
}
