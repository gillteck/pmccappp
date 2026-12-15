import 'package:sqflite/sqflite.dart';
import '../../../core/database/database_helper.dart';
import '../domain/models/prayer_request_model.dart';

class PrayerRepository {
  final DatabaseHelper _dbHelper;

  PrayerRepository({DatabaseHelper? dbHelper})
      : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  // Create prayer request
  Future<void> createPrayerRequest(PrayerRequestModel request) async {
    await _dbHelper.insert(
      'prayer_requests',
      request.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Fetch list of prayer requests (filtered by category if specified)
  Future<List<PrayerRequestModel>> getPrayerRequests({String? category}) async {
    final List<Map<String, dynamic>> maps;

    if (category != null && category.isNotEmpty && category != 'All') {
      maps = await _dbHelper.query(
        'prayer_requests',
        where: 'category = ?',
        whereArgs: [category],
        orderBy: 'created_at DESC',
      );
    } else {
      maps = await _dbHelper.query(
        'prayer_requests',
        orderBy: 'created_at DESC',
      );
    }

    return maps.map((m) => PrayerRequestModel.fromMap(m)).toList();
  }

  // Fetch pending sync requests for cloud synchronization
  Future<List<PrayerRequestModel>> getPendingSyncRequests() async {
    final maps = await _dbHelper.query(
      'prayer_requests',
      where: 'sync_status = ?',
      whereArgs: ['pending'],
    );

    return maps.map((m) => PrayerRequestModel.fromMap(m)).toList();
  }

  // Increment prayed count
  Future<void> incrementPrayedCount(String id) async {
    final list = await _dbHelper.query(
      'prayer_requests',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (list.isNotEmpty) {
      final req = PrayerRequestModel.fromMap(list.first);
      final newCount = req.prayedCount + 1;
      final now = DateTime.now();

      await _dbHelper.update(
        'prayer_requests',
        {
          'prayed_count': newCount,
          'has_user_prayed': 1,
          'updated_at': now.toIso8601String(),
          'sync_status': 'pending',
        },
        where: 'id = ?',
        whereArgs: [id],
      );
    }
  }

  // Toggle user prayed status
  Future<void> togglePrayed(String id) async {
    final list = await _dbHelper.query(
      'prayer_requests',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (list.isNotEmpty) {
      final req = PrayerRequestModel.fromMap(list.first);
      final newHasPrayed = !req.hasUserPrayed;
      final newCount = newHasPrayed ? req.prayedCount + 1 : (req.prayedCount > 0 ? req.prayedCount - 1 : 0);
      final now = DateTime.now();

      await _dbHelper.update(
        'prayer_requests',
        {
          'prayed_count': newCount,
          'has_user_prayed': newHasPrayed ? 1 : 0,
          'updated_at': now.toIso8601String(),
          'sync_status': 'pending',
        },
        where: 'id = ?',
        whereArgs: [id],
      );
    }
  }

  // Update sync status ('pending', 'synced', 'failed')
  Future<void> updateSyncStatus(String id, String status) async {
    await _dbHelper.update(
      'prayer_requests',
      {'sync_status': status, 'updated_at': DateTime.now().toIso8601String()},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Delete prayer request
  Future<void> deletePrayerRequest(String id) async {
    await _dbHelper.delete(
      'prayer_requests',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
