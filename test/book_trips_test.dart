import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/core/conectr/book_trips.dart';
import 'package:fitns/core/cycling/ride_tracker.dart';
import 'package:fitns/core/cycling/route.dart';
import 'package:fitns/core/steps/auto_detect.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:flutter_test/flutter_test.dart';

/// Walks, runs and rides brought over from ExoMaps, logging themselves.
void main() {
  late AppDatabase db;
  final now = DateTime(2026, 12, 24, 21);
  final day = DateTime(2026, 12, 24);
  DateTime at(int hour, [int minute = 0]) =>
      DateTime(2026, 12, 24, hour, minute);

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  TripRow trip(
    DateTime start, {
    ActivityKind kind = ActivityKind.cycling,
    int minutes = 40,
    int meters = 9000,
  }) => TripRow(
    id: '$start',
    startedAt: start,
    endedAt: start.add(Duration(minutes: minutes)),
    kind: kind,
    distanceMeters: meters,
    movingSeconds: (minutes - 4) * 60,
    topSpeed: 280,
    track: '[[18.5,73.8,12.0,0],[18.51,73.81,18.0,300],[18.52,73.8,15.0,600]]',
    places: '[]',
  );

  Future<List<BikeRideRow>> rides() => db.select(db.bikeRides).get();
  Future<List<ActivityRow>> activities() => db.select(db.activities).get();

  test('a ride joins the rides, its way drawn; an old one stays out', () async {
    await bookTrips(db, [
      trip(at(18)),
      trip(DateTime(2026, 12, 10, 18)),
    ], now: now);
    final ride = (await rides()).single;
    expect(ride.auto, isTrue);
    expect((ride.distanceMeters, ride.movingSeconds), (9000, 36 * 60));
    // 15 km/h: 4 MET × 70 kg × 0.6 h.
    expect(ride.kcal, 168);
    expect(decodeRoute(ride.route!), hasLength(3));
    expect(await activities(), isEmpty);
  });

  test('a walk or a run is an activity, and its steps burn once', () async {
    await bookTrips(db, [
      trip(at(7), kind: ActivityKind.walking, minutes: 34, meters: 2400),
      trip(at(19), kind: ActivityKind.running, minutes: 34, meters: 5000),
    ], now: now);
    final logged = await db.watchActivitiesOn(day).first;
    expect(logged.map((a) => (a.kind, a.minutes, a.distanceMeters)), [
      (ActivityKind.walking, 30, 2400),
      (ActivityKind.running, 30, 5000),
    ]);
    expect(logged.every(loggedItself), isTrue);
    // On top of the steps the day already counts: little for a walk, the
    // effort of running for a run.
    expect(logged[0].kcal, lessThan(40));
    expect(logged[1].kcal, inInclusiveRange(120, 260));
    expect(await rides(), isEmpty);
  });

  test('nothing is logged over what the user logged', () async {
    await db.addActivity(
      ActivitiesCompanion.insert(
        startedAt: at(18, 5),
        kind: ActivityKind.cycling,
        minutes: 30,
        kcal: 250,
        note: const Value('To the market'),
      ),
    );
    await bookTrips(db, [trip(at(18))], now: now);
    expect(await rides(), isEmpty);
    expect((await activities()).single.distanceMeters, isNull);
  });

  test('the same walk found by FITNS takes the GPS distance', () async {
    await bookDetected(db, [
      (kind: ActivityKind.walking, start: at(8), end: at(8, 34), steps: 3700),
    ]);
    final guess = (await activities()).single.distanceMeters!;
    await bookTrips(db, [
      trip(at(8, 1), kind: ActivityKind.walking, minutes: 34, meters: 2900),
    ], now: now);
    final walk = (await activities()).single;
    expect(guess, isNot(2900));
    expect(walk.distanceMeters, 2900);
    expect((walk.minutes, stepsInAutoNote(walk.note)), (34, 3700));
  });

  test('found and brought over at the same moment: logged once', () async {
    final found = [
      (kind: ActivityKind.walking, start: at(8), end: at(8, 34), steps: 3700),
    ];
    final recorded = [
      trip(at(8), kind: ActivityKind.walking, minutes: 34, meters: 2400),
    ];
    await Future.wait([
      bookTrips(db, recorded, now: now),
      bookDetected(db, found),
      bookTrips(db, recorded, now: now),
      bookDetected(db, found),
    ]);
    expect(await activities(), hasLength(1));
  });

  test('one ExoMaps saw only the start of keeps its own distance', () async {
    await bookDetected(db, [
      (kind: ActivityKind.walking, start: at(8), end: at(9), steps: 6500),
    ]);
    final guess = (await activities()).single.distanceMeters;
    await bookTrips(db, [
      trip(at(8), kind: ActivityKind.walking, minutes: 12, meters: 700),
    ], now: now);
    expect((await activities()).single.distanceMeters, guess);
  });

  test('the same ride found by FITNS gets the way and the distance', () async {
    await db.addBikeRide(
      BikeRidesCompanion.insert(
        startedAt: at(18, 2),
        endedAt: at(18, 39),
        movingSeconds: 1900,
        revolutions: 2100,
        distanceMeters: 10500,
        kcal: 280,
        auto: const Value(true),
      ),
    );
    await bookTrips(db, [trip(at(18))], now: now);
    final ride = (await rides()).single;
    expect((ride.distanceMeters, ride.revolutions), (9000, 2100));
    expect(ride.route, isNotNull);
  });

  test('a ride the user started keeps everything it had', () async {
    await db.addBikeRide(
      BikeRidesCompanion.insert(
        startedAt: at(18),
        endedAt: at(18, 40),
        movingSeconds: 2200,
        revolutions: 2600,
        distanceMeters: 9400,
        kcal: 300,
      ),
    );
    final before = (await rides()).single;
    await bookTrips(db, [trip(at(18))], now: now);
    expect((await rides()).single, before);
  });

  group('a ride counted here and recorded in ExoMaps too', () {
    /// The user's own ride, stopped at [until], as `RideService` hands it
    /// over.
    RideStatus mine(DateTime from, DateTime until) => parseRideStatus({
      'running': false,
      'startedAt': from.millisecondsSinceEpoch,
      'revolutions': 2600,
      'movingMs': until.difference(from).inMilliseconds,
      'stoppedAt': until.millisecondsSinceEpoch,
      'gyro': true,
      'route': <double>[],
    })!;

    test('counts once, as theirs, whichever is saved first', () async {
      for (final tripFirst in [true, false]) {
        await db.delete(db.bikeRides).go();
        final own = mine(at(18, 3), at(18, 38));
        if (!tripFirst) await bookRide(db, own, const []);
        await bookTrips(db, [trip(at(18))], now: now);
        if (tripFirst) await bookRide(db, own, const []);
        final ride = (await rides()).single;
        expect((ride.auto, ride.revolutions), (false, 2600));
      }
    });

    test('a walk found during the ride goes too', () async {
      await bookDetected(db, [
        (
          kind: ActivityKind.walking,
          start: at(18, 20),
          end: at(18, 31),
          steps: 900,
        ),
        (
          kind: ActivityKind.walking,
          start: at(18, 45),
          end: at(19),
          steps: 1600,
        ),
      ]);
      await bookRide(db, mine(at(18), at(18, 40)), const []);
      expect((await activities()).single.startedAt, at(18, 45));
    });

    test('one mostly outside of it stays', () async {
      await bookTrips(db, [trip(at(17), minutes: 70)], now: now);
      await bookRide(db, mine(at(18), at(18, 40)), const []);
      expect((await rides()).map((r) => r.auto), [true, false]);
    });

    test('what the user logged by hand always stays', () async {
      await db.addActivity(
        ActivitiesCompanion.insert(
          startedAt: at(18, 5),
          kind: ActivityKind.walking,
          minutes: 12,
          kcal: 20,
          note: const Value('Round the lake'),
        ),
      );
      await bookRide(db, mine(at(18), at(18, 40)), const []);
      expect(await activities(), hasLength(1));
      expect(await rides(), hasLength(1));
    });
  });

  test('deleting the trips forgets the way, not the ride', () async {
    await db.saveTrips([trip(at(18))]);
    await bookTrips(db, [trip(at(18))], now: now);
    await db.addBikeRide(
      BikeRidesCompanion.insert(
        startedAt: at(6),
        endedAt: at(6, 30),
        movingSeconds: 1700,
        revolutions: 1900,
        distanceMeters: 8000,
        kcal: 200,
        route: const Value('_p~iF~ps|U_ulLnnqC'),
      ),
    );
    await db.deleteTrips();
    expect(await db.countTrips(), 0);
    // The route FITNS recorded itself, on a ride the user started, stays.
    expect((await rides()).map((r) => (r.auto, r.route)), [
      (true, null),
      (false, '_p~iF~ps|U_ulLnnqC'),
    ]);
  });
}
