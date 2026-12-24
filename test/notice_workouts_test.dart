import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/core/training/notice_workouts.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  final now = DateTime(2026, 12, 24, 9);

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  /// Half an hour at [perMinute], from 7:00, standing still around it.
  Future<void> walk({int perMinute = 110}) async {
    var total = 1000;
    for (var m = 0; m < 60; m++) {
      if (m >= 15 && m < 45) total += perMinute;
      await db
          .into(db.stepSamples)
          .insert(
            StepSamplesCompanion.insert(
              at: DateTime(2026, 12, 24, 7).add(Duration(minutes: m)),
              total: total,
            ),
          );
    }
  }

  test('a brisk half hour is offered once, and logged once', () async {
    await walk();
    await noticeWorkouts(db, now: now);
    await noticeWorkouts(db, now: now);
    final found = (await db.watchDetected().first).single;
    expect(found.kind, ActivityKind.walking);
    expect(found.minutes, inInclusiveRange(28, 32));

    final undo = await db.logDetected(found, kcal: 25, note: 'x');
    expect(undo, isNotNull);
    // A second tap does nothing.
    expect(await db.logDetected(found, kcal: 25), isNull);
    expect(await db.select(db.activities).get(), hasLength(1));
    expect(await db.watchDetected().first, isEmpty);

    // Undone, it waits for an answer again.
    await undo!();
    expect(await db.select(db.activities).get(), isEmpty);
    expect(await db.watchDetected().first, hasLength(1));
  });

  test('one that was turned down never comes back', () async {
    await walk();
    await noticeWorkouts(db, now: now);
    final found = (await db.watchDetected().first).single;
    await db.answerDetected(found.id, DetectedStatus.dismissed);
    await noticeWorkouts(db, now: now);
    expect(await db.watchDetected().first, isEmpty);
  });

  test('nothing is noticed with the setting off, or while a workout was '
      'logged', () async {
    await walk();
    await db.updateSettings(
      const SettingsCompanion(autoWorkouts: Value(false)),
    );
    await noticeWorkouts(db, now: now);
    expect(await db.watchDetected().first, isEmpty);

    await db.updateSettings(const SettingsCompanion(autoWorkouts: Value(true)));
    await db.addActivity(
      ActivitiesCompanion.insert(
        startedAt: DateTime(2026, 12, 24, 7, 20),
        kind: ActivityKind.running,
        minutes: 20,
        kcal: 200,
      ),
    );
    await noticeWorkouts(db, now: now);
    expect(await db.watchDetected().first, isEmpty);
  });

  test('a ride from ExoMaps is offered, an old one is not', () async {
    TripRow ride(String id, DateTime start) => TripRow(
      id: id,
      startedAt: start,
      endedAt: start.add(const Duration(minutes: 40)),
      kind: ActivityKind.cycling,
      distanceMeters: 9000,
      movingSeconds: 36 * 60,
      topSpeed: 280,
      track: '[]',
      places: '[]',
    );
    await noticeTrips(db, [
      ride('new', DateTime(2026, 12, 23, 18)),
      ride('old', DateTime(2026, 12, 10, 18)),
    ], now: now);
    final found = (await db.watchDetected().first).single;
    expect((found.kind, found.minutes), (ActivityKind.cycling, 36));
    expect(found.distanceMeters, 9000);
  });

  test('steps already counted are not burned twice', () async {
    DetectedWorkoutRow found(ActivityKind kind, {int? steps, int? meters}) =>
        DetectedWorkoutRow(
          id: 1,
          startedAt: now,
          endedAt: now,
          kind: kind,
          minutes: 30,
          steps: steps,
          distanceMeters: meters,
          status: DetectedStatus.waiting,
        );
    // 30 minutes on foot at 70 kg: 116 kcal walking, 308 running.
    expect(noticedKcal(found(ActivityKind.walking, steps: 3300)), 27);
    expect(noticedKcal(found(ActivityKind.walking, steps: 9000)), 0);
    expect(noticedKcal(found(ActivityKind.running, steps: 4950)), 175);
    expect(
      noticedKcal(found(ActivityKind.running, meters: 5000)),
      lessThan(200),
    );
    // No steps on a bike.
    expect(noticedKcal(found(ActivityKind.cycling, meters: 9000)), 228);
  });
}
