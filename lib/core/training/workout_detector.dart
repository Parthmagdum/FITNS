/// Walks and runs, found in how fast the step count climbs. Pure logic: the
/// step counter's running total goes in (one reading a minute or so, see
/// `StepSamples`), finished workouts come out.
library;

import '../../data/tables.dart' show ActivityKind;

/// The running step total at a moment.
typedef StepPoint = ({DateTime at, int total});

/// A walk or run that has ended.
typedef FoundWorkout = ({
  DateTime from,
  DateTime to,
  ActivityKind kind,
  int steps,
  int minutes,
});

/// Slower than this is pottering about, not a walk for its own sake.
const briskCadence = 85.0;

/// From here it's running: people jog at 150–180 steps a minute, and even
/// a fast walk stays under 135.
const runCadence = 140.0;

/// The shortest walk and run worth offering.
const minWalk = Duration(minutes: 10);
const minRun = Duration(minutes: 5);

/// A pause this short — a road to cross, a shoelace — doesn't end it.
const maxPause = Duration(minutes: 3);

/// Readings further apart than this say nothing about the pace between.
const _maxGap = Duration(minutes: 7);

/// The finished walks and runs in [points], oldest first. One that ended
/// less than [maxPause] before [now] may still be going, so it waits.
List<FoundWorkout> findWorkouts(
  List<StepPoint> points, {
  required DateTime now,
}) {
  final sorted = [...points]..sort((a, b) => a.at.compareTo(b.at));
  final found = <FoundWorkout>[];
  DateTime? from, to;
  var steps = 0, runSteps = 0;
  var moving = Duration.zero;

  void close() {
    final a = from, b = to;
    if (a != null && b != null) {
      final running = runSteps * 2 > steps;
      if (moving >= (running ? minRun : minWalk)) {
        found.add((
          from: a,
          to: b,
          kind: running ? ActivityKind.running : ActivityKind.walking,
          steps: steps,
          minutes: (moving.inSeconds / 60).round(),
        ));
      }
    }
    from = to = null;
    steps = runSteps = 0;
    moving = Duration.zero;
  }

  for (var i = 1; i < sorted.length; i++) {
    final a = sorted[i - 1], b = sorted[i];
    final gap = b.at.difference(a.at);
    if (gap <= Duration.zero) continue;
    final climbed = b.total - a.total;
    final cadence = climbed * 60 / gap.inSeconds;
    // Nobody steps 260 times a minute: a bad reading.
    final brisk = gap <= _maxGap && cadence >= briskCadence && cadence < 260;
    if (!brisk) {
      final since = to;
      if (since != null && b.at.difference(since) > maxPause) close();
      continue;
    }
    final since = to;
    if (since != null && a.at.difference(since) > maxPause) close();
    from ??= a.at;
    to = b.at;
    steps += climbed;
    if (cadence >= runCadence) runSteps += climbed;
    moving += gap;
  }
  final last = to;
  if (last != null && now.difference(last) > maxPause) close();
  return found;
}
