import 'dart:convert';

import 'package:flutter/services.dart';

import '../../data/database.dart';
import '../dates.dart';
import '../motivation/motivation.dart';

/// One reminder: daily at [minute] past midnight, weekly on [weekday]
/// (1 = Monday … 7 = Sunday) — or just once, at [at], when that is set.
typedef ReminderSpec = ({
  int id,
  String title,
  String text,
  int minute,
  int? weekday,
  DateTime? at,
});

/// The choices for how often the water reminder repeats, in minutes.
const waterIntervals = [30, 45, 60, 90, 120, 180, 240];

/// The minutes after midnight a water reminder goes off: every
/// [interval] from [start] to [end], both included when they line up. An
/// [end] before [start] runs past midnight. At most one a quarter-hour,
/// so a mistyped setting can't flood the phone.
List<int> waterReminderTimes({
  required int start,
  required int end,
  required int interval,
}) {
  final step = interval < 15 ? 15 : interval;
  final span = end >= start ? end - start : end + 24 * 60 - start;
  return [for (var m = 0; m <= span; m += step) (start + m) % (24 * 60)];
}

/// "Every 2 hours", "Every 45 minutes", "Every 1½ hours".
String waterIntervalLabel(int minutes) {
  if (minutes < 60) return 'Every $minutes minutes';
  if (minutes == 60) return 'Every hour';
  final hours = minutes ~/ 60;
  final half = minutes % 60 == 30;
  if (minutes % 60 == 0) return 'Every $hours hours';
  return half ? 'Every $hours½ hours' : 'Every $minutes minutes';
}

/// When the meal reminders go off, minutes after midnight: ids 500–502.
const mealReminderTimes = {
  Meal.breakfast: 8 * 60 + 30,
  Meal.lunch: 13 * 60,
  Meal.dinner: 20 * 60,
};

/// What's done today, so a reminder for it stays quiet: the meals logged
/// and whether there was a workout. Water knows its own total.
typedef DoneToday = ({DateTime day, Set<Meal> meals, bool trained});

/// Every reminder [settings] asks for. Ids are stable per slot, so a sync
/// replaces exactly what was there.
List<ReminderSpec> remindersFor(SettingRow settings) => [
  if (settings.workoutReminderMinute case final minute?)
    for (var day = 1; day <= 7; day++)
      if (settings.workoutReminderDays & (1 << (day - 1)) != 0)
        (
          id: 100 + day,
          // A different nudge each day, for the goal.
          title: workoutNudge(settings.weightGoal, day).title,
          text: workoutNudge(settings.weightGoal, day).text,
          minute: minute,
          weekday: day,
          at: null,
        ),
  if (settings.waterReminders)
    for (final (i, minute) in waterReminderTimes(
      start: settings.waterStartMinute,
      end: settings.waterEndMinute,
      interval: settings.waterIntervalMinutes,
    ).indexed)
      (
        id: 1000 + i,
        title: 'Drink some water',
        text: 'A glass now keeps you on pace for your goal.',
        minute: minute,
        weekday: null,
        at: null,
      ),
  if (settings.mealReminders)
    for (final MapEntry(key: meal, value: minute) in mealReminderTimes.entries)
      (
        id: 500 + meal.index,
        title: 'Log your ${meal.label.toLowerCase()}',
        text: "Two taps now, and today's calories stay right.",
        minute: minute,
        weekday: null,
        at: null,
      ),
  if (settings.weighInReminderMinute case final minute?)
    (
      id: 300,
      title: 'Weekly weigh-in',
      text: 'Step on the scale before breakfast — it keeps your plan on track.',
      minute: minute,
      weekday: settings.weighInReminderWeekday,
      at: null,
    ),
  if (settings.bedtimeReminderMinute case final minute?)
    (
      id: 400,
      title: 'Time to wind down',
      text: 'Screens off soon: a good night is part of the training.',
      minute: minute,
      weekday: null,
      at: null,
    ),
  if (settings.photoReminderMinute case final minute?)
    (
      id: 700,
      title: 'Progress photo time 📸',
      text: 'Front, side and back — a minute, and one more frame of your video.',
      minute: minute,
      weekday: null,
      at: null,
    ),
  // The fast running now is done: once, at its end.
  if (settings.fastStartedAt case final start?)
    (
      id: 600,
      title: 'Fast complete 🎉',
      text: '${settings.fastHours} hours done. End it in FITNS when you eat.',
      minute: 0,
      weekday: null,
      at: start.add(Duration(hours: settings.fastHours)),
    ),
];

/// The Dart end of `Reminders.kt`. Android keeps the schedule (and restores
/// it after a reboot); this only hands over the full list. Channel name must
/// match `MainActivity.kt`. A no-op off Android.
class Reminders {
  const Reminders();

  static const _channel = MethodChannel('fitns/reminders');

  Future<void> sync(List<ReminderSpec> reminders) async {
    try {
      await _channel.invokeMethod(
        'sync',
        jsonEncode([
          for (final r in reminders)
            {
              'id': r.id,
              'title': r.title,
              'text': r.text,
              'hour': r.minute ~/ 60,
              'minute': r.minute % 60,
              'weekday': r.weekday,
              'at': r.at?.millisecondsSinceEpoch,
            },
        ]),
      );
    } on MissingPluginException {
      // Not on Android.
    } on PlatformException {
      // A reminder that can't be set isn't worth an error on screen.
    }
  }

  /// Tells Android what's done today, so those reminders skip.
  Future<void> done(DoneToday d) async {
    try {
      await _channel.invokeMethod('done', {
        'day': dayKey(d.day),
        'meals': [for (final m in d.meals) m.name],
        'trained': d.trained,
      });
    } on MissingPluginException {
      // Not on Android.
    } on PlatformException {
      // A reminder too many is no harm.
    }
  }
}
