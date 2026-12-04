import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/branding/app_info.dart';
import '../../core/notifications/rest_alerts.dart';
import '../../core/platform/health_connect.dart';
import '../../core/steps/step_sensor.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/glass.dart';
import '../../core/units.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../backup/backup_actions.dart';
import '../steps/steps_card.dart';
import '../workouts/set_format.dart';
import 'health_connect_tile.dart';
import 'reminder_tiles.dart';
import 'settings_dialogs.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider).valueOrNull;
    if (settings == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final db = ref.read(dbProvider);
    final units = settings.unitSystem;
    final stepStatus = ref.watch(stepStatusProvider);

    Future<void> save(SettingsCompanion changes) => db.updateSettings(changes);

    return AppPage(
      title: 'Settings',
      children: [
        const _AppearanceEntry(),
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
        const SectionLabel('You'),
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
        const SectionLabel('Activity'),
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
        const SectionLabel('Food & water'),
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
                      : '${NumberFormat('#,##0').format(settings.calorieGoal)} kcal a day',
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
        const SectionLabel('Reminders'),
        ReminderTiles(settings: settings),
        const SectionLabel('Your data'),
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
        const SectionLabel('Navigation'),
        // The FITNS button (tap, or hold and slide), or a plain tab bar.
        SegmentedButton<bool>(
          key: const Key('nav-style'),
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(
              value: false,
              icon: Icon(Icons.radio_button_checked),
              label: Text('FITNS button'),
            ),
            ButtonSegment(
              value: true,
              icon: Icon(Icons.call_to_action_outlined),
              label: Text('Tab bar'),
            ),
          ],
          selected: {ref.watch(tabBarNavProvider)},
          onSelectionChanged: (s) => setTabBarNav(ref, s.first),
        ),
        const SizedBox(height: 8),
        Card(
          child: ListTile(
            key: const Key('customize-nav'),
            leading: const Icon(Icons.tune),
            title: const Text('Customize'),
            subtitle: Text(
              ref.watch(tabBarNavProvider)
                  ? 'Floating or classic bar, labels, spacing'
                  : 'Hold menu shortcuts and their order, spacing',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/settings/navigation'),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
          child: Text(
            ref.watch(tabBarNavProvider)
                ? 'Tabs along the bottom. Long-press the bar to switch back '
                      'to the FITNS button.'
                : 'One button in the corner: tap it for every page, or hold '
                      'and slide for shortcuts. Slide to "Tab bar" while '
                      'holding to switch.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: 12),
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
        const SectionLabel('About'),
        Card(
          child: ListTile(
            leading: const Icon(Icons.flag_outlined),
            title: const Text('Setup guide'),
            subtitle: const Text(
              'Units, goal, where you train, steps, reminders',
            ),
            onTap: () => context.push('/setup'),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.touch_app_outlined),
            title: const Text('Show the tips again'),
            subtitle: const Text('Swipe, tap and hold the FITNS button'),
            onTap: () => save(const SettingsCompanion(tipsSeen: Value(false))),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About ${AppInfo.name}'),
            subtitle: const Text(AppInfo.versionLabel),
            onTap: () => context.push('/about'),
          ),
        ),
      ],
    );
  }
}

/// Settings' first card: the theme, wallpaper and accent in use, opening
/// [AppearanceScreen] where all of them are picked.
class _AppearanceEntry extends ConsumerWidget {
  const _AppearanceEntry();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final mode = ref.watch(appearanceProvider);
    final glass = ref.watch(glassThemeProvider);
    final accent = ref.watch(accentProvider);
    final parts = [
      _themeLabel(mode),
      if (glass) ref.watch(glassBackdropProvider).label,
      accent.label,
    ];
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 4),
      child: Card(
        child: ListTile(
          key: const Key('appearance'),
          contentPadding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: theme.accentGradient,
            ),
            child: const Icon(Icons.palette_outlined, color: Colors.white),
          ),
          title: const Text('Themes & appearance'),
          subtitle: Text(parts.join(' · ')),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/settings/appearance'),
        ),
      ),
    );
  }
}

String _themeLabel(String mode) => switch (mode) {
  'system' => 'System',
  'dark' => 'Dark',
  'glass' => 'Glass',
  _ => 'Light',
};

/// Every look in one place: the theme, Glass's wallpaper and the accent
/// colour, with a preview of each.
class AppearanceScreen extends ConsumerWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final mode = ref.watch(appearanceProvider);
    final glass = ref.watch(glassThemeProvider);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    Future<void> pick(String m) => ref
        .read(dbProvider)
        .updateSettings(SettingsCompanion(themeMode: Value(m)));
    return Scaffold(
      appBar: AppBar(title: const Text('Themes & appearance')),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          32 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          const SectionLabel('Theme'),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            childAspectRatio: 0.62,
            children: [
              for (final m in const ['system', 'light', 'dark', 'glass'])
                _ThemeTile(mode: m, selected: m == mode, onTap: () => pick(m)),
            ],
          ),
          if (glass) ...[
            const SectionLabel('Wallpaper'),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
              child: Text(
                'Liquid Glass, the same look as XPENC: frosted cards that '
                'glow with the colours behind them, and a glass tab bar. '
                'Pick what it sits on:',
                style: muted,
              ),
            ),
            const _GlassBackdropPicker(),
          ],
          const SectionLabel('Accent colour'),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
            child: Text(
              'Buttons, rings and highlights everywhere take it.',
              style: muted,
            ),
          ),
          const _AccentPicker(),
          const SectionLabel('Navigation'),
          Card(
            child: ListTile(
              leading: const Icon(Icons.tune),
              title: const Text('Tab bar & FITNS button'),
              subtitle: const Text('Style, labels, shortcuts and spacing'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/settings/navigation'),
            ),
          ),
        ],
      ),
    );
  }
}

/// A theme to pick, drawn as a tiny phone screen in its colours.
class _ThemeTile extends StatelessWidget {
  const _ThemeTile({
    required this.mode,
    required this.selected,
    required this.onTap,
  });

  final String mode;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.accent;
    // Clipped: on a short tile the lower cards just run off the bottom.
    Widget screen(Color bg, Color card, Color line) => ColoredBox(
      color: bg,
      child: ClipRect(
        child: OverflowBox(
          alignment: Alignment.topCenter,
          maxHeight: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 22, height: 5, color: line),
                const SizedBox(height: 6),
                for (var i = 0; i < 3; i++)
                  Container(
                    height: 16,
                    margin: const EdgeInsets.only(bottom: 5),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 4),
                    child: Container(
                      width: 14,
                      height: 4,
                      color: i == 0 ? accent : line,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    final preview = switch (mode) {
      'dark' => screen(
        const Color(0xFF101114),
        const Color(0xFF1E2026),
        const Color(0xFF5A5E68),
      ),
      'glass' => Stack(
        fit: StackFit.expand,
        children: [
          const GlassBackdropSwatch(GlassBackdrop.ocean),
          screen(
            Colors.transparent,
            Colors.white.withValues(alpha: 0.16),
            Colors.white.withValues(alpha: 0.55),
          ),
        ],
      ),
      'system' => Row(
        children: [
          Expanded(
            child: ClipRect(
              child: OverflowBox(
                alignment: Alignment.centerLeft,
                maxWidth: double.infinity,
                child: SizedBox(
                  width: 64,
                  child: screen(
                    const Color(0xFFF4F5F8),
                    Colors.white,
                    const Color(0xFFC9CCD3),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: ClipRect(
              child: OverflowBox(
                alignment: Alignment.centerRight,
                maxWidth: double.infinity,
                child: SizedBox(
                  width: 64,
                  child: screen(
                    const Color(0xFF101114),
                    const Color(0xFF1E2026),
                    const Color(0xFF5A5E68),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      _ => screen(
        const Color(0xFFF4F5F8),
        Colors.white,
        const Color(0xFFC9CCD3),
      ),
    };
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        key: Key('theme-$mode'),
        onTap: onTap,
        child: Column(
          children: [
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: selected ? accent : theme.colorScheme.outlineVariant,
                    width: selected ? 2.5 : 1,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: preview,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _themeLabel(mode),
              style: theme.textTheme.labelMedium?.copyWith(
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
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

/// Glass's backgrounds, as little pictures of themselves (XPENC's Theme →
/// Background).
class _GlassBackdropPicker extends ConsumerWidget {
  const _GlassBackdropPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final current = ref.watch(glassBackdropProvider);
    return SizedBox(
      height: 92,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (final b in GlassBackdrop.values)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: GestureDetector(
                key: Key('glass-bg-${b.name}'),
                onTap: () => ref
                    .read(dbProvider)
                    .updateSettings(
                      SettingsCompanion(glassBackdrop: Value(b.name)),
                    ),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 60,
                      height: 60,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: b == current
                              ? theme.accent
                              : theme.colorScheme.outlineVariant,
                          width: b == current ? 2.5 : 1,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            GlassBackdropSwatch(b),
                            if (b == current)
                              Icon(
                                Icons.check_rounded,
                                color: b.isDark ? Colors.white : Colors.black87,
                              ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      b.label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: b == current
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The accent colours, as dots: tap one and the whole app takes it.
class _AccentPicker extends ConsumerWidget {
  const _AccentPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final current = ref.watch(accentProvider);
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final a in AccentColor.values)
          Semantics(
            button: true,
            selected: a == current,
            label: a.label,
            child: GestureDetector(
              key: Key('accent-${a.name}'),
              onTap: () => ref
                  .read(dbProvider)
                  .updateSettings(
                    SettingsCompanion(accentColor: Value(a.name)),
                  ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 44,
                height: 44,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: a == current
                        ? theme.colorScheme.onSurface
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: a.forBrightness(theme.brightness),
                  ),
                  child: a == current
                      ? const Icon(Icons.check, color: Colors.white, size: 20)
                      : null,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
