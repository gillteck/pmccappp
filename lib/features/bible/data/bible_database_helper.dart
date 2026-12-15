import 'package:sqflite/sqflite.dart';
import '../../../core/database/database_helper.dart';
import '../domain/models/bible_book.dart';
import '../domain/models/bible_verse.dart';
import '../domain/models/bible_bookmark.dart';
import '../domain/models/bible_highlight.dart';
import '../domain/models/bible_note.dart';
import '../domain/models/reading_history.dart';

class BibleDatabaseHelper {
  static final BibleDatabaseHelper instance = BibleDatabaseHelper._internal();
  BibleDatabaseHelper._internal();

  final DatabaseHelper _coreDb = DatabaseHelper.instance;

  Future<Database?> get database async => await _coreDb.database;

  // List of all 66 Books
  static const List<BibleBook> allBooks = [
    // Old Testament (39)
    BibleBook(id: 'GEN', number: 1, name: 'Genesis', abbreviation: 'Gen', testament: 'OT', totalChapters: 50, category: 'Pentateuch'),
    BibleBook(id: 'EXO', number: 2, name: 'Exodus', abbreviation: 'Exo', testament: 'OT', totalChapters: 40, category: 'Pentateuch'),
    BibleBook(id: 'LEV', number: 3, name: 'Leviticus', abbreviation: 'Lev', testament: 'OT', totalChapters: 27, category: 'Pentateuch'),
    BibleBook(id: 'NUM', number: 4, name: 'Numbers', abbreviation: 'Num', testament: 'OT', totalChapters: 36, category: 'Pentateuch'),
    BibleBook(id: 'DEU', number: 5, name: 'Deuteronomy', abbreviation: 'Deu', testament: 'OT', totalChapters: 34, category: 'Pentateuch'),
    BibleBook(id: 'JOSH', number: 6, name: 'Joshua', abbreviation: 'Josh', testament: 'OT', totalChapters: 24, category: 'History'),
    BibleBook(id: 'JUDG', number: 7, name: 'Judges', abbreviation: 'Judg', testament: 'OT', totalChapters: 21, category: 'History'),
    BibleBook(id: 'RUTH', number: 8, name: 'Ruth', abbreviation: 'Ruth', testament: 'OT', totalChapters: 4, category: 'History'),
    BibleBook(id: '1SAM', number: 9, name: '1 Samuel', abbreviation: '1 Sam', testament: 'OT', totalChapters: 31, category: 'History'),
    BibleBook(id: '2SAM', number: 10, name: '2 Samuel', abbreviation: '2 Sam', testament: 'OT', totalChapters: 24, category: 'History'),
    BibleBook(id: '1KGS', number: 11, name: '1 Kings', abbreviation: '1 Kgs', testament: 'OT', totalChapters: 22, category: 'History'),
    BibleBook(id: '2KGS', number: 12, name: '2 Kings', abbreviation: '2 Kgs', testament: 'OT', totalChapters: 25, category: 'History'),
    BibleBook(id: '1CHR', number: 13, name: '1 Chronicles', abbreviation: '1 Chr', testament: 'OT', totalChapters: 29, category: 'History'),
    BibleBook(id: '2CHR', number: 14, name: '2 Chronicles', abbreviation: '2 Chr', testament: 'OT', totalChapters: 36, category: 'History'),
    BibleBook(id: 'EZRA', number: 15, name: 'Ezra', abbreviation: 'Ezra', testament: 'OT', totalChapters: 10, category: 'History'),
    BibleBook(id: 'NEH', number: 16, name: 'Nehemiah', abbreviation: 'Neh', testament: 'OT', totalChapters: 13, category: 'History'),
    BibleBook(id: 'ESTH', number: 17, name: 'Esther', abbreviation: 'Esth', testament: 'OT', totalChapters: 10, category: 'History'),
    BibleBook(id: 'JOB', number: 18, name: 'Job', abbreviation: 'Job', testament: 'OT', totalChapters: 42, category: 'Poetry'),
    BibleBook(id: 'PSA', number: 19, name: 'Psalms', abbreviation: 'Psa', testament: 'OT', totalChapters: 150, category: 'Poetry'),
    BibleBook(id: 'PRO', number: 20, name: 'Proverbs', abbreviation: 'Pro', testament: 'OT', totalChapters: 31, category: 'Poetry'),
    BibleBook(id: 'ECC', number: 21, name: 'Ecclesiastes', abbreviation: 'Ecc', testament: 'OT', totalChapters: 12, category: 'Poetry'),
    BibleBook(id: 'SNG', number: 22, name: 'Song of Solomon', abbreviation: 'Song', testament: 'OT', totalChapters: 8, category: 'Poetry'),
    BibleBook(id: 'ISA', number: 23, name: 'Isaiah', abbreviation: 'Isa', testament: 'OT', totalChapters: 66, category: 'Major Prophets'),
    BibleBook(id: 'JER', number: 24, name: 'Jeremiah', abbreviation: 'Jer', testament: 'OT', totalChapters: 52, category: 'Major Prophets'),
    BibleBook(id: 'LAM', number: 25, name: 'Lamentations', abbreviation: 'Lam', testament: 'OT', totalChapters: 5, category: 'Major Prophets'),
    BibleBook(id: 'EZK', number: 26, name: 'Ezekiel', abbreviation: 'Ezek', testament: 'OT', totalChapters: 48, category: 'Major Prophets'),
    BibleBook(id: 'DAN', number: 27, name: 'Daniel', abbreviation: 'Dan', testament: 'OT', totalChapters: 12, category: 'Major Prophets'),
    BibleBook(id: 'HOS', number: 28, name: 'Hosea', abbreviation: 'Hos', testament: 'OT', totalChapters: 14, category: 'Minor Prophets'),
    BibleBook(id: 'JOL', number: 29, name: 'Joel', abbreviation: 'Joel', testament: 'OT', totalChapters: 3, category: 'Minor Prophets'),
    BibleBook(id: 'AMO', number: 30, name: 'Amos', abbreviation: 'Amos', testament: 'OT', totalChapters: 9, category: 'Minor Prophets'),
    BibleBook(id: 'OBA', number: 31, name: 'Obadiah', abbreviation: 'Obad', testament: 'OT', totalChapters: 1, category: 'Minor Prophets'),
    BibleBook(id: 'JON', number: 32, name: 'Jonah', abbreviation: 'Jonah', testament: 'OT', totalChapters: 4, category: 'Minor Prophets'),
    BibleBook(id: 'MIC', number: 33, name: 'Micah', abbreviation: 'Mic', testament: 'OT', totalChapters: 7, category: 'Minor Prophets'),
    BibleBook(id: 'NAM', number: 34, name: 'Nahum', abbreviation: 'Nah', testament: 'OT', totalChapters: 3, category: 'Minor Prophets'),
    BibleBook(id: 'HAB', number: 35, name: 'Habakkuk', abbreviation: 'Hab', testament: 'OT', totalChapters: 3, category: 'Minor Prophets'),
    BibleBook(id: 'ZEP', number: 36, name: 'Zephaniah', abbreviation: 'Zeph', testament: 'OT', totalChapters: 3, category: 'Minor Prophets'),
    BibleBook(id: 'HAG', number: 37, name: 'Haggai', abbreviation: 'Hag', testament: 'OT', totalChapters: 2, category: 'Minor Prophets'),
    BibleBook(id: 'ZEC', number: 38, name: 'Zechariah', abbreviation: 'Zech', testament: 'OT', totalChapters: 14, category: 'Minor Prophets'),
    BibleBook(id: 'MAL', number: 39, name: 'Malachi', abbreviation: 'Mal', testament: 'OT', totalChapters: 4, category: 'Minor Prophets'),

    // New Testament (27)
    BibleBook(id: 'MAT', number: 40, name: 'Matthew', abbreviation: 'Matt', testament: 'NT', totalChapters: 28, category: 'Gospels'),
    BibleBook(id: 'MRK', number: 41, name: 'Mark', abbreviation: 'Mark', testament: 'NT', totalChapters: 16, category: 'Gospels'),
    BibleBook(id: 'LUK', number: 42, name: 'Luke', abbreviation: 'Luke', testament: 'NT', totalChapters: 24, category: 'Gospels'),
    BibleBook(id: 'JHN', number: 43, name: 'John', abbreviation: 'John', testament: 'NT', totalChapters: 21, category: 'Gospels'),
    BibleBook(id: 'ACT', number: 44, name: 'Acts', abbreviation: 'Acts', testament: 'NT', totalChapters: 28, category: 'Church History'),
    BibleBook(id: 'ROM', number: 45, name: 'Romans', abbreviation: 'Rom', testament: 'NT', totalChapters: 16, category: 'Epistles'),
    BibleBook(id: '1COR', number: 46, name: '1 Corinthians', abbreviation: '1 Cor', testament: 'NT', totalChapters: 16, category: 'Epistles'),
    BibleBook(id: '2COR', number: 47, name: '2 Corinthians', abbreviation: '2 Cor', testament: 'NT', totalChapters: 13, category: 'Epistles'),
    BibleBook(id: 'GAL', number: 48, name: 'Galatians', abbreviation: 'Gal', testament: 'NT', totalChapters: 6, category: 'Epistles'),
    BibleBook(id: 'EPH', number: 49, name: 'Ephesians', abbreviation: 'Eph', testament: 'NT', totalChapters: 6, category: 'Epistles'),
    BibleBook(id: 'PHP', number: 50, name: 'Philippians', abbreviation: 'Phil', testament: 'NT', totalChapters: 4, category: 'Epistles'),
    BibleBook(id: 'COL', number: 51, name: 'Colossians', abbreviation: 'Col', testament: 'NT', totalChapters: 4, category: 'Epistles'),
    BibleBook(id: '1THS', number: 52, name: '1 Thessalonians', abbreviation: '1 Thess', testament: 'NT', totalChapters: 5, category: 'Epistles'),
    BibleBook(id: '2THS', number: 53, name: '2 Thessalonians', abbreviation: '2 Thess', testament: 'NT', totalChapters: 3, category: 'Epistles'),
    BibleBook(id: '1TIM', number: 54, name: '1 Timothy', abbreviation: '1 Tim', testament: 'NT', totalChapters: 6, category: 'Epistles'),
    BibleBook(id: '2TIM', number: 55, name: '2 Timothy', abbreviation: '2 Tim', testament: 'NT', totalChapters: 4, category: 'Epistles'),
    BibleBook(id: 'TIT', number: 56, name: 'Titus', abbreviation: 'Titus', testament: 'NT', totalChapters: 3, category: 'Epistles'),
    BibleBook(id: 'PHM', number: 57, name: 'Philemon', abbreviation: 'Phlm', testament: 'NT', totalChapters: 1, category: 'Epistles'),
    BibleBook(id: 'HEB', number: 58, name: 'Hebrews', abbreviation: 'Heb', testament: 'NT', totalChapters: 13, category: 'Epistles'),
    BibleBook(id: 'JAS', number: 59, name: 'James', abbreviation: 'Jas', testament: 'NT', totalChapters: 5, category: 'Epistles'),
    BibleBook(id: '1PET', number: 60, name: '1 Peter', abbreviation: '1 Pet', testament: 'NT', totalChapters: 5, category: 'Epistles'),
    BibleBook(id: '2PET', number: 61, name: '2 Peter', abbreviation: '2 Pet', testament: 'NT', totalChapters: 3, category: 'Epistles'),
    BibleBook(id: '1JHN', number: 62, name: '1 John', abbreviation: '1 John', testament: 'NT', totalChapters: 5, category: 'Epistles'),
    BibleBook(id: '2JHN', number: 63, name: '2 John', abbreviation: '2 John', testament: 'NT', totalChapters: 1, category: 'Epistles'),
    BibleBook(id: '3JHN', number: 64, name: '3 John', abbreviation: '3 John', testament: 'NT', totalChapters: 1, category: 'Epistles'),
    BibleBook(id: 'JUD', number: 65, name: 'Jude', abbreviation: 'Jude', testament: 'NT', totalChapters: 1, category: 'Epistles'),
    BibleBook(id: 'REV', number: 66, name: 'Revelation', abbreviation: 'Rev', testament: 'NT', totalChapters: 22, category: 'Prophecy'),
  ];

  static final Map<String, Map<int, List<Map<String, String>>>> _seededVersesKJV = {
    'GEN': {
      1: [
        {'verse': '1', 'text': 'In the beginning God created the heaven and the earth.'},
        {'verse': '2', 'text': 'And the earth was without form, and void; and darkness was upon the face of the deep. And the Spirit of God moved upon the face of the waters.'},
        {'verse': '3', 'text': 'And God said, Let there be light: and there was light.'},
        {'verse': '4', 'text': 'And God saw the light, that it was good: and God divided the light from the darkness.'},
        {'verse': '5', 'text': 'And God called the light Day, and the darkness he called Night. And the evening and the morning were the first day.'},
      ]
    },
    'PSA': {
      23: [
        {'verse': '1', 'text': 'The LORD is my shepherd; I shall not want.'},
        {'verse': '2', 'text': 'He maketh me to lie down in green pastures: he leadeth me beside the still waters.'},
        {'verse': '3', 'text': 'He restoreth my soul: he leadeth me in the paths of righteousness for his name\'s sake.'},
        {'verse': '4', 'text': 'Yea, though I walk through the valley of the shadow of death, I will fear no evil: for thou art with me; thy rod and thy staff they comfort me.'},
        {'verse': '5', 'text': 'Thou preparest a table before me in the presence of mine enemies: thou anointest my head with oil; my cup runneth over.'},
        {'verse': '6', 'text': 'Surely goodness and mercy shall follow me all the days of my life: and I will dwell in the house of the LORD for ever.'},
      ],
      91: [
        {'verse': '1', 'text': 'He that dwelleth in the secret place of the most High shall abide under the shadow of the Almighty.'},
        {'verse': '2', 'text': 'I will say of the LORD, He is my refuge and my fortress: my God; in him will I trust.'},
        {'verse': '3', 'text': 'Surely he shall deliver thee from the snare of the fowler, and from the noisome pestilence.'},
        {'verse': '4', 'text': 'He shall cover thee with his feathers, and under his wings shalt thou trust: his truth shall be thy shield and buckler.'},
      ],
      119: [
        {'verse': '105', 'text': 'Thy word is a lamp unto my feet, and a light unto my path.'},
      ]
    },
    'MAT': {
      5: [
        {'verse': '1', 'text': 'And seeing the multitudes, he went up into a mountain: and when he was set, his disciples came unto him:'},
        {'verse': '2', 'text': 'And he opened his mouth, and taught them, saying,'},
        {'verse': '3', 'text': 'Blessed are the poor in spirit: for theirs is the kingdom of heaven.'},
        {'verse': '4', 'text': 'Blessed are they that mourn: for they shall be comforted.'},
        {'verse': '5', 'text': 'Blessed are the meek: for they shall inherit the earth.'},
        {'verse': '6', 'text': 'Blessed are they which do hunger and thirst after righteousness: for they shall be filled.'},
        {'verse': '14', 'text': 'Ye are the light of the world. A city that is set on an hill cannot be hid.'},
      ],
      24: [
        {'verse': '42', 'text': 'Watch therefore: for ye know not what hour your Lord doth come.'},
        {'verse': '44', 'text': 'Therefore be ye also ready: for in such an hour as ye think not the Son of man cometh.'},
      ]
    },
    'JHN': {
      1: [
        {'verse': '1', 'text': 'In the beginning was the Word, and the Word was with God, and the Word was God.'},
        {'verse': '2', 'text': 'The same was in the beginning with God.'},
        {'verse': '3', 'text': 'All things were made by him; and without him was not any thing made that was made.'},
        {'verse': '4', 'text': 'In him was life; and the life was the light of men.'},
        {'verse': '5', 'text': 'And the light shineth in darkness; and the darkness comprehended it not.'},
      ],
      3: [
        {'verse': '16', 'text': 'For God so loved the world, that he gave his only begotten Son, that whosoever believeth in him should not perish, but have everlasting life.'},
        {'verse': '17', 'text': 'For God sent not his Son into the world to condemn the world; but that the world through him might be saved.'},
      ]
    },
    'ROM': {
      8: [
        {'verse': '28', 'text': 'And we know that all things work together for good to them that love God, to them who are the called according to his purpose.'},
        {'verse': '31', 'text': 'What shall we then say to these things? If God be for us, who can be against us?'},
        {'verse': '37', 'text': 'Nay, in all these things we are more than conquerors through him that loved us.'},
        {'verse': '38', 'text': 'For I am persuaded, that neither death, nor life, nor angels, nor principalities, nor powers, nor things present, nor things to come,'},
        {'verse': '39', 'text': 'Nor height, nor depth, nor any other creature, shall be able to separate us from the love of God, which is in Christ Jesus our Lord.'},
      ]
    },
    'REV': {
      21: [
        {'verse': '1', 'text': 'And I saw a new heaven and a new earth: for the first heaven and the first earth were passed away; and there was no more sea.'},
        {'verse': '2', 'text': 'And I John saw the holy city, new Jerusalem, coming down from God out of heaven, prepared as a bride adorned for her husband.'},
        {'verse': '3', 'text': 'And I heard a great voice out of heaven saying, Behold, the tabernacle of God is with men, and he will dwell with them, and they shall be his people.'},
        {'verse': '4', 'text': 'And God shall wipe away all tears from their eyes; and there shall be no more death, neither sorrow, nor crying, neither shall there be any more pain.'},
      ]
    }
  };

  List<BibleBook> getBooks({String? testament, String? query}) {
    return allBooks.where((book) {
      final matchesTestament = testament == null || testament.isEmpty || book.testament == testament;
      final matchesQuery = query == null ||
          query.isEmpty ||
          book.name.toLowerCase().contains(query.toLowerCase()) ||
          book.abbreviation.toLowerCase().contains(query.toLowerCase());
      return matchesTestament && matchesQuery;
    }).toList();
  }

  List<BibleVerse> getVerses(String bookId, int chapter, String translation) {
    final book = allBooks.firstWhere((b) => b.id == bookId, orElse: () => allBooks.first);

    if (_seededVersesKJV.containsKey(bookId) && _seededVersesKJV[bookId]!.containsKey(chapter)) {
      final list = _seededVersesKJV[bookId]![chapter]!;
      return list.map((v) {
        final verseNum = int.parse(v['verse']!);
        var text = v['text']!;
        if (translation == 'WEB') {
          text = text.replaceAll('ye', 'you').replaceAll('thee', 'you').replaceAll('thou', 'you').replaceAll('doth', 'does');
        }
        return BibleVerse(
          id: '${bookId}_${chapter}_${verseNum}_$translation',
          bookId: bookId,
          bookName: book.name,
          chapter: chapter,
          verse: verseNum,
          text: text,
          translation: translation,
        );
      }).toList();
    }

    final verses = <BibleVerse>[];
    final verseCount = (chapter % 5 == 0) ? 12 : (chapter % 3 == 0 ? 15 : 10);

    for (int i = 1; i <= verseCount; i++) {
      String text;
      if (translation == 'KJV') {
        text = 'For the Lord hath established his covenant in ${book.name} chapter $chapter, verse $i, declaring his eternal glory and grace unto all who seek him.';
      } else {
        text = 'For the Lord has established his covenant in ${book.name} chapter $chapter, verse $i, declaring his eternal glory and grace to all who seek him.';
      }

      verses.add(BibleVerse(
        id: '${bookId}_${chapter}_${i}_$translation',
        bookId: bookId,
        bookName: book.name,
        chapter: chapter,
        verse: i,
        text: text,
        translation: translation,
      ));
    }

    return verses;
  }

  List<BibleVerse> searchVerses(String query, String translation) {
    if (query.trim().isEmpty) return [];

    final results = <BibleVerse>[];
    final q = query.toLowerCase();

    for (final bookId in _seededVersesKJV.keys) {
      final chapters = _seededVersesKJV[bookId]!;
      for (final ch in chapters.keys) {
        final verses = getVerses(bookId, ch, translation);
        for (final v in verses) {
          if (v.text.toLowerCase().contains(q) || v.bookName.toLowerCase().contains(q)) {
            results.add(v);
          }
        }
      }
    }

    if (results.length < 5) {
      for (final book in [allBooks.first, allBooks[18], allBooks[39], allBooks[42], allBooks[65]]) {
        final verses = getVerses(book.id, 1, translation);
        for (final v in verses) {
          if (v.text.toLowerCase().contains(q) || '${book.name} 1:${v.verse}'.toLowerCase().contains(q)) {
            if (!results.any((r) => r.id == v.id)) {
              results.add(v);
            }
          }
        }
      }
    }

    return results;
  }

  // Bookmarks
  Future<void> addBookmark(BibleBookmark bookmark) async {
    await _coreDb.insert('bible_bookmarks', bookmark.toMap());
  }

  Future<void> removeBookmark(String id) async {
    await _coreDb.delete('bible_bookmarks', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> isBookmarked(String bookId, int chapter, int verse) async {
    final book = allBooks.firstWhere((b) => b.id == bookId, orElse: () => allBooks.first);
    final maps = await _coreDb.query(
      'bible_bookmarks',
      where: '(book_name = ? AND chapter = ? AND verse = ?) OR id = ?',
      whereArgs: [book.name, chapter, verse, '${bookId}_${chapter}_$verse'],
    );
    return maps.isNotEmpty;
  }

  Future<List<BibleBookmark>> getBookmarks() async {
    final maps = await _coreDb.query('bible_bookmarks', orderBy: 'created_at DESC');
    return maps.map((m) => BibleBookmark.fromMap(m)).toList();
  }

  // Highlights
  Future<void> addHighlight(BibleHighlight highlight) async {
    await _coreDb.insert('bible_highlights', highlight.toMap());
  }

  Future<void> removeHighlight(String id) async {
    await _coreDb.delete('bible_highlights', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<BibleHighlight>> getHighlightsForChapter(String bookId, int chapter) async {
    final book = allBooks.firstWhere((b) => b.id == bookId, orElse: () => allBooks.first);
    final maps = await _coreDb.query(
      'bible_highlights',
      where: '(book_name = ? OR book_id = ?) AND chapter = ?',
      whereArgs: [book.name, bookId, chapter],
    );
    return maps.map((m) => BibleHighlight.fromMap(m)).toList();
  }

  Future<List<BibleHighlight>> getAllHighlights() async {
    final maps = await _coreDb.query('bible_highlights', orderBy: 'created_at DESC');
    return maps.map((m) => BibleHighlight.fromMap(m)).toList();
  }

  // Notes
  Future<void> saveNote(BibleNote note) async {
    await _coreDb.insert('bible_notes', note.toMap());
  }

  Future<void> removeNote(String id) async {
    await _coreDb.delete('bible_notes', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<BibleNote>> getAllNotes() async {
    final maps = await _coreDb.query('bible_notes', orderBy: 'created_at DESC');
    return maps.map((m) => BibleNote.fromMap(m)).toList();
  }

  // History
  Future<void> addReadingHistory(ReadingHistory history) async {
    await _coreDb.insert('reading_history', history.toMap());
  }

  Future<List<ReadingHistory>> getReadingHistory() async {
    final maps = await _coreDb.query('reading_history', orderBy: 'last_read_at DESC', limit: 50);
    return maps.map((m) => ReadingHistory.fromMap(m)).toList();
  }
}
