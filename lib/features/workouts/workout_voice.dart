import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/training/supersets.dart';
import '../../core/voice/cues.dart';
import '../../data/database.dart';
import '../../data/providers.dart';

/// What to say when the rest running now is over — "Next: Squat, set 2 of
/// 3" — or null for nothing more than "Rest over".
final pendingRestCueProvider = StateProvider<String?>((ref) => null);

/// The rest after a set of exercise [itemId]: [rest] on its own, and in a
/// superset only after the last exercise of the run — none in between.
Duration restAfterSet(WorkoutDetail detail, int itemId, Duration rest) {
  final index = detail.entries.indexWhere((e) => e.item.id == itemId);
  if (index < 0) return rest;
  final groups = [for (final e in detail.entries) e.item.supersetGroup];
  return restsAfter(groups, index) ? rest : Duration.zero;
}

/// The line about what comes next, after a set of [itemId] was ticked in
/// [detail] (which already shows it done); null when every set is done.
String? nextSetCue(WorkoutDetail detail, int itemId) {
  final index = detail.entries.indexWhere((e) => e.item.id == itemId);
  if (index < 0) return null;
  final next = nextSet(
    [
      for (final e in detail.entries) [for (final s in e.sets) s.done],
    ],
    [for (final e in detail.entries) e.item.supersetGroup],
    index: index,
  );
  if (next == null) return null;
  final entry = detail.entries[next.exercise];
  return nextCue(entry.exercise.name, set: next.set + 1, of: entry.sets.length);
}

/// Says what's next after a set of [itemId] was ticked, with voice cues on:
/// the rest now and the next set when it's over, straight away in a
/// superset, or that the workout's sets are all done.
Future<void> speakAfterSet(
  WidgetRef ref, {
  required int workoutId,
  required int itemId,
  required Duration rest,
}) async {
  if (!ref.read(voiceCuesProvider)) return;
  final detail = await ref.read(dbProvider).watchWorkoutDetail(workoutId).first;
  if (detail == null) return;
  final voice = ref.read(voiceProvider);
  final next = nextSetCue(detail, itemId);
  if (next == null) {
    ref.read(pendingRestCueProvider.notifier).state = null;
    await voice.say(allDoneCue);
  } else if (rest > Duration.zero) {
    ref.read(pendingRestCueProvider.notifier).state = next;
    await voice.say(restCue(rest));
  } else {
    ref.read(pendingRestCueProvider.notifier).state = null;
    await voice.say(next);
  }
}
