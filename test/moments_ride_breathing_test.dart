import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:fitns/core/breathing/breathing.dart';
import 'package:fitns/core/cycling/ride_tracker.dart';
import 'package:fitns/core/cycling/route.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:fitns/features/moments/moments.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ride route', () {
    // The polyline format's own worked example.
    const example = '_p~iF~ps|U_ulLnnqC_mqNvxq`@';
    final points = [
      (lat: 38.5, lon: -120.2),
      (lat: 40.7, lon: -120.95),
      (lat: 43.252, lon: -126.453),
    ];

    test('encodes and decodes the standard example', () {
      expect(encodeRoute(points), example);
      final back = decodeRoute(example);
      expect(back, hasLength(3));
      for (var i = 0; i < 3; i++) {
        expect(back[i].lat, closeTo(points[i].lat, 1e-5));
        expect(back[i].lon, closeTo(points[i].lon, 1e-5));
      }
    });

    test('a damaged route decodes to nothing, not a crash', () {
      expect(decodeRoute('_p~iF~ps|U_'), isEmpty);
      expect(decodeRoute(''), isEmpty);
    });

    test('pairs come from the flat list Android sends', () {
      expect(pairsOf([18.5, 73.8, 18.6, 73.9, 1]), [
        (lat: 18.5, lon: 73.8),
        (lat: 18.6, lon: 73.9),
      ]);
    });

    test('a 1 km ride east is drawn about 1000 m wide', () {
      // Near Kolhapur: 0.00948° of longitude at 16.7° N ≈ 1 km.
      final xy = projectRoute([
        (lat: 16.7, lon: 74.24),
        (lat: 16.7, lon: 74.24948),
      ]);
      expect(xy.first.x, 0);
      expect(xy.last.x, closeTo(1011, 15));
      expect(xy.last.y, closeTo(0, 1e-6));
    });

    test('a stopped ride hands over its route, and booking keeps it', () async {
      final s = parseRideStatus({
        'running': false,
        'startedAt': DateTime(2026, 12, 12, 7).millisecondsSinceEpoch,
        'stoppedAt': DateTime(2026, 12, 12, 8).millisecondsSinceEpoch,
        'revolutions': 3000,
        'movingMs': 45 * 60 * 1000,
        'gpsOn': true,
        'gpsMeters': 15000.0,
        'gpsMovingMs': 50 * 60 * 1000,
        'route': [38.5, -120.2, 40.7, -120.95, 43.252, -126.453],
      })!;
      expect(s.route, hasLength(6));
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      await bookRide(db, s, const []);
      final ride = (await db.watchBikeRidesSince(DateTime(2026)).first).single;
      expect(ride.route, example);
    });

    test('a ride without GPS saves no route', () async {
      final s = parseRideStatus({
        'running': false,
        'startedAt': DateTime(2026, 12, 12, 7).millisecondsSinceEpoch,
        'revolutions': 3000,
        'movingMs': 45 * 60 * 1000,
      })!;
      expect(s.route, isEmpty);
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      await bookRide(db, s, const []);
      expect(
        (await db.watchBikeRidesSince(DateTime(2026)).first).single.route,
        isNull,
      );
    });
  });

  group('breathing', () {
    test('box breathing goes in, hold, out, hold — 4 s each', () {
      const p = BreathPattern.box;
      BreathPhase at(int ms) => breathPhaseAt(p, Duration(milliseconds: ms));
      expect(at(0).step, BreathStep.inhale);
      expect(at(0).secondsLeft, 4);
      expect(at(0).fill, 0);
      expect(at(4000).step, BreathStep.holdIn);
      expect(at(4000).fill, 1);
      expect(at(8000).step, BreathStep.exhale);
      expect(at(12500).step, BreathStep.holdOut);
      expect(at(12500).fill, 0);
      expect(at(16000).step, BreathStep.inhale);
      expect(at(16000).breaths, 1);
      expect(at(2000).fill, closeTo(0.5, 1e-9));
    });

    test('a pattern without holds skips them', () {
      expect(BreathPattern.calm.steps.map((s) => s.$1), [
        BreathStep.inhale,
        BreathStep.exhale,
      ]);
      expect(BreathPattern.sleep.rhythm, '4 · 7 · 8');
      expect(
        breathPhaseAt(BreathPattern.calm, const Duration(seconds: 6)).step,
        BreathStep.exhale,
      );
    });

    test('a session ends on a whole breath', () {
      // 4-7-8 is 19 s a breath: 3 min → 10 breaths.
      expect(
        sessionLength(BreathPattern.sleep, 3),
        const Duration(seconds: 190),
      );
      expect(sessionLength(BreathPattern.box, 1), const Duration(seconds: 64));
    });
  });

  group('moments', () {
    test('titles are trimmed, never empty, at most 80 characters', () {
      expect(momentTitle('  50 push-ups '), '50 push-ups');
      expect(momentTitle(''), 'Moment');
      expect(momentTitle('x' * 100), hasLength(80));
    });

    test('are kept, listed newest first, grouped by month', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      for (final (at, title) in [
        (DateTime(2026, 11, 30, 18), 'Leg day'),
        (DateTime(2026, 12, 12, 7), '15.0 km ride'),
        (DateTime(2026, 12, 1, 19), '50 Push-ups'),
      ]) {
        await db.addMoment(
          MomentsCompanion.insert(takenAt: at, path: '/m.jpg', title: title),
        );
      }
      final all = await db.watchMoments().first;
      expect(all.map((m) => m.title), [
        '15.0 km ride',
        '50 Push-ups',
        'Leg day',
      ]);
      final months = momentsByMonth(all, (m) => '${m.year}-${m.month}');
      expect(months.map((g) => (g.$1, g.$2.length)), [
        ('2026-12', 2),
        ('2026-11', 1),
      ]);
    });

    test('outlive their workout, and come back with Undo', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final workoutId = await db.startWorkout();
      await db.addMoment(
        MomentsCompanion.insert(
          takenAt: DateTime(2026, 12, 12),
          path: '/m.jpg',
          title: 'Workout',
          workoutId: Value(workoutId),
        ),
      );
      await db.deleteWorkoutUndoable(workoutId);
      final m = (await db.watchMoments().first).single;
      expect(m.workoutId, isNull);
      final undo = await db.deleteMomentUndoable(m);
      expect(await db.watchMoments().first, isEmpty);
      await undo();
      expect(await db.watchMoments().first, hasLength(1));
    });

    test('go with Delete all data, their files listed for deleting', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      await db.addMoment(
        MomentsCompanion.insert(
          takenAt: DateTime(2026, 12, 12),
          path: '/moment.jpg',
          title: 'Moment',
        ),
      );
      expect(await db.deleteAllData(), contains('/moment.jpg'));
      expect(await db.watchMoments().first, isEmpty);
    });
  });
}
