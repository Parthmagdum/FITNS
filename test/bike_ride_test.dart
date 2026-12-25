import 'package:drift/native.dart';
import 'package:fitns/core/cycling/ride_math.dart';
import 'package:fitns/core/cycling/ride_tracker.dart';
import 'package:fitns/core/units.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('distance, cadence, speed and calories from pedal turns', () {
    expect(rideDistanceMeters(1000), 5000);
    expect(averageCadence(1500, 1200), 75);
    expect(averageCadence(10, 0), 0);
    expect(formatRideDistance(12345, UnitSystem.metric), '12.3 km');
    expect(formatRideDistance(16093, UnitSystem.imperial), '10.0 mi');
    expect(rideSpeed(10000, 1800, UnitSystem.metric), closeTo(20, 0.01));
    // 30 min at a moderate 75 rpm, 70 kg: 7.5 MET × 70 × 0.5 h.
    expect(rideKcal(movingSeconds: 1800, cadence: 75), 263);
    expect(rideKcal(movingSeconds: 1800, cadence: 90, weightKg: 80), 380);
    expect(cyclingMet(50), lessThan(cyclingMet(70)));
  });

  test('rides add up', () {
    final t = sumRides([
      (distanceMeters: 1000, movingSeconds: 60, kcal: 5),
      (distanceMeters: 2000, movingSeconds: 120, kcal: 10),
    ]);
    expect(t, (rides: 2, meters: 3000, seconds: 180, kcal: 15));
  });

  test("RideService's status map is read, and junk is not a ride", () {
    final s = parseRideStatus({
      'gpsOn': true,
      'gpsFix': true,
      'gpsMeters': 2500.4,
      'gpsMovingMs': 300000,
      'gpsSpeedMps': 5.0,
      'gpsMaxMps': 7.5,
      'running': false,
      'startedAt': 1700000000000,
      'revolutions': 420,
      'movingMs': 360000,
      'cadence': 70,
      'stoppedAt': 1700000400000,
    })!;
    expect(s.running, isFalse);
    expect(s.revolutions, 420);
    expect(s.moving, const Duration(minutes: 6));
    expect(s.stoppedAt, DateTime.fromMillisecondsSinceEpoch(1700000400000));
    expect(s.gpsMeters, 2500);
    expect(s.speedKmh, closeTo(18, 0.01));
    expect(s.maxKmh, closeTo(27, 0.01));
    expect(s.gpsMoving, const Duration(minutes: 5));
    expect(parseRideStatus({'running': true}), isNull);
    expect(parseRideStatus({'startedAt': 0}), isNull);
  });

  test(
    'a stopped ride is booked once, with estimates; a false start not',
    () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final start = DateTime(2026, 11, 22, 8);
      final ride = (
        running: false,
        startedAt: start,
        revolutions: 1800,
        moving: const Duration(minutes: 25),
        cadence: 0,
        stoppedAt: start.add(const Duration(minutes: 31)),
        gpsOn: false,
        gpsFix: false,
        gpsMeters: 0,
        gpsMoving: Duration.zero,
        speedKmh: 0.0,
        maxKmh: 0.0,
        gyro: true,
        found: false,
        route: const <double>[],
      );
      await bookRide(db, ride, const []);
      await bookRide(db, ride, const []);
      final rides = await db.watchBikeRidesSince(DateTime(2026)).first;
      expect(rides, hasLength(1));
      final r = rides.single;
      expect(r.distanceMeters, 9000);
      expect(r.movingSeconds, 1500);
      expect(r.endedAt, start.add(const Duration(minutes: 31)));
      expect(r.kcal, rideKcal(movingSeconds: 1500, cadence: 72));

      // Under a minute of pedalling: not a ride.
      await bookRide(db, (
        running: false,
        startedAt: start.add(const Duration(hours: 2)),
        revolutions: 40,
        moving: const Duration(seconds: 30),
        cadence: 0,
        stoppedAt: null,
        gpsOn: false,
        gpsFix: false,
        gpsMeters: 0,
        gpsMoving: Duration.zero,
        speedKmh: 0.0,
        maxKmh: 0.0,
        gyro: true,
        found: false,
        route: const <double>[],
      ), const []);
      expect(await db.watchBikeRidesSince(DateTime(2026)).first, hasLength(1));
    },
  );

  test('a GPS ride takes its distance and calories from GPS', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final start = DateTime(2026, 11, 23, 7);
    final ride = (
      running: false,
      startedAt: start,
      // Phone in a bag: no pedal turns, but GPS saw 6 km in 20 minutes.
      revolutions: 0,
      moving: Duration.zero,
      cadence: 0,
      stoppedAt: start.add(const Duration(minutes: 25)),
      gpsOn: true,
      gpsFix: true,
      gpsMeters: 6000,
      gpsMoving: const Duration(minutes: 20),
      speedKmh: 0.0,
      maxKmh: 24.0,
      gyro: true,
      found: false,
      route: const <double>[],
    );
    expect(rideMeters(ride), 6000);
    expect(rideMoving(ride), const Duration(minutes: 20));
    await bookRide(db, ride, const []);
    final r = (await db.watchBikeRidesSince(DateTime(2026)).first).single;
    expect(r.distanceMeters, 6000);
    expect(r.movingSeconds, 1200);
    // 18 km/h: 6.8 MET × 70 kg × 1/3 h.
    expect(r.kcal, 159);
  });

  group('a ride FITNS noticed by itself', () {
    late AppDatabase db;
    final start = DateTime(2026, 12, 23, 18);
    // As `RideService.keepDetected` hands it over.
    final noticed = parseRideStatus({
      'running': false,
      'startedAt': start.millisecondsSinceEpoch,
      'revolutions': 1500,
      'movingMs': 20 * 60 * 1000,
      'stoppedAt': start
          .add(const Duration(minutes: 22))
          .millisecondsSinceEpoch,
      'gyro': true,
      'found': true,
      'route': <double>[],
    })!;

    setUp(() => db = AppDatabase(NativeDatabase.memory()));
    tearDown(() => db.close());

    test('is saved, marked as such', () async {
      await bookRide(db, noticed, const []);
      final r = (await db.watchBikeRidesSince(start).first).single;
      expect((r.auto, r.distanceMeters), (true, 7500));
    });

    test('gives way to a workout logged for that time', () async {
      // An exercise bike, say.
      final id = await db.startWorkout(now: start);
      await db.finishWorkout(id, now: start.add(const Duration(minutes: 40)));
      await bookRide(db, noticed, const []);
      expect(await db.watchBikeRidesSince(start).first, isEmpty);
    });
  });

  test('speed sets the effort when GPS gave one', () {
    expect(speedMet(12), 4.0);
    expect(speedMet(20), 8.0);
    expect(rideKcal(movingSeconds: 3600, cadence: 90, kmh: 15), 280);
    expect(rideKcal(movingSeconds: 3600, cadence: 90), 665);
  });

  group('stopped rides are saved without opening the Cycling page', () {
    TestWidgetsFlutterBinding.ensureInitialized();
    const channel = MethodChannel('fitns/ride');
    final calls = <String>[];
    late List<Map<String, Object?>> finished;
    late Map<String, Object?>? current;

    Map<String, Object?> ride(DateTime start, {int turns = 1500}) => {
      'running': false,
      'startedAt': start.millisecondsSinceEpoch,
      'revolutions': turns,
      'movingMs': 20 * 60 * 1000,
      'cadence': 0,
      'stoppedAt': start
          .add(const Duration(minutes: 22))
          .millisecondsSinceEpoch,
      'gpsOn': true,
      'gpsFix': false,
      'gpsMeters': 6000.0,
      'gpsMovingMs': 21 * 60 * 1000,
      'gpsSpeedMps': 0.0,
      'gpsMaxMps': 8.0,
      'gyro': true,
      'route': <double>[18.5, 73.8, 18.51, 73.81],
    };

    setUp(() {
      calls.clear();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, (call) async {
            calls.add('${call.method}${call.arguments ?? ''}');
            switch (call.method) {
              case 'finished':
                return finished;
              case 'forgetFinished':
                finished.removeWhere((r) => r['startedAt'] == call.arguments);
                return null;
              case 'status':
                return current;
              case 'clear':
                current = null;
                return null;
            }
            return null;
          });
    });
    tearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null),
    );

    test('set-aside rides and the stopped one are saved once each', () async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final monday = DateTime(2026, 12, 14, 7);
      final tuesday = DateTime(2026, 12, 15, 7);
      final wednesday = DateTime(2026, 12, 16, 7);
      // Monday's ride was stopped from the notification; Tuesday's ride was
      // started from the tile before FITNS was opened, so Monday's was set
      // aside. Tuesday's has stopped too.
      finished = [ride(monday)];
      current = ride(tuesday, turns: 0);
      const tracker = RideTracker();
      await Future.wait([
        bookStoppedRides(db, tracker),
        bookStoppedRides(db, tracker),
      ]);
      final rides = await db.watchBikeRidesSince(DateTime(2026)).first;
      expect(rides.map((r) => r.startedAt), {monday, tuesday});
      // Tuesday counted no pedal turns, but GPS saw 6 km: still a ride.
      final tue = rides.firstWhere((r) => r.startedAt == tuesday);
      expect(tue.distanceMeters, 6000);
      expect(tue.route, isNotNull);
      expect(finished, isEmpty);
      expect(current, isNull);
      expect(calls, contains('forgetFinished${monday.millisecondsSinceEpoch}'));

      // A ride still running is left alone.
      current = {...ride(wednesday), 'running': true};
      await bookStoppedRides(db, tracker);
      expect(await db.watchBikeRidesSince(DateTime(2026)).first, hasLength(2));
      expect(current, isNotNull);
    });

    test('set-aside rides are read, and junk is skipped', () async {
      finished = [
        ride(DateTime(2026, 12, 14, 7)),
        {'startedAt': 0},
      ];
      final rides = await const RideTracker().finished();
      expect(rides, hasLength(1));
      expect(rides.single.running, isFalse);
      expect(rides.single.route, hasLength(4));
    });
  });
}
