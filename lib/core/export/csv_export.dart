import 'package:drift/drift.dart';

import '../../data/database.dart';
import '../dates.dart';

/// What can be saved as a spreadsheet, one file each. Values are in the
/// units FITNS keeps (kg, km, ml, kcal), so a sheet's sums come out right
/// whatever the app shows.
enum CsvTable {
  workouts('Workouts', 'Every set: exercise, reps, weight, time'),
  food('Food', 'Everything eaten, with calories and nutrients'),
  body('Body', 'Weight, waist, body fat and the rest'),
  steps('Steps', 'Steps for each day'),
  sleep('Sleep', 'Each night: asleep, awake, hours'),
  water('Water', 'Each glass, in ml'),
  rides('Rides', 'Each ride: distance, time, calories, heart rate'),
  activities('Other activities', 'Runs, swims, games logged by hand');

  const CsvTable(this.label, this.detail);

  final String label;
  final String detail;

  String fileName(DateTime now) => 'fitns-$name-${dayKey(now)}.csv';
}

/// One CSV line per row; values with commas, quotes or line breaks are
/// quoted, as spreadsheets expect.
String toCsv(List<List<Object?>> rows) {
  String cell(Object? v) {
    if (v == null) return '';
    final s = v is double ? _num(v) : v.toString();
    if (s.contains(RegExp(r'[",\n\r]'))) return '"${s.replaceAll('"', '""')}"';
    return s;
  }

  return '${rows.map((r) => r.map(cell).join(',')).join('\r\n')}\r\n';
}

String _num(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(2);

String _time(DateTime? t) {
  if (t == null) return '';
  String two(int n) => n.toString().padLeft(2, '0');
  return '${dayKey(t)} ${two(t.hour)}:${two(t.minute)}';
}

double? _tenths(int? v) => v == null ? null : v / 10;

/// [table] as CSV text, with a header row.
Future<String> exportCsv(AppDatabase db, CsvTable table) async =>
    toCsv(switch (table) {
      CsvTable.workouts => await _workouts(db),
      CsvTable.food => await _food(db),
      CsvTable.body => await _body(db),
      CsvTable.steps => [
        ['date', 'steps'],
        for (final d in await (db.select(
          db.dailySteps,
        )..orderBy([(d) => OrderingTerm.asc(d.day)])).get())
          [d.day, d.steps],
      ],
      CsvTable.sleep => [
        ['asleep', 'awake', 'hours', 'quality', 'automatic'],
        for (final s in await (db.select(
          db.sleepLogs,
        )..orderBy([(s) => OrderingTerm.asc(s.sleptAt)])).get())
          [
            _time(s.sleptAt),
            _time(s.wokeAt),
            s.wokeAt.difference(s.sleptAt).inMinutes / 60,
            s.quality,
            s.auto ? 'yes' : 'no',
          ],
      ],
      CsvTable.water => [
        ['time', 'ml'],
        for (final w in await (db.select(
          db.waterLogs,
        )..orderBy([(w) => OrderingTerm.asc(w.loggedAt)])).get())
          [_time(w.loggedAt), w.ml],
      ],
      CsvTable.rides => [
        [
          'start',
          'end',
          'moving_minutes',
          'distance_km',
          'kcal',
          'avg_heart_rate',
          'max_heart_rate',
          'automatic',
        ],
        for (final r in await (db.select(
          db.bikeRides,
        )..orderBy([(r) => OrderingTerm.asc(r.startedAt)])).get())
          [
            _time(r.startedAt),
            _time(r.endedAt),
            r.movingSeconds / 60,
            r.distanceMeters / 1000,
            r.kcal,
            r.avgHeartRate,
            r.maxHeartRate,
            r.auto ? 'yes' : 'no',
          ],
      ],
      CsvTable.activities => [
        ['start', 'activity', 'minutes', 'kcal', 'distance_km', 'note'],
        for (final a in await (db.select(
          db.activities,
        )..orderBy([(a) => OrderingTerm.asc(a.startedAt)])).get())
          [
            _time(a.startedAt),
            a.kind.label,
            a.minutes,
            a.kcal,
            a.distanceMeters == null ? null : a.distanceMeters! / 1000,
            a.note,
          ],
      ],
    });

Future<List<List<Object?>>> _workouts(AppDatabase db) async {
  final q =
      db.select(db.workoutSets).join([
          innerJoin(
            db.workoutExercises,
            db.workoutExercises.id.equalsExp(db.workoutSets.workoutExerciseId),
          ),
          innerJoin(
            db.workouts,
            db.workouts.id.equalsExp(db.workoutExercises.workoutId),
          ),
          innerJoin(
            db.exercises,
            db.exercises.id.equalsExp(db.workoutExercises.exerciseId),
          ),
        ])
        ..where(db.workoutSets.done.equals(true))
        ..orderBy([
          OrderingTerm.asc(db.workouts.startedAt),
          OrderingTerm.asc(db.workoutExercises.sort),
          OrderingTerm.asc(db.workoutSets.sort),
        ]);
  final rows = await q.get();
  final setNo = <int, int>{};
  return [
    [
      'date',
      'workout',
      'exercise',
      'set',
      'reps',
      'weight_kg',
      'seconds',
      'avg_heart_rate',
      'max_heart_rate',
    ],
    for (final r in rows)
      () {
        final w = r.readTable(db.workouts);
        final we = r.readTable(db.workoutExercises);
        final s = r.readTable(db.workoutSets);
        final e = r.readTable(db.exercises);
        final n = setNo[we.id] = (setNo[we.id] ?? 0) + 1;
        return <Object?>[
          _time(w.startedAt),
          w.name,
          e.name,
          n,
          s.reps,
          s.weightGrams == null ? null : s.weightGrams! / 1000,
          s.durationSeconds,
          w.avgHeartRate,
          w.maxHeartRate,
        ];
      }(),
  ];
}

Future<List<List<Object?>>> _food(AppDatabase db) async {
  final logs =
      await (db.select(db.foodLogs)..orderBy([
            (l) => OrderingTerm.asc(l.day),
            (l) => OrderingTerm.asc(l.loggedAt),
          ]))
          .get();
  return [
    [
      'date',
      'meal',
      'food',
      'servings',
      'kcal',
      'protein_g',
      'carbs_g',
      'fat_g',
      'fibre_g',
      'sugar_g',
      'sodium_mg',
    ],
    for (final l in logs)
      [
        l.day,
        l.meal.label,
        l.name,
        l.servingsHundredths == null ? null : l.servingsHundredths! / 100,
        l.kcal,
        l.proteinTenths / 10,
        l.carbsTenths / 10,
        l.fatTenths / 10,
        _tenths(l.fiberTenths),
        _tenths(l.sugarTenths),
        l.sodiumMg,
      ],
  ];
}

Future<List<List<Object?>>> _body(AppDatabase db) async {
  final rows = await (db.select(
    db.bodyEntries,
  )..orderBy([(b) => OrderingTerm.asc(b.measuredAt)])).get();
  return [
    ['time', 'measure', 'value', 'unit'],
    for (final b in rows)
      [_time(b.measuredAt), b.metric.label, ..._bodyValue(b)],
  ];
}

/// The stored value in a unit people read: grams → kg, mm → cm, tenths of
/// a percent → %.
List<Object?> _bodyValue(BodyEntryRow b) => switch (b.metric.quantity) {
  BodyQuantity.mass => [b.value / 1000, 'kg'],
  BodyQuantity.length => [b.value / 10, 'cm'],
  BodyQuantity.percent => [b.value / 10, '%'],
};
