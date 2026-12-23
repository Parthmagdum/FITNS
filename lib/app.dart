import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/branding/app_info.dart';
import 'core/dates.dart';
import 'core/notifications/reminders.dart';
import 'core/notifications/water_bar.dart';
import 'core/sleep/auto_sleep.dart';
import 'core/steps/auto_detect.dart';
import 'core/platform/health_connect.dart';
import 'core/platform/home_widget.dart';
import 'core/routing/app_router.dart';
import 'core/routing/launch_reveal.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/look.dart';
import 'data/providers.dart';
import 'features/steps/steps_card.dart';

class FitnsApp extends ConsumerStatefulWidget {
  const FitnsApp({super.key});

  @override
  ConsumerState<FitnsApp> createState() => _FitnsAppState();
}

class _FitnsAppState extends ConsumerState<FitnsApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startSteps();
      _bookRides();
      _syncHealth();
      final water = ref.read(waterBarProvider);
      water.listen(onLogged: _drainWater, onOpen: _openPage);
      _drainWater();
      _autoSleep();
      _autoActivities();
      water.takeOpen().then((page) {
        if (page != null) _openPage(page);
      });
    });
  }

  var _drainingWater = false;

  /// Books the drinks logged from notifications while FITNS was closed.
  Future<void> _drainWater() async {
    if (_drainingWater || !mounted) return;
    _drainingWater = true;
    try {
      final db = ref.read(dbProvider);
      for (final drink in await ref.read(waterBarProvider).drain()) {
        await db.addWater(drink.ml, at: drink.at);
      }
    } finally {
      _drainingWater = false;
    }
  }

  /// A home-screen widget or a notification asked for a page.
  void _openPage(String page) {
    if (!mounted) return;
    final route = widgetPageRoute(page, DateTime.now());
    if (route == null) return;
    final router = ref.read(routerProvider);
    if (route.go) {
      router.go(route.path);
      return;
    }
    if (router.routerDelegate.currentConfiguration.uri.path == route.path) {
      return;
    }
    router.push(route.path);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // Opened on a new day: move "today" on so step counts follow.
    final today = startOfDay(DateTime.now());
    if (ref.read(todayProvider) != today) {
      ref.read(todayProvider.notifier).state = today;
    }
    // Permissions may have been granted or revoked in system settings.
    _startSteps();
    _bookRides();
    ref.invalidate(restAlertStatusProvider);
    _syncHealth();
    _drainWater();
    _autoSleep();
    _autoActivities();
    // Usage access may have just been allowed.
    ref.invalidate(sleepTrackingProvider);
    ref.invalidate(autoDetectProvider);
  }

  var _sleeping = false;

  /// Books last night from the phone left dark, if it's on and not logged.
  Future<void> _autoSleep() async {
    if (_sleeping || !mounted) return;
    _sleeping = true;
    try {
      final breaks = await ref.read(screenBreaksProvider).drain();
      if (breaks.isEmpty || !mounted) return;
      final db = ref.read(dbProvider);
      final settings = await db.getSettings();
      if (!settings.autoSleep) return;
      await bookAutoSleep(db, breaks);
    } finally {
      _sleeping = false;
    }
  }

  var _detecting = false;

  /// Saves the walks and runs the phone found while FITNS was closed.
  Future<void> _autoActivities() async {
    if (_detecting || !mounted) return;
    _detecting = true;
    try {
      final found = await ref.read(autoDetectBridgeProvider).drain();
      if (found.isEmpty || !mounted) return;
      final db = ref.read(dbProvider);
      final weights = ref.read(weightHistoryProvider);
      final settings = await db.getSettings();
      await bookDetected(
        db,
        found,
        weightGrams: weights.isEmpty ? null : weights.first.value,
        heightMm: settings.heightMm,
      );
    } catch (_) {
      // Already taken from Android: lost only if saving failed, rare.
    } finally {
      _detecting = false;
    }
  }

  /// The look picked in Settings, for a phone in light or dark mode.
  ThemeData _theme(WidgetRef ref, Brightness brightness) {
    final accent = ref.watch(accentProvider);
    final font = ref.watch(fontProvider);
    if (ref.watch(glassThemeProvider)) {
      return AppTheme.glass(ref.watch(glassBackdropProvider), accent, font);
    }
    if (ref.watch(lookProvider).style == ThemeStyle.noir) {
      return AppTheme.noir(brightness, accent, font);
    }
    return brightness == Brightness.dark
        ? AppTheme.darkWith(accent, font)
        : AppTheme.lightWith(accent, font);
  }

  /// Once connected, a quiet Health Connect sync each time FITNS opens.
  Future<void> _syncHealth() async {
    final settings = ref.read(settingsProvider).valueOrNull;
    if (!healthConnectEnabled) return;
    if (settings == null || !settings.healthConnect) return;
    try {
      await syncHealth(ref.read(dbProvider), ref.read(healthConnectProvider));
    } catch (_) {
      // Permissions revoked or Health Connect busy: try again next time.
    }
  }

  Future<void> _startSteps() async {
    if (mounted) await syncStepTracking(ref);
  }

  /// Saves rides stopped from the notification, the widget or the tile
  /// while FITNS was closed, without waiting for the Cycling page.
  Future<void> _bookRides() async {
    if (!mounted) return;
    try {
      await bookStoppedRides(
        ref.read(dbProvider),
        ref.read(rideTrackerProvider),
      );
    } catch (_) {
      // Left for the next launch.
    }
  }

  /// What Android was last told, so unrelated settings changes don't
  /// reschedule every reminder.
  String? _syncedReminders;

  /// What the reminders were last told is done today.
  String? _syncedDone;

  /// What the water tracker was last told.
  String? _syncedWaterBar;

  /// The setup guide opens once, the first time FITNS starts.
  var _offeredSetup = false;

  @override
  Widget build(BuildContext context) {
    ref.listen(settingsProvider, (_, next) {
      final settings = next.valueOrNull;
      if (settings == null) return;
      final reminders = remindersFor(settings);
      final key = reminders.toString();
      if (key == _syncedReminders) return;
      _syncedReminders = key;
      ref.read(remindersProvider).sync(reminders);
    });
    ref.listen(settingsProvider, (_, next) {
      final settings = next.valueOrNull;
      if (settings == null || settings.setupDone || _offeredSetup) return;
      _offeredSetup = true;
      ref.read(routerProvider).push('/setup');
    });
    ref.listen<bool>(
      restRingProvider,
      (_, on) => ref.read(restAlertsProvider).setRing(on),
    );
    ref.listen<WaterBarState?>(waterBarStateProvider, (_, next) {
      if (next == null) return;
      final key = next.toString();
      if (key == _syncedWaterBar) return;
      _syncedWaterBar = key;
      ref.read(waterBarProvider).update(next);
    });
    ref.listen<DoneToday?>(doneTodayProvider, (_, next) {
      if (next == null) return;
      final key = '${next.day}${next.meals}${next.trained}';
      if (key == _syncedDone) return;
      _syncedDone = key;
      ref.read(remindersProvider).done(next);
    });
    ref.listen<WidgetData?>(widgetDataProvider, (previous, next) {
      if (next != null && next != previous) {
        ref.read(homeWidgetProvider).update(next);
      }
    });
    return MaterialApp.router(
      title: AppInfo.name,
      debugShowCheckedModeBanner: false,
      theme: _theme(ref, Brightness.light),
      darkTheme: _theme(ref, Brightness.dark),
      themeMode: ref.watch(themeModeProvider),
      routerConfig: ref.watch(routerProvider),
      // Pages opened from the FITNS button grow out of it.
      builder: (context, child) =>
          LaunchReveal(key: LaunchReveal.globalKey, child: child!),
    );
  }
}
