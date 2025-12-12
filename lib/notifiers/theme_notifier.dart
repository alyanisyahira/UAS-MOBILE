// lib/notifiers/theme_notifier.dart
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ThemeNotifier with ChangeNotifier {
  // Box untuk menyimpan preferensi tema secara lokal
  final Box _settingsBox = Hive.box('settings');
  static const String _themeKey = 'themeMode';

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  ThemeNotifier() {
    // Muat tema dari Hive saat inisialisasi
    _loadTheme();
  }

  void _loadTheme() {
    final storedTheme = _settingsBox.get(_themeKey);
    if (storedTheme == 'light') {
      _themeMode = ThemeMode.light;
    } else if (storedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
    } else {
      _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (mode == _themeMode) return;
    _themeMode = mode;

    // Simpan ke Hive
    String value;
    if (mode == ThemeMode.light) {
      value = 'light';
    } else if (mode == ThemeMode.dark) {
      value = 'dark';
    } else {
      value = 'system';
    }
    _settingsBox.put(_themeKey, value);
    
    notifyListeners();
  }
}