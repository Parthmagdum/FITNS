/// Speeds along a trip, sorted into a few steps to colour the way with.
/// Pure logic, in the units they're shown in.
library;

import 'dart:math' as math;

import '../../data/database.dart' show TripRow;
import '../../data/tables.dart' show ActivityKind;
import '../units.dart';
import 'trips.dart';

const _kmPerMile = 1.609344;

/// The speeds that split [kmh] into four steps, slowest first, on round
/// numbers of the user's own unit. Spread between the trip's slow and fast
/// ends, so a walk shows its paces as clearly as a ride. Empty with too
/// little to go by.
List<double> speedSteps(Iterable<double> kmh, UnitSystem units) {
  final per = units == UnitSystem.metric ? 1.0 : _kmPerMile;
  final sorted = [for (final v in kmh) v / per]..sort();
  if (sorted.length < 4) return const [];
  double at(double q) => sorted[((sorted.length - 1) * q).round()];
  // Stops and one-off GPS spikes don't set the scale.
  final low = at(0.08), high = at(0.95);
  final step = high - low >= 4 ? 1.0 : 0.5;
  final steps = <double>[];
  for (final q in const [0.25, 0.5, 0.75]) {
    var v = ((low + (high - low) * q) / step).round() * step;
    if (steps.isNotEmpty) v = math.max(v, steps.last + step);
    steps.add(math.max(v, step));
  }
  return [for (final v in steps) v * per];
}

/// Which of the steps (0 slowest) a speed of [kmh] falls in.
int speedStep(double kmh, List<double> steps) =>
    steps.where((s) => kmh >= s).length;

/// The steps in words: `under 12`, `12 to 16`, `16 to 20`, `20 and up`.
List<String> speedStepLabels(List<double> steps, UnitSystem units) {
  final per = units == UnitSystem.metric ? 1.0 : _kmPerMile;
  String n(double kmh) {
    final v = kmh / per;
    return (v - v.roundToDouble()).abs() < 0.05
        ? '${v.round()}'
        : v.toStringAsFixed(1);
  }

  if (steps.isEmpty) return const [];
  return [
    'under ${n(steps.first)}',
    for (var i = 1; i < steps.length; i++)
      '${n(steps[i - 1])} to ${n(steps[i])}',
    '${n(steps.last)} and up',
  ];
}

/// Each point's speed, evened out with its neighbours': a single GPS
/// reading jumps about. Null where the trip has none.
List<double?> smoothSpeeds(List<TripPoint> points) => [
  for (var i = 0; i < points.length; i++)
    () {
      var sum = 0.0, n = 0;
      for (
        var j = math.max(0, i - 1);
        j <= math.min(points.length - 1, i + 1);
        j++
      ) {
        if (points[j].kmh case final v?) {
          sum += v;
          n++;
        }
      }
      return n == 0 ? null : sum / n;
    }(),
];

/// The trip's average moving speed.
double tripAverageKmh(TripRow trip) => trip.movingSeconds <= 0
    ? 0
    : trip.distanceMeters / trip.movingSeconds * 3.6;

/// "Morning ride", "Evening walk".
String tripName(TripRow trip) {
  final h = trip.startedAt.hour;
  final when = h >= 4 && h < 12
      ? 'Morning'
      : h >= 12 && h < 17
      ? 'Afternoon'
      : h >= 17 && h < 21
      ? 'Evening'
      : 'Night';
  return '$when ${switch (trip.kind) {
    ActivityKind.cycling => 'ride',
    ActivityKind.running => 'run',
    _ => 'walk',
  }}';
}
