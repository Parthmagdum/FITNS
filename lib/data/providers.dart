import 'package:drift/drift.dart' show OrderingTerm, Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/conectr/book_trips.dart' show clearFound;
import '../core/cycling/ride_math.dart';
import '../core/cycling/route.dart';
import '../core/platform/heart_rate.dart';
import '../core/platform/share_text.dart';
import '../core/cycling/ride_tracker.dart';
import '../core/dates.dart';
import '../core/insights.dart';
import '../core/motion/motion_sensors.dart';
import '../core/notifications/reminders.dart';
import '../core/notifications/rest_alerts.dart';
import '../core/notifications/water_bar.dart';
import '../core/sleep/auto_sleep.dart';
import '../core/motivation/motivation.dart';
import '../core/platform/barcode_scanner.dart';
import '../core/platform/document_files.dart';
import '../core/platform/health_connect.dart';
import '../core/platform/home_widget.dart';
import '../core/progress.dart';
import '../core/platform/photo_source.dart';
import '../core/steps/auto_detect.dart';
import '../core/steps/step_sensor.dart';
import '../core/steps/step_tracker.dart';
import '../core/steps/step_stats.dart' show stepCalories;
import '../core/training/burn.dart';
import '../core/training/burn_target.dart';
import '../core/training/programs.dart';
import '../core/theme/app_theme.dart'
    show AccentColor, AppFont, AppStyle, StyleChoice;
import '../core/training/swaps.dart';
import '../core/units.dart';
import '../core/voice/voice.dart';
import 'backup.dart';
import 'database.dart';
import 'meal_combos.dart';

final dbProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final backupServiceProvider = Provider<BackupService>(
  (ref) => BackupService(ref.watch(dbProvider)),
);

/// The time now, for advice that goes by the clock. Tests set their own.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

final documentFilesProvider = Provider<DocumentFiles>(
  (ref) => const DocumentFiles(),
);

// ── Settings ────────────────────────────────────────────────────────────────

final settingsProvider = StreamProvider<SettingRow>(
  (ref) => ref.watch(dbProvider).watchSettings(),
);

final unitsProvider = Provider<UnitSystem>(
  (ref) =>
      ref.watch(settingsProvider.select((s) => s.valueOrNull?.unitSystem)) ??
      UnitSystem.metric,
);

/// The look picked in Settings, and its light, dark or system mode.
final styleProvider = Provider<StyleChoice>(
  (ref) => StyleChoice.parse(
    ref.watch(settingsProvider.select((s) => s.valueOrNull?.themeMode)),
  ),
);

/// A tab bar along the bottom instead of the FITNS button.
final tabBarNavProvider = Provider<bool>(
  (ref) =>
      (ref.watch(settingsProvider.select((s) => s.valueOrNull?.navStyle)) ??
          'bar') ==
      'bar',
);

/// Switches between the FITNS button and the tab bar.
Future<void> setTabBarNav(WidgetRef ref, bool bar) => ref
    .read(dbProvider)
    .updateSettings(SettingsCompanion(navStyle: Value(bar ? 'bar' : 'button')));

/// The tab bar floats over the page as a capsule (XPENC's), rather than
/// Material's edge-to-edge bar.
final floatingTabBarProvider = Provider<bool>(
  (ref) =>
      (ref.watch(settingsProvider.select((s) => s.valueOrNull?.tabBarStyle)) ??
          'floating') ==
      'floating',
);

/// Words under the tab bar's icons.
final tabLabelsProvider = Provider<bool>(
  (ref) =>
      ref.watch(settingsProvider.select((s) => s.valueOrNull?.tabLabels)) ??
      true,
);

/// Extra room under the tab bar and the FITNS button.
final navExtraInsetProvider = Provider<double>(
  (ref) =>
      (ref.watch(
                settingsProvider.select((s) => s.valueOrNull?.navExtraInset),
              ) ??
              0)
          .toDouble(),
);

/// The hold menu's shortcuts, by id, in order.
final holdShortcutsProvider = Provider<List<String>>((ref) {
  final raw = ref.watch(
    settingsProvider.select((s) => s.valueOrNull?.holdShortcuts),
  );
  return parseHoldShortcuts(raw);
});

/// Every shortcut the hold menu can hold, by id, in their usual order —
/// the same order as `quickActions`.
const quickActionIds = [
  'workout',
  'food',
  'water',
  'weight',
  'sleep',
  'steps',
  'cycling',
];

/// [raw] as stored (see `Settings.holdShortcuts`): known ids only, each
/// once; `null` means all of them.
List<String> parseHoldShortcuts(String? raw) {
  if (raw == null) return quickActionIds;
  final ids = <String>[];
  for (final id in raw.split(',')) {
    if (quickActionIds.contains(id) && !ids.contains(id)) ids.add(id);
  }
  return ids;
}

/// Whether the hold menu also offers the pages.
final holdTabsProvider = Provider<bool>(
  (ref) =>
      ref.watch(settingsProvider.select((s) => s.valueOrNull?.holdTabs)) ??
      true,
);

/// The Liquid Glass look (XPENC's).
final glassThemeProvider = Provider<bool>(
  (ref) => ref.watch(styleProvider).style == AppStyle.glass,
);

/// The accent colour picked in Settings → Appearance.
final accentProvider = Provider<AccentColor>(
  (ref) => AccentColor.byName(
    ref.watch(settingsProvider.select((s) => s.valueOrNull?.accentColor)),
  ),
);

/// Rest ends with the alarm sound, not just a buzz.
final restRingProvider = Provider<bool>(
  (ref) =>
      ref.watch(settingsProvider.select((s) => s.valueOrNull?.restRing)) ??
      true,
);

/// Spoken cues in workouts and on rides.
final voiceCuesProvider = Provider<bool>(
  (ref) =>
      ref.watch(settingsProvider.select((s) => s.valueOrNull?.voiceCues)) ??
      false,
);

final voiceProvider = Provider<Voice>((ref) => const Voice());

/// The fast running now — when it began and how long it's meant to be —
/// or null when not fasting.
final activeFastProvider = Provider<({DateTime start, int hours})?>((ref) {
  final s = ref.watch(settingsProvider).valueOrNull;
  final start = s?.fastStartedAt;
  return start == null ? null : (start: start, hours: s!.fastHours);
});

/// Finished fasts, newest first.
final fastsProvider = StreamProvider<List<FastRow>>(
  (ref) => ref.watch(dbProvider).watchFasts(),
);

/// Foods that log themselves on the days picked.
final repeatFoodsProvider = StreamProvider<List<RepeatFoodRow>>(
  (ref) => ref.watch(dbProvider).watchRepeatFoods(),
);

/// The typeface picked in Settings → Themes & appearance.
final fontProvider = Provider<AppFont>(
  (ref) => AppFont.byName(
    ref.watch(settingsProvider.select((s) => s.valueOrNull?.fontFamily)),
  ),
);

final themeModeProvider = Provider<ThemeMode>(
  (ref) => ref.watch(styleProvider).effectiveMode,
);

// ── Exercises & routines ────────────────────────────────────────────────────

final exercisesProvider = StreamProvider<List<ExerciseRow>>(
  (ref) => ref.watch(dbProvider).watchExercises(),
);

/// When each muscle group was last trained — for the "Picked for you"
/// workout.
final lastTrainedProvider = StreamProvider<Map<MuscleGroup, DateTime>>(
  (ref) => ref.watch(dbProvider).watchLastTrained(),
);

final routinesProvider = StreamProvider<List<RoutineDetail>>(
  (ref) => ref.watch(dbProvider).watchRoutines(),
);

/// Every exercise by id, archived ones too — to name what a swap replaced.
final allExercisesByIdProvider = StreamProvider<Map<int, ExerciseRow>>(
  (ref) => ref
      .watch(dbProvider)
      .watchAllExercises()
      .map((rows) => {for (final e in rows) e.id: e}),
);

// ── Places, programs & training conditions ──────────────────────────────────

final placesProvider = StreamProvider<List<PlaceRow>>(
  (ref) => ref.watch(dbProvider).watchPlaces(),
);

final programsProvider = StreamProvider<List<ProgramDetail>>(
  (ref) => ref.watch(dbProvider).watchPrograms(),
);

/// Program id → the day of its latest finished workout.
final lastProgramDaysProvider = StreamProvider<Map<int, int>>(
  (ref) => ref.watch(dbProvider).watchLastProgramDays(),
);

/// Exercise id → the user's best estimated one-rep max on it, in grams.
final bestLiftsProvider = StreamProvider<Map<int, int>>(
  (ref) => ref.watch(dbProvider).watchBestLifts(),
);

/// Where the user trains today and how — the same answer
/// `AppDatabase.trainingConditions` gives, kept live for the screens.
final trainingConditionsProvider = Provider<TrainingConditions>((ref) {
  final settings = ref.watch(settingsProvider).valueOrNull;
  final places = ref.watch(placesProvider).valueOrNull ?? const [];
  final place = places
      .where((p) => p.id == settings?.activePlaceId)
      .firstOrNull;
  return TrainingConditions(
    place: place?.name,
    equipment: place == null ? null : parseEquipment(place.equipment),
    weights: parseWeights(place?.weights),
    strength: place?.weights == null
        ? const {}
        : ref.watch(bestLiftsProvider).valueOrNull ?? const {},
    lowImpactOnly: settings?.lowImpactOnly ?? false,
  );
});

// ── Workouts ────────────────────────────────────────────────────────────────

final activeWorkoutProvider = StreamProvider<WorkoutRow?>(
  (ref) => ref.watch(dbProvider).watchActiveWorkout(),
);

final workoutDetailProvider = StreamProvider.autoDispose
    .family<WorkoutDetail?, int>(
      (ref, id) => ref.watch(dbProvider).watchWorkoutDetail(id),
    );

final workoutHistoryProvider = StreamProvider<List<WorkoutSummary>>(
  (ref) => ref.watch(dbProvider).watchWorkoutHistory(),
);

/// Just the newest finished workout — what Today shows. A one-row query, so
/// ticking off sets mid-workout doesn't recount the whole history for it.
final lastWorkoutProvider = StreamProvider<WorkoutSummary?>(
  (ref) => ref
      .watch(dbProvider)
      .watchWorkoutHistory(limit: 1)
      .map((rows) => rows.firstOrNull),
);

/// Last time's sets for an exercise — the "Previous" column — from the
/// workouts before the one on screen. Read once per screen.
final previousSetsProvider = FutureProvider.autoDispose
    .family<List<WorkoutSetRow>, ({int exerciseId, int workoutId})>(
      (ref, key) => ref
          .watch(dbProvider)
          .previousSets(key.exerciseId, beforeWorkoutId: key.workoutId),
    );

/// For a workout on screen: each exercise's done sets from every earlier
/// finished workout — what its personal records are measured against.
final setsBeforeProvider = FutureProvider.autoDispose
    .family<Map<int, List<WorkoutSetRow>>, ({int workoutId, String exercises})>(
      (ref, key) => ref.watch(dbProvider).setsBefore([
        for (final id in key.exercises.split(',')) ?int.tryParse(id),
      ], workoutId: key.workoutId),
    );

// ── Body ────────────────────────────────────────────────────────────────────

final bodyEntriesProvider = StreamProvider<List<BodyEntryRow>>(
  (ref) => ref.watch(dbProvider).watchBodyEntries(),
);

/// The newest value of each metric that has one.
final latestBodyProvider = Provider<Map<BodyMetric, BodyEntryRow>>((ref) {
  final entries = ref.watch(bodyEntriesProvider).valueOrNull ?? const [];
  final latest = <BodyMetric, BodyEntryRow>{};
  for (final e in entries) {
    latest.putIfAbsent(e.metric, () => e); // newest first
  }
  return latest;
});

/// Weigh-ins, newest first.
final weightHistoryProvider = Provider<List<BodyEntryRow>>(
  (ref) => [
    for (final e in ref.watch(bodyEntriesProvider).valueOrNull ?? const [])
      if (e.metric == BodyMetric.weight) e,
  ],
);

// ── Steps ───────────────────────────────────────────────────────────────────

/// Today's date. `FitnsApp` moves it on when the app resumes on a new day,
/// so the step counts below never get stuck on yesterday.
final todayProvider = StateProvider<DateTime>(
  (ref) => startOfDay(DateTime.now()),
);

final todayStepsProvider = StreamProvider<int>(
  (ref) => ref.watch(dbProvider).watchStepsOn(ref.watch(todayProvider)),
);

/// The last 7 days including today, oldest first, zero-filled.
final weekStepsProvider = StreamProvider<List<({DateTime day, int steps})>>((
  ref,
) {
  final today = ref.watch(todayProvider);
  final from = today.subtract(const Duration(days: 6));
  return ref.watch(dbProvider).watchStepsSince(from).map((rows) {
    final byDay = {for (final r in rows) r.day: r.steps};
    return [
      for (var i = 0; i < 7; i++)
        (
          day: from.add(Duration(days: i)),
          steps: byDay[dayKey(from.add(Duration(days: i)))] ?? 0,
        ),
    ];
  });
});

/// A day's steps per hour, midnight first.
final hourlyStepsProvider = StreamProvider.autoDispose
    .family<List<int>, DateTime>(
      (ref, day) => ref.watch(dbProvider).watchHourlySteps(day),
    );

/// Every day with steps, by `dayKey` — for streaks, records and the week
/// and month charts.
final stepHistoryProvider = StreamProvider.autoDispose<Map<String, int>>(
  (ref) => ref
      .watch(dbProvider)
      .watchAllDailySteps()
      .map((rows) => {for (final r in rows) r.day: r.steps}),
);

/// The average steps per clock hour over the 14 days before today — the
/// usual day that today's finish is projected from.
final usualStepHoursProvider = FutureProvider.autoDispose<List<double>>((
  ref,
) async {
  final today = ref.watch(todayProvider);
  final byDay = await ref
      .watch(dbProvider)
      .hourlyStepsBetween(today.subtract(const Duration(days: 14)), today);
  return averageHours(byDay.values);
});

final stepSensorProvider = Provider<StepSensor>((ref) => const StepSensor());

final motionSensorsProvider = Provider<MotionSensors>(
  (ref) => const MotionSensors(),
);

final stepTrackerProvider = Provider<StepTracker>((ref) {
  final tracker = StepTracker(
    ref.watch(stepSensorProvider),
    ref.watch(dbProvider),
  );
  ref.onDispose(tracker.stop);
  return tracker;
});

/// What the step sensor last reported. Null until the first check.
final stepStatusProvider = StateProvider<StepSensorStatus?>((ref) => null);

// ── Rest alerts ─────────────────────────────────────────────────────────────

final restAlertsProvider = Provider<RestAlerts>((ref) => const RestAlerts());

final remindersProvider = Provider<Reminders>((ref) => const Reminders());

/// What's done today, for the reminders to skip. Null until loaded.
final doneTodayProvider = Provider<DoneToday?>((ref) {
  final today = ref.watch(todayProvider);
  final logs = ref.watch(foodLogsProvider(today)).valueOrNull;
  final last = ref.watch(lastWorkoutProvider);
  if (logs == null || last.isLoading) return null;
  final active = ref.watch(activeWorkoutProvider).valueOrNull;
  bool isToday(DateTime? t) => t != null && isSameDay(t, today);
  return (
    day: today,
    meals: {for (final l in logs) l.meal},
    trained:
        isToday(last.valueOrNull?.workout.startedAt) ||
        isToday(active?.startedAt),
  );
});

/// Whether rest alerts can reach a locked phone. Invalidated on resume — the
/// user may have just changed it in system settings.
final restAlertStatusProvider = FutureProvider.autoDispose<RestAlertStatus>(
  (ref) => ref.watch(restAlertsProvider).status(),
);

// ── Sleep ───────────────────────────────────────────────────────────────────

/// The last 14 nights, newest first.
final recentSleepProvider = StreamProvider<List<SleepLogRow>>(
  (ref) => ref
      .watch(dbProvider)
      .watchSleepSince(
        ref.watch(todayProvider).subtract(const Duration(days: 13)),
      ),
);

// ── Home-screen widget ──────────────────────────────────────────────────────

final homeWidgetProvider = Provider<HomeWidget>((ref) => const HomeWidget());

final healthConnectProvider = Provider<HealthConnect>(
  (ref) => const HealthConnect(),
);

/// Sends text to another app (the AI food prompt).
final shareTextProvider = Provider<ShareText>((ref) => const ShareText());

final barcodeScannerProvider = Provider<BarcodeScanner>(
  (ref) => const BarcodeScanner(),
);

/// What the home-screen widget should show right now. Null until the data
/// it's made from has loaded, so a half-loaded state never reaches it.
/// Calories for each of the last 7 days, by `dayKey`.
final weekNutritionProvider =
    StreamProvider<Map<String, ({int kcal, int proteinTenths})>>((ref) {
      final today = ref.watch(todayProvider);
      return ref
          .watch(dbProvider)
          .watchDailyNutrition(
            today.subtract(const Duration(days: 6)),
            today.add(const Duration(days: 1)),
          );
    });

// Auto-disposing, like the burn it shows; the app keeps it listened to.
final widgetDataProvider = Provider.autoDispose<WidgetData?>((ref) {
  final today = ref.watch(todayProvider);
  final weekSteps = ref.watch(weekStepsProvider).valueOrNull;
  final weekWater = ref.watch(waterWeekProvider(today)).valueOrNull;
  final weekFood = ref.watch(weekNutritionProvider).valueOrNull;
  final routines = ref.watch(routinesProvider).valueOrNull;
  final settings = ref.watch(settingsProvider).valueOrNull;
  final steps = ref.watch(todayStepsProvider).valueOrNull;
  final logs = ref.watch(foodLogsProvider(today)).valueOrNull;
  final programs = ref.watch(programsProvider).valueOrNull;
  final lastDays = ref.watch(lastProgramDaysProvider).valueOrNull;
  final history = ref.watch(workoutHistoryProvider).valueOrNull;
  if (settings == null || steps == null || logs == null) return null;
  String? next;
  var nextExercises = 0;
  for (final p in programs ?? const <ProgramDetail>[]) {
    final n = nextProgramDay(p, lastDays?[p.program.id]);
    if (n != null) {
      final routine = p.days[n.index].routine!;
      next = routine.name;
      for (final r in routines ?? const <RoutineDetail>[]) {
        if (r.routine.id == routine.id) nextExercises = r.items.length;
      }
      break;
    }
  }
  final week = <WeekDayRings>[
    for (var i = 6; i >= 0; i--)
      () {
        final day = today.subtract(Duration(days: i));
        final key = dayKey(day);
        final s = weekSteps?.where((d) => isSameDay(d.day, day)).firstOrNull;
        final w = weekWater?.where((d) => isSameDay(d.day, day)).firstOrNull;
        return (
          steps: goalPercent(s?.steps ?? 0, settings.dailyStepGoal),
          water: goalPercent(
            w?.logs.fold<int>(0, (sum, l) => sum + l.ml) ?? 0,
            settings.waterGoalMl,
          ),
          kcal: goalPercent(weekFood?[key]?.kcal ?? 0, settings.calorieGoal),
        );
      }(),
  ];
  final lines = weightLines(
    weights: ref.watch(weightHistoryProvider),
    target: settings.targetWeightGrams,
    units: ref.watch(unitsProvider),
    now: today,
  );
  return widgetData(
    day: today,
    steps: steps,
    stepGoal: settings.dailyStepGoal,
    kcalEaten: logs.fold(0, (sum, l) => sum + l.kcal),
    kcalGoal: settings.calorieGoal,
    nextWorkout: next,
    streakWeeks: weekStreak([
      for (final h in history ?? const <WorkoutSummary>[]) h.workout.startedAt,
    ], today),
    proteinTenths: logs.fold(0, (sum, l) => sum + l.proteinTenths),
    carbsTenths: logs.fold(0, (sum, l) => sum + l.carbsTenths),
    fatTenths: logs.fold(0, (sum, l) => sum + l.fatTenths),
    proteinGoalG: settings.proteinGoalG,
    carbsGoalG: settings.carbsGoalG,
    fatGoalG: settings.fatGoalG,
    week: week,
    trainedThisWeek: trainedDaysOfWeek([
      for (final h in history ?? const <WorkoutSummary>[]) h.workout.startedAt,
    ], today),
    weekTarget: settings.trainingDaysPerWeek ?? 3,
    nextExercises: nextExercises,
    burned: () {
      final b = ref.watch(todayBurnProvider).valueOrNull;
      return b == null ? 0 : b.workouts + b.steps + b.cycling + b.activities;
    }(),
    burnTarget: ref.watch(burnTargetProvider)?.targetKcal ?? 0,
    weight: lines.weight,
    weightNote: lines.weightNote,
    weightProgress: lines.weightProgress,
    motivation: motivationLine(
      goal: settings.weightGoal,
      now: DateTime.now(),
      trainedToday: trainedDaysOfWeek([
        for (final h in history ?? const <WorkoutSummary>[])
          h.workout.startedAt,
      ], today)[today.weekday - 1],
    ),
  );
});

/// The weight widget's lines: the latest weigh-in, then how far to the
/// target weight — or, without one, the change over the last week.
({String weight, String weightNote, int weightProgress}) weightLines({
  required List<BodyEntryRow> weights,
  required int? target,
  required UnitSystem units,
  required DateTime now,
}) {
  if (weights.isEmpty) {
    return (weight: '', weightNote: 'Log your weight', weightProgress: -1);
  }
  final latest = weights.first.value;
  if (target != null && target != latest) {
    final start = weights.last.value;
    final span = (target - start).abs();
    final done = span == 0
        ? 100
        : ((1 - (target - latest).abs() / span) * 100).round().clamp(0, 100);
    return (
      weight: formatMass(latest, units),
      weightNote: '${formatMass((target - latest).abs(), units)} to go',
      weightProgress: done,
    );
  }
  final weekAgo = now.subtract(const Duration(days: 7));
  final before = weights
      .where((w) => !w.measuredAt.isAfter(weekAgo))
      .firstOrNull;
  final change = before == null ? null : latest - before.value;
  return (
    weight: formatMass(latest, units),
    weightNote: change == null
        ? 'Latest weigh-in'
        : change == 0
        ? 'Same as a week ago'
        : '${change > 0 ? '+' : '−'}${formatMass(change.abs(), units)} this week',
    weightProgress: target == null ? -1 : 100,
  );
}

// ── Progress photos ─────────────────────────────────────────────────────────

final progressPhotosProvider = StreamProvider<List<ProgressPhotoRow>>(
  (ref) => ref.watch(dbProvider).watchProgressPhotos(),
);

final photoSourceProvider = Provider<PhotoSource>((ref) => const PhotoSource());

final photoStudioProvider = Provider<PhotoStudio>((ref) => const PhotoStudio());

// ── Moments ─────────────────────────────────────────────────────────────────

/// Photos kept after workouts, rides and sessions, newest first.
final momentsProvider = StreamProvider<List<MomentRow>>(
  (ref) => ref.watch(dbProvider).watchMoments(),
);

// ── Cycle ───────────────────────────────────────────────────────────────────

final cycleStartsProvider = StreamProvider<List<DateTime>>(
  (ref) => ref.watch(dbProvider).watchCycleStarts(),
);

// ── Progress ────────────────────────────────────────────────────────────────

/// Every night ever logged, newest first.
final allSleepProvider = StreamProvider.autoDispose<List<SleepLogRow>>(
  (ref) => ref.watch(dbProvider).watchSleepSince(DateTime(2000)),
);

/// Water drunk each day, by `dayKey`.
final waterByDayProvider = StreamProvider.autoDispose<Map<String, int>>(
  (ref) => ref.watch(dbProvider).watchWaterByDay(),
);

/// Calories and protein for every day food was logged, by `dayKey`.
final allDailyNutritionProvider =
    StreamProvider.autoDispose<Map<String, ({int kcal, int proteinTenths})>>(
      (ref) => ref
          .watch(dbProvider)
          .watchDailyNutrition(
            DateTime(2000),
            ref.watch(todayProvider).add(const Duration(days: 1)),
          ),
    );

/// Done sets per muscle over the last 7 days, today included.
final weekSetsPerMuscleProvider =
    StreamProvider.autoDispose<Map<MuscleGroup, int>>(
      (ref) => ref
          .watch(dbProvider)
          .watchSetsPerMuscle(
            ref.watch(todayProvider).subtract(const Duration(days: 6)),
          ),
    );

// ── Food & water ────────────────────────────────────────────────────────────

/// The day the Food tab shows. Follows "today" until the user moves it.
final foodDayProvider = StateProvider<DateTime>(
  (ref) => ref.watch(todayProvider),
);

final foodLogsProvider = StreamProvider.family<List<FoodLogRow>, DateTime>(
  (ref, day) => ref.watch(dbProvider).watchFoodLogs(day),
);

/// The meals eaten again and again in [meal] over the last month.
final usualCombosProvider = FutureProvider.autoDispose
    .family<List<UsualCombo>, Meal>((ref, meal) async {
      // Logging food changes what's usual: watch the day's logs.
      final today = ref.watch(todayProvider);
      ref.watch(foodLogsProvider(today));
      final logs = await ref
          .read(dbProvider)
          .foodLogsSince(today.subtract(const Duration(days: 30)));
      return usualCombos(logs, meal);
    });

final foodsProvider = StreamProvider<List<FoodRow>>(
  (ref) => ref.watch(dbProvider).watchFoods(),
);

/// Each of the 7 days ending on [end] with its drinks, oldest first.
final waterWeekProvider =
    StreamProvider.family<
      List<({DateTime day, List<WaterLogRow> logs})>,
      DateTime
    >((ref, end) {
      final from = end.subtract(const Duration(days: 6));
      return ref.watch(dbProvider).watchWaterSince(from).map((rows) {
        return [
          for (var i = 0; i < 7; i++)
            (
              day: from.add(Duration(days: i)),
              logs: [
                for (final w in rows)
                  if (isSameDay(w.loggedAt, from.add(Duration(days: i)))) w,
              ],
            ),
        ];
      });
    });

/// The quick-add sizes from settings, in ml.
final waterPresetsProvider = Provider<List<int>>((ref) {
  final raw =
      ref.watch(
        settingsProvider.select((s) => s.valueOrNull?.waterPresetsMl),
      ) ??
      '250,500,750';
  return [
    for (final part in raw.split(','))
      if (int.tryParse(part.trim()) case final ml? when ml > 0) ml,
  ];
});

final waterBarProvider = Provider<WaterBar>((ref) => const WaterBar());

/// Screen-off breaks from Android, for automatic sleep.
final screenBreaksProvider = Provider<ScreenBreaks>(
  (ref) => const ScreenBreaks(),
);

/// Whether tonight's sleep can track itself (refreshed on resume).
final sleepTrackingProvider = FutureProvider<SleepTracking>(
  (ref) => ref.watch(screenBreaksProvider).status(),
);

/// Sleep logs itself (Settings → Sleep, or the switch on the sleep card).
final autoSleepProvider = Provider<bool>(
  (ref) =>
      ref.watch(settingsProvider.select((s) => s.valueOrNull?.autoSleep)) ??
      true,
);

/// Turns sleep tracking on or off.
Future<void> setAutoSleep(WidgetRef ref, bool on) => ref
    .read(dbProvider)
    .updateSettings(SettingsCompanion(autoSleep: Value(on)));

/// Walks, runs and bike rides that log themselves (Android's side).
final autoDetectBridgeProvider = Provider<AutoDetectBridge>(
  (ref) => const AutoDetectBridge(),
);

/// Which kinds log themselves, and whether they can (refreshed on resume).
final autoDetectProvider = FutureProvider<AutoDetectState>(
  (ref) => ref.watch(autoDetectBridgeProvider).state(),
);

/// What the water tracker in the notification bar should show right now.
/// Null until the data it's made from has loaded.
final waterBarStateProvider = Provider<WaterBarState?>((ref) {
  final today = ref.watch(todayProvider);
  final settings = ref.watch(settingsProvider).valueOrNull;
  final week = ref.watch(waterWeekProvider(today)).valueOrNull;
  if (settings == null || week == null) return null;
  return (
    on: settings.waterInNotificationBar,
    day: today,
    drunkMl: week.last.logs.fold(0, (sum, w) => sum + w.ml),
    goalMl: settings.waterGoalMl,
    presetsMl: ref.watch(waterPresetsProvider),
    imperial: ref.watch(unitsProvider) == UnitSystem.imperial,
  );
});

// ── Cycling ─────────────────────────────────────────────────────────────────

final rideTrackerProvider = Provider<RideTracker>((ref) => const RideTracker());

/// The bike ride being counted, read every two seconds while anything
/// watches. A ride that has stopped (from FITNS or its notification) is
/// booked here — once — and then reads as none.
final rideStatusProvider = StreamProvider.autoDispose<RideStatus?>((
  ref,
) async* {
  final tracker = ref.watch(rideTrackerProvider);
  Future<RideStatus?> read() async {
    final status = await tracker.status();
    if (status == null || status.running) return status;
    await bookStoppedRides(ref.read(dbProvider), tracker);
    return null;
  }

  yield await read();
  yield* Stream.periodic(const Duration(seconds: 2)).asyncMap((_) => read());
});

Future<void> _booking = Future.value();

/// Saves every ride that has stopped and isn't saved yet: the one Android
/// holds, and any set aside when a new ride started before FITNS was
/// opened. Runs on launch and resume too, so a ride stopped from the
/// notification is saved without opening the Cycling page. One at a time,
/// so a ride is never saved twice.
Future<void> bookStoppedRides(AppDatabase db, RideTracker tracker) {
  final next = _booking.then((_) => _bookStoppedRides(db, tracker));
  _booking = next.catchError((Object _) {});
  return next;
}

Future<void> _bookStoppedRides(AppDatabase db, RideTracker tracker) async {
  final weighIns =
      await (db.select(db.bodyEntries)
            ..where((e) => e.metric.equalsValue(BodyMetric.weight))
            ..orderBy([(e) => OrderingTerm.desc(e.measuredAt)]))
          .get();
  for (final ride in await tracker.finished()) {
    await bookRide(db, ride, weighIns);
    await tracker.forgetFinished(ride.startedAt);
  }
  final status = await tracker.status();
  if (status == null || status.running) return;
  await bookRide(db, status, weighIns);
  await tracker.clear();
}

/// Saves a stopped ride, with its distance and calories worked out — unless
/// it was already saved, or never got going (under a minute of pedalling).
Future<void> bookRide(
  AppDatabase db,
  RideStatus ride,
  List<BodyEntryRow> weighIns,
) => db.transaction(() async {
  final seconds = rideMoving(ride).inSeconds;
  // Under a minute on the move, with neither pedal turns nor 100 m of GPS
  // track: it never got going.
  if (seconds < 60 || (ride.revolutions <= 0 && ride.gpsMeters < 100)) {
    return;
  }
  final existing = await (db.select(
    db.bikeRides,
  )..where((r) => r.startedAt.equals(ride.startedAt))).get();
  if (existing.isNotEmpty) return;
  final started = ride.startedAt;
  final ended = switch (ride.stoppedAt) {
    final stopped? when !stopped.isBefore(started) => stopped,
    _ => started.add(rideMoving(ride)),
  };
  // One FITNS noticed gives way to whatever is logged for that time. One the
  // user started is always kept, and what logged itself meanwhile gives way.
  if (!ride.found) {
    await clearFound(db, started, ended);
  } else if ((await db.loggedBetween(started, ended)).isNotEmpty) {
    return;
  }
  final heart = await const HeartRateBridge().summary(started, ended);
  final cadence = averageCadence(ride.revolutions, ride.moving.inSeconds);
  final meters = rideMeters(ride);
  final gpsKmh = ride.gpsMeters >= 50 && ride.gpsMoving.inSeconds > 0
      ? ride.gpsMeters / ride.gpsMoving.inSeconds * 3.6
      : null;
  await db.addBikeRide(
    BikeRidesCompanion.insert(
      startedAt: started,
      endedAt: ended,
      movingSeconds: seconds,
      revolutions: ride.revolutions,
      distanceMeters: meters,
      kcal: rideKcal(
        movingSeconds: seconds,
        cadence: cadence,
        kmh: gpsKmh,
        weightKg: weighIns.isEmpty ? null : weighIns.first.value / 1000,
      ),
      route: Value(
        ride.route.length >= 4 ? encodeRoute(pairsOf(ride.route)) : null,
      ),
      auto: Value(ride.found),
      avgHeartRate: Value(heart?.avg),
      maxHeartRate: Value(heart?.max),
    ),
  );
});

/// Rides from the last five weeks, newest first — enough for this month
/// and this week.
final bikeRidesProvider = StreamProvider<List<BikeRideRow>>((ref) {
  final today = ref.watch(todayProvider);
  return ref
      .watch(dbProvider)
      .watchBikeRidesSince(today.subtract(const Duration(days: 35)));
});

/// Every ride ever: for the map of where you ride and the year in review.
final allBikeRidesProvider = StreamProvider.autoDispose<List<BikeRideRow>>(
  (ref) => ref.watch(dbProvider).watchBikeRidesSince(DateTime(2000)),
);

// ── Calories burned ─────────────────────────────────────────────────────────

/// What activity burned today, by source, in kcal.
typedef TodayBurn = ({int workouts, int steps, int cycling, int activities});

/// Activities logged by hand today.
final todayActivitiesProvider = StreamProvider<List<ActivityRow>>(
  (ref) => ref.watch(dbProvider).watchActivitiesOn(ref.watch(todayProvider)),
);

/// Activities logged by hand over the last two weeks, newest first.
final recentActivitiesProvider = StreamProvider<List<ActivityRow>>(
  (ref) => ref
      .watch(dbProvider)
      .watchActivitiesSince(
        ref.watch(todayProvider).subtract(const Duration(days: 13)),
      ),
);

/// Today's finished workouts, steps and bike rides, burned.
final todayBurnProvider = FutureProvider.autoDispose<TodayBurn>((ref) async {
  final today = ref.watch(todayProvider);
  final history = ref.watch(workoutHistoryProvider).valueOrNull ?? const [];
  final steps = ref.watch(todayStepsProvider).valueOrNull ?? 0;
  final rides = ref.watch(bikeRidesProvider).valueOrNull ?? const [];
  final logged = ref.watch(todayActivitiesProvider).valueOrNull ?? const [];
  final weights = ref.watch(weightHistoryProvider);
  final db = ref.read(dbProvider);
  var workouts = 0;
  for (final h in history) {
    final w = h.workout;
    if (w.endedAt == null || !isSameDay(w.startedAt, today)) continue;
    final detail = await db.watchWorkoutDetail(w.id).first;
    if (detail == null) continue;
    workouts +=
        workoutBurn(
          detail,
          length: w.endedAt!.difference(w.startedAt),
          weightGrams: weightAt(weights, w.startedAt),
        )?.kcal ??
        0;
  }
  return (
    workouts: workouts,
    steps: stepCalories(
      steps,
      weightGrams: weights.isEmpty ? null : weights.first.value,
      heightMm: ref.watch(
        settingsProvider.select((s) => s.valueOrNull?.heightMm),
      ),
    ),
    cycling: rides
        .where((r) => isSameDay(r.startedAt, today))
        .fold(0, (sum, r) => sum + r.kcal),
    activities: logged.fold(0, (sum, a) => sum + a.kcal),
  );
});

/// Today's burn target for this person's goal, from what's eaten. Null
/// until the plan's details are in: weight, height, birth year, sex, goal.
final burnTargetProvider = Provider.autoDispose<BurnTarget?>((ref) {
  final today = ref.watch(todayProvider);
  final s = ref.watch(settingsProvider).valueOrNull;
  final weights = ref.watch(weightHistoryProvider);
  final logs = ref.watch(foodLogsProvider(today)).valueOrNull ?? const [];
  if (s == null || weights.isEmpty) return null;
  final height = s.heightMm;
  final born = s.birthYear;
  final sex = s.sex;
  final goal = s.weightGoal;
  if (height == null || born == null || sex == null || goal == null) {
    return null;
  }
  return burnTarget(
    weightGrams: weights.first.value,
    heightMm: height,
    age: today.year - born,
    sex: sex,
    goal: goal,
    weeklyChangeGrams: s.weeklyChangeGrams,
    eatenKcal: logs.fold(0, (sum, l) => sum + l.kcal),
    calorieGoal: s.calorieGoal,
  );
});
