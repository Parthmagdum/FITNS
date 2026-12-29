import 'package:fitns/core/coach/coach.dart';
import 'package:fitns/data/tables.dart';
import 'package:flutter_test/flutter_test.dart';

DateTime _at(int hour, [int minute = 0]) =>
    DateTime(2026, 12, 20, hour, minute);

void main() {
  group('readiness', () {
    test('nothing logged gives no number', () {
      expect(
        readiness(
          lastNight: null,
          quality: null,
          daysInARow: 0,
          daysSinceTraining: null,
        ),
        isNull,
      );
    });

    test('a good night scores above a short one, and streaks cost', () {
      int score(Duration night, int row) => readiness(
        lastNight: night,
        quality: 4,
        daysInARow: row,
        daysSinceTraining: 1,
      )!.score;
      expect(score(const Duration(hours: 8), 1), 90);
      expect(score(const Duration(hours: 5), 1), 55);
      expect(score(const Duration(hours: 8), 4), 65);
      expect(score(const Duration(hours: 1), 6), greaterThanOrEqualTo(5));
    });

    test('a long night rated badly was restless, not a good one', () {
      List<String> reasons(int quality) => readiness(
        lastNight: const Duration(hours: 8),
        quality: quality,
        daysInARow: 0,
        daysSinceTraining: 1,
      )!.reasons;
      expect(reasons(4), ['Slept well']);
      expect(reasons(1), ['Restless sleep']);
    });
  });

  group('train or eat', () {
    test('a running workout comes first, sleep late at night', () {
      expect(
        coachCall(CoachDay(now: _at(23), workoutRunning: true)).move,
        CoachMove.finish,
      );
      expect(coachCall(CoachDay(now: _at(23))).move, CoachMove.sleep);
    });

    test('eat after training, until something is logged', () {
      CoachDay day(DateTime? meal) => CoachDay(
        now: _at(12),
        trainedToday: true,
        lastTrainingEnd: _at(11, 30),
        trainedThisWeek: 3,
        logsFood: true,
        lastMeal: meal,
        kcalGoal: 2200,
      );
      expect(coachCall(day(_at(9))).move, CoachMove.eat);
      expect(coachCall(day(_at(11, 45))).move, isNot(CoachMove.eat));
    });

    test('a long gap means eat, unless the day is already full', () {
      CoachDay day(int eaten) => CoachDay(
        now: _at(15),
        logsFood: true,
        lastMeal: _at(9),
        eatenKcal: eaten,
        kcalGoal: 2000,
      );
      expect(coachCall(day(500)).move, CoachMove.eat);
      expect(coachCall(day(1950)).move, CoachMove.train);
    });

    test('food is never brought up with someone who does not log it', () {
      expect(coachCall(CoachDay(now: _at(15))).move, CoachMove.train);
    });

    test('low readiness turns training into easy movement', () {
      expect(
        coachCall(
          CoachDay(
            now: _at(10),
            readiness: (score: 35, reasons: ['Short night']),
          ),
        ).move,
        CoachMove.easy,
      );
    });

    test('a program\'s rest day is kept', () {
      final call = coachCall(CoachDay(now: _at(10), restDayOf: 'Push Pull'));
      expect(call.move, CoachMove.easy);
      expect(call.why, contains('Push Pull has today off'));
    });

    test('with the week\'s training done, steps are what is left', () {
      expect(
        coachCall(
          CoachDay(
            now: _at(18),
            trainedThisWeek: 3,
            steps: 2000,
            stepGoal: 8000,
          ),
        ).move,
        CoachMove.walk,
      );
    });

    test('a finished week and steps leave nothing to nag about', () {
      expect(
        coachCall(
          CoachDay(
            now: _at(18),
            trainedToday: true,
            trainedThisWeek: 3,
            steps: 9000,
            stepGoal: 8000,
          ),
        ).move,
        CoachMove.done,
      );
    });
  });

  test('tips only show when there is something to say', () {
    expect(coachTips(CoachDay(now: _at(10))), isEmpty);
    final tips = coachTips(
      CoachDay(
        now: _at(17),
        waterMl: 300,
        waterGoalMl: 2000,
        waterBehindMl: 1100,
        logsFood: true,
        proteinG: 40,
        proteinGoal: 120,
        averageSleep: const Duration(hours: 5, minutes: 40),
      ),
    );
    expect(tips.map((t) => t.kind), [
      CoachTipKind.water,
      CoachTipKind.protein,
      CoachTipKind.sleep,
    ]);
  });

  test('food ideas keep to the diet and to what is left', () {
    for (var seed = 0; seed < 12; seed++) {
      final veg = foodIdeas(
        kcalLeft: 300,
        proteinLeft: 60,
        diet: DietType.vegetarian,
        seed: seed,
      );
      expect(veg, isNotEmpty);
      for (final f in veg) {
        expect(dietOf(f), DietType.vegetarian, reason: f.name);
        expect(f.kcal, lessThanOrEqualTo(300));
      }
    }
  });
}
