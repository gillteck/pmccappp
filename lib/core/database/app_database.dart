import 'database_helper.dart';

/// Entry point export for PMCC Church core SQLite database architecture.
class AppDatabase {
  static DatabaseHelper get instance => DatabaseHelper.instance;

  static Future<void> initialize() async {
    await instance.database;
  }
}
