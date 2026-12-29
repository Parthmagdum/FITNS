// Screens for the FITNS walkthrough video, the README and the website: the
// real app, filled with a believable week, visited page by page and saved
// as phone-sized PNGs.
//
//   flutter test tool/video/capture_test.dart
//   flutter test --dart-define=LOOK=noir --dart-define=MODE=dark \
//     --dart-define=OUT=build/noir_dark tool/video/capture_test.dart
//
// LOOK is classic, noir or glass; MODE is light or dark; HOUR is the time
// of day the coach goes by; NAV is bar or button. Shots land in
// build/video_shots/ unless OUT says otherwise; tool/video/make_video.py
// turns them into the MP4. Not part of the test suite (it lives outside
// test/).

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/app.dart';
import 'package:fitns/core/conectr/conectr.dart';
import 'package:fitns/core/dates.dart';
import 'package:fitns/core/steps/auto_detect.dart';
import 'package:fitns/core/steps/step_sensor.dart';
import 'package:fitns/core/theme/app_theme.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:fitns/features/coach/coach_data.dart';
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

const _look = String.fromEnvironment('LOOK', defaultValue: 'classic');
const _mode = String.fromEnvironment('MODE', defaultValue: 'light');
const _hour = int.fromEnvironment('HOUR', defaultValue: 17);
const _nav = String.fromEnvironment('NAV', defaultValue: 'bar');
const _outPath = String.fromEnvironment(
  'OUT',
  defaultValue: 'build/video_shots',
);

/// Next to the `dart` that runs this: `<flutter>/bin/cache/dart-sdk/bin`.
final _fonts =
    '${File(Platform.resolvedExecutable).parent.path.split('/bin/cache/').first}'
    '/bin/cache/artifacts/material_fonts';
final _out = Directory(_outPath);
final _shot = GlobalKey();

final _choice = StyleChoice(
  AppStyle.values.byName(_look),
  ThemeMode.values.byName(_mode),
);

/// The time the shots are taken at.
final _now = startOfDay(
  DateTime.now(),
).add(const Duration(hours: _hour, minutes: 40));

/// CONECTR with something waiting: what an AI app suggested, and ExoMaps'
/// last rides. Made up, like everything else on these screens.
class _Conectr extends Conectr {
  const _Conectr();

  @override
  Future<ConectrStatus> status() async => ConectrStatus.ok;
  @override
  void listen(void Function() onChanged) {}
  @override
  Future<bool> sendSnapshot(String? json) async => true;
  @override
  Future<void> syncAi() async {}
  @override
  Future<bool> answer(String id, String status, {String? result}) async => true;
  @override
  Future<PendingBackup?> pendingBackup() async => null;
  @override
  Future<bool> writeBackup(String name, String json) async => true;

  @override
  Future<String?> requests() async => jsonEncode({
    'signedIn': true,
    'requests': [
      {
        'id': 'r1',
        'action': 'add_food',
        'summary': 'Ice cream, 1 bowl',
        'clientName': 'Claude',
        'payload': {
          'name': 'Ice cream',
          'serving': '1 bowl',
          'kcal': 210,
          'proteinG': 3.8,
          'carbsG': 24,
          'fatG': 10.5,
          'meal': 'snacks',
        },
      },
    ],
  });

  @override
  Future<String?> trips() async => jsonEncode({
    'format': 'exomaps-trips',
    'version': 2,
    'trips': [
      _trip('ride', 'Cycle', daysAgo: 0, hour: 7, km: 11.6, kmh: 17.5, seed: 4),
      _trip('walk', 'Walk', daysAgo: 1, hour: 18, km: 3.1, kmh: 5.2, seed: 9),
      _trip('ride2', 'Cycle', daysAgo: 3, hour: 7, km: 8.2, kmh: 16, seed: 2),
    ],
  });
}

/// A made-up loop through made-up streets, faster on the long straights.
Map<String, Object?> _trip(
  String id,
  String mode, {
  required int daysAgo,
  required int hour,
  required double km,
  required double kmh,
  required int seed,
}) {
  final rnd = math.Random(seed);
  final start = startOfDay(
    DateTime.now(),
  ).subtract(Duration(days: daysAgo)).add(Duration(hours: hour, minutes: 12));
  const legs = 9;
  // Corners of a wobbly loop, joined by gently bending streets.
  final corners = [
    for (var i = 0; i < legs; i++)
      (
        x: math.cos(i / legs * 2 * math.pi) * (0.75 + rnd.nextDouble() * 0.5),
        y: math.sin(i / legs * 2 * math.pi) * (0.45 + rnd.nextDouble() * 0.45),
      ),
  ];
  final way = <({double x, double y, double pace})>[];
  for (var i = 0; i < legs - 1; i++) {
    final a = corners[i], b = corners[i + 1];
    final pace = 0.72 + rnd.nextDouble() * 0.62;
    final bend = (rnd.nextDouble() - 0.5) * 0.16;
    for (var s = 0; s < 26; s++) {
      final t = s / 26;
      final off = math.sin(t * math.pi) * bend;
      way.add((
        x: a.x + (b.x - a.x) * t - (b.y - a.y) * off,
        y: a.y + (b.y - a.y) * t + (b.x - a.x) * off,
        // Slow into and out of the corners.
        pace: pace * (0.62 + 0.38 * math.sin(t * math.pi)),
      ));
    }
  }
  var length = 0.0;
  for (var i = 1; i < way.length; i++) {
    length += math.sqrt(
      math.pow(way[i].x - way[i - 1].x, 2) +
          math.pow(way[i].y - way[i - 1].y, 2),
    );
  }
  final meters = km * 1000 / length;
  const perDegree = 111320.0;
  final track = <List<num>>[];
  var seconds = 0.0, top = 0.0;
  for (final (i, p) in way.indexed) {
    final v = kmh * p.pace * (0.96 + rnd.nextDouble() * 0.08) * 1.12;
    if (i > 0) {
      final d =
          math.sqrt(
            math.pow(p.x - way[i - 1].x, 2) + math.pow(p.y - way[i - 1].y, 2),
          ) *
          meters;
      seconds += d / v * 3.6;
    }
    top = math.max(top, v);
    track.add([
      p.y * meters / perDegree,
      p.x * meters / perDegree,
      double.parse(v.toStringAsFixed(1)),
      seconds.round(),
    ]);
  }
  Map<String, Object?> place(String name, int i) => {
    'name': name,
    'lat': track[i][0],
    'lon': track[i][1],
  };
  return {
    'id': id,
    'mode': mode,
    'start': start.millisecondsSinceEpoch,
    'end': start.add(Duration(seconds: seconds.round())).millisecondsSinceEpoch,
    'distance_m': (km * 1000).round(),
    'moving_s': seconds.round(),
    'top_kmh': double.parse(top.toStringAsFixed(1)),
    'track': track,
    'places': [
      place('Home', 0),
      place('Lake road', 60),
      place('College', 112),
      place('Market', 165),
    ],
  };
}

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
  final now = _now;
  final today = startOfDay(now);
  await db.updateSettings(
    SettingsCompanion(
      themeMode: Value(_choice.stored),
      conectrAi: const Value(true),
      conectrTrips: const Value(true),
      dietType: const Value(DietType.eggetarian),
    ),
  );
  await db.updateSettings(
    const SettingsCompanion(
      setupDone: Value(true),
      tipsSeen: Value(true),
      swipeHintDone: Value(true),
      holdHintDone: Value(true),
      navStyle: Value(_nav),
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
  // The walk back from lunch, which FITNS noticed by itself.
  final lunch = today.add(const Duration(hours: 13, minutes: 4));
  await bookDetected(db, [
    (
      kind: ActivityKind.walking,
      start: lunch,
      end: lunch.add(const Duration(minutes: 14)),
      steps: 1546,
    ),
  ]);
}

void main() {
  testWidgets('capture the walkthrough', (tester) async {
    _out.createSync(recursive: true);
    await tester.runAsync(() async {
      for (final f in [
        'Inter',
        'Outfit',
        'SpaceGrotesk',
        'Sora',
        'Manrope',
        'PlusJakartaSans',
      ]) {
        await _font(f, ['assets/fonts/$f-Variable.ttf']);
      }
      await _font('Roboto', [
        '$_fonts/Roboto-Regular.ttf',
        '$_fonts/Roboto-Medium.ttf',
        '$_fonts/Roboto-Bold.ttf',
      ]);
      // Text with no family set falls back to the test font (bars): Inter.
      await _font('FlutterTest', ['assets/fonts/Inter-Variable.ttf']);
      await _font('MaterialIcons', ['$_fonts/MaterialIcons-Regular.otf']);
    });
    // Real shadows; tests draw them as solid shapes.
    debugDisableShadows = false;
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
            clockProvider.overrideWithValue(() => _now),
            conectrProvider.overrideWithValue(const _Conectr()),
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

    Future<void> scroll(double by) async {
      // The page's own list, not the sideways tab pager.
      final list = find.byWidgetPredicate(
        (w) =>
            w is Scrollable &&
            axisDirectionToAxis(w.axisDirection) == Axis.vertical,
      );
      final state = tester.state<ScrollableState>(list.hitTestable().first);
      final position = state.position;
      position.jumpTo(
        (position.pixels + by).clamp(0, position.maxScrollExtent),
      );
      await _settle(tester);
    }

    await _capture(tester, '01_today');
    await scroll(620);
    await _capture(tester, '02_today_more');
    await scroll(620);
    await _capture(tester, '03_today_end');
    await scroll(-6000);

    if (_nav == 'button') {
      // The FITNS button: tap for everything, hold for shortcuts.
      await tester.tap(find.byKey(const Key('quick-add')));
      await _settle(tester);
      await _capture(tester, '04_menu');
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
      await _capture(tester, '05_hold');
      await hold.moveTo(tester.getCenter(find.byKey(const Key('quick-add'))));
      await hold.up();
      await _settle(tester);
    }

    await tab('/coach', '06_coach');
    await scroll(640);
    await _capture(tester, '07_coach_more');
    await scroll(640);
    await _capture(tester, '08_coach_end');
    await scroll(-6000);
    final field = find.byKey(const Key('quick-log')).hitTestable();
    for (var i = 0; i < 12 && field.evaluate().isEmpty; i++) {
      await scroll(100);
    }
    await tester.tap(field.first);
    await _settle(tester);
    await tester.enterText(
      find.byKey(const Key('quick-log-text')),
      '2 roti, dal tadka, 500 ml water, ran 5 km',
    );
    await _settle(tester);
    await _capture(tester, '09_quick_log');
    Navigator.of(tester.element(find.byKey(const Key('quick-log-text')))).pop();
    await _settle(tester);

    router().push('/trip/ride');
    await _settle(tester);
    await _capture(tester, '10_trip');
    await scroll(520);
    await _capture(tester, '11_trip_areas');
    router().pop();
    await _settle(tester);
    await page('/trips', '12_trips');
    await page('/settings/conectr', '13_conectr');

    await tab('/workouts', '14_workouts');
    final last = await tester.runAsync(
      () => db.watchWorkoutHistory(limit: 1).first,
    );
    await page('/workout/${last!.first.workout.id}', '15_workout_detail');
    await tab('/food', '16_food');
    await page('/food/add/${dayKey(DateTime.now())}/dinner', '17_food_add');
    await page('/water', '18_water');
    await tab('/body', '19_body');
    await page('/steps', '20_steps');
    await page('/cycling', '21_cycling');
    await page('/progress', '22_progress');
    await page('/plan', '23_plan');
    await tab('/today', '_today_again');

    // Settings: from the gear on Today, sorted, with search.
    router().push('/settings');
    await _settle(tester);
    await _capture(tester, '24_settings');
    await tester.enterText(find.byKey(const Key('settings-search')), 'remind');
    await _settle(tester);
    await _capture(tester, '25_search');
    router().pop();
    await _settle(tester);
    await page('/settings/notifications', '26_reminders');
    await page('/settings/cycling', '27_ride_shortcuts');
    await page('/settings/activity', '28_activity');
    await page('/settings/appearance', '29_appearance');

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
    await _settle(tester);
    await _capture(tester, '30_today_running');
    router().push('/workout/$id/log');
    await _settle(tester, 20);
    await _capture(tester, '31_workout_live');

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    debugDisableShadows = true;
  });
}
