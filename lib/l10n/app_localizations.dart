import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('ko')
  ];

  /// No description provided for @appTitle.
  ///
  /// In ja, this message translates to:
  /// **'シフトアラーム'**
  String get appTitle;

  /// No description provided for @notificationAlarmTitle.
  ///
  /// In ja, this message translates to:
  /// **'アラーム'**
  String get notificationAlarmTitle;

  /// No description provided for @notificationChannelName.
  ///
  /// In ja, this message translates to:
  /// **'シフトアラーム'**
  String get notificationChannelName;

  /// No description provided for @notificationChannelDescription.
  ///
  /// In ja, this message translates to:
  /// **'シフト勤務者向けカレンダーアラーム'**
  String get notificationChannelDescription;

  /// No description provided for @patternEarly.
  ///
  /// In ja, this message translates to:
  /// **'早番'**
  String get patternEarly;

  /// No description provided for @patternNormal.
  ///
  /// In ja, this message translates to:
  /// **'通常'**
  String get patternNormal;

  /// No description provided for @patternLate.
  ///
  /// In ja, this message translates to:
  /// **'遅番'**
  String get patternLate;

  /// No description provided for @patternOff.
  ///
  /// In ja, this message translates to:
  /// **'休日'**
  String get patternOff;

  /// No description provided for @weekdayBulkTooltip.
  ///
  /// In ja, this message translates to:
  /// **'曜日一括設定'**
  String get weekdayBulkTooltip;

  /// No description provided for @weekdayBulkTitle.
  ///
  /// In ja, this message translates to:
  /// **'曜日別に一括設定'**
  String get weekdayBulkTitle;

  /// No description provided for @holidayAsSunday.
  ///
  /// In ja, this message translates to:
  /// **'祝日は日曜日と同じ扱いにする'**
  String get holidayAsSunday;

  /// No description provided for @weekdayMon.
  ///
  /// In ja, this message translates to:
  /// **'月'**
  String get weekdayMon;

  /// No description provided for @weekdayTue.
  ///
  /// In ja, this message translates to:
  /// **'火'**
  String get weekdayTue;

  /// No description provided for @weekdayWed.
  ///
  /// In ja, this message translates to:
  /// **'水'**
  String get weekdayWed;

  /// No description provided for @weekdayThu.
  ///
  /// In ja, this message translates to:
  /// **'木'**
  String get weekdayThu;

  /// No description provided for @weekdayFri.
  ///
  /// In ja, this message translates to:
  /// **'金'**
  String get weekdayFri;

  /// No description provided for @weekdaySat.
  ///
  /// In ja, this message translates to:
  /// **'土'**
  String get weekdaySat;

  /// No description provided for @weekdaySun.
  ///
  /// In ja, this message translates to:
  /// **'日'**
  String get weekdaySun;

  /// No description provided for @weekdayLabel.
  ///
  /// In ja, this message translates to:
  /// **'{day}曜日'**
  String weekdayLabel(String day);

  /// No description provided for @cancel.
  ///
  /// In ja, this message translates to:
  /// **'キャンセル'**
  String get cancel;

  /// No description provided for @apply.
  ///
  /// In ja, this message translates to:
  /// **'適用'**
  String get apply;

  /// No description provided for @notSet.
  ///
  /// In ja, this message translates to:
  /// **'未設定'**
  String get notSet;

  /// No description provided for @patternSet.
  ///
  /// In ja, this message translates to:
  /// **'設定中：{label}'**
  String patternSet(String label);

  /// No description provided for @japaneseHoliday.
  ///
  /// In ja, this message translates to:
  /// **'日本の祝日'**
  String get japaneseHoliday;

  /// No description provided for @patternOffLabel.
  ///
  /// In ja, this message translates to:
  /// **'OFF'**
  String get patternOffLabel;

  /// No description provided for @settingsTitle.
  ///
  /// In ja, this message translates to:
  /// **'設定'**
  String get settingsTitle;

  /// No description provided for @languageSection.
  ///
  /// In ja, this message translates to:
  /// **'言語'**
  String get languageSection;

  /// No description provided for @languageSystem.
  ///
  /// In ja, this message translates to:
  /// **'端末の設定に従う'**
  String get languageSystem;

  /// No description provided for @languageJapanese.
  ///
  /// In ja, this message translates to:
  /// **'日本語'**
  String get languageJapanese;

  /// No description provided for @languageEnglish.
  ///
  /// In ja, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageKorean.
  ///
  /// In ja, this message translates to:
  /// **'한국어'**
  String get languageKorean;

  /// No description provided for @themeSection.
  ///
  /// In ja, this message translates to:
  /// **'テーマ'**
  String get themeSection;

  /// No description provided for @themeSystem.
  ///
  /// In ja, this message translates to:
  /// **'端末の設定に従う'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ja, this message translates to:
  /// **'ライト'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ja, this message translates to:
  /// **'ダーク'**
  String get themeDark;

  /// No description provided for @scheduleTitle.
  ///
  /// In ja, this message translates to:
  /// **'日程表'**
  String get scheduleTitle;

  /// No description provided for @scheduleTooltip.
  ///
  /// In ja, this message translates to:
  /// **'日程表を開く'**
  String get scheduleTooltip;

  /// No description provided for @scheduleSheetName.
  ///
  /// In ja, this message translates to:
  /// **'日程表'**
  String get scheduleSheetName;

  /// No description provided for @colDate.
  ///
  /// In ja, this message translates to:
  /// **'日付'**
  String get colDate;

  /// No description provided for @colWeekday.
  ///
  /// In ja, this message translates to:
  /// **'曜日'**
  String get colWeekday;

  /// No description provided for @colShift.
  ///
  /// In ja, this message translates to:
  /// **'シフト'**
  String get colShift;

  /// No description provided for @colAlarmTime.
  ///
  /// In ja, this message translates to:
  /// **'アラーム'**
  String get colAlarmTime;

  /// No description provided for @colHoliday.
  ///
  /// In ja, this message translates to:
  /// **'祝日'**
  String get colHoliday;

  /// No description provided for @exportMenu.
  ///
  /// In ja, this message translates to:
  /// **'エクスポート'**
  String get exportMenu;

  /// No description provided for @exportExcel.
  ///
  /// In ja, this message translates to:
  /// **'Excel (.xlsx)'**
  String get exportExcel;

  /// No description provided for @exportPdf.
  ///
  /// In ja, this message translates to:
  /// **'PDF'**
  String get exportPdf;

  /// No description provided for @exportSuccess.
  ///
  /// In ja, this message translates to:
  /// **'ファイルを共有しました'**
  String get exportSuccess;

  /// No description provided for @exportFailed.
  ///
  /// In ja, this message translates to:
  /// **'エクスポートに失敗しました'**
  String get exportFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja', 'ko'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
