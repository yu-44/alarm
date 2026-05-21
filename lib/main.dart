import 'package:flutter/material.dart';
import 'package:shift_alarm_calendar/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';

import 'alarm_notification_service.dart';
import 'app_settings.dart';
import 'schedule_page.dart';
import 'settings_page.dart';
import 'shift_data.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AlarmNotificationService.initialize();
  final settings = await AppSettings.load();
  runApp(ShiftAlarmApp(initialSettings: settings));
}

class ShiftAlarmApp extends StatefulWidget {
  const ShiftAlarmApp({super.key, required this.initialSettings});

  final AppSettings initialSettings;

  @override
  State<ShiftAlarmApp> createState() => _ShiftAlarmAppState();
}

class _ShiftAlarmAppState extends State<ShiftAlarmApp> {
  late AppSettings _settings;

  @override
  void initState() {
    super.initState();
    _settings = widget.initialSettings;
  }

  Future<void> _updateSettings(AppSettings settings) async {
    await settings.save();
    setState(() => _settings = settings);
  }

  ThemeData _theme(Brightness brightness) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo, brightness: brightness),
      useMaterial3: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      locale: _settings.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      themeMode: _settings.themeMode,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      home: HomePage(
        key: ValueKey(_settings.language),
        settings: _settings,
        onSettingsChanged: _updateSettings,
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.settings,
    required this.onSettingsChanged,
  });

  final AppSettings settings;
  final ValueChanged<AppSettings> onSettingsChanged;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DateTime _focusedDay = DateTime.now();
  DateTime _selectedDay = DateTime.now();
  List<ShiftPattern> _patterns = [];
  Map<String, String> _dailyPatternMap = {};
  bool _holidayAsSunday = true;
  AlarmStore? _store;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final store = AlarmStore(prefs);
    setState(() {
      _store = store;
      _dailyPatternMap = store.loadDailyPatternMap();
      _holidayAsSunday = store.loadHolidayAsSunday();
    });
  }

  void _syncPatternsFromLocale() {
    if (_store == null) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      if (!_store!.hasSavedPatterns) {
        _patterns = _store!.loadPatterns(l10n);
      }
    });
  }

  Future<void> _openSettings() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (context) => SettingsPage(
          settings: widget.settings,
          onChanged: widget.onSettingsChanged,
        ),
      ),
    );
    _syncPatternsFromLocale();
  }

  Future<void> _openSchedule() async {
    if (_patterns.isEmpty) return;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (context) => SchedulePage(
          initialMonth: DateTime(_focusedDay.year, _focusedDay.month),
          patterns: _patterns,
        ),
      ),
    );
    await _load();
  }

  ShiftPattern? _patternForDay(DateTime date) =>
      patternForDay(date, _dailyPatternMap, _patterns);

  Future<void> _setPatternForDay(DateTime date, ShiftPattern pattern) async {
    if (_store == null) return;
    await updateDaySchedule(
      context: context,
      store: _store!,
      dailyPatternMap: _dailyPatternMap,
      date: date,
      pattern: pattern,
    );
    setState(() {});
  }

  List<String> _weekdayLabels(AppLocalizations l10n) {
    return [
      l10n.weekdayMon,
      l10n.weekdayTue,
      l10n.weekdayWed,
      l10n.weekdayThu,
      l10n.weekdayFri,
      l10n.weekdaySat,
      l10n.weekdaySun,
    ];
  }

  Future<void> _applyWeekdayBulk() async {
    final l10n = AppLocalizations.of(context)!;
    final selected = <int, ShiftPattern?>{};
    final labels = _weekdayLabels(l10n);

    await showDialog<void>(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setDialogState) {
          return AlertDialog(
            title: Text(l10n.weekdayBulkTitle),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SwitchListTile(
                    title: Text(l10n.holidayAsSunday),
                    value: _holidayAsSunday,
                    onChanged: (v) async {
                      setDialogState(() => _holidayAsSunday = v);
                      await _store?.saveHolidayAsSunday(v);
                    },
                  ),
                  const Divider(),
                  for (int i = 1; i <= 7; i++)
                    DropdownButtonFormField<ShiftPattern>(
                      decoration: InputDecoration(labelText: l10n.weekdayLabel(labels[i - 1])),
                      initialValue: selected[i],
                      items: _patterns
                          .map((p) => DropdownMenuItem(value: p, child: Text(_patternLabel(p))))
                          .toList(),
                      onChanged: (p) => setDialogState(() => selected[i] = p),
                    ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
              FilledButton(onPressed: () => Navigator.pop(context), child: Text(l10n.apply)),
            ],
          );
        });
      },
    );

    final start = DateTime(_focusedDay.year, _focusedDay.month, 1);
    final end = DateTime(_focusedDay.year, _focusedDay.month + 1, 0);
    for (var d = start; !d.isAfter(end); d = d.add(const Duration(days: 1))) {
      var weekday = d.weekday;
      if (_holidayAsSunday && isJapaneseHoliday(d)) weekday = DateTime.sunday;
      final pattern = selected[weekday];
      if (pattern != null) {
        await _setPatternForDay(d, pattern);
      }
    }
  }

  String _patternLabel(ShiftPattern p) {
    final l10n = AppLocalizations.of(context)!;
    return p.time == null
        ? '${p.name} / ${l10n.patternOffLabel}'
        : '${p.name} / ${p.time!.format(context)}';
  }

  String _formatSelectedDate(Locale locale) {
    return DateFormat.yMMMMEEEEd(locale.toString()).format(_selectedDay);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_store != null && _patterns.isEmpty) {
      _patterns = _store!.loadPatterns(l10n);
    }

    final selectedPattern = _patternForDay(_selectedDay);
    final locale = Localizations.localeOf(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            tooltip: l10n.scheduleTooltip,
            onPressed: _patterns.isEmpty ? null : _openSchedule,
            icon: const Icon(Icons.table_chart),
          ),
          IconButton(
            tooltip: l10n.weekdayBulkTooltip,
            onPressed: _patterns.isEmpty ? null : _applyWeekdayBulk,
            icon: const Icon(Icons.auto_awesome_motion),
          ),
          IconButton(
            tooltip: l10n.settingsTitle,
            onPressed: _openSettings,
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: _store == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                TableCalendar(
                  locale: locale.toString(),
                  firstDay: DateTime(DateTime.now().year - 1),
                  lastDay: DateTime(DateTime.now().year + 2),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(day, _selectedDay),
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  onPageChanged: (focusedDay) => _focusedDay = focusedDay,
                  calendarBuilders: CalendarBuilders(
                    markerBuilder: (context, day, events) {
                      final p = _patternForDay(day);
                      if (p == null) return null;
                      return Positioned(
                        bottom: 4,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(color: p.color, shape: BoxShape.circle),
                        ),
                      );
                    },
                    defaultBuilder: (context, day, focusedDay) {
                      if (isJapaneseHoliday(day)) {
                        return Center(
                          child: Text(
                            '${day.day}',
                            style: TextStyle(color: Theme.of(context).colorScheme.error),
                          ),
                        );
                      }
                      return null;
                    },
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(_formatSelectedDate(locale), style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(
                        selectedPattern == null
                            ? l10n.notSet
                            : l10n.patternSet(_patternLabel(selectedPattern)),
                      ),
                      if (isJapaneseHoliday(_selectedDay))
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            l10n.japaneseHoliday,
                            style: TextStyle(color: Theme.of(context).colorScheme.error),
                          ),
                        ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final p in _patterns)
                            FilledButton.tonal(
                              onPressed: () => _setPatternForDay(_selectedDay, p),
                              child: Text(_patternLabel(p)),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
