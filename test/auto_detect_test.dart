import 'package:drift/native.dart';
import 'package:fitns/core/steps/auto_detect.dart';
import 'package:fitns/core/steps/step_stats.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final day = DateTime(2026, 12, 23);
  DateTime at(int hour, [int minute = 0]) =>
      DateTime(day.year, day.month, day.day, hour, minute);

  DetectedBout walk(DateTime start, int minutes, int steps) => (
    kind: ActivityKind.walking,
    start: start,
    end: start.add(Duration(minutes: minutes)),
    steps: steps,
  );

  DetectedBout run(DateTime start, int minutes, int steps) => (
    kind: ActivityKind.running,
    start: start,
    end: start.add(Duration(minutes: minutes)),
    steps: steps,
  );

  test('the auto note carries the steps and reads back', () {
    final note = autoNote(3240);
    expect(note, 'Auto-detected · 3,240 steps');
    expect(isAutoNote(note), isTrue);
    expect(stepsInAutoNote(note), 3240);
    expect(isAutoNote('Morning run with Sam'), isFalse);
    expect(stepsInAutoNote(null), isNull);
  });

  test('a walk adds little beyond its steps; a run adds the effort of '
      'running', () {
    final w = walk(at(8), 30, 3000);
    final r = run(at(8), 30, 4800);
    final walkExtra = extraKcal(w, weightGrams: 70000, heightMm: 1700);
    final runExtra = extraKcal(r, weightGrams: 70000, heightMm: 1700);
    final runSteps = stepCalories(4800, weightGrams: 70000, heightMm: 1700);
    expect(walkExtra, lessThan(40));
    expect(walkExtra, greaterThanOrEqualTo(0));
    // Steps and extra together: about (9.8 − 1) × 70 kg × 0.5 h ≈ 308.
    expect(runSteps + runExtra, inInclusiveRange(290, 320));
  });

  test('distance from steps: longer strides when running', () {
    expect(boutMeters(walk(at(8), 30, 3000), heightMm: 1700), 2116);
    expect(boutMeters(run(at(8), 30, 3000), heightMm: 1700), 3315);
  });

  test('found walks and runs are saved once, and never over something '
      'already logged', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    // A ride and a hand-logged swim already there.
    await db.addBikeRide(
      BikeRidesCompanion.insert(
        startedAt: at(17),
        endedAt: at(17, 40),
        movingSeconds: 2000,
        revolutions: 2500,
        distanceMeters: 12000,
        kcal: 300,
      ),
    );
    await db.addActivity(
      ActivitiesCompanion.insert(
        startedAt: at(12),
        kind: ActivityKind.swimming,
        minutes: 45,
        kcal: 350,
      ),
    );
    final saved = await bookDetected(db, [
      walk(at(8), 25, 2600),
      run(at(19), 20, 3200),
      walk(at(17, 10), 15, 1400), // during the ride
      walk(at(12, 20), 15, 1500), // during the swim
    ]);
    expect(saved.map((b) => b.start), [at(8), at(19)]);
    final logged = await db.watchActivitiesOn(day).first;
    final auto = logged.where((a) => isAutoNote(a.note)).toList();
    expect(auto.map((a) => (a.kind, a.minutes)), [
      (ActivityKind.walking, 25),
      (ActivityKind.running, 20),
    ]);
    expect(stepsInAutoNote(auto.first.note), 2600);
    expect(auto.first.distanceMeters, greaterThan(0));
    // The same walk sent again: it overlaps itself, so nothing new.
    await bookDetected(db, [walk(at(8), 25, 2600)]);
    expect(await db.watchActivitiesOn(day).first, hasLength(3));
  });

  test('a walk to the bike and the ride after it both count', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    // Start ride tapped in the walk's last minute.
    await db.addBikeRide(
      BikeRidesCompanion.insert(
        startedAt: at(8, 11).add(const Duration(seconds: 20)),
        endedAt: at(8, 40),
        movingSeconds: 1600,
        revolutions: 1800,
        distanceMeters: 8000,
        kcal: 200,
      ),
    );
    expect(await bookDetected(db, [walk(at(8), 12, 1200)]), hasLength(1));
  });

  test('a workout left open from the night before hides nothing', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db.startWorkout(now: at(0, 30));
    expect(await bookDetected(db, [walk(at(8), 25, 2600)]), hasLength(1));
  });

  test('calories follow the latest weigh-in', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db.addBodyEntries(at(6), {BodyMetric.weight: 60000});
    await db.addBodyEntries(at(7), {BodyMetric.weight: 100000});
    final r = run(at(19), 30, 4800);
    await bookDetected(db, [r]);
    expect(
      (await db.watchActivitiesOn(day).first).single.kcal,
      extraKcal(r, weightGrams: 100000),
    );
  });

  test('not over a workout either', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final id = await db.startWorkout(now: at(7));
    await db.finishWorkout(id, now: at(7, 50));
    final saved = await bookDetected(db, [run(at(7, 10), 30, 4500)]);
    expect(saved, isEmpty);
  });
}
