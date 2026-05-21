// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'シフトアラーム';

  @override
  String get notificationAlarmTitle => 'アラーム';

  @override
  String get notificationChannelName => 'シフトアラーム';

  @override
  String get notificationChannelDescription => 'シフト勤務者向けカレンダーアラーム';

  @override
  String get patternEarly => '早番';

  @override
  String get patternNormal => '通常';

  @override
  String get patternLate => '遅番';

  @override
  String get patternOff => '休日';

  @override
  String get weekdayBulkTooltip => '曜日一括設定';

  @override
  String get weekdayBulkTitle => '曜日別に一括設定';

  @override
  String get holidayAsSunday => '祝日は日曜日と同じ扱いにする';

  @override
  String get weekdayMon => '月';

  @override
  String get weekdayTue => '火';

  @override
  String get weekdayWed => '水';

  @override
  String get weekdayThu => '木';

  @override
  String get weekdayFri => '金';

  @override
  String get weekdaySat => '土';

  @override
  String get weekdaySun => '日';

  @override
  String weekdayLabel(String day) {
    return '$day曜日';
  }

  @override
  String get cancel => 'キャンセル';

  @override
  String get apply => '適用';

  @override
  String get notSet => '未設定';

  @override
  String patternSet(String label) {
    return '設定中：$label';
  }

  @override
  String get japaneseHoliday => '日本の祝日';

  @override
  String get patternOffLabel => 'OFF';

  @override
  String get settingsTitle => '設定';

  @override
  String get languageSection => '言語';

  @override
  String get languageSystem => '端末の設定に従う';

  @override
  String get languageJapanese => '日本語';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKorean => '한국어';

  @override
  String get themeSection => 'テーマ';

  @override
  String get themeSystem => '端末の設定に従う';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get scheduleTitle => '日程表';

  @override
  String get scheduleTooltip => '日程表を開く';

  @override
  String get scheduleSheetName => '日程表';

  @override
  String get colDate => '日付';

  @override
  String get colWeekday => '曜日';

  @override
  String get colShift => 'シフト';

  @override
  String get colAlarmTime => 'アラーム';

  @override
  String get colHoliday => '祝日';

  @override
  String get exportMenu => 'エクスポート';

  @override
  String get exportExcel => 'Excel (.xlsx)';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportSuccess => 'ファイルを共有しました';

  @override
  String get exportFailed => 'エクスポートに失敗しました';
}
