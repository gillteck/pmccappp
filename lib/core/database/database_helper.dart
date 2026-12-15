import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  DatabaseHelper._internal();

  static const String _dbName = 'pmcc_church.db';
  static const int _dbVersion = 1;

  Database? _db;
  bool _useMemoryFallback = kIsWeb;

  // In-memory fallback stores for web / environments without native sqflite
  final Map<String, Map<String, dynamic>> _memVerses = {};
  final Map<String, Map<String, dynamic>> _memBookmarks = {};
  final Map<String, Map<String, dynamic>> _memHighlights = {};
  final Map<String, Map<String, dynamic>> _memNotes = {};
  final Map<String, Map<String, dynamic>> _memHistory = {};
  final Map<String, Map<String, dynamic>> _memPrayers = {};
  final Map<String, Map<String, dynamic>> _memPreferences = {};

  bool get isWebFallback => _useMemoryFallback;

  Future<Database?> get database async {
    if (_useMemoryFallback) return null;
    if (_db != null && _db!.isOpen) return _db;

    try {
      _db = await _initDatabase();
      return _db;
    } catch (e) {
      debugPrint('SQLite init failed ($e). Activating in-memory fallback.');
      _useMemoryFallback = true;
      _seedInMemoryStores();
      return null;
    }
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: _dbVersion,
      onConfigure: _onConfigure,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onConfigure(Database db) async {
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onCreate(Database db, int version) async {
    // 1. bible_verses
    await db.execute('''
      CREATE TABLE bible_verses (
        id TEXT PRIMARY KEY,
        translation TEXT NOT NULL,
        book_number INTEGER NOT NULL,
        book_name TEXT NOT NULL,
        testament TEXT NOT NULL,
        chapter INTEGER NOT NULL,
        verse INTEGER NOT NULL,
        text TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_bible_verses_nav ON bible_verses(translation, book_name, chapter)
    ''');

    // 2. bible_bookmarks
    await db.execute('''
      CREATE TABLE bible_bookmarks (
        id TEXT PRIMARY KEY,
        translation TEXT NOT NULL,
        book_name TEXT NOT NULL,
        chapter INTEGER NOT NULL,
        verse INTEGER NOT NULL,
        created_at TEXT NOT NULL,
        sync_status TEXT NOT NULL DEFAULT 'pending',
        book_id TEXT,
        verse_text TEXT
      )
    ''');

    // 3. bible_highlights
    await db.execute('''
      CREATE TABLE bible_highlights (
        id TEXT PRIMARY KEY,
        translation TEXT NOT NULL,
        book_name TEXT NOT NULL,
        chapter INTEGER NOT NULL,
        verse INTEGER NOT NULL,
        color_hex TEXT NOT NULL,
        created_at TEXT NOT NULL,
        sync_status TEXT NOT NULL DEFAULT 'pending',
        book_id TEXT,
        verse_text TEXT
      )
    ''');

    // 4. bible_notes
    await db.execute('''
      CREATE TABLE bible_notes (
        id TEXT PRIMARY KEY,
        translation TEXT NOT NULL,
        book_name TEXT NOT NULL,
        chapter INTEGER NOT NULL,
        verse INTEGER NOT NULL,
        note_text TEXT NOT NULL,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        sync_status TEXT NOT NULL DEFAULT 'pending',
        book_id TEXT,
        verse_text TEXT
      )
    ''');

    // 5. reading_history
    await db.execute('''
      CREATE TABLE reading_history (
        id TEXT PRIMARY KEY,
        book_name TEXT NOT NULL,
        chapter INTEGER NOT NULL,
        scroll_position REAL NOT NULL DEFAULT 0.0,
        last_read_at TEXT NOT NULL,
        book_id TEXT
      )
    ''');

    // 6. prayer_requests
    await db.execute('''
      CREATE TABLE prayer_requests (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        category TEXT NOT NULL,
        body TEXT NOT NULL,
        is_anonymous INTEGER NOT NULL DEFAULT 0,
        prayed_count INTEGER NOT NULL DEFAULT 0,
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        sync_status TEXT NOT NULL DEFAULT 'pending',
        author_name TEXT,
        has_user_prayed INTEGER DEFAULT 0
      )
    ''');

    // 7. user_preferences
    await db.execute('''
      CREATE TABLE user_preferences (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )
    ''');

    await _seedDatabase(db);
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Future migration logic
    }
  }

  Future<void> _seedDatabase(Database db) async {
    final batch = db.batch();

    // Default User Preferences
    batch.insert('user_preferences', {'key': 'font_size', 'value': '16.0'},
        conflictAlgorithm: ConflictAlgorithm.replace);
    batch.insert('user_preferences', {'key': 'theme_mode', 'value': 'system'},
        conflictAlgorithm: ConflictAlgorithm.replace);
    batch.insert('user_preferences', {'key': 'notifications_enabled', 'value': 'true'},
        conflictAlgorithm: ConflictAlgorithm.replace);

    // Initial Seed Verses (KJV & WEB)
    final seeded = _getInitialVersesSeed();
    for (final v in seeded) {
      batch.insert('bible_verses', v, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    // Initial Prayer Requests Seed
    final prayers = _getInitialPrayersSeed();
    for (final p in prayers) {
      batch.insert('prayer_requests', p, conflictAlgorithm: ConflictAlgorithm.replace);
    }

    await batch.commit(noResult: true);
  }

  void _seedInMemoryStores() {
    if (_memPreferences.isEmpty) {
      _memPreferences['font_size'] = {'key': 'font_size', 'value': '16.0'};
      _memPreferences['theme_mode'] = {'key': 'theme_mode', 'value': 'system'};
      _memPreferences['notifications_enabled'] = {'key': 'notifications_enabled', 'value': 'true'};
    }

    if (_memVerses.isEmpty) {
      for (final v in _getInitialVersesSeed()) {
        _memVerses[v['id'] as String] = Map<String, dynamic>.from(v);
      }
    }

    if (_memPrayers.isEmpty) {
      for (final p in _getInitialPrayersSeed()) {
        _memPrayers[p['id'] as String] = Map<String, dynamic>.from(p);
      }
    }
  }

  List<Map<String, dynamic>> _getInitialVersesSeed() {
    return [
      {
        'id': 'KJV_Genesis_1_1',
        'translation': 'KJV',
        'book_number': 1,
        'book_name': 'Genesis',
        'testament': 'OT',
        'chapter': 1,
        'verse': 1,
        'text': 'In the beginning God created the heaven and the earth.',
      },
      {
        'id': 'KJV_Genesis_1_2',
        'translation': 'KJV',
        'book_number': 1,
        'book_name': 'Genesis',
        'testament': 'OT',
        'chapter': 1,
        'verse': 2,
        'text': 'And the earth was without form, and void; and darkness was upon the face of the deep. And the Spirit of God moved upon the face of the waters.',
      },
      {
        'id': 'KJV_Genesis_1_3',
        'translation': 'KJV',
        'book_number': 1,
        'book_name': 'Genesis',
        'testament': 'OT',
        'chapter': 1,
        'verse': 3,
        'text': 'And God said, Let there be light: and there was light.',
      },
      {
        'id': 'WEB_Genesis_1_1',
        'translation': 'WEB',
        'book_number': 1,
        'book_name': 'Genesis',
        'testament': 'OT',
        'chapter': 1,
        'verse': 1,
        'text': 'In the beginning God created the heavens and the earth.',
      },
      {
        'id': 'KJV_Psalms_23_1',
        'translation': 'KJV',
        'book_number': 19,
        'book_name': 'Psalms',
        'testament': 'OT',
        'chapter': 23,
        'verse': 1,
        'text': 'The LORD is my shepherd; I shall not want.',
      },
      {
        'id': 'KJV_Psalms_91_1',
        'translation': 'KJV',
        'book_number': 19,
        'book_name': 'Psalms',
        'testament': 'OT',
        'chapter': 91,
        'verse': 1,
        'text': 'He that dwelleth in the secret place of the most High shall abide under the shadow of the Almighty.',
      },
      {
        'id': 'KJV_Psalms_119_105',
        'translation': 'KJV',
        'book_number': 19,
        'book_name': 'Psalms',
        'testament': 'OT',
        'chapter': 119,
        'verse': 105,
        'text': 'Thy word is a lamp unto my feet, and a light unto my path.',
      },
      {
        'id': 'KJV_Matthew_5_3',
        'translation': 'KJV',
        'book_number': 40,
        'book_name': 'Matthew',
        'testament': 'NT',
        'chapter': 5,
        'verse': 3,
        'text': 'Blessed are the poor in spirit: for theirs is the kingdom of heaven.',
      },
      {
        'id': 'KJV_John_3_16',
        'translation': 'KJV',
        'book_number': 43,
        'book_name': 'John',
        'testament': 'NT',
        'chapter': 3,
        'verse': 16,
        'text': 'For God so loved the world, that he gave his only begotten Son, that whosoever believeth in him should not perish, but have everlasting life.',
      },
      {
        'id': 'KJV_Romans_8_28',
        'translation': 'KJV',
        'book_number': 45,
        'book_name': 'Romans',
        'testament': 'NT',
        'chapter': 8,
        'verse': 28,
        'text': 'And we know that all things work together for good to them that love God, to them who are the called according to his purpose.',
      },
    ];
  }

  List<Map<String, dynamic>> _getInitialPrayersSeed() {
    final now = DateTime.now().toIso8601String();
    return [
      {
        'id': 'pr_1',
        'title': 'Surgery Healing Request',
        'category': 'Healing',
        'body': 'Please pray for my mother who is undergoing surgery this Thursday. We stand on Jehovah Rapha for complete healing and restored strength.',
        'is_anonymous': 0,
        'prayed_count': 38,
        'created_at': now,
        'updated_at': now,
        'sync_status': 'synced',
        'author_name': 'Sis. Grace Namubiru',
        'has_user_prayed': 0,
      },
      {
        'id': 'pr_2',
        'title': 'Divine Direction & Breakthrough',
        'category': 'Breakthrough',
        'body': 'Seeking God\'s divine direction and financial breakthrough for our family ministry project. May God open doors no man can shut.',
        'is_anonymous': 1,
        'prayed_count': 52,
        'created_at': now,
        'updated_at': now,
        'sync_status': 'synced',
        'author_name': 'Anonymous Watchman',
        'has_user_prayed': 0,
      },
    ];
  }

  // Generic DB Operations with web memory fallback

  Future<int> insert(String table, Map<String, dynamic> row, {ConflictAlgorithm conflictAlgorithm = ConflictAlgorithm.replace}) async {
    final db = await database;
    if (db != null) {
      return await db.insert(table, row, conflictAlgorithm: conflictAlgorithm);
    }

    _seedInMemoryStores();
    final keyId = row['key']?.toString() ?? row['id']?.toString() ?? DateTime.now().microsecondsSinceEpoch.toString();
    final rowCopy = Map<String, dynamic>.from(row);

    final store = _getStoreForTable(table);
    if (store != null) {
      store[keyId] = rowCopy;
    }
    return 1;
  }

  Future<List<Map<String, dynamic>>> query(
    String table, {
    String? where,
    List<Object?>? whereArgs,
    String? orderBy,
    int? limit,
  }) async {
    final db = await database;
    if (db != null) {
      return await db.query(
        table,
        where: where,
        whereArgs: whereArgs,
        orderBy: orderBy,
        limit: limit,
      );
    }

    _seedInMemoryStores();
    final store = _getStoreForTable(table);
    if (store == null) return [];

    List<Map<String, dynamic>> items = store.values.map((v) => Map<String, dynamic>.from(v)).toList();

    if (where != null && whereArgs != null) {
      items = items.where((item) => _matchesWhere(item, where, whereArgs)).toList();
    }

    if (orderBy != null) {
      final parts = orderBy.trim().split(' ');
      final col = parts.first;
      final isDesc = parts.length > 1 && parts[1].toUpperCase() == 'DESC';
      items.sort((a, b) {
        final valA = a[col]?.toString() ?? '';
        final valB = b[col]?.toString() ?? '';
        return isDesc ? valB.compareTo(valA) : valA.compareTo(valB);
      });
    }

    if (limit != null && items.length > limit) {
      items = items.sublist(0, limit);
    }

    return items;
  }

  Future<int> update(
    String table,
    Map<String, dynamic> values, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final db = await database;
    if (db != null) {
      return await db.update(table, values, where: where, whereArgs: whereArgs);
    }

    final list = await query(table, where: where, whereArgs: whereArgs);
    int count = 0;
    final store = _getStoreForTable(table);
    if (store != null) {
      for (final item in list) {
        final keyId = item['key']?.toString() ?? item['id']?.toString();
        if (keyId != null && store.containsKey(keyId)) {
          store[keyId]!.addAll(values);
          count++;
        }
      }
    }
    return count;
  }

  Future<int> delete(
    String table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final db = await database;
    if (db != null) {
      return await db.delete(table, where: where, whereArgs: whereArgs);
    }

    final list = await query(table, where: where, whereArgs: whereArgs);
    int count = 0;
    final store = _getStoreForTable(table);
    if (store != null) {
      for (final item in list) {
        final keyId = item['key']?.toString() ?? item['id']?.toString();
        if (keyId != null && store.containsKey(keyId)) {
          store.remove(keyId);
          count++;
        }
      }
    }
    return count;
  }

  Future<List<Map<String, dynamic>>> rawQuery(String sql, [List<Object?>? arguments]) async {
    final db = await database;
    if (db != null) {
      return await db.rawQuery(sql, arguments);
    }

    _seedInMemoryStores();
    if (sql.toLowerCase().contains('from bible_verses')) {
      final queryArg = arguments != null && arguments.isNotEmpty ? arguments[0].toString().replaceAll('%', '').toLowerCase() : '';
      return _memVerses.values.where((v) {
        final text = (v['text'] as String? ?? '').toLowerCase();
        final bookName = (v['book_name'] as String? ?? '').toLowerCase();
        return text.contains(queryArg) || bookName.contains(queryArg);
      }).toList();
    }
    return [];
  }

  Map<String, Map<String, dynamic>>? _getStoreForTable(String table) {
    switch (table) {
      case 'user_preferences':
        return _memPreferences;
      case 'bible_verses':
        return _memVerses;
      case 'bible_bookmarks':
        return _memBookmarks;
      case 'bible_highlights':
        return _memHighlights;
      case 'bible_notes':
        return _memNotes;
      case 'reading_history':
        return _memHistory;
      case 'prayer_requests':
        return _memPrayers;
      default:
        return null;
    }
  }

  bool _matchesWhere(Map<String, dynamic> item, String where, List<Object?> whereArgs) {
    if (where.contains('=')) {
      final parts = where.split('=').map((e) => e.trim()).toList();
      final field = parts[0];
      if (whereArgs.isNotEmpty) {
        final target = whereArgs[0]?.toString();
        return item[field]?.toString() == target;
      }
    } else if (where.contains('LIKE')) {
      final parts = where.split('LIKE').map((e) => e.trim()).toList();
      final field = parts[0];
      if (whereArgs.isNotEmpty) {
        final target = whereArgs[0]?.toString().replaceAll('%', '').toLowerCase() ?? '';
        final val = item[field]?.toString().toLowerCase() ?? '';
        return val.contains(target);
      }
    }
    return true;
  }

  Future<void> close() async {
    if (_db != null && _db!.isOpen) {
      await _db!.close();
      _db = null;
    }
  }
}
