// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => '시프트 알람';

  @override
  String get notificationAlarmTitle => '알람';

  @override
  String get notificationChannelName => '시프트 알람';

  @override
  String get notificationChannelDescription => '교대 근무자용 캘린더 알람';

  @override
  String get patternEarly => '조간';

  @override
  String get patternNormal => '일반';

  @override
  String get patternLate => '늦은';

  @override
  String get patternOff => '휴무';

  @override
  String get weekdayBulkTooltip => '요일별 일괄 설정';

  @override
  String get weekdayBulkTitle => '요일별 일괄 설정';

  @override
  String get holidayAsSunday => '공휴일을 일요일과 동일하게 처리';

  @override
  String get weekdayMon => '월';

  @override
  String get weekdayTue => '화';

  @override
  String get weekdayWed => '수';

  @override
  String get weekdayThu => '목';

  @override
  String get weekdayFri => '금';

  @override
  String get weekdaySat => '토';

  @override
  String get weekdaySun => '일';

  @override
  String weekdayLabel(String day) {
    return '$day요일';
  }

  @override
  String get cancel => '취소';

  @override
  String get apply => '적용';

  @override
  String get notSet => '미설정';

  @override
  String patternSet(String label) {
    return '설정됨: $label';
  }

  @override
  String get japaneseHoliday => '일본 공휴일';

  @override
  String get patternOffLabel => 'OFF';

  @override
  String get settingsTitle => '설정';

  @override
  String get languageSection => '언어';

  @override
  String get languageSystem => '기기 설정 따르기';

  @override
  String get languageJapanese => '日本語';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKorean => '한국어';

  @override
  String get themeSection => '테마';

  @override
  String get themeSystem => '기기 설정 따르기';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get scheduleTitle => '일정표';

  @override
  String get scheduleTooltip => '일정표 열기';

  @override
  String get scheduleSheetName => '일정표';

  @override
  String get colDate => '날짜';

  @override
  String get colWeekday => '요일';

  @override
  String get colShift => '시프트';

  @override
  String get colAlarmTime => '알람';

  @override
  String get colHoliday => '공휴일';

  @override
  String get exportMenu => '보내기';

  @override
  String get exportExcel => 'Excel (.xlsx)';

  @override
  String get exportPdf => 'PDF';

  @override
  String get exportSuccess => '파일을 공유할 수 있습니다';

  @override
  String get exportFailed => '보내기에 실패했습니다';
}
