import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/energy.dart';
import '../../core/notifications/rest_alerts.dart';
import '../../core/platform/health_connect.dart';
import '../../core/sleep/auto_sleep.dart';
import '../../core/steps/auto_detect.dart';
import '../../core/steps/step_sensor.dart';
import '../../core/units.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../backup/backup_actions.dart';
import '../cycling/ride_shortcuts.dart';
import '../heart/heart_rate.dart';
import '../steps/steps_card.dart';
import '../workouts/set_format.dart';
import 'health_connect_tile.dart';
import 'reminder_tiles.dart';
import 'settings_dialogs.dart';

/// One page of Settings: a back arrow, its title and its tiles.
class SettingsSubpage extends StatelessWidget {
  const SettingsSubpage({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: ListView(
      padding: EdgeInsets.fromLTRB(
        16,
        4,
        16,
        32 + MediaQuery.paddingOf(context).bottom,
      ),
      children: children,
    ),
  );
}

/// The settings row, and what's needed to save one. Null until loaded.
typedef _Ctx = ({
  SettingRow settings,
  Future<void> Function(SettingsCompanion) save,
});

_Ctx? _ctx(WidgetRef ref) {
  final settings = ref.watch(settingsProvider).valueOrNull;
  if (settings == null) return null;
  return (settings: settings, save: ref.read(dbProvider).updateSettings);
}

const _loading = Scaffold(body: Center(child: CircularProgressIndicator()));

/// Settings → You: units, height, cycle tracking.
class YouSettingsScreen extends ConsumerWidget {
  const YouSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = _ctx(ref);
    if (c == null) return _loading;
    final (:settings, :save) = c;
    return SettingsSubpage(
      title: 'You',
      children: [
        const SectionLabel('Units'),
        SegmentedButton<UnitSystem>(
          showSelectedIcon: false,
          segments: [
            for (final u in UnitSystem.values)
              ButtonSegment(
                value: u,
                label: Text('${u.label} (${u.massUnit}, ${u.lengthUnit})'),
              ),
          ],
          selected: {settings.unitSystem},
          onSelectionChanged: (s) =>
              save(SettingsCompanion(unitSystem: Value(s.first))),
        ),
        const SizedBox(height: 12),
        SegmentedButton<EnergyUnit>(
          key: const Key('energy-unit'),
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(
              value: EnergyUnit.kcal,
              label: Text('Calories (kcal)'),
            ),
            ButtonSegment(value: EnergyUnit.kj, label: Text('Kilojoules (kJ)')),
          ],
          selected: {EnergyUnit.fromName(settings.energyUnit)},
          onSelectionChanged: (s) {
            setEnergyUnit(s.first);
            save(SettingsCompanion(energyUnit: Value(s.first.name)));
          },
        ),
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            'How food and burned energy are shown. Goals and foods are typed '
            'in kcal either way.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        const SectionLabel('Body'),
        Card(
          child: ListTile(
            leading: const Icon(Icons.height),
            title: const Text('Height'),
            subtitle: Text(
              settings.heightMm == null
                  ? 'Not set — needed for BMI'
                  : formatHeight(settings.heightMm!, settings.unitSystem),
            ),
            onTap: () => editHeight(context, ref),
          ),
        ),
        Card(
          child: SwitchListTile(
            secondary: const Icon(Icons.water_drop_outlined),
            title: const Text('Cycle tracking'),
            subtitle: const Text(
              'Phase notes for training and food on Today, and a weekly '
              'check-in that allows for water retention. Kept only on this '
              'phone.',
            ),
            value: settings.cycleTracking,
            onChanged: (on) =>
                save(SettingsCompanion(cycleTracking: Value(on))),
          ),
        ),
      ],
    );
  }
}

/// Settings → Steps & activity.
class ActivitySettingsScreen extends ConsumerWidget {
  const ActivitySettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = _ctx(ref);
    if (c == null) return _loading;
    final (:settings, :save) = c;
    final stepStatus = ref.watch(stepStatusProvider);
    return SettingsSubpage(
      title: 'Steps & activity',
      children: [
        const SectionLabel('Steps'),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.flag_outlined),
                title: const Text('Daily step goal'),
                subtitle: Text(
                  '${NumberFormat('#,##0').format(settings.dailyStepGoal)} steps',
                ),
                onTap: () => editStepGoal(context, ref),
              ),
              ListTile(
                leading: const Icon(Icons.directions_walk),
                title: const Text('Step counting'),
                subtitle: Text(switch (stepStatus) {
                  StepSensorStatus.granted => 'On',
                  StepSensorStatus.denied => 'Off — needs permission',
                  StepSensorStatus.unavailable =>
                    'No step counter on this phone',
                  null => 'Checking…',
                }),
                trailing: stepStatus == StepSensorStatus.denied
                    ? TextButton(
                        onPressed: () => enableStepCounting(context, ref),
                        child: const Text('Turn on'),
                      )
                    : null,
              ),
              if (stepStatus == StepSensorStatus.granted)
                SwitchListTile(
                  secondary: const Icon(Icons.all_inclusive),
                  title: const Text('Count all day'),
                  subtitle: const Text(
                    'Keeps counting with FITNS closed. Shows a silent '
                    'notification while it does.',
                  ),
                  value: settings.allDaySteps,
                  onChanged: (on) async {
                    await save(SettingsCompanion(allDaySteps: Value(on)));
                    await syncStepTracking(ref);
                  },
                ),
              const StepBatteryNotice(card: false),
            ],
          ),
        ),
        const SectionLabel('Detect automatically'),
        const AutoDetectCard(),
      ],
    );
  }
}

/// Settings → Steps & activity → Detect automatically: walks, runs, bike
/// rides and sleep that log themselves, each on or off.
class AutoDetectCard extends ConsumerWidget {
  const AutoDetectCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = _ctx(ref);
    final state = ref.watch(autoDetectProvider).valueOrNull;
    if (c == null || state == null) {
      return const Card(child: LinearProgressIndicator());
    }
    final (:settings, :save) = c;
    final bridge = ref.read(autoDetectBridgeProvider);
    Future<void> set(AutoDetectKind kind, bool on) async {
      await bridge.set(kind, on);
      ref.invalidate(autoDetectProvider);
    }

    final works = state.service;
    final tracking = ref.watch(sleepTrackingProvider).valueOrNull;
    return Card(
      child: Column(
        children: [
          if (!works)
            ListTile(
              key: const Key('auto-detect-needs-all-day'),
              leading: const Icon(Icons.info_outline),
              title: const Text('Needs step counting all day'),
              subtitle: const Text(
                'Walks, runs and rides are noticed by the step counter '
                'running in the background. Turn on Step counting and Count '
                'all day above.',
              ),
            ),
          SwitchListTile(
            key: const Key('auto-walk'),
            secondary: const Icon(Icons.nordic_walking),
            title: const Text('Walks'),
            subtitle: const Text('10 minutes or more at a walking pace'),
            value: state.walk,
            onChanged: (on) => set(AutoDetectKind.walk, on),
          ),
          SwitchListTile(
            key: const Key('auto-run'),
            secondary: const Icon(Icons.directions_run),
            title: const Text('Runs'),
            subtitle: const Text('5 minutes or more at a running pace'),
            value: state.run,
            onChanged: (on) => set(AutoDetectKind.run, on),
          ),
          SwitchListTile(
            key: const Key('auto-cycle'),
            secondary: const Icon(Icons.directions_bike),
            title: const Text('Bike rides'),
            subtitle: Text(
              state.accelerometer
                  ? 'Pedalling for 5 minutes or more, phone in a trouser '
                        'pocket. No GPS: distance comes from pedal turns.'
                  : 'This phone has no motion sensor for it',
            ),
            value: state.cycle && state.accelerometer,
            onChanged: state.accelerometer
                ? (on) => set(AutoDetectKind.cycle, on)
                : null,
          ),
          SwitchListTile(
            key: const Key('auto-detect-sleep'),
            secondary: const Icon(Icons.bedtime_outlined),
            title: const Text('Sleep'),
            subtitle: Text(
              settings.autoSleep && tracking != null && !tracking.works
                  ? 'Needs Usage access: Settings → Sleep'
                  : 'The phone left locked overnight',
            ),
            value: settings.autoSleep,
            onChanged: (on) => save(SettingsCompanion(autoSleep: Value(on))),
          ),
          const ListTile(
            dense: true,
            leading: Icon(Icons.notifications_none),
            title: Text(
              'A quiet notification says when one is logged. It\'s on Today '
              'for a day, where you can take it out if it wasn\'t a workout.',
            ),
          ),
        ],
      ),
    );
  }
}

/// Settings → Sleep: sleep that logs itself, on or off at any time (the
/// sleep card on Today has the same switch).
class SleepSettingsScreen extends ConsumerWidget {
  const SleepSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = _ctx(ref);
    if (c == null) return _loading;
    final (:settings, :save) = c;
    final tracking = ref.watch(sleepTrackingProvider).valueOrNull;
    return SettingsSubpage(
      title: 'Sleep',
      children: [
        const SectionLabel('Sleep tracking'),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                key: const Key('auto-sleep'),
                secondary: const Icon(Icons.bedtime_outlined),
                title: const Text('Track sleep automatically'),
                subtitle: const Text(
                  'Phone off or locked at night until you unlock it in the '
                  'morning is logged as sleep. A quick look at night still '
                  'counts as one night.',
                ),
                value: settings.autoSleep,
                onChanged: (on) =>
                    save(SettingsCompanion(autoSleep: Value(on))),
              ),
              if (settings.autoSleep && tracking != null)
                ListTile(
                  key: const Key('sleep-usage-access'),
                  leading: const Icon(Icons.lock_clock_outlined),
                  title: const Text('Usage access'),
                  subtitle: Text(
                    tracking.works
                        ? 'Allowed: FITNS can see when the phone was locked'
                        : 'Needed to see when the phone was locked. Tap to '
                              'allow it.',
                  ),
                  onTap: tracking.works
                      ? null
                      : () => ref.read(screenBreaksProvider).openUsageAccess(),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Settings → Workouts: the rest timer and exercise guides.
class WorkoutSettingsScreen extends ConsumerWidget {
  const WorkoutSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = _ctx(ref);
    if (c == null) return _loading;
    final (:settings, :save) = c;
    return SettingsSubpage(
      title: 'Workouts',
      children: [
        const SectionLabel('Heart rate'),
        Card(
          child: ListTile(
            key: const Key('heart-settings'),
            leading: const Icon(Icons.monitor_heart_outlined),
            title: const Text('Heart-rate strap'),
            subtitle: Text(
              settings.heartRateName ?? 'Bluetooth chest strap or watch',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const HeartRateScreen()),
            ),
          ),
        ),
        const SectionLabel('Rest timer'),
        Card(
          child: Column(
            children: [
              _RestAlertTile(),
              SwitchListTile(
                key: const Key('rest-ring'),
                secondary: const Icon(Icons.alarm),
                title: const Text('Ring when rest is over'),
                subtitle: const Text(
                  'Plays your alarm sound for a few seconds, even with the '
                  'phone on silent. Off, it only buzzes.',
                ),
                value: settings.restRing,
                onChanged: (on) => save(SettingsCompanion(restRing: Value(on))),
              ),
              SwitchListTile(
                key: const Key('voice-cues'),
                secondary: const Icon(Icons.record_voice_over_outlined),
                title: const Text('Voice cues'),
                subtitle: const Text(
                  'Says the rest and your next set in workouts, and each '
                  'kilometre with your pace on rides. Uses the phone’s own '
                  'voice, offline; music goes quiet while it speaks.',
                ),
                value: settings.voiceCues,
                onChanged: (on) =>
                    save(SettingsCompanion(voiceCues: Value(on))),
              ),
              ListTile(
                leading: const Icon(Icons.timer_outlined),
                title: const Text('Rest between sets'),
                subtitle: Text(
                  '${formatRest(settings.defaultRestSeconds)} · when an '
                  'exercise sets none',
                ),
                onTap: () async {
                  final seconds = await showDialog<int>(
                    context: context,
                    builder: (context) => SimpleDialog(
                      title: const Text('Rest between sets'),
                      children: [
                        for (final s in restChoices)
                          ListTile(
                            title: Text(formatRest(s)),
                            trailing: s == settings.defaultRestSeconds
                                ? const Icon(Icons.check)
                                : null,
                            onTap: () => Navigator.pop(context, s),
                          ),
                      ],
                    ),
                  );
                  if (seconds == null) return;
                  await save(
                    SettingsCompanion(defaultRestSeconds: Value(seconds)),
                  );
                },
              ),
            ],
          ),
        ),
        const SectionLabel('Exercise guides'),
        Card(
          child: SwitchListTile(
            secondary: const Icon(Icons.animation),
            title: const Text('Exercise animations'),
            subtitle: const Text(
              'Exercise guides play their photos and drawings by themselves. '
              'Off, they wait until you tap play.',
            ),
            value: settings.exerciseAnimations,
            onChanged: (on) =>
                save(SettingsCompanion(exerciseAnimations: Value(on))),
          ),
        ),
      ],
    );
  }
}

/// Settings → Cycling: every way to start and stop a ride outside FITNS.
class CyclingSettingsScreen extends StatelessWidget {
  const CyclingSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => SettingsSubpage(
    title: 'Cycling',
    children: [
      const SectionLabel('Start and stop a ride'),
      const Card(child: RideShortcuts()),
      const SizedBox(height: 12),
      Card(
        child: ListTile(
          leading: const Icon(Icons.directions_bike),
          title: const Text('Open Cycling'),
          subtitle: const Text('Your rides, and a ride right now'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/cycling'),
        ),
      ),
    ],
  );
}

/// Settings → Goal, food & water.
class PlanSettingsScreen extends ConsumerWidget {
  const PlanSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = _ctx(ref);
    if (c == null) return _loading;
    final (:settings, :save) = c;
    final units = settings.unitSystem;
    return SettingsSubpage(
      title: 'Goal, food & water',
      children: [
        const SectionLabel('Your plan'),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.flag_outlined),
                title: const Text('Your goal & plan'),
                subtitle: Text(
                  settings.weightGoal == null
                      ? 'Not set — get calories, meals and training for it'
                      : '${settings.weightGoal!.label} · '
                            'calories, meals and training',
                ),
                onTap: () => context.push('/plan'),
              ),
              ListTile(
                leading: const Icon(Icons.menu_book_outlined),
                title: const Text('Weight guide'),
                subtitle: const Text(
                  'Losing, gaining and tracking — with your numbers',
                ),
                onTap: () => context.push('/guide/weight'),
              ),
              ListTile(
                leading: const Icon(Icons.flag_outlined),
                title: const Text('Daily calorie & macro goals'),
                subtitle: Text(
                  settings.calorieGoal == null
                      ? 'Not set'
                      : '${NumberFormat('#,##0').format(inEnergy(settings.calorieGoal!))} $energyName a day',
                ),
                onTap: () => context.push('/settings/goals'),
              ),
              ListTile(
                leading: const Icon(Icons.water_drop_outlined),
                title: const Text('Daily water goal'),
                subtitle: Text(formatVolume(settings.waterGoalMl, units)),
                onTap: () async {
                  final text = await promptText(
                    context,
                    title: 'Daily water goal',
                    initial: volumeInputText(settings.waterGoalMl, units),
                    suffix: volumeUnit(units),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  );
                  final ml = text == null ? null : parseVolume(text, units);
                  if (ml == null || ml < 250 || ml > 10000) return;
                  await save(SettingsCompanion(waterGoalMl: Value(ml)));
                },
              ),
              ListTile(
                leading: const Icon(Icons.local_drink_outlined),
                title: const Text('Glass sizes'),
                subtitle: Text(
                  ref
                      .watch(waterPresetsProvider)
                      .map((ml) => formatVolume(ml, units))
                      .join(' · '),
                ),
                onTap: () async {
                  final text = await promptText(
                    context,
                    title: 'Glass sizes (${volumeUnit(units)})',
                    hint: 'Up to 4, separated by commas',
                    initial: ref
                        .read(waterPresetsProvider)
                        .map((ml) => volumeInputText(ml, units))
                        .join(', '),
                  );
                  if (text == null) return;
                  final sizes = [
                    for (final part in text.split(','))
                      if (parseVolume(part, units) case final ml?
                          when ml >= 10 && ml <= 5000)
                        ml,
                  ].take(4).toList();
                  if (sizes.isEmpty) return;
                  await save(
                    SettingsCompanion(waterPresetsMl: Value(sizes.join(','))),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Settings → Notifications: reminders, and what sits in the notification bar.
class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = _ctx(ref);
    if (c == null) return _loading;
    return SettingsSubpage(
      title: 'Notifications',
      children: [
        const SectionLabel('The simple way'),
        Card(child: DailyRemindersSwitch(settings: c.settings)),
        const SectionLabel('Reminders, one by one'),
        ReminderTiles(settings: c.settings),
        const SectionLabel('Notification bar'),
        const Card(child: RideBarSwitch()),
        const SectionLabel('Workout alerts'),
        Card(child: _RestAlertTile()),
      ],
    );
  }
}

/// Settings → Your data: Health Connect, back up, restore, delete.
class DataSettingsScreen extends ConsumerWidget {
  const DataSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = _ctx(ref);
    if (c == null) return _loading;
    final settings = c.settings;
    return SettingsSubpage(
      title: 'Your data',
      children: [
        const SizedBox(height: 8),
        if (healthConnectEnabled) HealthConnectTile(settings: settings),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.save_alt),
                title: const Text('Back up'),
                subtitle: const Text(
                  'Save everything to one file — keep it somewhere off this '
                  'phone.',
                ),
                onTap: () => exportBackup(context, ref),
              ),
              ListTile(
                leading: const Icon(Icons.settings_backup_restore),
                title: const Text('Restore'),
                subtitle: const Text('Replace everything with a backup file.'),
                onTap: () => restoreBackup(context, ref),
              ),
              ListTile(
                key: const Key('export-csv'),
                leading: const Icon(Icons.table_chart_outlined),
                title: const Text('Export as spreadsheet'),
                subtitle: const Text(
                  'CSV files for Excel or Google Sheets: workouts, food, '
                  'body, steps, sleep, water, rides.',
                ),
                onTap: () => showCsvExport(context, ref),
              ),
              ListTile(
                leading: const Icon(Icons.cloud_outlined),
                title: const Text('Back up online'),
                subtitle: Text(
                  settings.conectrBackup
                      ? 'On, through CONECTR'
                      : 'By itself, through the CONECTR app',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/settings/conectr'),
              ),
              ListTile(
                leading: Icon(
                  Icons.delete_forever_outlined,
                  color: Theme.of(context).colorScheme.error,
                ),
                title: Text(
                  'Delete all data',
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
                subtitle: const Text(
                  'Erase everything on this phone and start fresh.',
                ),
                onTap: () => deleteAllData(context, ref),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Whether "Rest over" can reach a locked phone, and the fix if it can't.
class _RestAlertTile extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status =
        ref.watch(restAlertStatusProvider).valueOrNull ??
        RestAlertStatus.unknown;
    final alerts = ref.read(restAlertsProvider);

    final (String subtitle, VoidCallback? fix) = !status.notifications
        ? (
            'Off — FITNS may not show notifications',
            () async {
              // Once refused, only system settings can turn it back on.
              if (!await alerts.requestNotifications()) {
                await ref.read(stepSensorProvider).openSettings();
              }
              ref.invalidate(restAlertStatusProvider);
            },
          )
        : !status.onTime
        ? (
            'May arrive late — allow "Alarms & reminders" for FITNS',
            alerts.openAlarmSettings,
          )
        : ('On — buzzes when rest is over, even with the screen off', null);

    return ListTile(
      leading: const Icon(Icons.notifications_active_outlined),
      title: const Text('Rest timer alerts'),
      subtitle: Text(subtitle),
      trailing: fix == null
          ? null
          : TextButton(onPressed: fix, child: const Text('Fix')),
    );
  }
}
