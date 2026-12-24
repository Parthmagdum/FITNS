import 'package:fitns/core/training/workout_detector.dart';
import 'package:fitns/data/tables.dart';
import 'package:flutter_test/flutter_test.dart';

final _start = DateTime(2026, 12, 20, 7);

/// A reading a minute, climbing by each of [perMinute] in turn.
List<StepPoint> _day(List<int> perMinute) {
  var total = 1000;
  return [
    (at: _start, total: total),
    for (final (i, n) in perMinute.indexed)
      (at: _start.add(Duration(minutes: i + 1)), total: total += n),
  ];
}

List<int> _of(int minutes, int cadence) => List.filled(minutes, cadence);

void main() {
  final later = _start.add(const Duration(hours: 3));

  test('a brisk walk is found, with its steps and minutes', () {
    final found = findWorkouts(
      _day([..._of(5, 10), ..._of(20, 110), ..._of(10, 0)]),
      now: later,
    );
    expect(found, hasLength(1));
    expect(found.single.kind, ActivityKind.walking);
    expect(found.single.minutes, 20);
    expect(found.single.steps, 2200);
    expect(found.single.from, _start.add(const Duration(minutes: 5)));
  });

  test('a run is told from a walk', () {
    final found = findWorkouts(_day([..._of(8, 165), 0]), now: later);
    expect(found.single.kind, ActivityKind.running);
  });

  test('pottering about and short walks are left alone', () {
    expect(findWorkouts(_day(_of(60, 40)), now: later), isEmpty);
    expect(findWorkouts(_day([..._of(8, 110), 0]), now: later), isEmpty);
  });

  test('a short pause does not split a walk, a long one does', () {
    expect(
      findWorkouts(
        _day([..._of(12, 110), 0, 0, ..._of(12, 110), 0]),
        now: later,
      ),
      hasLength(1),
    );
    expect(
      findWorkouts(
        _day([..._of(12, 110), ..._of(15, 0), ..._of(12, 110), 0]),
        now: later,
      ),
      hasLength(2),
    );
  });

  test('one still going waits until it has ended', () {
    final points = _day(_of(15, 110));
    expect(
      findWorkouts(points, now: points.last.at.add(const Duration(minutes: 1))),
      isEmpty,
    );
    expect(
      findWorkouts(points, now: points.last.at.add(const Duration(minutes: 6))),
      hasLength(1),
    );
  });

  test('a restarted counter and a gap in the readings are no workout', () {
    expect(
      findWorkouts([
        (at: _start, total: 9000),
        (at: _start.add(const Duration(minutes: 1)), total: 0),
        (at: _start.add(const Duration(hours: 1)), total: 6000),
      ], now: later),
      isEmpty,
    );
  });
}
