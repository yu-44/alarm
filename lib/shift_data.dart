import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shift_alarm_calendar/l10n/app_localizations.dart';

import 'alarm_notification_service.dart';

const japaneseHolidays2026 = {
  '2026-01-01', '2026-01-12', '2026-02-11', '2026-02-23', '2026-03-20',
  '2026-04-29', '2026-05-03', '2026-05-04', '2026-05-05', '2026-05-06',
  '2026-07-20', '2026-08-11', '2026-09-21', '2026-09-22', '2026-09-23',
  '2026-10-12', '2026-11-03', '2026-11-23',
};

String dateKey(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

bool isJapaneseHoliday(DateTime date) => japaneseHolidays2026.contains(dateKey(date));

class ShiftPattern {
  final String name;
  final TimeOfDay? time;
  final Color color;

  const ShiftPattern({required this.name, required this.time, required this.color});

  bool get isOff => time == null;

  String timeLabel(BuildContext context) {
    if (time == null) return AppLocalizations.of(context)!.patternOffLabel;
    return time!.format(context);
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'hour': time?.hour,
        'minute': time?.minute,
        'color': color.toARGB32(),
      };

  static ShiftPattern fromJson(Map<String, dynamic> json) {
    final hour = json['hour'];
    final minute = json['minute'];
    return ShiftPattern(
      name: json['name'],
      time: hour == null ? null : TimeOfDay(hour: hour, minute: minute),
      color: Color(json['color'] as int),
    );
  }
}

class AlarmStore {
  static const _patternsKey = 'patterns';
  static const _dailyKey = 'daily_patterns';
  static const _holidaySundayKey = 'holiday_as_sunday';

  final SharedPreferences prefs;
  AlarmStore(this.prefs);

  bool get hasSavedPatterns => prefs.containsKey(_patternsKey);

  List<ShiftPattern> loadPatterns(AppLocalizations l10n) {
    final raw = prefs.getString(_patternsKey);
    if (raw == null) {
      return [
        ShiftPattern(name: l10n.patternEarly, time: const TimeOfDay(hour: 5, minute: 30), color: Colors.blue),
        ShiftPattern(name: l10n.patternNormal, time: const TimeOfDay(hour: 7, minute: 0), color: Colors.green),
        ShiftPattern(name: l10n.patternLate, time: const TimeOfDay(hour: 10, minute: 0), color: Colors.orange),
        ShiftPattern(name: l10n.patternOff, time: null, color: Colors.grey),
      ];
    }
    return (jsonDecode(raw) as List).map((e) => ShiftPattern.fromJson(e)).toList();
  }

  Future<void> savePatterns(List<ShiftPattern> patterns) async {
    await prefs.setString(_patternsKey, jsonEncode(patterns.map((e) => e.toJson()).toList()));
  }

  Map<String, String> loadDailyPatternMap() {
    final raw = prefs.getString(_dailyKey);
    if (raw == null) return {};
    return Map<String, String>.from(jsonDecode(raw));
  }

  Future<void> saveDailyPatternMap(Map<String, String> map) async {
    await prefs.setString(_dailyKey, jsonEncode(map));
  }

  bool loadHolidayAsSunday() => prefs.getBool(_holidaySundayKey) ?? true;

  Future<void> saveHolidayAsSunday(bool value) async {
    await prefs.setBool(_holidaySundayKey, value);
  }
}

ShiftPattern? patternForDay(
  DateTime date,
  Map<String, String> dailyPatternMap,
  List<ShiftPattern> patterns,
) {
  final name = dailyPatternMap[dateKey(date)];
  if (name == null) return null;
  return patterns.where((p) => p.name == name).firstOrNull;
}

Future<void> updateDaySchedule({
  required BuildContext context,
  required AlarmStore store,
  required Map<String, String> dailyPatternMap,
  required DateTime date,
  required ShiftPattern? pattern,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final key = dateKey(date);

  if (pattern == null) {
    dailyPatternMap.remove(key);
  } else {
    dailyPatternMap[key] = pattern.name;
  }
  await store.saveDailyPatternMap(dailyPatternMap);

  if (pattern == null || pattern.time == null) {
    await AlarmNotificationService.cancelAlarm(date);
  } else {
    await AlarmNotificationService.scheduleAlarm(
      date,
      pattern.time!,
      '${pattern.name} ${pattern.time!.format(context)}',
      alarmTitle: l10n.notificationAlarmTitle,
      channelName: l10n.notificationChannelName,
      channelDescription: l10n.notificationChannelDescription,
    );
  }
}

extension FirstOrNullExtension<E> on Iterable<E> {
  E? get firstOrNull => isEmpty ? null : first;
}
