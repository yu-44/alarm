import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguageOption { system, ja, en, ko }

enum AppThemeOption { system, light, dark }

class AppSettings {
  static const _localeKey = 'app_locale';
  static const _themeKey = 'app_theme';

  final AppLanguageOption language;
  final AppThemeOption theme;

  const AppSettings({
    this.language = AppLanguageOption.system,
    this.theme = AppThemeOption.system,
  });

  Locale? get locale => switch (language) {
        AppLanguageOption.system => null,
        AppLanguageOption.ja => const Locale('ja'),
        AppLanguageOption.en => const Locale('en'),
        AppLanguageOption.ko => const Locale('ko'),
      };

  ThemeMode get themeMode => switch (theme) {
        AppThemeOption.system => ThemeMode.system,
        AppThemeOption.light => ThemeMode.light,
        AppThemeOption.dark => ThemeMode.dark,
      };

  static Future<AppSettings> load() async {
    final prefs = await SharedPreferences.getInstance();
    return AppSettings(
      language: _parseLanguage(prefs.getString(_localeKey)),
      theme: _parseTheme(prefs.getString(_themeKey)),
    );
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, language.name);
    await prefs.setString(_themeKey, theme.name);
  }

  AppSettings copyWith({AppLanguageOption? language, AppThemeOption? theme}) {
    return AppSettings(
      language: language ?? this.language,
      theme: theme ?? this.theme,
    );
  }

  static AppLanguageOption _parseLanguage(String? value) {
    return AppLanguageOption.values.firstWhere(
      (e) => e.name == value,
      orElse: () => AppLanguageOption.system,
    );
  }

  static AppThemeOption _parseTheme(String? value) {
    return AppThemeOption.values.firstWhere(
      (e) => e.name == value,
      orElse: () => AppThemeOption.system,
    );
  }
}
