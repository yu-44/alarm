// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Shift Alarm';

  @override
  String get notificationAlarmTitle => 'Alarm';

  @override
  String get notificationChannelName => 'Shift Alarms';

  @override
  String get notificationChannelDescription =>
      'Calendar alarms for shift workers';

  @override
  String get patternEarly => 'Early';

  @override
  String get patternNormal => 'Regular';

  @override
  String get patternLate => 'Late';

  @override
  String get patternOff => 'Day off';

  @override
  String get weekdayBulkTooltip => 'Weekday bulk setup';

  @override
  String get weekdayBulkTitle => 'Set by weekday';

  @override
  String get holidayAsSunday => 'Treat holidays like Sunday';

  @override
  String get weekdayMon => 'Mon';

  @override
  String get weekdayTue => 'Tue';

  @override
  String get weekdayWed => 'Wed';

  @override
  String get weekdayThu => 'Thu';

  @override
  String get weekdayFri => 'Fri';

  @override
  String get weekdaySat => 'Sat';

  @override
  String get weekdaySun => 'Sun';

  @override
  String weekdayLabel(String day) {
    return '$day';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get apply => 'Apply';

  @override
  String get notSet => 'Not set';

  @override
  String patternSet(String label) {
    return 'Set: $label';
  }

  @override
  String get japaneseHoliday => 'Japanese public holiday';

  @override
  String get patternOffLabel => 'OFF';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageSection => 'Language';

  @override
  String get languageSystem => 'Use device language';

  @override
  String get languageJapanese => '日本語';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKorean => '한국어';

  @override
  String get themeSection => 'Theme';

  @override
  String get themeSystem => 'Use device setting';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get scheduleTitle => 'Schedule';

  @override
  String get scheduleTooltip => 'Open schedule';

  @override
  String get scheduleSheetName => 'Schedule';

  @override
  String get colDate => 'Date';

  @override
  String get colWeekday => 'Weekday';

  @override
  String get colShift => 'Shift';

  @override
  String get colAlarmTime => 'Alarm';

  @override
  String get colHoliday => 'Holiday';

  @override
  String get exportMenu => 'Export';

  @override
  String get exportExcel => 'Excel (.xlsx)';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportSuccess => 'File ready to share';

  @override
  String get exportFailed => 'Export failed';
}
