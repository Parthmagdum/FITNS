import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/core/theme/app_theme.dart';
import 'package:fitns/core/wrapped.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:fitns/features/wrapped/wrapped_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

WorkoutSummary workout(DateTime at, {int minutes = 45, int kg = 1000}) => (
  workout: WorkoutRow(
    id: at.millisecondsSinceEpoch,
    name: 'Push',
    startedAt: at,
    endedAt: at.add(Duration(minutes: minutes)),
    inSetup: false,
  ),
  exerciseCount: 3,
  setCount: 9,
  volumeGrams: kg * 1000,
);

void main() {
  test('the year adds up, and other years stay out', () {
    final y = yearInReview(
      year: 2026,
      workouts: [
        workout(DateTime(2026, 3, 2)),
        workout(DateTime(2026, 3, 9)),
        workout(DateTime(2026, 3, 16)),
        workout(DateTime(2026, 7, 1)),
        workout(DateTime(2025, 12, 30)),
      ],
      steps: {'2026-01-01': 5000, '2026-05-05': 15000, '2025-12-31': 99999},
      rides: const [],
      sleep: [
        SleepLogRow(
          id: 1,
          sleptAt: DateTime(2026, 4, 1, 23),
          wokeAt: DateTime(2026, 4, 2, 6, 30),
          auto: false,
        ),
      ],
      foodDays: const ['2026-01-02', '2025-01-01'],
      weights: [
        BodyEntryRow(
          id: 1,
          measuredAt: DateTime(2026, 1, 5),
          metric: BodyMetric.weight,
          value: 80000,
        ),
        BodyEntryRow(
          id: 2,
          measuredAt: DateTime(2026, 12, 5),
          metric: BodyMetric.weight,
          value: 74500,
        ),
      ],
      topExercises: const [(name: 'Bench press', sets: 120)],
    );
    expect(y.workouts, 4);
    expect(y.trainingMinutes, 180);
    expect(y.volumeKg, 4000);
    expect(y.bestMonth, 3);
    expect(y.longestWeekStreak, 3);
    expect(y.steps, 20000);
    expect(y.bestStepDate, '2026-05-05');
    expect(y.avgSleepMinutes, 450);
    expect(y.foodDays, 1);
    expect(y.weightTo! - y.weightFrom!, -5500);
    expect(y.topExercise, 'Bench press');
  });

  test('January looks back on last year', () {
    expect(reviewYear(DateTime(2027, 1, 10)), 2026);
    expect(reviewYear(DateTime(2026, 12, 30)), 2026);
  });

  testWidgets('the story plays through to the card', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(() => tester.runAsync(db.close));
    await tester.runAsync(() async {
      final id = await db.startWorkout(now: DateTime(2026, 6, 1, 7));
      await db.finishWorkout(id, now: DateTime(2026, 6, 1, 8));
      await db.addWater(250, at: DateTime(2026, 6, 1));
      await db.addBikeRide(
        BikeRidesCompanion.insert(
          startedAt: DateTime(2026, 6, 2, 7),
          endedAt: DateTime(2026, 6, 2, 8),
          movingSeconds: 3000,
          revolutions: 0,
          distanceMeters: 21000,
          kcal: 400,
          auto: const Value(false),
        ),
      );
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [dbProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const WrappedScreen(year: 2026),
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
    expect(find.text('2026'), findsOneWidget);
    for (var i = 0; i < 8; i++) {
      if (find.byKey(const Key('wrapped-next')).evaluate().isEmpty) break;
      await tester.tap(find.byKey(const Key('wrapped-next')));
      await tester.pumpAndSettle();
    }
    expect(find.text('My year in training'), findsOneWidget);
    expect(find.text('21'), findsOneWidget); // km ridden
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
