/// What FITNS and the user's AI apps say to each other through CONECTR: the
/// summary FITNS hands over (`fitns-ai`), and what an AI suggests back.
/// Nothing an AI suggests is logged until the user taps Add.
library;

import 'dart:convert';

import 'package:drift/drift.dart' show Value;

import '../../data/database.dart';
import '../dates.dart';

/// The longest summary handed over. Android passes at most 1 MB between two
/// apps at once, and a character takes two bytes on the way.
const maxSnapshotLength = 400 * 1000;

/// The most foods in it: far more than two weeks of meals, but a log filled
/// by the thousand mustn't make the summary too long to hand over.
const _maxFoods = 600;

/// The summary for AI apps: goals, the last 30 days in numbers, two weeks of
/// meals, recent training, and the exercise names an AI can build a routine
/// from.
///
/// Left out on purpose: photos, period dates, notes, and where anybody
/// went — a trip is only its numbers.
Future<String> buildFitnsSnapshot(
  AppDatabase db, {
  required DateTime now,
}) async {
  final s = await db.getSettings();
  final today = startOfDay(now);
  final from = DateTime(today.year, today.month, today.day - 29);
  final foodFrom = DateTime(today.year, today.month, today.day - 13);

  final steps = {
    for (final d in await db.select(db.dailySteps).get()) d.day: d.steps,
  };
  final logs = await db.select(db.foodLogs).get();
  final water = await db.watchWaterSince(from).first;
  final nights = await db.watchSleepSince(from).first;
  final history = await db.watchWorkoutHistory(limit: 40).first;
  final weights = await db.watchBodyEntries().first;
  final routines = await db.watchRoutines().first;
  final exercises = await db.watchExercises().first;
  // To an AI app, a bike ride is an activity like any other.
  final activities = [
    for (final a in await db.select(db.activities).get())
      (
        at: a.startedAt,
        kind: a.kind,
        minutes: a.minutes,
        kcal: a.kcal,
        meters: a.distanceMeters,
      ),
    for (final r in await db.select(db.bikeRides).get())
      (
        at: r.startedAt,
        kind: ActivityKind.cycling,
        minutes: (r.movingSeconds / 60).round(),
        kcal: r.kcal,
        meters: r.distanceMeters,
      ),
  ]..sort((a, b) => b.at.compareTo(a.at));
  final trips = await db.watchTrips().first;

  Map<String, Object?> day(DateTime d) {
    final key = dayKey(d);
    final eaten = logs.where((l) => l.day == key);
    final slept = nights.where((n) => isSameDay(n.wokeAt, d)).firstOrNull;
    return {
      'date': key,
      'steps': steps[key] ?? 0,
      'kcal': eaten.fold<int>(0, (sum, l) => sum + l.kcal),
      'proteinG': _grams(eaten.fold<int>(0, (sum, l) => sum + l.proteinTenths)),
      'waterMl': water
          .where((w) => isSameDay(w.loggedAt, d))
          .fold<int>(0, (sum, w) => sum + w.ml),
      if (slept != null)
        'sleepMinutes': slept.wokeAt.difference(slept.sleptAt).inMinutes,
    };
  }

  return jsonEncode({
    'format': 'fitns-ai',
    'version': 1,
    'updatedAt': now.millisecondsSinceEpoch,
    'canSuggest': true,
    'goals': {
      'kcal': s.calorieGoal,
      'proteinG': s.proteinGoalG,
      'carbsG': s.carbsGoalG,
      'fatG': s.fatGoalG,
      'waterMl': s.waterGoalMl,
      'steps': s.dailyStepGoal,
      'trainingDaysPerWeek': s.trainingDaysPerWeek,
      'weight': s.weightGoal?.name,
      'targetWeightKg': _kg(s.targetWeightGrams),
      'diet': s.dietType?.name,
    },
    'days': [
      for (var i = 0; i < 30; i++)
        day(DateTime(today.year, today.month, today.day - i)),
    ],
    'foodLog': [
      for (final l
          in logs.reversed
              .where((l) => l.day.compareTo(dayKey(foodFrom)) >= 0)
              .take(_maxFoods))
        {
          'date': l.day,
          'meal': l.meal.name,
          'name': l.name,
          'serving': l.servingLabel,
          'servings': l.servingsHundredths == null
              ? null
              : l.servingsHundredths! / 100,
          'kcal': l.kcal,
          'proteinG': _grams(l.proteinTenths),
          'carbsG': _grams(l.carbsTenths),
          'fatG': _grams(l.fatTenths),
        },
    ],
    'workouts': [
      for (final h in history)
        if (h.workout.endedAt != null)
          {
            'date': dayKey(h.workout.startedAt),
            'name': h.workout.name,
            'minutes': h.workout.endedAt!
                .difference(h.workout.startedAt)
                .inMinutes,
            'exercises': h.exerciseCount,
            'sets': h.setCount,
            'volumeKg': _kg(h.volumeGrams),
          },
    ],
    'activities': [
      for (final a in activities.take(40))
        {
          'date': dayKey(a.at),
          'kind': a.kind.name,
          'minutes': a.minutes,
          'kcal': a.kcal,
          'distanceM': a.meters,
        },
    ],
    // Numbers only: never the way.
    'trips': [
      for (final t in trips.take(40))
        {
          'date': dayKey(t.startedAt),
          'kind': t.kind.name,
          'distanceM': t.distanceMeters,
          'movingS': t.movingSeconds,
          'topKmh': t.topSpeed / 10,
        },
    ],
    'weights': [
      for (final w
          in weights.where((w) => w.metric == BodyMetric.weight).take(60))
        {'date': dayKey(w.measuredAt), 'kg': _kg(w.value)},
    ],
    'routines': [
      for (final r in routines.take(30))
        {
          'name': r.routine.name,
          'exercises': [for (final i in r.items) i.exercise.name],
        },
    ],
    'exercises': [for (final e in exercises) e.name],
  });
}

double _grams(int tenths) => tenths / 10;
double? _kg(int? grams) => grams == null ? null : (grams / 100).round() / 10;

// ── Suggestions ─────────────────────────────────────────────────────────────

/// Something an AI app proposed through CONECTR.
class AiSuggestion {
  const AiSuggestion(
    this.id,
    this.action,
    this.payload,
    this.summary,
    this.from, {
    this.saidAt,
  });

  final String id;
  final String action;
  final Map<String, Object?> payload;

  /// One line, as the AI app put it.
  final String summary;

  /// The AI app's name — "Claude" — when CONECTR knows it.
  final String? from;

  /// When the AI app suggested it.
  final DateTime? saidAt;

  /// The moment it's about: when it was suggested, so an ice cream mentioned
  /// at night and added the next morning is still last night's. [now] when
  /// that isn't known, or can't be right.
  DateTime momentFor(DateTime now) {
    final at = saidAt;
    if (at == null || at.isAfter(now)) return now;
    return now.difference(at) > const Duration(days: 7) ? now : at;
  }
}

/// CONECTR's waiting suggestions for FITNS; empty when signed out, missing
/// or unreadable.
List<AiSuggestion> parseSuggestions(String? json) {
  if (json == null) return const [];
  try {
    final root = jsonDecode(json);
    if (root is! Map || root['signedIn'] != true || root['requests'] is! List) {
      return const [];
    }
    return [
      for (final r in root['requests'] as List)
        if (r is Map &&
            r['id'] is String &&
            r['action'] is String &&
            r['payload'] is Map &&
            r['summary'] is String)
          AiSuggestion(
            r['id'] as String,
            r['action'] as String,
            {
              for (final MapEntry(:key, :value)
                  in (r['payload'] as Map).entries)
                '$key': value,
            },
            _oneLine(r['summary'] as String, 160),
            switch (r['clientName']) {
              final String n when n.trim().isNotEmpty => _oneLine(n, 40),
              _ => null,
            },
            saidAt: switch (r['createdAt']) {
              final String t => DateTime.tryParse(t)?.toLocal(),
              _ => null,
            },
          ),
    ];
  } on FormatException {
    return const [];
  }
}

String _oneLine(String s, int max) {
  final t = s.replaceAll(RegExp(r'\s+'), ' ').trim();
  return t.length > max ? '${t.substring(0, max - 1)}…' : t;
}

/// `lunch` in any case; "snack" is what most people and AIs say.
Meal? _meal(Object? name) {
  if (name is! String) return null;
  final n = name.trim().toLowerCase();
  return n == 'snack' ? Meal.snacks : Meal.values.asNameMap()[n];
}

/// A suggestion that can't be done, worded for the user.
class SuggestionException implements Exception {
  const SuggestionException(this.message);
  final String message;
  @override
  String toString() => message;
}

/// What a suggestion comes to, checked: an AI's numbers aren't taken on
/// trust, and anything out of range is refused rather than logged.
sealed class AiChange {
  const AiChange();
}

class AddFood extends AiChange {
  const AddFood({
    required this.name,
    required this.kcal,
    required this.proteinTenths,
    required this.carbsTenths,
    required this.fatTenths,
    required this.serving,
    required this.day,
    required this.meal,
  });
  final String name;
  final int kcal, proteinTenths, carbsTenths, fatTenths;
  final String? serving;
  final DateTime day;
  final Meal meal;
}

class AddWater extends AiChange {
  const AddWater(this.ml);
  final int ml;
}

class AddWeight extends AiChange {
  const AddWeight(this.grams);
  final int grams;
}

class AddActivity extends AiChange {
  const AddActivity(this.kind, this.minutes, this.kcal, this.distanceMeters);
  final ActivityKind kind;
  final int minutes;
  final int? kcal;
  final int? distanceMeters;
}

/// Advice: "eat something light, then train legs". Nothing to log.
class AddTip extends AiChange {
  const AddTip(this.text);
  final String text;
}

class AddRoutine extends AiChange {
  const AddRoutine(this.name, this.items, this.missing);
  final String name;
  final List<RoutineItemInput> items;

  /// Exercises FITNS doesn't know, left out.
  final List<String> missing;
}

/// Reads [s] as something FITNS can do. [now] is the moment it's about
/// ([AiSuggestion.momentFor]). Throws [SuggestionException] with the reason
/// when it can't.
AiChange planSuggestion(
  AiSuggestion s, {
  required DateTime now,
  required List<ExerciseRow> exercises,
}) {
  final p = s.payload;
  num? number(String key, num min, num max) {
    final v = p[key];
    if (v == null) return null;
    if (v is! num || !v.isFinite || v < min || v > max) {
      throw SuggestionException('That suggestion has an odd $key: $v.');
    }
    return v;
  }

  num required(String key, num min, num max) =>
      number(key, min, max) ??
      (throw SuggestionException('That suggestion is missing its $key.'));

  switch (s.action) {
    case 'add_tip':
      final text = _text(p['text'], 240);
      if (text == null) {
        throw const SuggestionException('That tip has nothing in it.');
      }
      return AddTip(text);
    case 'add_food':
      final name = _text(p['name'], 80);
      if (name == null) {
        throw const SuggestionException('That food has no name.');
      }
      final day = _day(p['date'], now);
      return AddFood(
        name: name,
        kcal: required('kcal', 0, 5000).round(),
        proteinTenths: ((number('proteinG', 0, 500) ?? 0) * 10).round(),
        carbsTenths: ((number('carbsG', 0, 1000) ?? 0) * 10).round(),
        fatTenths: ((number('fatG', 0, 500) ?? 0) * 10).round(),
        serving: _text(p['serving'], 40),
        day: day,
        meal: _meal(p['meal']) ?? Meal.at(now),
      );
    case 'add_water':
      return AddWater(required('ml', 10, 5000).round());
    case 'add_weight':
      return AddWeight((required('kg', 25, 350) * 1000).round());
    case 'add_activity':
      final kind = ActivityKind.values.asNameMap()[p['kind']];
      if (kind == null) {
        throw const SuggestionException('FITNS doesn\'t know that activity.');
      }
      return AddActivity(
        kind,
        required('minutes', 1, 1440).round(),
        number('kcal', 0, 10000)?.round(),
        number('distanceM', 0, 500000)?.round(),
      );
    case 'add_routine':
      final name = _text(p['name'], 60);
      final list = p['exercises'];
      if (name == null || list is! List || list.isEmpty || list.length > 30) {
        throw const SuggestionException('That routine has no exercises.');
      }
      final byName = {
        for (final e in exercises) e.name.toLowerCase().trim(): e,
      };
      final items = <RoutineItemInput>[];
      final missing = <String>[];
      for (final e in list) {
        final said = _text(e is Map ? e['name'] : e, 80);
        final known = said == null ? null : byName[said.toLowerCase()];
        if (known == null) {
          missing.add(said ?? 'an unnamed exercise');
          continue;
        }
        int? count(String key, int min, int max) =>
            switch (e is Map ? e[key] : null) {
              final num n when n >= min && n <= max => n.round(),
              _ => null,
            };
        items.add((
          exerciseId: known.id,
          targetSets: count('sets', 1, 20) ?? 3,
          targetReps: known.kind == ExerciseKind.duration
              ? null
              : count('reps', 1, 200) ?? 10,
          restSeconds: count('restSeconds', 0, 900),
        ));
      }
      if (items.isEmpty) {
        throw const SuggestionException(
          'FITNS doesn\'t have any of those exercises.',
        );
      }
      return AddRoutine(name, items, missing);
  }
  throw const SuggestionException(
    'This FITNS can\'t do that yet. Try updating the app.',
  );
}

String? _text(Object? v, int max) {
  if (v is! String) return null;
  final t = _oneLine(v, max);
  return t.isEmpty ? null : t;
}

/// `2026-12-24`, from a week back to today; anything else is a mistake —
/// except tomorrow, which is today by the clock of an AI app further east.
DateTime _day(Object? v, DateTime now) {
  if (v == null) return startOfDay(now);
  final d = v is String ? DateTime.tryParse(v) : null;
  final days = d == null
      ? null
      : (startOfDay(now).difference(startOfDay(d)).inHours / 24).round();
  if (d == null || days! < -1 || days > 7) {
    throw SuggestionException('That suggestion is for an odd day: $v.');
  }
  return startOfDay(days == -1 ? now : d);
}

/// Puts [change] in the log. Returns what to undo it with.
Future<Future<void> Function()> applyChange(
  AppDatabase db,
  AiChange change, {
  required DateTime now,
  required int Function(ActivityKind kind, int minutes) estimateKcal,
}) async {
  switch (change) {
    case AddTip():
      return () async {};
    case AddFood():
      final at = momentOn(change.day, now: now);
      final id = await db
          .into(db.foodLogs)
          .insert(
            FoodLogsCompanion.insert(
              day: dayKey(change.day),
              meal: change.meal,
              loggedAt: at,
              name: change.name,
              servingLabel: Value(change.serving),
              kcal: change.kcal,
              proteinTenths: Value(change.proteinTenths),
              carbsTenths: Value(change.carbsTenths),
              fatTenths: Value(change.fatTenths),
            ),
          );
      return () => db.deleteFoodLog(id);
    case AddWater():
      final id = await db.addWater(change.ml, at: now);
      return () => db.deleteWaterLog(id);
    case AddWeight():
      await db.addBodyEntries(now, {BodyMetric.weight: change.grams});
      return () => db.deleteBodyLog(now);
    case AddActivity():
      final id = await db.addActivity(
        ActivitiesCompanion.insert(
          startedAt: now.subtract(Duration(minutes: change.minutes)),
          kind: change.kind,
          minutes: change.minutes,
          kcal: change.kcal ?? estimateKcal(change.kind, change.minutes),
          distanceMeters: Value(change.distanceMeters),
        ),
      );
      return () => db.deleteActivity(id);
    case AddRoutine():
      final id = await db.saveRoutine(name: change.name, items: change.items);
      return () => db.deleteRoutine(id);
  }
}
