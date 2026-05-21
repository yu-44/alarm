import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shift_alarm_calendar/l10n/app_localizations.dart';
import 'package:shift_alarm_calendar/schedule_export_service.dart';
import 'package:shift_alarm_calendar/shift_data.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({
    super.key,
    required this.initialMonth,
    required this.patterns,
  });

  final DateTime initialMonth;
  final List<ShiftPattern> patterns;

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  late DateTime _month;
  AlarmStore? _store;
  Map<String, String> _dailyPatternMap = {};
  bool _exporting = false;

  @override
  void initState() {
    super.initState();
    _month = DateTime(widget.initialMonth.year, widget.initialMonth.month);
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final store = AlarmStore(prefs);
    setState(() {
      _store = store;
      _dailyPatternMap = Map<String, String>.from(store.loadDailyPatternMap());
    });
  }

  void _changeMonth(int delta) {
    setState(() {
      _month = DateTime(_month.year, _month.month + delta);
    });
  }

  List<DateTime> _daysInMonth() {
    final start = DateTime(_month.year, _month.month, 1);
    final end = DateTime(_month.year, _month.month + 1, 0);
    final days = <DateTime>[];
    for (var d = start; !d.isAfter(end); d = d.add(const Duration(days: 1))) {
      days.add(d);
    }
    return days;
  }

  Future<void> _export({required bool excel}) async {
    if (_store == null || _exporting) return;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    final rows = ScheduleExportService.buildRows(
      month: _month,
      dailyPatternMap: _dailyPatternMap,
      patterns: widget.patterns,
      locale: locale,
      l10n: l10n,
      context: context,
    );

    setState(() => _exporting = true);
    try {
      if (excel) {
        await ScheduleExportService.shareExcel(month: _month, rows: rows, l10n: l10n);
      } else {
        await ScheduleExportService.sharePdf(month: _month, rows: rows, l10n: l10n, locale: locale);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.exportSuccess)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.exportFailed)),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _onPatternChanged(DateTime date, ShiftPattern? pattern) async {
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context);
    final monthLabel = DateFormat.yMMMM(locale.toString()).format(_month);
    final weekdayFormat = DateFormat.E(locale.toString());
    final dateFormat = DateFormat.Md(locale.toString());

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scheduleTitle),
        actions: [
          if (_exporting)
            const Padding(
              padding: EdgeInsets.all(12),
              child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2)),
            )
          else
            PopupMenuButton<String>(
              tooltip: l10n.exportMenu,
              onSelected: (value) {
                if (value == 'excel') _export(excel: true);
                if (value == 'pdf') _export(excel: false);
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 'excel', child: Text(l10n.exportExcel)),
                PopupMenuItem(value: 'pdf', child: Text(l10n.exportPdf)),
              ],
            ),
        ],
      ),
      body: _store == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () => _changeMonth(-1),
                      ),
                      Expanded(
                        child: Text(monthLabel, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: () => _changeMonth(1),
                      ),
                    ],
                  ),
                ),
                Material(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    child: Row(
                      children: [
                        Expanded(flex: 2, child: Text(l10n.colDate, style: Theme.of(context).textTheme.labelLarge)),
                        Expanded(child: Text(l10n.colShift, style: Theme.of(context).textTheme.labelLarge)),
                        Expanded(child: Text(l10n.colAlarmTime, style: Theme.of(context).textTheme.labelLarge)),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    itemCount: _daysInMonth().length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final day = _daysInMonth()[index];
                      final pattern = patternForDay(day, _dailyPatternMap, widget.patterns);
                      final holiday = isJapaneseHoliday(day);

                      return ListTile(
                        dense: true,
                        leading: Container(
                          width: 4,
                          height: 40,
                          color: pattern?.color ?? Colors.transparent,
                        ),
                        title: Row(
                          children: [
                            Text(dateFormat.format(day)),
                            const SizedBox(width: 6),
                            Text(weekdayFormat.format(day), style: Theme.of(context).textTheme.bodySmall),
                            if (holiday) ...[
                              const SizedBox(width: 6),
                              Icon(Icons.celebration, size: 14, color: Theme.of(context).colorScheme.error),
                            ],
                          ],
                        ),
                        subtitle: holiday ? Text(l10n.japaneseHoliday, style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 11)) : null,
                        trailing: SizedBox(
                          width: 200,
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<ShiftPattern?>(
                              isExpanded: true,
                              value: pattern,
                              hint: Text(l10n.notSet),
                              items: [
                                DropdownMenuItem<ShiftPattern?>(
                                  value: null,
                                  child: Text(l10n.notSet),
                                ),
                                ...widget.patterns.map(
                                  (p) => DropdownMenuItem(
                                    value: p,
                                    child: Text('${p.name} · ${p.timeLabel(context)}'),
                                  ),
                                ),
                              ],
                              onChanged: (p) => _onPatternChanged(day, p),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
