import 'package:fitns/core/conectr/trip_speed.dart';
import 'package:fitns/core/conectr/trips.dart';
import 'package:fitns/core/units.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter_test/flutter_test.dart';

TripRow _trip(DateTime start, ActivityKind kind) => TripRow(
  id: 'x',
  startedAt: start,
  endedAt: start.add(const Duration(hours: 1)),
  kind: kind,
  distanceMeters: 15000,
  movingSeconds: 3000,
  topSpeed: 312,
  track: '[]',
  places: '[]',
);

void main() {
  final ride = [for (var i = 0; i <= 100; i++) 8 + i * 0.2]; // 8 to 28 km/h

  test('a ride splits into four steps on round numbers', () {
    final steps = speedSteps(ride, UnitSystem.metric);
    expect(steps, hasLength(3));
    for (final s in steps) {
      expect(s, s.roundToDouble());
    }
    expect(speedStep(5, steps), 0);
    expect(speedStep(40, steps), 3);
    expect(speedStep(steps[1], steps), 2);
  });

  test('one GPS spike does not stretch the scale', () {
    expect(
      speedSteps([...ride, 190], UnitSystem.metric),
      speedSteps(ride, UnitSystem.metric),
    );
  });

  test('a walk gets finer steps than a ride, never two the same', () {
    final steps = speedSteps([
      for (var i = 0; i < 50; i++) 4.6 + (i % 5) * 0.2,
    ], UnitSystem.metric);
    expect(steps.toSet(), hasLength(3));
    expect(steps, [...steps]..sort());
  });

  test('the legend says each step in words, in the unit in use', () {
    expect(speedStepLabels([12, 16, 20], UnitSystem.metric), [
      'under 12',
      '12 to 16',
      '16 to 20',
      '20 and up',
    ]);
    final miles = speedSteps(ride, UnitSystem.imperial);
    expect(
      speedStepLabels(miles, UnitSystem.imperial).first,
      matches(r'^under \d+$'),
    );
  });

  test('too little to go by: no steps and no legend', () {
    expect(speedSteps([10, 12], UnitSystem.metric), isEmpty);
    expect(speedStepLabels(const [], UnitSystem.metric), isEmpty);
  });

  test('speeds are evened out with their neighbours', () {
    TripPoint at(double? kmh) => (lat: 0, lon: 0, kmh: kmh, second: null);
    expect(smoothSpeeds([at(10), at(40), at(10)]), [25, 20, 25]);
    expect(smoothSpeeds([at(null), at(null)]), [null, null]);
  });

  test('a trip is named by when and how, and averages its moving time', () {
    final trip = _trip(DateTime(2026, 12, 24, 7), ActivityKind.cycling);
    expect(tripName(trip), 'Morning ride');
    expect(tripAverageKmh(trip), closeTo(18, 0.01));
    expect(
      tripName(_trip(DateTime(2026, 12, 24, 19), ActivityKind.walking)),
      'Evening walk',
    );
    expect(
      tripName(_trip(DateTime(2026, 12, 24, 13), ActivityKind.running)),
      'Afternoon run',
    );
  });
}
