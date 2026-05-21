import 'dart:io';

import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shift_alarm_calendar/l10n/app_localizations.dart';
import 'package:shift_alarm_calendar/shift_data.dart';

class ScheduleExportRow {
  ScheduleExportRow({
    required this.date,
    required this.weekday,
    required this.shiftName,
    required this.alarmTime,
    required this.holidayLabel,
  });

  final DateTime date;
  final String weekday;
  final String shiftName;
  final String alarmTime;
  final String holidayLabel;
}

class ScheduleExportService {
  static List<ScheduleExportRow> buildRows({
    required DateTime month,
    required Map<String, String> dailyPatternMap,
    required List<ShiftPattern> patterns,
    required Locale locale,
    required AppLocalizations l10n,
    required BuildContext context,
  }) {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 0);
    final weekdayFormat = DateFormat.E(locale.toString());
    final rows = <ScheduleExportRow>[];

    for (var d = start; !d.isAfter(end); d = d.add(const Duration(days: 1))) {
      final pattern = patternForDay(d, dailyPatternMap, patterns);
      rows.add(
        ScheduleExportRow(
          date: d,
          weekday: weekdayFormat.format(d),
          shiftName: pattern?.name ?? l10n.notSet,
          alarmTime: pattern?.timeLabel(context) ?? '—',
          holidayLabel: isJapaneseHoliday(d) ? l10n.japaneseHoliday : '—',
        ),
      );
    }
    return rows;
  }

  static String _fileStem(DateTime month) =>
      'shift_schedule_${month.year}_${month.month.toString().padLeft(2, '0')}';

  static Future<void> shareExcel({
    required DateTime month,
    required List<ScheduleExportRow> rows,
    required AppLocalizations l10n,
  }) async {
    final excel = Excel.createExcel();
    final sheet = excel.sheets.values.first;
    excel.rename(excel.sheets.keys.first, l10n.scheduleSheetName);

    sheet.appendRow([
      TextCellValue(l10n.colDate),
      TextCellValue(l10n.colWeekday),
      TextCellValue(l10n.colShift),
      TextCellValue(l10n.colAlarmTime),
      TextCellValue(l10n.colHoliday),
    ]);

    final dateFormat = DateFormat('yyyy-MM-dd');
    for (final row in rows) {
      sheet.appendRow([
        TextCellValue(dateFormat.format(row.date)),
        TextCellValue(row.weekday),
        TextCellValue(row.shiftName),
        TextCellValue(row.alarmTime),
        TextCellValue(row.holidayLabel),
      ]);
    }

    final bytes = excel.save();
    if (bytes == null) throw Exception('Excel encode failed');

    final dir = await getTemporaryDirectory();
    final path = '${dir.path}/${_fileStem(month)}.xlsx';
    await File(path).writeAsBytes(bytes);
    await Share.shareXFiles([XFile(path)], subject: l10n.scheduleTitle);
  }

  static Future<void> sharePdf({
    required DateTime month,
    required List<ScheduleExportRow> rows,
    required AppLocalizations l10n,
    required Locale locale,
  }) async {
    final font = await PdfGoogleFonts.notoSansRegular();
    final fontBold = await PdfGoogleFonts.notoSansBold();
    final dateFormat = DateFormat.yMMMM(locale.toString());
    final dayFormat = DateFormat('yyyy-MM-dd');

    final headers = [
      l10n.colDate,
      l10n.colWeekday,
      l10n.colShift,
      l10n.colAlarmTime,
      l10n.colHoliday,
    ];

    final data = rows
        .map(
          (r) => [
            dayFormat.format(r.date),
            r.weekday,
            r.shiftName,
            r.alarmTime,
            r.holidayLabel,
          ],
        )
        .toList();

    final doc = pw.Document();
    doc.addPage(
      pw.MultiPage(
        theme: pw.ThemeData.withFont(base: font, bold: fontBold),
        build: (context) => [
          pw.Text(l10n.scheduleTitle, style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 4),
          pw.Text(dateFormat.format(month)),
          pw.SizedBox(height: 12),
          pw.TableHelper.fromTextArray(
            headers: headers,
            data: data,
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            cellAlignment: pw.Alignment.centerLeft,
            border: const pw.TableBorder(left: pw.BorderSide(), right: pw.BorderSide(), top: pw.BorderSide(), bottom: pw.BorderSide(), horizontalInside: pw.BorderSide(), verticalInside: pw.BorderSide()),
          ),
        ],
      ),
    );

    final bytes = await doc.save();
    final dir = await getTemporaryDirectory();
    final path = '${dir.path}/${_fileStem(month)}.pdf';
    await File(path).writeAsBytes(bytes);
    await Share.shareXFiles([XFile(path)], subject: l10n.scheduleTitle);
  }
}
