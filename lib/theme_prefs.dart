import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Persists the user's Light/Dark theme preference using Android Keystore
/// via [FlutterSecureStorage].
class ThemePrefs {
  static const _key = 'app_theme_mode';

  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(),
  );

  /// Loads the saved theme mode from encrypted storage.
  /// Returns `true` for Dark Mode (default) or `false` for Light Mode.
  static Future<bool> loadThemeMode() async {
    try {
      final value = await _storage.read(key: _key);
      if (value == 'light') return false;
      return true;
    } catch (_) {
      return true;
    }
  }

  /// Saves the selected theme mode (`'dark'` or `'light'`) in encrypted storage.
  static Future<void> saveThemeMode(bool isDark) async {
    try {
      await _storage.write(
        key: _key,
        value: isDark ? 'dark' : 'light',
      );
    } catch (_) {
      // Ignore storage failures on unsupported test runners.
    }
  }
}
