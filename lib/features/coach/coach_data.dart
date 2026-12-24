import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/coach/coach.dart';
import '../../core/conectr/conectr.dart';
import '../../core/conectr/conectr_sync.dart';
import '../../core/conectr/fitns_ai.dart';
import '../../core/dates.dart';
import '../../core/insights.dart';
import '../../core/platform/home_widget.dart' show trainedDaysOfWeek;
import '../../core/steps/step_sensor.dart';
import '../../core/training/notice_workouts.dart';
import '../../core/training/programs.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../../data/suggested_workouts.dart';
import '../workouts/suggested_workouts_section.dart' show suggestionItems;

/// Advice follows the clock, so it's worked out again every few minutes.
final _tickProvider = Provider.autoDispose<Object>((ref) {
  final timer = Timer(const Duration(minutes: 5), ref.invalidateSelf);
  ref.onDispose(timer.cancel);
  // A new object each time, so what watches this is worked out again.
  return Object();
});

// ── The workout to suggest ──────────────────────────────────────────────────

/// Today's workout: a program's next day, one of the user's own routines, or
/// a ready-made one.
class WorkoutPick {
  const WorkoutPick({
    required this.name,
    required this.why,
    required this.items,
    this.routineId,
    this.programDayId,
    this.ready,
    this.restDayOf,
  });

  final String name;

  /// Why this one, in a sentence.
  final String why;
  final List<RoutineItem> items;
  final int? routineId;
  final int? programDayId;

  /// The ready-made workout it is, when it isn't the user's own.
  final SuggestedWorkout? ready;

  /// The program resting today; the pick is then what comes after.
  final String? restDayOf;
}

/// A program left alone this long isn't being followed any more.
const _programLapse = Duration(days: 21);

final workoutPickProvider = Provider.autoDispose<WorkoutPick?>((ref) {
  ref.watch(_tickProvider);
  final now = ref.watch(clockProvider)();
  final exercises = ref.watch(exercisesProvider).valueOrNull;
  if (exercises == null) return null;
  final routines = ref.watch(routinesProvider).valueOrNull ?? const [];
  final history = ref.watch(workoutHistoryProvider).valueOrNull ?? const [];

  return _fromProgram(ref, now, routines, history) ??
      _fromMuscles(ref, now, exercises, routines, history);
});

/// The program trained last (or the newest, if none was started): what's
/// next in it.
WorkoutPick? _fromProgram(
  Ref ref,
  DateTime now,
  List<RoutineDetail> routines,
  List<WorkoutSummary> history,
) {
  final programs = ref.watch(programsProvider).valueOrNull ?? const [];
  if (programs.isEmpty) return null;
  final lastDays = ref.watch(lastProgramDaysProvider).valueOrNull ?? const {};
  final byDay = {
    for (final p in programs)
      for (final d in p.days) d.day.id: p,
  };
  ProgramDetail? program;
  DateTime? trained;
  for (final h in history) {
    program = byDay[h.workout.programDayId];
    if (program != null) {
      trained = h.workout.startedAt;
      break;
    }
  }
  if (trained != null && now.difference(trained) > _programLapse) return null;
  program ??= programs
      .where((p) => !lastDays.containsKey(p.program.id))
      .lastOrNull;
  if (program == null) return null;
  final next = nextProgramDay(program, lastDays[program.program.id]);
  if (next == null) return null;
  final day = program.days[next.index];
  final routine = routines
      .where((r) => r.routine.id == day.routine!.id)
      .firstOrNull;
  if (routine == null || routine.items.isEmpty) return null;
  // Rest days count from the day after the last workout.
  final daysSince = trained == null
      ? null
      : (startOfDay(now).difference(startOfDay(trained)).inHours / 24).round();
  final resting =
      daysSince != null && daysSince >= 1 && daysSince <= next.restDaysBefore;
  return WorkoutPick(
    name: routine.routine.name,
    why:
        '${resting ? 'After today\'s rest: day' : 'Day'} ${next.index + 1} '
        'of ${program.days.length} in ${program.program.name}.',
    items: routine.items,
    routineId: routine.routine.id,
    programDayId: day.day.id,
    restDayOf: resting ? program.program.name : null,
  );
}

/// By the muscles due next: a routine the user has done that trains mostly
/// those, else a ready-made workout.
WorkoutPick? _fromMuscles(
  Ref ref,
  DateTime now,
  List<ExerciseRow> exercises,
  List<RoutineDetail> routines,
  List<WorkoutSummary> history,
) {
  final last = ref.watch(lastTrainedProvider).valueOrNull ?? const {};
  final due = recommendFocus(last, now);
  final why = focusReason(due, everTrained: last.isNotEmpty);
  final done = {for (final h in history) ?h.workout.routineId};
  RoutineDetail? own;
  var best = 0.5;
  for (final r in routines) {
    if (r.items.isEmpty || !done.contains(r.routine.id)) continue;
    final share =
        r.items
            .where((i) => due.focus.muscles.contains(i.exercise.muscle))
            .length /
        r.items.length;
    if (share >= best) {
      own = r;
      best = share;
    }
  }
  if (own != null) {
    return WorkoutPick(
      name: own.routine.name,
      why: why,
      items: own.items,
      routineId: own.routine.id,
    );
  }
  final ready = suggestionFor(
    due.focus,
    gym: trainsAtGym(ref.watch(trainingConditionsProvider).equipment),
  );
  final items = suggestionItems(ready, {
    for (final e in exercises) ?e.seedKey: e,
  });
  if (items.isEmpty) return null;
  return WorkoutPick(name: ready.name, why: why, items: items, ready: ready);
}

// ── The day, as the coach sees it ───────────────────────────────────────────

final coachDayProvider = Provider.autoDispose<CoachDay>((ref) {
  ref.watch(_tickProvider);
  final now = ref.watch(clockProvider)();
  final today = ref.watch(todayProvider);
  final s = ref.watch(settingsProvider).valueOrNull;
  final history = ref.watch(workoutHistoryProvider).valueOrNull ?? const [];

  // Everything hard enough to call training, newest first.
  final sessions = <({DateTime from, DateTime to})>[
    for (final h in history)
      if (h.workout.endedAt case final end?)
        (from: h.workout.startedAt, to: end),
    for (final r in ref.watch(bikeRidesProvider).valueOrNull ?? const [])
      (from: r.startedAt, to: r.endedAt),
    for (final a in ref.watch(recentActivitiesProvider).valueOrNull ?? const [])
      if (a.kind.met >= 5)
        (from: a.startedAt, to: a.startedAt.add(Duration(minutes: a.minutes))),
  ]..sort((a, b) => b.from.compareTo(a.from));
  final trainedToday = sessions.where((t) => isSameDay(t.from, today));
  final before = sessions.where((t) => t.from.isBefore(today));
  final days = {for (final t in before) dayKey(t.from)};
  var inARow = 0;
  while (days.contains(
    dayKey(DateTime(today.year, today.month, today.day - 1 - inARow)),
  )) {
    inARow++;
  }
  final lastDay = before.firstOrNull?.from;

  final nights = ref.watch(recentSleepProvider).valueOrNull ?? const [];
  Duration slept(Iterable<SleepLogRow> logs) => logs.fold(
    Duration.zero,
    (sum, n) => sum + n.wokeAt.difference(n.sleptAt),
  );
  final lastNight = nights.where((n) => isSameDay(n.wokeAt, today));
  final week = nights.where(
    (n) => n.wokeAt.isAfter(today.subtract(const Duration(days: 7))),
  );
  final nightsLogged = {for (final n in week) dayKey(n.wokeAt)}.length;

  final logs = ref.watch(foodLogsProvider(today)).valueOrNull ?? const [];
  final foodWeek = ref.watch(weekNutritionProvider).valueOrNull ?? const {};
  final water = ref.watch(waterWeekProvider(today)).valueOrNull;
  final drunk = water?.last.logs.fold<int>(0, (sum, w) => sum + w.ml) ?? 0;
  final waterGoal = s?.waterGoalMl ?? 2000;

  // Without a step counter there's nothing to say about steps.
  final counting = ref.watch(stepStatusProvider) == StepSensorStatus.granted;
  final steps = ref.watch(todayStepsProvider).valueOrNull ?? 0;

  return CoachDay(
    now: now,
    workoutRunning: ref.watch(activeWorkoutProvider).valueOrNull != null,
    trainedToday: trainedToday.isNotEmpty,
    lastTrainingEnd: trainedToday.firstOrNull?.to,
    trainedThisWeek: trainedDaysOfWeek([
      for (final h in history) h.workout.startedAt,
    ], today).where((t) => t).length,
    weekTarget: s?.trainingDaysPerWeek ?? 3,
    readiness: readiness(
      lastNight: lastNight.isEmpty ? null : slept(lastNight),
      quality: lastNight.firstOrNull?.quality,
      daysInARow: inARow,
      daysSinceTraining: lastDay == null
          ? null
          : (today.difference(startOfDay(lastDay)).inHours / 24).round(),
    ),
    restDayOf: ref.watch(workoutPickProvider.select((p) => p?.restDayOf)),
    logsFood: logs.isNotEmpty || foodWeek.values.any((d) => d.kcal > 0),
    lastMeal: logs.isEmpty
        ? null
        : logs.map((l) => l.loggedAt).reduce((a, b) => a.isAfter(b) ? a : b),
    eatenKcal: logs.fold(0, (sum, l) => sum + l.kcal),
    kcalGoal: s?.calorieGoal,
    proteinG: (logs.fold(0, (sum, l) => sum + l.proteinTenths) / 10).round(),
    proteinGoal: s?.proteinGoalG,
    waterMl: drunk,
    waterGoalMl: waterGoal,
    waterBehindMl: math.max(
      0,
      -waterPaceDelta(drunkMl: drunk, goalMl: waterGoal, now: now),
    ),
    steps: steps,
    stepGoal: counting ? s?.dailyStepGoal ?? 8000 : 0,
    projectedSteps: counting
        ? projectedSteps(
            soFar: steps,
            usualHours:
                ref.watch(usualStepHoursProvider).valueOrNull ?? const [],
            now: now,
          )
        : null,
    averageSleep: nightsLogged < 3 ? null : slept(week) ~/ nightsLogged,
    neglected: _neglected(
      ref.watch(lastTrainedProvider).valueOrNull ?? const {},
      now,
    ),
  );
});

/// The muscle left longest, if the others are getting trained: 10 days or
/// more, but no longer than two months — after that it's a choice.
({String muscle, int days})? _neglected(
  Map<MuscleGroup, DateTime> last,
  DateTime now,
) {
  int since(DateTime t) => now.difference(t).inDays;
  if (!last.values.any((t) => since(t) < 7)) return null;
  ({String muscle, int days})? longest;
  for (final MapEntry(key: muscle, value: at) in last.entries) {
    if (muscle == MuscleGroup.fullBody || muscle == MuscleGroup.cardio) {
      continue;
    }
    final days = since(at);
    if (days < 10 || days > 60) continue;
    if (longest == null || days > longest.days) {
      longest = (muscle: muscle.label, days: days);
    }
  }
  return longest;
}

// ── Workouts noticed, and CONECTR ───────────────────────────────────────────

/// Workouts FITNS noticed, waiting for a yes or no.
final detectedProvider = StreamProvider<List<DetectedWorkoutRow>>(
  (ref) => ref.watch(dbProvider).watchDetected(),
);

/// Walks and rides brought over from ExoMaps, newest first.
final tripsProvider = StreamProvider<List<TripRow>>(
  (ref) => ref.watch(dbProvider).watchTrips(),
);

final tripProvider = StreamProvider.autoDispose.family<TripRow?, String>(
  (ref, id) => ref.watch(dbProvider).watchTrip(id),
);

final conectrProvider = Provider<Conectr>((ref) => const Conectr());

final conectrSyncProvider = Provider<ConectrSync>(
  (ref) => ConectrSync(ref.watch(dbProvider), ref.watch(conectrProvider)),
);

/// Brings new walks and rides over from ExoMaps, and offers the recent ones
/// as workouts. How many came.
Future<int> bringTrips(AppDatabase db, ConectrSync conectr) async {
  final trips = await conectr.trips();
  await noticeTrips(db, trips);
  return trips.length;
}

/// Whether CONECTR is here; asked again each time Settings shows it.
final conectrStatusProvider = FutureProvider.autoDispose<ConectrStatus>(
  (ref) => ref.watch(conectrProvider).status(),
);

/// A backup from another phone, waiting for a yes. Settings → CONECTR offers
/// it for as long as it waits.
final pendingBackupProvider = StateProvider<PendingBackup?>((ref) => null);

/// The one answered "Not now", by its sha: Today and Coach don't ask about
/// it again until FITNS is reopened.
final backupPutOffProvider = StateProvider<String?>((ref) => null);

/// What the user's AI apps suggested, waiting for a yes or no.
final aiSuggestionsProvider =
    NotifierProvider<AiSuggestions, List<AiSuggestion>>(AiSuggestions.new);

class AiSuggestions extends Notifier<List<AiSuggestion>> {
  var _gone = false;

  /// Answered since FITNS opened, so a list that was being read meanwhile
  /// can't bring them back.
  final _answered = <String>{};

  @override
  List<AiSuggestion> build() {
    ref.onDispose(() => _gone = true);
    return const [];
  }

  /// Hands over a fresh summary, and shows what's waiting.
  Future<void> sync() => _load((conectr) => conectr.ai());

  /// Only what's waiting: CONECTR says something came in.
  Future<void> reload() => _load((conectr) => conectr.suggestions());

  /// One was answered: off the list at once.
  void drop(String id) {
    _answered.add(id);
    state = _unanswered(state);
  }

  List<AiSuggestion> _unanswered(List<AiSuggestion> all) => [
    for (final s in all)
      if (!_answered.contains(s.id)) s,
  ];

  Future<void> _load(
    Future<List<AiSuggestion>> Function(ConectrSync conectr) read,
  ) async {
    final waiting = await read(ref.read(conectrSyncProvider));
    if (!_gone) state = _unanswered(waiting);
  }
}
