import 'package:drift/native.dart';
import 'package:fitns/core/motivation/motivation.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<ExerciseRow> exercise(String name) async =>
      (db.select(db.exercises)..where((e) => e.name.equals(name))).getSingle();

  test(
    'a deleted workout comes back whole: exercises, sets, routine',
    () async {
      final bench = await exercise('Bench Press (Barbell)');
      final routineId = await db.saveRoutine(
        name: 'Push',
        items: [
          (exerciseId: bench.id, targetSets: 3, targetReps: 8, restSeconds: 90),
        ],
      );
      final id = await db.startWorkout(routineId: routineId);
      final before = (await db.watchWorkoutDetail(id).first)!;
      expect(before.entries.single.sets, hasLength(3));

      final undo = await db.deleteWorkoutUndoable(id);
      expect(await db.watchWorkoutDetail(id).first, isNull);
      await undo();
      final after = (await db.watchWorkoutDetail(id).first)!;
      expect(after.workout, before.workout);
      expect(after.entries.single.sets.map((s) => s.id), [
        for (final s in before.entries.single.sets) s.id,
      ]);
    },
  );

  test(
    'a deleted routine comes back, and its workouts point to it again',
    () async {
      final bench = await exercise('Bench Press (Barbell)');
      final routineId = await db.saveRoutine(
        name: 'Push',
        items: [
          (exerciseId: bench.id, targetSets: 2, targetReps: 8, restSeconds: 90),
        ],
      );
      final workoutId = await db.startWorkout(routineId: routineId);
      final undo = await db.deleteRoutineUndoable(routineId);
      Future<WorkoutRow> workout() => (db.select(
        db.workouts,
      )..where((w) => w.id.equals(workoutId))).getSingle();
      expect((await workout()).routineId, isNull);
      await undo();
      expect((await workout()).routineId, routineId);
      final routines = await db.watchRoutines().first;
      expect(
        routines.where((r) => r.routine.id == routineId).single.items,
        hasLength(1),
      );
    },
  );

  test('a deleted food comes back linked to what was logged from it', () async {
    final id = await db.saveFood(
      name: 'Poha',
      servingLabel: '1 plate',
      kcal: 250,
      proteinTenths: 50,
      carbsTenths: 400,
      fatTenths: 80,
    );
    final food = (await db.foodById(id))!;
    await db.logFood(
      food,
      servingsHundredths: 100,
      day: DateTime(2026, 12, 5),
      meal: Meal.breakfast,
    );
    final undo = await db.deleteFoodUndoable(id);
    expect(await db.foodById(id), isNull);
    await undo();
    expect((await db.foodById(id))?.name, 'Poha');
    final logs = await db.select(db.foodLogs).get();
    expect(logs.single.foodId, id);
  });

  test('sleep, body logs and period starts come back', () async {
    final night = DateTime(2026, 12, 4, 23);
    final sleepId = await db.addSleep(
      sleptAt: night,
      wokeAt: night.add(const Duration(hours: 8)),
      auto: true,
    );
    final row = (await db.select(db.sleepLogs).get()).single;
    var undo = await db.deleteSleepUndoable(row);
    expect(await db.select(db.sleepLogs).get(), isEmpty);
    await undo();
    final back = (await db.select(db.sleepLogs).get()).single;
    expect((back.id, back.auto), (sleepId, true));

    final at = DateTime(2026, 12, 5, 8);
    await db.addBodyEntries(at, {
      BodyMetric.weight: 72000,
      BodyMetric.waist: 820,
    });
    undo = await db.deleteBodyLogUndoable(at);
    expect(await db.select(db.bodyEntries).get(), isEmpty);
    await undo();
    expect(await db.select(db.bodyEntries).get(), hasLength(2));

    await db.addCycleStart(DateTime(2026, 11, 20));
    undo = await db.deleteCycleStartUndoable('2026-11-20');
    expect(await db.watchCycleStarts().first, isEmpty);
    await undo();
    expect(await db.watchCycleStarts().first, [DateTime(2026, 11, 20)]);
  });

  test('motivation: lines for the goal, a well-done after training', () {
    final noon = DateTime(2026, 12, 5, 13);
    expect(
      linesFor(WeightGoal.gain),
      contains(motivationLine(goal: WeightGoal.gain, now: noon)),
    );
    expect(
      linesFor(WeightGoal.lose),
      contains(motivationLine(goal: WeightGoal.lose, now: noon)),
    );
    final done = motivationLine(
      goal: WeightGoal.gain,
      now: noon,
      trainedToday: true,
    );
    expect(linesFor(WeightGoal.gain), isNot(contains(done)));
    // Each weekday's workout reminder is its own.
    final titles = {
      for (var d = 1; d <= 7; d++) workoutNudge(WeightGoal.gain, d).title,
    };
    expect(titles, hasLength(7));
  });
}
