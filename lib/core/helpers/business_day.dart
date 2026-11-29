import 'package:flutter/material.dart';

const defaultDayStart = TimeOfDay(hour: 12, minute: 0);

/// Never throws. Bad or missing data falls back to the default.
TimeOfDay parseDayStart(String? raw) {
  final parts = raw?.split(':');
  if (parts == null || parts.length != 2) return defaultDayStart;
  final h = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
    return defaultDayStart;
  }
  return TimeOfDay(hour: h, minute: m);
}

String formatDayStart(TimeOfDay t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

DateTime businessDateFor(DateTime now, TimeOfDay start) {
  final startToday = DateTime(
    now.year,
    now.month,
    now.day,
    start.hour,
    start.minute,
  );
  return now.isBefore(startToday)
      ? DateTime(now.year, now.month, now.day - 1)
      : DateTime(now.year, now.month, now.day);
}

/// The next moment the business date changes.
DateTime nextBoundary(DateTime now, TimeOfDay start) {
  final startToday = DateTime(
    now.year,
    now.month,
    now.day,
    start.hour,
    start.minute,
  );
  return startToday.isAfter(now)
      ? startToday
      : DateTime(now.year, now.month, now.day + 1, start.hour, start.minute);
}
