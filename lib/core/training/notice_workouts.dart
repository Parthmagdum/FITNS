import 'package:drift/drift.dart' show Value;

import '../../data/database.dart';
import 'workout_detector.dart';

/// Offers the walks and runs of the last two days that nobody logged: found
/// in the step readings, kept until the user says Add or Not a workout.
/// Nothing happens with "Notice workouts" off.
Future<void> noticeWorkouts(AppDatabase db, {DateTime? now}) async {
  if (!(await db.getSettings()).autoWorkouts) return;
  final samples = await db.recentStepSamples();
  for (final found in findWorkouts([
    for (final s in samples) (at: s.at, total: s.total),
  ], now: now ?? DateTime.now())) {
    await db.addDetected(
      DetectedWorkoutsCompanion.insert(
        startedAt: found.from,
        endedAt: found.to,
        kind: found.kind,
        minutes: found.minutes,
        steps: Value(found.steps),
      ),
    );
  }
}

/// Offers walks and rides just brought over from ExoMaps, unless something
/// logged already covers them. Older than three days isn't news.
Future<void> noticeTrips(
  AppDatabase db,
  List<TripRow> trips, {
  DateTime? now,
}) async {
  if (!(await db.getSettings()).autoWorkouts) return;
  final from = (now ?? DateTime.now()).subtract(const Duration(days: 3));
  for (final t in trips) {
    if (t.startedAt.isBefore(from) || t.movingSeconds < 5 * 60) continue;
    await db.addDetected(
      DetectedWorkoutsCompanion.insert(
        startedAt: t.startedAt,
        endedAt: t.endedAt,
        kind: t.kind,
        minutes: (t.movingSeconds / 60).round(),
        distanceMeters: Value(t.distanceMeters),
      ),
    );
  }
}
