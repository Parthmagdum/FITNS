import 'package:fitns/core/dates.dart';
import 'package:fitns/core/habits.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final today = DateTime(2026, 12, 30);
  Set<String> days(Iterable<int> back) => {
    for (final d in back) dayKey(today.subtract(Duration(days: d))),
  };

  test('nothing done is nothing', () {
    expect(habitStrength({}, today).strength, 0);
  });

  test('every day for months gets close to full', () {
    final s = habitStrength(days(List.generate(150, (i) => i)), today);
    expect(s.strength, greaterThan(0.95));
  });

  test('one missed day barely dents it; a streak would reset', () {
    final all = days(List.generate(150, (i) => i));
    final missed = {...all}..remove(dayKey(today));
    final a = habitStrength(all, today).strength;
    final b = habitStrength(missed, today).strength;
    expect(a - b, lessThan(0.06));
  });

  test('three times a week, kept up, is strong too', () {
    final s = habitStrength(
      days([
        for (var w = 0; w < 20; w++) ...[w * 7, w * 7 + 2, w * 7 + 4],
      ]),
      today,
      timesPerDay: 3 / 7,
    );
    expect(s.strength, greaterThan(0.8));
  });

  test('weeks of misses wear it away', () {
    final s = habitStrength(days(List.generate(60, (i) => i + 30)), today);
    expect(s.strength, lessThan(s.monthAgo));
    expect(s.weekly, hasLength(12));
  });
}
