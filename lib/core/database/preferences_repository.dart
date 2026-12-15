import 'database_helper.dart';

class PreferencesRepository {
  final DatabaseHelper _dbHelper;

  PreferencesRepository({DatabaseHelper? dbHelper})
      : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  static const String keyFontSize = 'font_size';
  static const String keyThemeMode = 'theme_mode';
  static const String keyNotificationsEnabled = 'notifications_enabled';

  Future<void> setPreference(String key, String value) async {
    await _dbHelper.insert(
      'user_preferences',
      {'key': key, 'value': value},
    );
  }

  Future<String?> getPreference(String key, {String? defaultValue}) async {
    final results = await _dbHelper.query(
      'user_preferences',
      where: 'key = ?',
      whereArgs: [key],
    );

    if (results.isNotEmpty) {
      return results.first['value'] as String?;
    }
    return defaultValue;
  }

  Future<void> removePreference(String key) async {
    await _dbHelper.delete(
      'user_preferences',
      where: 'key = ?',
      whereArgs: [key],
    );
  }

  Future<Map<String, String>> getAllPreferences() async {
    final results = await _dbHelper.query('user_preferences');
    final map = <String, String>{};
    for (final r in results) {
      final k = r['key'] as String?;
      final v = r['value'] as String?;
      if (k != null && v != null) {
        map[k] = v;
      }
    }
    return map;
  }

  // Specialized Helper Methods
  Future<double> getFontSize({double defaultSize = 16.0}) async {
    final val = await getPreference(keyFontSize, defaultValue: defaultSize.toString());
    return double.tryParse(val ?? '') ?? defaultSize;
  }

  Future<void> setFontSize(double size) async {
    await setPreference(keyFontSize, size.toString());
  }

  Future<String> getThemeMode({String defaultMode = 'system'}) async {
    final val = await getPreference(keyThemeMode, defaultValue: defaultMode);
    return val ?? defaultMode;
  }

  Future<void> setThemeMode(String mode) async {
    await setPreference(keyThemeMode, mode);
  }

  Future<bool> getNotificationsEnabled({bool defaultValue = true}) async {
    final val = await getPreference(keyNotificationsEnabled, defaultValue: defaultValue.toString());
    return val == 'true';
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    await setPreference(keyNotificationsEnabled, enabled.toString());
  }
}
