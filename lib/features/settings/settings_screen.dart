import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/theme/look.dart';
import '../../core/branding/app_info.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/glass.dart';
import '../../core/units.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../cycling/ride_shortcuts.dart';

/// A setting search can find: its name, the page it's on, and other words
/// people might type for it.
typedef _Found = ({String title, String page, String route, String words});

const _searchable = <_Found>[
  (
    title: 'Units',
    page: 'You',
    route: '/settings/you',
    words: 'metric imperial kg lb cm',
  ),
  (title: 'Height', page: 'You', route: '/settings/you', words: 'bmi tall'),
  (
    title: 'Cycle tracking',
    page: 'You',
    route: '/settings/you',
    words: 'period menstrual phase',
  ),
  (
    title: 'Daily step goal',
    page: 'Steps & activity',
    route: '/settings/activity',
    words: 'walk',
  ),
  (
    title: 'Step counting',
    page: 'Steps & activity',
    route: '/settings/activity',
    words: 'permission pedometer',
  ),
  (
    title: 'Count all day',
    page: 'Steps & activity',
    route: '/settings/activity',
    words: 'background battery',
  ),
  (
    title: 'Detect automatically',
    page: 'Steps & activity',
    route: '/settings/activity',
    words: 'auto automatic detect walk run running bike ride cycling sleep',
  ),
  (
    title: 'Rest timer alerts',
    page: 'Workouts',
    route: '/settings/workouts',
    words: 'notification buzz',
  ),
  (
    title: 'Ring when rest is over',
    page: 'Workouts',
    route: '/settings/workouts',
    words: 'alarm sound',
  ),
  (
    title: 'Rest between sets',
    page: 'Workouts',
    route: '/settings/workouts',
    words: 'timer seconds',
  ),
  (
    title: 'Exercise animations',
    page: 'Workouts',
    route: '/settings/workouts',
    words: 'guide video play',
  ),
  (
    title: 'Bike ride in notification bar',
    page: 'Cycling',
    route: '/settings/cycling',
    words: 'start stop ride cycling bicycle',
  ),
  (
    title: 'Quick Settings tile',
    page: 'Cycling',
    route: '/settings/cycling',
    words: 'bike ride tile',
  ),
  (
    title: 'Bike ride widget',
    page: 'Cycling',
    route: '/settings/cycling',
    words: 'home screen cycling',
  ),
  (
    title: 'Your goal & plan',
    page: 'Goal, food & water',
    route: '/settings/plan',
    words: 'lose gain weight',
  ),
  (
    title: 'Weight guide',
    page: 'Goal, food & water',
    route: '/settings/plan',
    words: 'lose gain',
  ),
  (
    title: 'Daily calorie & macro goals',
    page: 'Goal, food & water',
    route: '/settings/plan',
    words: 'kcal protein carbs fat',
  ),
  (
    title: 'Daily water goal',
    page: 'Goal, food & water',
    route: '/settings/plan',
    words: 'drink',
  ),
  (
    title: 'Glass sizes',
    page: 'Goal, food & water',
    route: '/settings/plan',
    words: 'water drink',
  ),
  (
    title: 'Track sleep automatically',
    page: 'Sleep',
    route: '/settings/sleep',
    words: 'sleep automatic auto night bed screen',
  ),
  (
    title: 'Daily reminders',
    page: 'Notifications',
    route: '/settings/notifications',
    words: 'remind workout water food meal notification',
  ),
  (
    title: 'Meal reminders',
    page: 'Notifications',
    route: '/settings/notifications',
    words: 'food breakfast lunch dinner log',
  ),
  (
    title: 'Reminders',
    page: 'Notifications',
    route: '/settings/notifications',
    words: 'train water weigh bed sleep',
  ),
  (
    title: 'Water in notification bar',
    page: 'Notifications',
    route: '/settings/notifications',
    words: 'drink tracker',
  ),
  (
    title: 'Health Connect',
    page: 'Your data',
    route: '/settings/data',
    words: 'google fit sync',
  ),
  (
    title: 'Back up',
    page: 'Your data',
    route: '/settings/data',
    words: 'backup export save file',
  ),
  (
    title: 'Restore',
    page: 'Your data',
    route: '/settings/data',
    words: 'import backup',
  ),
  (
    title: 'Delete all data',
    page: 'Your data',
    route: '/settings/data',
    words: 'erase reset',
  ),
  (
    title: 'Theme',
    page: 'Themes & appearance',
    route: '/settings/appearance',
    words: 'dark light glass mode',
  ),
  (
    title: 'Glass wallpaper',
    page: 'Themes & appearance',
    route: '/settings/appearance',
    words: 'background',
  ),
  (
    title: 'Accent colour',
    page: 'Themes & appearance',
    route: '/settings/appearance',
    words: 'color',
  ),
  (
    title: 'Tab bar or FITNS button',
    page: 'Navigation',
    route: '/settings/navigation',
    words: 'navigation tabs',
  ),
  (
    title: 'Hold menu shortcuts',
    page: 'Navigation',
    route: '/settings/navigation',
    words: 'quick add',
  ),
  (
    title: 'Setup guide',
    page: 'More info and support',
    route: '/setup',
    words: 'start',
  ),
  (
    title: 'About FITNS',
    page: 'More info and support',
    route: '/about',
    words: 'version licence',
  ),
];

/// The settings that match [query]: in their names first, then anywhere.
List<_Found> _search(String query) {
  final q = query.trim().toLowerCase();
  if (q.isEmpty) return const [];
  final byName = [
    for (final f in _searchable)
      if (f.title.toLowerCase().contains(q)) f,
  ];
  return [
    ...byName,
    for (final f in _searchable)
      if (!byName.contains(f) &&
          '${f.page} ${f.words}'.toLowerCase().contains(q))
        f,
  ];
}

/// Settings, sorted by what each does: a page per topic, and a search box
/// that finds any setting. Opened from the gear at the top of Today.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider).valueOrNull;
    if (settings == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final theme = Theme.of(context);
    final found = _search(_query.text);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          32 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          TextField(
            key: const Key('settings-search'),
            controller: _query,
            onChanged: (_) => setState(() {}),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search settings',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear',
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(_query.clear),
                    ),
              filled: true,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          if (_query.text.trim().isNotEmpty)
            ..._results(context, found)
          else
            ..._groups(context, settings),
          if (_query.text.trim().isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: Center(
                child: Text(
                  '${AppInfo.name} ${AppInfo.versionLabel}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _results(BuildContext context, List<_Found> found) => [
    const SizedBox(height: 16),
    if (found.isEmpty)
      const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: Text('No settings match')),
      )
    else
      Card(
        child: Column(
          children: [
            for (final f in found)
              ListTile(
                key: Key('found-${f.title}'),
                title: Text(f.title),
                subtitle: Text(f.page),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(f.route),
              ),
          ],
        ),
      ),
  ];

  List<Widget> _groups(BuildContext context, SettingRow settings) {
    final units = settings.unitSystem;
    final rideBar = ref.watch(rideBarProvider).valueOrNull ?? false;
    final number = NumberFormat('#,##0');
    return [
      const SizedBox(height: 12),
      const _AppearanceEntry(),
      _Group('Your account', [
        _Row(
          key: const Key('settings-you'),
          icon: Icons.person_outline,
          title: 'You',
          subtitle: [
            units.label,
            if (settings.heightMm != null)
              formatHeight(settings.heightMm!, units),
            if (settings.cycleTracking) 'cycle tracking',
          ].join(' · '),
          route: '/settings/you',
        ),
      ]),
      _Group('How you use FITNS', [
        _Row(
          key: const Key('settings-activity'),
          icon: Icons.directions_walk,
          title: 'Steps & activity',
          subtitle:
              '${number.format(settings.dailyStepGoal)} steps a day'
              '${settings.allDaySteps ? ' · counting all day' : ''}',
          route: '/settings/activity',
        ),
        _Row(
          key: const Key('settings-sleep'),
          icon: Icons.bedtime_outlined,
          title: 'Sleep',
          subtitle: settings.autoSleep
              ? 'Tracks itself at night'
              : 'Tracking off · log by hand',
          route: '/settings/sleep',
        ),
        const _Row(
          key: Key('settings-workouts'),
          icon: Icons.fitness_center,
          title: 'Workouts',
          subtitle: 'Rest timer, alerts, exercise guides',
          route: '/settings/workouts',
        ),
        _Row(
          key: const Key('settings-cycling'),
          icon: Icons.directions_bike,
          title: 'Cycling',
          subtitle: rideBar
              ? 'Start ride in the notification bar · tile · widget'
              : 'Start and stop from the notification bar, a tile or a widget',
          route: '/settings/cycling',
        ),
        _Row(
          key: const Key('settings-navigation'),
          icon: Icons.tune,
          title: 'Navigation',
          subtitle: ref.watch(tabBarNavProvider)
              ? 'Tab bar · style, labels, spacing'
              : 'FITNS button · hold menu shortcuts, spacing',
          route: '/settings/navigation',
        ),
      ]),
      _Group('Your plan', [
        _Row(
          key: const Key('settings-plan'),
          icon: Icons.flag_outlined,
          title: 'Goal, food & water',
          subtitle: [
            settings.weightGoal?.label ?? 'No goal yet',
            if (settings.calorieGoal != null)
              '${number.format(settings.calorieGoal)} kcal',
            formatVolume(settings.waterGoalMl, units),
          ].join(' · '),
          route: '/settings/plan',
        ),
      ]),
      const _Group('Notifications', [
        _Row(
          key: Key('settings-notifications'),
          icon: Icons.notifications_none,
          title: 'Notifications',
          subtitle: 'Workout, water and meal reminders, notification bar',
          route: '/settings/notifications',
        ),
      ]),
      const _Group('Your data', [
        _Row(
          key: Key('settings-data'),
          icon: Icons.storage_outlined,
          title: 'Your data',
          subtitle: 'Back up, restore, Health Connect, delete',
          route: '/settings/data',
        ),
      ]),
      _Group('More info and support', [
        const _Row(
          key: Key('settings-setup'),
          icon: Icons.flag_circle_outlined,
          title: 'Setup guide',
          subtitle: 'Units, goal, where you train, steps, reminders',
          route: '/setup',
        ),
        _Row(
          key: const Key('settings-tips'),
          icon: Icons.touch_app_outlined,
          title: 'Show the tips again',
          subtitle: 'Swipe, tap and hold the FITNS button',
          onTap: () {
            // The tips play over the pages, so back to them first.
            context.pop();
            ref
                .read(dbProvider)
                .updateSettings(
                  const SettingsCompanion(tipsSeen: Value(false)),
                );
          },
        ),
        const _Row(
          key: Key('settings-about'),
          icon: Icons.info_outline,
          title: 'About ${AppInfo.name}',
          subtitle: AppInfo.versionLabel,
          route: '/about',
        ),
      ]),
    ];
  }
}

/// A heading and its rows in one card, like a phone's own settings.
class _Group extends StatelessWidget {
  const _Group(this.title, this.rows);

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SectionLabel(title),
      Card(child: Column(children: rows)),
    ],
  );
}

/// A topic of Settings: its icon, name and what it's set to now.
class _Row extends StatelessWidget {
  const _Row({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.route,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? route;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => ListTile(
    leading: Icon(icon),
    title: Text(title),
    subtitle: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
    trailing: route == null ? null : const Icon(Icons.chevron_right),
    onTap: onTap ?? () => context.push(route!),
  );
}

/// Settings' first card: the theme, wallpaper and accent in use, opening
/// [AppearanceScreen] where all of them are picked.
class _AppearanceEntry extends ConsumerWidget {
  const _AppearanceEntry();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final look = ref.watch(lookProvider);
    final glass = look.style == ThemeStyle.glass;
    final accent = ref.watch(accentProvider);
    final parts = [
      lookLabel(look),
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

/// Every look in one place: the theme, Glass's wallpaper and the accent
/// colour, with a preview of each.
class AppearanceScreen extends ConsumerWidget {
  const AppearanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final look = ref.watch(lookProvider);
    final glass = look.style == ThemeStyle.glass;
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    Future<void> pick(Look l) => ref
        .read(dbProvider)
        .updateSettings(SettingsCompanion(themeMode: Value(lookName(l))));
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
          Row(
            children: [
              for (final (i, style) in ThemeStyle.values.indexed) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 196,
                    child: _ThemeTile(
                      style: style,
                      mode: look.mode,
                      selected: style == look.style,
                      onTap: () => pick((style: style, mode: look.mode)),
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (!glass) ...[
            const SizedBox(height: 14),
            SegmentedButton<LookMode>(
              key: const Key('theme-mode'),
              showSelectedIcon: false,
              segments: [
                for (final m in LookMode.values)
                  ButtonSegment(
                    value: m,
                    label: Text(m.label, key: Key('theme-mode-${m.name}')),
                  ),
              ],
              selected: {look.mode},
              onSelectionChanged: (m) =>
                  pick((style: look.style, mode: m.first)),
            ),
          ],
          if (glass) ...[
            const SectionLabel('Glass themes'),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
              child: Text(
                'Liquid Glass, the same look as XPENC: frosted cards that '
                'glow with the colours behind them, and a glass tab bar. '
                'Six wallpapers, light and dark:',
                style: muted,
              ),
            ),
            const _GlassBackdropPicker(),
          ],
          const SectionLabel('Font'),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
            child: Text('Every word in FITNS, titles too.', style: muted),
          ),
          const _FontPicker(),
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

/// The typefaces, each shown in itself.
class _FontPicker extends ConsumerWidget {
  const _FontPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final current = ref.watch(fontProvider);
    return Column(
      children: [
        for (final f in AppFont.values)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppTheme.controlRadius),
                border: Border.all(
                  color: f == current
                      ? theme.accent
                      : theme.colorScheme.outlineVariant,
                  width: f == current ? 2 : 1,
                ),
                color: f == current
                    ? theme.accent.withValues(alpha: 0.08)
                    : theme.colorScheme.surfaceContainerHigh,
              ),
              child: Material(
                type: MaterialType.transparency,
                child: ListTile(
                  key: Key('font-${f.name}'),
                  onTap: () => ref
                      .read(dbProvider)
                      .updateSettings(
                        SettingsCompanion(fontFamily: Value(f.name)),
                      ),
                  title: Text(
                    f.label,
                    style: TextStyle(
                      fontFamily: f.family,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
                  ),
                  subtitle: Text(
                    '${f.mood} · Workout 1234',
                    style: TextStyle(fontFamily: f.family),
                  ),
                  trailing: f == current
                      ? Icon(Icons.check_circle, color: theme.accent)
                      : null,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// A look to pick, drawn as a tiny phone screen in its colours, with its
/// name and what it's like.
class _ThemeTile extends StatelessWidget {
  const _ThemeTile({
    required this.style,
    required this.mode,
    required this.selected,
    required this.onTap,
  });

  final ThemeStyle style;
  final LookMode mode;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.accent;
    final dark = switch (mode) {
      LookMode.dark => true,
      LookMode.light => false,
      LookMode.system => theme.brightness == Brightness.dark,
    };
    // Clipped: on a short tile the lower cards just run off the bottom.
    Widget screen(
      Color bg,
      Color card,
      Color line, {
      Color? edge,
      Color? dot,
    }) => ColoredBox(
      color: bg,
      child: ClipRect(
        child: OverflowBox(
          alignment: Alignment.topCenter,
          maxHeight: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 30, height: edge == null ? 6 : 8, color: line),
                const SizedBox(height: 8),
                for (var i = 0; i < 4; i++)
                  Container(
                    height: 20,
                    margin: const EdgeInsets.only(bottom: 6),
                    decoration: BoxDecoration(
                      color: card,
                      borderRadius: BorderRadius.circular(5),
                      border: edge == null
                          ? null
                          : Border.all(color: edge, width: 1.4),
                    ),
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 5),
                    child: Container(
                      width: 18,
                      height: 5,
                      color: i == 0 ? (dot ?? accent) : line,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    final preview = switch (style) {
      ThemeStyle.classic =>
        dark
            ? screen(
                const Color(0xFF101114),
                const Color(0xFF1E2026),
                const Color(0xFF5A5E68),
              )
            : screen(
                const Color(0xFFF4F5F8),
                Colors.white,
                const Color(0xFFC9CCD3),
              ),
      ThemeStyle.noir => () {
        final p = dark ? Palette.noirDark : Palette.noirLight;
        return screen(
          p.bg,
          p.surfaceHigh,
          p.textMuted,
          edge: dark ? p.border : p.text,
          dot: p.accent,
        );
      }(),
      ThemeStyle.glass => Stack(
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
    };
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        key: Key('theme-${style.name}'),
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
              style.label,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
            Text(
              style.description,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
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
