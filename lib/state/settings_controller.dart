import 'package:flutter/material.dart';

import '../config/app_config.dart';

/// Pengaturan tema terang/gelap dan bahasa ID/EN.
class SettingsController extends ChangeNotifier {
  SettingsController({
    ThemeMode themeMode = ThemeMode.light,
    Locale? locale,
  }) {
    _themeMode = themeMode;
    _locale = locale ?? Locale(AppConfig.defaultLanguageCode);
  }

  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = Locale(AppConfig.defaultLanguageCode);

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;
  bool get isDark => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    setDark(!isDark);
  }

  void setDark(bool value) {
    final mode = value ? ThemeMode.dark : ThemeMode.light;
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void setLanguage(String languageCode) {
    if (_locale.languageCode == languageCode) return;
    _locale = Locale(languageCode);
    notifyListeners();
  }
}
