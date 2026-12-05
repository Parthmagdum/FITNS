// Screens for the FITNS walkthrough video: the real app, filled with a
// believable week, visited page by page and saved as phone-sized PNGs.
//
//   flutter test tool/video/capture_test.dart
//
// Shots land in build/video_shots/; tool/video/make_video.py turns them
// into the MP4. Not part of the test suite (it lives outside test/).

import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/app.dart';
import 'package:fitns/core/dates.dart';
import 'package:fitns/core/steps/step_sensor.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:fitns/features/cycling/ride_shortcuts.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

class _Steps extends StepSensor {
  const _Steps();
  @override
  Future<StepSensorStatus> status() async => StepSensorStatus.granted;
  @override
  Future<StepSensorStatus> requestPermission() async =>
      StepSensorStatus.granted;
  @override
  Stream<StepReading> readings() => const Stream.empty();
  @override
  Future<void> setBackgroundCounting(bool on) async {}
  @override
  Future<List<StepReading>> drainLog() async => const [];
}

const _flutter = 'C:/flutter/bin/cache/artifacts/material_fonts';
final _out = Directory('build/video_shots');
final _shot = GlobalKey();

Future<void> _font(String family, List<String> files) async {
  final loader = FontLoader(family);
  for (final f in files) {
    final bytes = File(f).readAsBytesSync();
    loader.addFont(Future.value(ByteData.view(bytes.buffer)));
  }
  await loader.load();
}

Future<void> _settle(WidgetTester tester, [int frames = 12]) async {
  for (var i = 0; i < frames; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _capture(WidgetTester tester, String name) async {
  // Pictures decode in real time.
  for (var i = 0; i < 4; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 120)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.runAsync(() async {
    final boundary =
        _shot.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File('${_out.path}/$name.png').writeAsBytesSync(png!.buffer.asUint8List());
  });
  // ignore: avoid_print
  print('shot $name');
}

Future<void> _seed(AppDatabase db) async {
  final now = DateTime.now();
  final today = startOfDay(now);
  await db.updateSettings(
    const SettingsCompanion(
      setupDone: Value(true),
      tipsSeen: Value(true),
      swipeHintDone: Value(true),
      holdHintDone: Value(true),
      navStyle: Value('button'),
      heightMm: Value(1780),
      birthYear: Value(1998),
      sex: Value(Sex.male),
      activityLevel: Value(ActivityLevel.moderate),
      weightGoal: Value(WeightGoal.lose),
      calorieGoal: Value(2200),
      proteinGoalG: Value(150),
      carbsGoalG: Value(230),
      fatGoalG: Value(70),
      waterGoalMl: Value(2500),
      dailyStepGoal: Value(10000),
      workoutReminderMinute: Value(18 * 60),
      waterReminders: Value(true),
      mealReminders: Value(true),
      allDaySteps: Value(true),
    ),
  );
  // A month of weigh-ins, trending down.
  for (var d = 30; d >= 0; d -= 2) {
    await db.addBodyEntries(today.subtract(Duration(days: d, hours: -7)), {
      BodyMetric.weight: 78400 - (30 - d) * 90 + (d % 4 == 0 ? 150 : 0),
    });
  }
  // A week of steps, and today's by the hour.
  final week = [8420, 11230, 6890, 12040, 9310, 10560];
  for (final (i, s) in week.indexed) {
    await db
        .into(db.dailySteps)
        .insert(
          DailyStepsCompanion.insert(
            day: dayKey(today.subtract(Duration(days: 6 - i))),
            steps: Value(s),
          ),
        );
  }
  var total = 0;
  for (var h = 7; h <= now.hour && h < 22; h++) {
    final s = [420, 950, 610, 380, 720, 1100, 540, 300, 860, 640][h % 10];
    total += s;
    await db
        .into(db.hourlySteps)
        .insert(
          HourlyStepsCompanion.insert(
            day: dayKey(today),
            hour: h,
            steps: Value(s),
          ),
        );
  }
  await db
      .into(db.dailySteps)
      .insert(
        DailyStepsCompanion.insert(
          day: dayKey(today),
          steps: Value(total == 0 ? 6240 : total),
        ),
      );
  // Food: breakfast and lunch.
  Future<FoodRow> food(
    String name,
    String serving,
    int kcal,
    int p,
    int c,
    int f,
  ) async {
    final id = await db.saveFood(
      name: name,
      servingLabel: serving,
      kcal: kcal,
      proteinTenths: p * 10,
      carbsTenths: c * 10,
      fatTenths: f * 10,
    );
    return (db.select(db.foods)..where((r) => r.id.equals(id))).getSingle();
  }

  for (final (meal, name, serving, kcal, p, c, f) in [
    (Meal.breakfast, 'Oats with milk', '1 bowl', 310, 13, 48, 7),
    (Meal.breakfast, 'Banana', '1 medium', 105, 1, 27, 0),
    (Meal.lunch, 'Chicken breast, grilled', '150 g', 248, 46, 0, 5),
    (Meal.lunch, 'Rice, cooked', '1 cup', 205, 4, 45, 0),
    (Meal.lunch, 'Dal', '1 bowl', 180, 12, 26, 3),
    (Meal.snacks, 'Greek yogurt', '1 cup', 130, 17, 9, 3),
  ]) {
    await db.logFood(
      await food(name, serving, kcal, p, c, f),
      servingsHundredths: 100,
      day: today,
      meal: meal,
      at: today.add(Duration(hours: meal == Meal.breakfast ? 8 : 13)),
    );
  }
  for (var i = 0; i < 4; i++) {
    await db.addWater(
      i == 3 ? 500 : 250,
      at: today.add(Duration(hours: 8 + i * 2)),
    );
  }
  await db.addSleep(
    sleptAt: today.subtract(const Duration(minutes: 70)),
    wokeAt: today.add(const Duration(hours: 6, minutes: 40)),
    quality: 4,
  );
  // Three workouts this week.
  final exercises = await db.select(db.exercises).get();
  for (final (i, name) in ['Push day', 'Legs', 'Pull day'].indexed) {
    final at = today.subtract(Duration(days: 5 - i * 2, hours: -18));
    final id = await db.startWorkout(
      now: at,
      template: (
        name: name,
        items: [
          for (final e in exercises.skip(i * 4).take(4))
            (exerciseId: e.id, targetSets: 3, targetReps: 10, restSeconds: 90),
        ],
      ),
    );
    await (db.update(db.workoutSets)..where((s) => s.done.equals(false))).write(
      WorkoutSetsCompanion(
        done: const Value(true),
        reps: const Value(10),
        weightGrams: Value(30000 + i * 10000),
        completedAt: Value(at.add(const Duration(minutes: 20))),
      ),
    );
    await db.finishWorkout(id, now: at.add(const Duration(minutes: 52)));
  }
  await db.addBikeRide(
    BikeRidesCompanion.insert(
      startedAt: today.subtract(const Duration(hours: 6)),
      endedAt: today.subtract(const Duration(hours: 5, minutes: 18)),
      movingSeconds: 2340,
      revolutions: 3900,
      distanceMeters: 14800,
      kcal: 410,
    ),
  );
}

void main() {
  testWidgets('capture the walkthrough', (tester) async {
    _out.createSync(recursive: true);
    await tester.runAsync(() async {
      await _font('Inter', ['assets/fonts/Inter-Variable.ttf']);
      await _font('Roboto', [
        '$_flutter/roboto-regular.ttf',
        '$_flutter/roboto-medium.ttf',
        '$_flutter/roboto-bold.ttf',
      ]);
      // Text with no family set falls back to the test font (bars): Inter.
      await _font('FlutterTest', ['assets/fonts/Inter-Variable.ttf']);
      await _font('MaterialIcons', ['$_flutter/materialicons-regular.otf']);
    });
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.runAsync(() => _seed(db));
    await tester.pumpWidget(
      RepaintBoundary(
        key: _shot,
        child: ProviderScope(
          overrides: [
            dbProvider.overrideWithValue(db),
            stepSensorProvider.overrideWithValue(const _Steps()),
            // A phone with the sensors for a ride, the button turned on.
            rideAvailableProvider.overrideWith((ref) async => true),
            rideBarProvider.overrideWith((ref) async => true),
          ],
          child: const FitnsApp(),
        ),
      ),
    );
    await _settle(tester, 20);
    final goRouter = GoRouter.of(tester.element(find.byType(PageView)));
    GoRouter router() => goRouter;
    Future<void> page(String path, String name) async {
      router().push(path);
      await _settle(tester);
      await _capture(tester, name);
      router().pop();
      await _settle(tester);
    }

    Future<void> tab(String path, String name) async {
      router().go(path);
      await _settle(tester);
      await _capture(tester, name);
    }

    await _capture(tester, '01_today');
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -900));
    await _settle(tester);
    await _capture(tester, '02_today_more');
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
    await _settle(tester);

    // The FITNS button: tap for everything, hold for shortcuts.
    await tester.tap(find.byKey(const Key('quick-add')));
    await _settle(tester);
    await _capture(tester, '03_menu');
    await tester.tapAt(const Offset(180, 60));
    await _settle(tester);
    final hold = await tester.startGesture(
      tester.getCenter(find.byKey(const Key('quick-add'))),
    );
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await hold.moveBy(const Offset(-4, -100));
    await _settle(tester, 6);
    await _capture(tester, '04_hold');
    await hold.moveTo(tester.getCenter(find.byKey(const Key('quick-add'))));
    await hold.up();
    await _settle(tester);

    await tab('/workouts', '05_workouts');
    final last = await tester.runAsync(
      () => db.watchWorkoutHistory(limit: 1).first,
    );
    await page('/workout/${last!.first.workout.id}', '06_workout_detail');
    await tab('/food', '07_food');
    await page('/food/add/${dayKey(DateTime.now())}/dinner', '08_food_add');
    await page('/water', '09_water');
    await tab('/body', '10_body');
    await page('/steps', '11_steps');
    await page('/cycling', '12_cycling');
    await page('/progress', '13_progress');
    await page('/plan', '14_plan');
    await tab('/today', '_today_again');

    // Settings: from the FITNS button, sorted, with search.
    router().push('/settings');
    await _settle(tester);
    await _capture(tester, '15_settings');
    await tester.enterText(find.byKey(const Key('settings-search')), 'remind');
    await _settle(tester);
    await _capture(tester, '16_search');
    router().pop();
    await _settle(tester);
    await page('/settings/notifications', '17_reminders');
    await page('/settings/cycling', '18_ride_shortcuts');
    await page('/settings/appearance', '19_appearance');

    // Glass.
    await tester.runAsync(
      () => db.updateSettings(
        const SettingsCompanion(
          themeMode: Value('glass'),
          glassBackdrop: Value('aurora'),
        ),
      ),
    );
    await _settle(tester, 20);
    await _capture(tester, '20_glass_today');
    await tester.runAsync(
      () => db.updateSettings(
        const SettingsCompanion(glassBackdrop: Value('nebula')),
      ),
    );
    await _settle(tester, 20);
    await tester.tap(find.byKey(const Key('quick-add')));
    await _settle(tester);
    await _capture(tester, '21_glass_menu');
    await tester.tapAt(const Offset(180, 60));
    await _settle(tester);
    await tester.runAsync(
      () =>
          db.updateSettings(const SettingsCompanion(themeMode: Value('light'))),
    );
    await _settle(tester, 20);

    // A workout, live.
    final id = await tester.runAsync(() async {
      final ex = await db.select(db.exercises).get();
      return db.startWorkout(
        template: (
          name: 'Upper body',
          items: [
            for (final e in ex.take(3))
              (
                exerciseId: e.id,
                targetSets: 3,
                targetReps: 10,
                restSeconds: 90,
              ),
          ],
        ),
      );
    });
    router().push('/workout/$id/log');
    await _settle(tester, 20);
    await _capture(tester, '22_workout_live');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
