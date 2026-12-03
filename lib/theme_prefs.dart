import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Device-wide encrypted theme preference, backed by Android Keystore.
class ThemePrefs {
  static const _storage = FlutterSecureStorage();
  static const _key = 'app_theme_mode';

  static Future<bool> loadThemeMode() async {
    final value = await _storage.read(key: _key);
    return value != 'light'; // Dark is the default on a fresh install.
  }

  static Future<void> saveThemeMode(bool isDarkMode) =>
      _storage.write(key: _key, value: isDarkMode ? 'dark' : 'light');
}
