import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/notifications/reminders.dart';
import '../../data/database.dart';
import '../../data/providers.dart';

const _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

String _time(BuildContext context, int minute) =>
    TimeOfDay(hour: minute ~/ 60, minute: minute % 60).format(context);

/// The reminders card in Settings: train, drink water, weigh in, go to bed.
class ReminderTiles extends ConsumerWidget {
  const ReminderTiles({super.key, required this.settings});

  final SettingRow settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.read(dbProvider);
    Future<void> save(SettingsCompanion c) => db.updateSettings(c);

    /// Turning a reminder on is the moment to ask for notifications.
    Future<void> askToNotify() =>
        ref.read(restAlertsProvider).requestNotifications();

    Future<int?> pickTime(int initial) async {
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: initial ~/ 60, minute: initial % 60),
      );
      return t == null ? null : t.hour * 60 + t.minute;
    }

    final workout = settings.workoutReminderMinute;
    final weighIn = settings.weighInReminderMinute;
    final bedtime = settings.bedtimeReminderMinute;
    final dayMask = settings.workoutReminderDays;

    return Card(
      child: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.fitness_center),
            title: const Text('Workout reminder'),
            subtitle: Text(
              workout == null
                  ? 'Off'
                  : '${_time(context, workout)} · '
                        '${dayMask == 0x7f ? 'every day' : [for (var i = 0; i < 7; i++)
                                if (dayMask & (1 << i) != 0) _days[i]].join(', ')}',
            ),
            value: workout != null,
            onChanged: (on) async {
              if (on) await askToNotify();
              await save(
                SettingsCompanion(
                  workoutReminderMinute: Value(on ? 18 * 60 : null),
                ),
              );
            },
          ),
          if (workout != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton.icon(
                    onPressed: () async {
                      final m = await pickTime(workout);
                      if (m != null) {
                        await save(
                          SettingsCompanion(workoutReminderMinute: Value(m)),
                        );
                      }
                    },
                    icon: const Icon(Icons.schedule),
                    label: Text('At ${_time(context, workout)}'),
                  ),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (var i = 0; i < 7; i++)
                        FilterChip(
                          label: Text(_days[i]),
                          selected: dayMask & (1 << i) != 0,
                          onSelected: (on) => save(
                            SettingsCompanion(
                              workoutReminderDays: Value(
                                on ? dayMask | (1 << i) : dayMask & ~(1 << i),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          WaterReminderTiles(settings: settings),
          SwitchListTile(
            key: const Key('meal-reminders'),
            secondary: const Icon(Icons.restaurant_outlined),
            title: const Text('Meal reminders'),
            subtitle: Text(
              settings.mealReminders
                  ? [
                      for (final MapEntry(key: meal, value: minute)
                          in mealReminderTimes.entries)
                        '${meal.label} ${_time(context, minute)}',
                    ].join(' · ')
                  : 'Off — a nudge to log breakfast, lunch and dinner',
            ),
            value: settings.mealReminders,
            onChanged: (on) async {
              if (on) await askToNotify();
              await save(SettingsCompanion(mealReminders: Value(on)));
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.monitor_weight_outlined),
            title: const Text('Weekly weigh-in'),
            subtitle: Text(
              weighIn == null
                  ? 'Off'
                  : '${_weekdays[settings.weighInReminderWeekday - 1]}s at '
                        '${_time(context, weighIn)}',
            ),
            value: weighIn != null,
            onChanged: (on) async {
              if (on) await askToNotify();
              await save(
                SettingsCompanion(
                  weighInReminderMinute: Value(on ? 7 * 60 + 30 : null),
                ),
              );
            },
          ),
          if (weighIn != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Row(
                children: [
                  DropdownButton<int>(
                    value: settings.weighInReminderWeekday,
                    items: [
                      for (var d = 1; d <= 7; d++)
                        DropdownMenuItem(
                          value: d,
                          child: Text(_weekdays[d - 1]),
                        ),
                    ],
                    onChanged: (d) => d == null
                        ? null
                        : save(
                            SettingsCompanion(weighInReminderWeekday: Value(d)),
                          ),
                  ),
                  const SizedBox(width: 12),
                  TextButton.icon(
                    onPressed: () async {
                      final m = await pickTime(weighIn);
                      if (m != null) {
                        await save(
                          SettingsCompanion(weighInReminderMinute: Value(m)),
                        );
                      }
                    },
                    icon: const Icon(Icons.schedule),
                    label: Text(_time(context, weighIn)),
                  ),
                ],
              ),
            ),
          SwitchListTile(
            secondary: const Icon(Icons.bedtime_outlined),
            title: const Text('Bedtime reminder'),
            subtitle: Text(
              bedtime == null
                  ? 'Off'
                  : 'Every night at ${_time(context, bedtime)}',
            ),
            value: bedtime != null,
            onChanged: (on) async {
              if (on) await askToNotify();
              await save(
                SettingsCompanion(
                  bedtimeReminderMinute: Value(on ? 22 * 60 + 30 : null),
                ),
              );
            },
          ),
          if (bedtime != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: () async {
                    final m = await pickTime(bedtime);
                    if (m != null) {
                      await save(
                        SettingsCompanion(bedtimeReminderMinute: Value(m)),
                      );
                    }
                  },
                  icon: const Icon(Icons.schedule),
                  label: Text('At ${_time(context, bedtime)}'),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The simple way: one switch for a workout, water and meal reminders,
/// in the notification bar — each skipped once it's done that day.
class DailyRemindersSwitch extends ConsumerWidget {
  const DailyRemindersSwitch({super.key, required this.settings});

  final SettingRow settings;

  static bool allOn(SettingRow s) =>
      s.workoutReminderMinute != null && s.waterReminders && s.mealReminders;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = allOn(settings);
    return SwitchListTile(
      key: const Key('daily-reminders'),
      secondary: const Icon(Icons.notifications_active_outlined),
      title: const Text('Daily reminders'),
      subtitle: Text(
        on
            ? 'On: train, drink water and log meals. Each one stays quiet '
                  "once it's done that day."
            : 'One switch: reminders to train, drink water and log your '
                  'meals, in the notification bar.',
      ),
      value: on,
      onChanged: (value) async {
        if (value) await ref.read(restAlertsProvider).requestNotifications();
        await ref
            .read(dbProvider)
            .updateSettings(
              SettingsCompanion(
                workoutReminderMinute: Value(
                  value ? settings.workoutReminderMinute ?? 18 * 60 : null,
                ),
                waterReminders: Value(value),
                mealReminders: Value(value),
              ),
            );
      },
    );
  }
}

/// Water reminders: on or off, how often and between when — plus the water
/// tracker in the notification bar. In Settings and on the Water page.
class WaterReminderTiles extends ConsumerWidget {
  const WaterReminderTiles({super.key, required this.settings});

  final SettingRow settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final db = ref.read(dbProvider);
    Future<void> save(SettingsCompanion c) => db.updateSettings(c);
    Future<void> askToNotify() =>
        ref.read(restAlertsProvider).requestNotifications();

    Future<int?> pickTime(int initial) async {
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: initial ~/ 60, minute: initial % 60),
      );
      return t == null ? null : t.hour * 60 + t.minute;
    }

    return Column(
      children: [
        SwitchListTile(
          secondary: const Icon(Icons.water_drop_outlined),
          title: const Text('Water reminders'),
          subtitle: Text(
            settings.waterReminders
                ? '${waterIntervalLabel(settings.waterIntervalMinutes)}, '
                      '${_time(context, settings.waterStartMinute)} to '
                      '${_time(context, settings.waterEndMinute)}'
                : 'Off',
          ),
          value: settings.waterReminders,
          onChanged: (on) async {
            if (on) await askToNotify();
            await save(SettingsCompanion(waterReminders: Value(on)));
          },
        ),
        if (settings.waterReminders)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                DropdownButton<int>(
                  value: waterIntervals.contains(settings.waterIntervalMinutes)
                      ? settings.waterIntervalMinutes
                      : 120,
                  items: [
                    for (final m in waterIntervals)
                      DropdownMenuItem(
                        value: m,
                        child: Text(waterIntervalLabel(m)),
                      ),
                  ],
                  onChanged: (m) => m == null
                      ? null
                      : save(SettingsCompanion(waterIntervalMinutes: Value(m))),
                ),
                TextButton.icon(
                  onPressed: () async {
                    final m = await pickTime(settings.waterStartMinute);
                    if (m != null) {
                      await save(SettingsCompanion(waterStartMinute: Value(m)));
                    }
                  },
                  icon: const Icon(Icons.wb_sunny_outlined),
                  label: Text(
                    'From ${_time(context, settings.waterStartMinute)}',
                  ),
                ),
                TextButton.icon(
                  onPressed: () async {
                    final m = await pickTime(settings.waterEndMinute);
                    if (m != null) {
                      await save(SettingsCompanion(waterEndMinute: Value(m)));
                    }
                  },
                  icon: const Icon(Icons.nights_stay_outlined),
                  label: Text(
                    'Until ${_time(context, settings.waterEndMinute)}',
                  ),
                ),
              ],
            ),
          ),
        SwitchListTile(
          secondary: const Icon(Icons.notifications_active_outlined),
          title: const Text('Show in notification bar'),
          subtitle: const Text(
            "Today's water and the next reminder, with buttons to log a "
            'drink or edit reminders',
          ),
          value: settings.waterInNotificationBar,
          onChanged: (on) async {
            if (on) await askToNotify();
            await save(SettingsCompanion(waterInNotificationBar: Value(on)));
          },
        ),
      ],
    );
  }
}
