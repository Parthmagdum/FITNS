import 'dart:math' as math;

import 'dates.dart';

/// How strong a habit is, 0 to 1, the way Loop Habit Tracker scores it: each
/// day the score moves a little towards 1 if it was done and towards 0 if
/// not. One missed day barely dents a long habit; weeks of misses wear it
/// away; a fresh start climbs steadily. Fairer than a streak, which one
/// bad day resets to zero.
///
/// [timesPerDay] is how often it's meant to happen: 1 for every day, 3/7
/// for three times a week — a less frequent habit moves more slowly, so
/// rest days don't count against it.
typedef HabitScore = ({
  /// Today's strength, 0–1.
  double strength,

  /// The strength 30 days ago, for "up 12% this month".
  double monthAgo,

  /// One value a week for the last [weeks] weeks, oldest first.
  List<double> weekly,
});

HabitScore habitStrength(
  Set<String> doneDays,
  DateTime today, {
  double timesPerDay = 1,
  int weeks = 12,
}) {
  final multiplier = math.pow(0.5, math.sqrt(timesPerDay) / 13).toDouble();
  final end = startOfDay(today);
  // From the first day it was done (nothing before counts against it), at
  // most two years back.
  final sorted = doneDays.toList()..sort();
  final earliest = end.subtract(const Duration(days: 730));
  var day = sorted.isEmpty
      ? end
      : DateTime.parse(sorted.first).isBefore(earliest)
      ? earliest
      : DateTime.parse(sorted.first);
  day = startOfDay(day);
  final monthAgoDay = end.subtract(const Duration(days: 30));
  final weekly = <double>[];
  final firstWeekly = end.subtract(Duration(days: 7 * (weeks - 1)));
  var score = 0.0, monthAgo = 0.0;
  // A habit for some days a week is on track while the last 7 days hold
  // enough of it: rest days don't pull it down.
  final perWeek = timesPerDay * 7;
  final recent = <bool>[];
  while (!day.isAfter(end)) {
    final done = doneDays.contains(dayKey(day));
    recent.add(done);
    if (recent.length > 7) recent.removeAt(0);
    final value = timesPerDay >= 1
        ? (done ? 1.0 : 0.0)
        : math.min(1.0, recent.where((d) => d).length / perWeek);
    score = score * multiplier + value * (1 - multiplier);
    if (!day.isAfter(monthAgoDay)) monthAgo = score;
    if (!day.isBefore(firstWeekly) && end.difference(day).inDays % 7 == 0) {
      weekly.add(score);
    }
    day = DateTime(day.year, day.month, day.day + 1);
  }
  while (weekly.length < weeks) {
    weekly.insert(0, 0);
  }
  return (strength: score.clamp(0, 1), monthAgo: monthAgo, weekly: weekly);
}
