import '../data/database.dart';
import 'dates.dart';

/// A year in FITNS, in numbers: what the year-in-review shows.
typedef YearInReview = ({
  int year,
  int workouts,
  int trainingMinutes,
  int volumeKg,
  String? topExercise,
  int topExerciseSets,

  /// The month with the most workouts, 1–12; null without any.
  int? bestMonth,
  int bestMonthWorkouts,
  int longestWeekStreak,
  int steps,
  int bestStepDay,
  String? bestStepDate,
  int rides,
  int rideKm,
  int nights,

  /// Average sleep a night, in minutes.
  int avgSleepMinutes,
  int foodDays,

  /// Weight at the start and end of the year, grams; null if not weighed.
  int? weightFrom,
  int? weightTo,
});

YearInReview yearInReview({
  required int year,
  required List<WorkoutSummary> workouts,
  required Map<String, int> steps,
  required List<BikeRideRow> rides,
  required List<SleepLogRow> sleep,
  required Iterable<String> foodDays,
  required List<BodyEntryRow> weights,
  List<({String name, int sets})> topExercises = const [],
}) {
  bool inYear(DateTime t) => t.year == year;
  final prefix = '$year-';
  final ws = [
    for (final w in workouts)
      if (inYear(w.workout.startedAt)) w,
  ];
  final byMonth = <int, int>{};
  for (final w in ws) {
    byMonth.update(w.workout.startedAt.month, (n) => n + 1, ifAbsent: () => 1);
  }
  final best = byMonth.entries.fold<MapEntry<int, int>?>(
    null,
    (b, e) => b == null || e.value > b.value ? e : b,
  );
  final mins = ws.fold<int>(
    0,
    (t, w) =>
        t +
        ((w.workout.endedAt ?? w.workout.startedAt)
            .difference(w.workout.startedAt)
            .inMinutes),
  );
  final daySteps = {
    for (final e in steps.entries)
      if (e.key.startsWith(prefix)) e.key: e.value,
  };
  final bestDay = daySteps.entries.fold<MapEntry<String, int>?>(
    null,
    (b, e) => b == null || e.value > b.value ? e : b,
  );
  final rs = [
    for (final r in rides)
      if (inYear(r.startedAt)) r,
  ];
  final nights = [
    for (final s in sleep)
      if (inYear(s.wokeAt)) s,
  ];
  final slept = nights.fold<int>(
    0,
    (t, s) => t + s.wokeAt.difference(s.sleptAt).inMinutes,
  );
  final yearWeights = [
    for (final w in weights)
      if (w.metric == BodyMetric.weight && inYear(w.measuredAt)) w,
  ]..sort((a, b) => a.measuredAt.compareTo(b.measuredAt));
  return (
    year: year,
    workouts: ws.length,
    trainingMinutes: mins,
    volumeKg: (ws.fold<int>(0, (t, w) => t + w.volumeGrams) / 1000).round(),
    topExercise: topExercises.firstOrNull?.name,
    topExerciseSets: topExercises.firstOrNull?.sets ?? 0,
    bestMonth: best?.key,
    bestMonthWorkouts: best?.value ?? 0,
    longestWeekStreak: _longestWeekStreak([
      for (final w in ws) w.workout.startedAt,
    ]),
    steps: daySteps.values.fold(0, (a, b) => a + b),
    bestStepDay: bestDay?.value ?? 0,
    bestStepDate: bestDay?.key,
    rides: rs.length,
    rideKm: (rs.fold<int>(0, (t, r) => t + r.distanceMeters) / 1000).round(),
    nights: nights.length,
    avgSleepMinutes: nights.isEmpty ? 0 : slept ~/ nights.length,
    foodDays: foodDays.where((d) => d.startsWith(prefix)).length,
    weightFrom: yearWeights.firstOrNull?.value,
    weightTo: yearWeights.length > 1 ? yearWeights.last.value : null,
  );
}

/// Most weeks in a row (Monday to Sunday) with at least one workout.
int _longestWeekStreak(List<DateTime> days) {
  final weeks = {
    for (final d in days) startOfDay(d.subtract(Duration(days: d.weekday - 1))),
  }.toList()..sort();
  var best = 0, run = 0;
  DateTime? last;
  for (final w in weeks) {
    run = last != null && w.difference(last).inDays <= 7 ? run + 1 : 1;
    if (run > best) best = run;
    last = w;
  }
  return best;
}

/// Which year to look back on: last year in January, else this one.
int reviewYear(DateTime today) =>
    today.month == 1 ? today.year - 1 : today.year;

/// Whether to call it out on Progress: December and January.
bool wrappedSeason(DateTime today) => today.month == 12 || today.month == 1;
