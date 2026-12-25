import 'package:drift/drift.dart' show Value;

import '../../data/database.dart';
import '../cycling/ride_math.dart';
import '../cycling/route.dart';
import '../steps/auto_detect.dart';
import 'trips.dart';

/// The note on a walk or a run logged from ExoMaps.
const tripNote = 'From ExoMaps';

/// Whether [a] logged itself: found by FITNS, or recorded in ExoMaps.
bool loggedItself(ActivityRow a) => isAutoNote(a.note) || a.note == tripNote;

/// Logs the walks, runs and rides just brought over from ExoMaps, the same
/// way as the ones FITNS finds: a ride goes with the rides, its route drawn;
/// a walk or a run with the activities. Older than three days isn't news.
///
/// Nothing is logged twice. If FITNS found the same one by itself, that one
/// takes the GPS distance, better than a guess from steps or pedal turns.
/// Anything else already logged at that time stays as it is.
Future<void> bookTrips(
  AppDatabase db,
  List<TripRow> trips, {
  DateTime? now,
}) => db.transaction(() async {
  final from = (now ?? DateTime.now()).subtract(const Duration(days: 3));
  final body = await db.bodySize();
  for (final t in trips) {
    if (t.startedAt.isBefore(from) || t.movingSeconds < 5 * 60) continue;
    final route = pointsOf(t);
    final ride = BikeRidesCompanion(
      distanceMeters: Value(t.distanceMeters),
      movingSeconds: Value(t.movingSeconds),
      kcal: Value(
        rideKcal(
          movingSeconds: t.movingSeconds,
          cadence: 0,
          kmh: t.distanceMeters / t.movingSeconds * 3.6,
          weightKg: switch (body.weightGrams) {
            final grams? => grams / 1000,
            null => null,
          },
        ),
      ),
      route: Value(
        route.length < 2
            ? null
            : encodeRoute([for (final p in route) (lat: p.lat, lon: p.lon)]),
      ),
    );
    final cycling = t.kind == ActivityKind.cycling;
    switch (await db.loggedBetween(t.startedAt, t.endedAt)) {
      case [] when cycling:
        await db.addBikeRide(
          ride.copyWith(
            startedAt: Value(t.startedAt),
            endedAt: Value(t.endedAt),
            revolutions: const Value(0),
            auto: const Value(true),
          ),
        );
      case []:
        final DetectedBout bout = (
          kind: t.kind,
          start: t.startedAt,
          end: t.startedAt.add(Duration(seconds: t.movingSeconds)),
          steps: stepsIn(t.distanceMeters, t.kind, heightMm: body.heightMm),
        );
        await db.addActivity(
          ActivitiesCompanion.insert(
            startedAt: t.startedAt,
            kind: t.kind,
            minutes: (t.movingSeconds / 60).round(),
            kcal: extraKcal(
              bout,
              weightGrams: body.weightGrams,
              heightMm: body.heightMm,
            ),
            distanceMeters: Value(t.distanceMeters),
            note: const Value(tripNote),
          ),
        );
      case [final BikeRideRow r]
          when cycling &&
              r.auto &&
              r.route == null &&
              _same(t, r.endedAt.difference(r.startedAt)):
        await (db.update(
          db.bikeRides,
        )..where((b) => b.id.equals(r.id))).write(ride);
      case [final ActivityRow a]
          when a.kind == t.kind &&
              isAutoNote(a.note) &&
              _same(t, Duration(minutes: a.minutes)):
        await (db.update(db.activities)..where((b) => b.id.equals(a.id))).write(
          ActivitiesCompanion(distanceMeters: Value(t.distanceMeters)),
        );
    }
  }
});

/// Whether [t] is all of a walk or ride [length] long, not only its first
/// few minutes: ExoMaps records just while it's open.
bool _same(TripRow t, Duration length) {
  final trip = t.endedAt.difference(t.startedAt);
  return trip >= length * 0.8 && length >= trip * 0.8;
}
