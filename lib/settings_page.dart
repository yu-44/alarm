import 'package:flutter/material.dart';
import 'package:shift_alarm_calendar/l10n/app_localizations.dart';

import 'app_settings.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({
    super.key,
    required this.settings,
    required this.onChanged,
  });

  final AppSettings settings;
  final ValueChanged<AppSettings> onChanged;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late AppLanguageOption _language;
  late AppThemeOption _theme;

  @override
  void initState() {
    super.initState();
    _language = widget.settings.language;
    _theme = widget.settings.theme;
  }

  void _apply() {
    final updated = widget.settings.copyWith(language: _language, theme: _theme);
    widget.onChanged(updated);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        children: [
          ListTile(
            title: Text(l10n.languageSection, style: Theme.of(context).textTheme.titleSmall),
          ),
          RadioListTile<AppLanguageOption>(
            title: Text(l10n.languageSystem),
            value: AppLanguageOption.system,
            groupValue: _language,
            onChanged: (v) => setState(() {
              _language = v!;
              _apply();
            }),
          ),
          RadioListTile<AppLanguageOption>(
            title: Text(l10n.languageJapanese),
            value: AppLanguageOption.ja,
            groupValue: _language,
            onChanged: (v) => setState(() {
              _language = v!;
              _apply();
            }),
          ),
          RadioListTile<AppLanguageOption>(
            title: Text(l10n.languageEnglish),
            value: AppLanguageOption.en,
            groupValue: _language,
            onChanged: (v) => setState(() {
              _language = v!;
              _apply();
            }),
          ),
          RadioListTile<AppLanguageOption>(
            title: Text(l10n.languageKorean),
            value: AppLanguageOption.ko,
            groupValue: _language,
            onChanged: (v) => setState(() {
              _language = v!;
              _apply();
            }),
          ),
          const Divider(),
          ListTile(
            title: Text(l10n.themeSection, style: Theme.of(context).textTheme.titleSmall),
          ),
          RadioListTile<AppThemeOption>(
            title: Text(l10n.themeSystem),
            value: AppThemeOption.system,
            groupValue: _theme,
            onChanged: (v) => setState(() {
              _theme = v!;
              _apply();
            }),
          ),
          RadioListTile<AppThemeOption>(
            title: Text(l10n.themeLight),
            value: AppThemeOption.light,
            groupValue: _theme,
            onChanged: (v) => setState(() {
              _theme = v!;
              _apply();
            }),
          ),
          RadioListTile<AppThemeOption>(
            title: Text(l10n.themeDark),
            value: AppThemeOption.dark,
            groupValue: _theme,
            onChanged: (v) => setState(() {
              _theme = v!;
              _apply();
            }),
          ),
        ],
      ),
    );
  }
}
