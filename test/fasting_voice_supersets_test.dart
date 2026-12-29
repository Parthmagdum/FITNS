import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fitns/core/dates.dart';
import 'package:fitns/core/fasting/fasting.dart';
import 'package:fitns/core/insights.dart';
import 'package:fitns/core/notifications/reminders.dart';
import 'package:fitns/core/training/supersets.dart';
import 'package:fitns/core/voice/cues.dart';
import 'package:fitns/data/backup.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/features/food/repeat_foods.dart';
import 'package:fitns/features/workouts/rest_timer.dart';
import 'package:fitns/features/workouts/workout_voice.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('supersets', () {
    test('neighbours sharing a group are joined; others are not', () {
      expect(supersetLinks([1, 1, null, 4, 4, 4, 9]), [
        true,
        false,
        false,
        true,
        true,
        false,
      ]);
      // The same group apart (moved away from its partner) isn't joined.
      expect(supersetLinks([1, null, 1]), [false, false]);
    });

    test('groups come back from links, numbered by their first', () {
      expect(supersetGroups([true, false, false, true, true, false], 7), [
        0,
        0,
        null,
        3,
        3,
        3,
        null,
      ]);
      expect(supersetGroups([], 1), [null]);
    });

    test('rest comes only after the last of a superset', () {
      final groups = [1, 1, null, 4, 4];
      expect(
        [for (var i = 0; i < 5; i++) restsAfter(groups, i)],
        [false, true, true, false, true],
      );
    });

    test('labels: A1, A2, then B1 for the next superset', () {
      expect(supersetLabels([1, 1, null, 4, 4, 4]), [
        'A1',
        'A2',
        null,
        'B1',
        'B2',
        'B3',
      ]);
    });

    test('next set goes round a superset, then on to what follows', () {
      final groups = [1, 1, null];
      // A1 set 1 just ticked → A2 set 1.
      expect(
        nextSet(
          [
            [true, false],
            [false, false],
            [false],
          ],
          groups,
          index: 0,
        ),
        (exercise: 1, set: 0),
      );
      // A2 set 1 ticked → back to A1 set 2.
      expect(
        nextSet(
          [
            [true, false],
            [true, false],
            [false],
          ],
          groups,
          index: 1,
        ),
        (exercise: 0, set: 1),
      );
      // The superset finished → the exercise after it.
      expect(
        nextSet(
          [
            [true, true],
            [true, true],
            [false],
          ],
          groups,
          index: 1,
        ),
        (exercise: 2, set: 0),
      );
      // Everything done.
      expect(
        nextSet(
          [
            [true],
            [true],
          ],
          [null, null],
          index: 1,
        ),
        isNull,
      );
    });
  });

  group('voice cues', () {
    test('durations read the way they are said', () {
      expect(spokenDuration(const Duration(seconds: 45)), '45 seconds');
      expect(spokenDuration(const Duration(seconds: 60)), '1 minute');
      expect(spokenDuration(const Duration(seconds: 90)), '1 minute 30');
      expect(spokenDuration(const Duration(seconds: 180)), '3 minutes');
      expect(restCue(const Duration(seconds: 90)), 'Rest 1 minute 30.');
      expect(
        nextCue('Bench press', set: 3, of: 4),
        'Next: Bench press, set 3 of 4.',
      );
      expect(restOverCue(null), 'Rest over.');
    });

    testWidgets('the rest timer warns 10 s before the end of a long rest', (
      tester,
    ) async {
      final now = DateTime(2026, 12, 1, 18);
      var warned = 0;
      final timer = RestTimerController(
        clock: () => now,
        onWarning: () => warned++,
      );
      addTearDown(timer.dispose);
      timer.start(const Duration(seconds: 30));
      await tester.pump(const Duration(seconds: 19));
      expect(warned, 0);
      await tester.pump(const Duration(seconds: 2));
      expect(warned, 1);
      // A short rest has no warning: it would talk over the whole of it.
      timer.start(const Duration(seconds: 15));
      await tester.pump(const Duration(seconds: 16));
      expect(warned, 1);
    });
  });

  group('fasting', () {
    final start = DateTime(2026, 12, 20, 20);

    test('labels, ends and progress', () {
      expect(fastLabel(16), '16:8');
      expect(fastLabel(24), '24 h');
      expect(fastEnd(start, 16), DateTime(2026, 12, 21, 12));
      expect(fastFraction(start, 16, start.add(const Duration(hours: 8))), 0.5);
      expect(fastFraction(start, 16, start.add(const Duration(hours: 20))), 1);
      expect(formatFastTime(const Duration(hours: 13, minutes: 5)), '13h 05m');
      expect(
        fastStatus(start, 16, start.add(const Duration(hours: 10))),
        '6h 00m to go',
      );
      expect(
        fastStatus(start, 16, start.add(const Duration(hours: 17))),
        'Goal reached · 1h 00m over',
      );
    });

    test('streak counts goal fasts on days in a row', () {
      PastFast f(int day, int hours) => (
        start: DateTime(2026, 12, day - 1, 20),
        end: DateTime(2026, 12, day - 1, 20).add(Duration(hours: hours)),
        goalHours: 16,
      );
      final today = DateTime(2026, 12, 22, 9);
      expect(fastStreak([f(22, 16), f(21, 17), f(20, 16)], today), 3);
      // Yesterday's still counts until today's is done.
      expect(fastStreak([f(21, 16), f(20, 16)], today), 2);
      // A short one breaks it.
      expect(fastStreak([f(22, 16), f(21, 10), f(20, 16)], today), 1);
      expect(fastStreak([f(19, 16)], today), 0);
    });

    test('a fast in progress asks for one notification at its end', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final settings = (await db.getSettings()).copyWith(
        fastStartedAt: Value(start),
        fastHours: 16,
      );
      final fast = remindersFor(settings).singleWhere((r) => r.id == 600);
      expect(fast.at, DateTime(2026, 12, 21, 12));
      expect(fast.text, contains('16 hours'));
    });
  });

  group('weight forecast', () {
    final now = DateTime(2026, 12, 1);

    test('a date when the pace heads to the goal, else none', () {
      expect(
        reachDate(from: 80000, target: 75000, gramsPerWeek: -500, now: now),
        now.add(const Duration(days: 70)),
      );
      // Gaining while the goal is to lose: no date.
      expect(
        reachDate(from: 80000, target: 75000, gramsPerWeek: 300, now: now),
        isNull,
      );
      // Barely moving, or years away.
      expect(
        reachDate(from: 80000, target: 75000, gramsPerWeek: -20, now: now),
        isNull,
      );
      expect(
        reachDate(from: 100000, target: 60000, gramsPerWeek: -100, now: now),
        isNull,
      );
    });

    test('milestones: the next whole kilos on the way', () {
      final m = weightMilestones(
        from: 80300,
        target: 77500,
        gramsPerWeek: -700,
        now: now,
      );
      expect(m.map((x) => x.grams), [80000, 79000, 78000]);
      expect(m.first.at.isBefore(m.last.at), isTrue);
      // Gaining, in pounds.
      expect(
        weightMilestones(
          from: 60000,
          target: 62000,
          gramsPerWeek: 300,
          now: now,
          step: 454,
          count: 2,
        ).map((x) => x.grams),
        [60382, 60836],
      );
    });

    test('a jump of over a kilo in a couple of days is called water', () {
      WeighIn w(int day, int grams) =>
          (at: DateTime(2026, 12, day), grams: grams);
      expect(waterJump([w(1, 80000), w(2, 81400)]), 1400);
      expect(waterJump([w(1, 80000), w(2, 80600)]), isNull);
      // A week apart: could be real.
      expect(waterJump([w(1, 80000), w(8, 81400)]), isNull);
    });
  });

  test('weekday labels', () {
    expect(weekdaysLabel(everyDay), 'Every day');
    expect(weekdaysLabel(0x1f), 'Weekdays');
    expect(weekdaysLabel(0x60), 'Weekends');
    expect(weekdaysLabel(0x15), 'Mon, Wed, Fri');
  });

  group('database', () {
    late AppDatabase db;
    setUp(() => db = AppDatabase(NativeDatabase.memory()));
    tearDown(() => db.close());

    test('a fast starts, ends, is kept, and can be taken back', () async {
      final start = DateTime(2026, 12, 20, 20);
      await db.startFast(hours: 18, at: start);
      expect((await db.getSettings()).fastStartedAt, start);
      final id = await db.endFast(at: DateTime(2026, 12, 21, 15));
      expect(id, isNotNull);
      expect((await db.getSettings()).fastStartedAt, isNull);
      final kept = (await db.watchFasts().first).single;
      expect(kept.goalHours, 18);
      await db.resumeFast(kept);
      expect(await db.watchFasts().first, isEmpty);
      expect((await db.getSettings()).fastStartedAt, start);
    });

    test('a fast ended within a minute is dropped as a mistake', () async {
      final start = DateTime(2026, 12, 20, 20);
      await db.startFast(hours: 16, at: start);
      expect(
        await db.endFast(at: start.add(const Duration(seconds: 20))),
        isNull,
      );
      expect(await db.watchFasts().first, isEmpty);
    });

    test('repeating food goes in once on its days', () async {
      final monday = DateTime(2026, 12, 21);
      final sunday = DateTime(2026, 12, 20);
      final id = await db.quickAddFood(
        day: sunday,
        meal: Meal.breakfast,
        kcal: 120,
        name: 'Chai',
      );
      final log = (await db.watchFoodLogs(sunday).first).singleWhere(
        (l) => l.id == id,
      );
      // Weekdays only.
      await db.repeatFoodLog(log, weekdays: 0x1f);
      // Not again on the day it was made from, nor on a weekend.
      expect(await db.applyRepeatFoods(sunday), 0);
      expect(await db.applyRepeatFoods(DateTime(2026, 12, 26)), 0);
      expect(await db.applyRepeatFoods(monday), 1);
      expect(await db.applyRepeatFoods(monday), 0);
      final logged = await db.watchFoodLogs(monday).first;
      expect(logged.single.name, 'Chai');
      expect(logged.single.meal, Meal.breakfast);
      // Deleted that day: it stays deleted.
      await db.deleteFoodLog(logged.single.id);
      expect(await db.applyRepeatFoods(monday), 0);
    });

    Future<int> exercise(String key) async => (await (db.select(
      db.exercises,
    )..where((e) => e.seedKey.equals(key))).getSingle()).id;

    test('a superset is set up in a workout and kept in a routine', () async {
      final bench = await exercise('bench_press_bb');
      final row = await exercise('bent_over_row_bb');
      final squat = await exercise('goblet_squat');
      final routine = await db.saveRoutine(
        name: 'Push pull',
        items: [
          for (final id in [bench, row, squat])
            (exerciseId: id, targetSets: 2, targetReps: 8, restSeconds: 90),
        ],
        supersets: [0, 0, null],
      );
      final workoutId = await db.startWorkout(routineId: routine);
      var detail = (await db.watchWorkoutDetail(workoutId).first)!;
      final groups = [for (final e in detail.entries) e.item.supersetGroup];
      expect(supersetLabels(groups), ['A1', 'A2', null]);

      // Rows join squats too; then bench splits off.
      final items = [for (final e in detail.entries) e.item.id];
      await db.setSupersetWithNext(items[1], linked: true);
      detail = (await db.watchWorkoutDetail(workoutId).first)!;
      expect(
        supersetLabels([for (final e in detail.entries) e.item.supersetGroup]),
        ['A1', 'A2', 'A3'],
      );
      await db.setSupersetWithNext(items[0], linked: false);
      detail = (await db.watchWorkoutDetail(workoutId).first)!;
      expect(
        supersetLabels([for (final e in detail.entries) e.item.supersetGroup]),
        [null, 'A1', 'A2'],
      );

      // Only the last of the superset rests; the cue goes round it.
      const rest = Duration(seconds: 90);
      expect(restAfterSet(detail, items[1], rest), Duration.zero);
      expect(restAfterSet(detail, items[2], rest), rest);
      final firstRowSet = detail.entries[1].sets.first;
      await db.updateSet(
        firstRowSet.id,
        const WorkoutSetsCompanion(reps: Value(8), done: Value(true)),
      );
      detail = (await db.watchWorkoutDetail(workoutId).first)!;
      expect(nextSetCue(detail, items[1]), contains('set 1 of 2'));
      expect(
        nextSetCue(detail, items[1]),
        startsWith('Next: ${detail.entries[2].exercise.name}'),
      );
    });

    test('backups carry fasts, repeating food and supersets', () async {
      await db.startFast(hours: 16, at: DateTime(2026, 12, 20, 20));
      await db.endFast(at: DateTime(2026, 12, 21, 12));
      final id = await db.quickAddFood(
        day: DateTime(2026, 12, 21),
        meal: Meal.snacks,
        kcal: 90,
        name: 'Banana',
      );
      final log = (await db.watchFoodLogs(DateTime(2026, 12, 21)).first)
          .singleWhere((l) => l.id == id);
      await db.repeatFoodLog(log, weekdays: everyDay);
      final text = await BackupService(db).export();

      final other = AppDatabase(NativeDatabase.memory());
      addTearDown(other.close);
      final backup = BackupService(other);
      await backup.restore(backup.parse(text));
      expect((await other.watchFasts().first).single.goalHours, 16);
      expect((await other.watchRepeatFoods().first).single.name, 'Banana');
    });
  });

  test('a backup from before fasting still restores', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final text = await BackupService(db).export();
    final old = text
        .replaceAll(RegExp(r'"fasts": \[\],?\s*'), '')
        .replaceAll(RegExp(r',\s*"repeatFoods": \[\]'), '');
    expect(old, isNot(contains('repeatFoods')));
    final backup = BackupService(db);
    await backup.restore(backup.parse(old));
    expect(await db.watchFasts().first, isEmpty);
    expect(dayKey(DateTime(2026, 12, 1)), '2026-12-01');
  });
}
