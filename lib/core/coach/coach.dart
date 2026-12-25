/// The coach: what to do now — train or eat — and why. Everything is worked
/// out on the phone from what's logged; nothing is sent anywhere. Plain
/// functions over numbers, so each rule is tested without a widget.
library;

import 'dart:math' as math;

import '../../data/food_library.dart';
import '../../data/tables.dart' show DietType;

// ── Readiness ───────────────────────────────────────────────────────────────

/// How ready the body is for a hard session, 5–100, and what moved it.
typedef Readiness = ({int score, List<String> reasons});

/// From last night's sleep and the days trained in a row up to yesterday.
/// Null with nothing to go on — a made-up number helps nobody.
///
/// Sleep weighs most, since a short night costs the most strength; days off
/// give some back.
Readiness? readiness({
  required Duration? lastNight,
  required int? quality,
  required int daysInARow,
  required int? daysSinceTraining,
}) {
  if (lastNight == null && daysSinceTraining == null) return null;
  var score = 80.0;
  final reasons = <String>[];
  if (lastNight != null) {
    final hours = lastNight.inMinutes / 60;
    final restless = quality != null && quality <= 2;
    if (hours >= 7.5) {
      score += 10;
      if (!restless) reasons.add('Slept well');
    } else {
      score -= math.min(40, (7.5 - hours) * 10);
      if (hours < 6.5) reasons.add('Short night');
    }
    if (restless) {
      score -= 8;
      reasons.add('Restless sleep');
    }
  }
  if (daysInARow >= 4) {
    score -= 25;
    reasons.add('$daysInARow days of training in a row');
  } else if (daysInARow == 3) {
    score -= 15;
    reasons.add('Three days of training in a row');
  } else if (daysInARow == 2) {
    score -= 5;
  } else if (daysSinceTraining != null && daysSinceTraining >= 2) {
    score += 8;
    reasons.add('Rested for $daysSinceTraining days');
  }
  return (score: score.round().clamp(5, 100), reasons: reasons);
}

/// In a word, for next to the number.
String readinessWord(int score) => score >= 75
    ? 'Ready to go hard'
    : score >= 50
    ? 'Good for a steady session'
    : 'Take it easy';

// ── What to do now ──────────────────────────────────────────────────────────

/// What the coach can send you to do; the screen has a button for each.
enum CoachMove { finish, train, eat, walk, easy, sleep, done }

/// The day so far, as the coach needs it.
class CoachDay {
  const CoachDay({
    required this.now,
    this.workoutRunning = false,
    this.trainedToday = false,
    this.lastTrainingEnd,
    this.trainedThisWeek = 0,
    this.weekTarget = 3,
    this.readiness,
    this.restDayOf,
    this.logsFood = false,
    this.lastMeal,
    this.eatenKcal = 0,
    this.kcalGoal,
    this.proteinG = 0,
    this.proteinGoal,
    this.waterMl = 0,
    this.waterGoalMl = 0,
    this.waterBehindMl = 0,
    this.steps = 0,
    this.stepGoal = 0,
    this.projectedSteps,
    this.averageSleep,
    this.neglected,
  });

  final DateTime now;
  final bool workoutRunning;
  final bool trainedToday;
  final DateTime? lastTrainingEnd;
  final int trainedThisWeek;
  final int weekTarget;
  final Readiness? readiness;

  /// The program that has a rest day today, by name.
  final String? restDayOf;

  /// Whether food gets logged at all: without it an empty day says nothing.
  final bool logsFood;
  final DateTime? lastMeal;
  final int eatenKcal;
  final int? kcalGoal;
  final int proteinG;
  final int? proteinGoal;
  final int waterMl;
  final int waterGoalMl;
  final int waterBehindMl;
  final int steps;
  final int stepGoal;
  final int? projectedSteps;

  /// Over the last week, null with fewer than three nights logged.
  final Duration? averageSleep;

  /// A muscle not trained in a while, and for how many days.
  final ({String muscle, int days})? neglected;

  int? get kcalLeft => kcalGoal == null ? null : kcalGoal! - eatenKcal;
  int? get proteinLeft => proteinGoal == null ? null : proteinGoal! - proteinG;
}

typedef CoachCall = ({CoachMove move, String title, String why});

/// Train or eat? The one thing worth doing now, and why.
CoachCall coachCall(CoachDay d) {
  if (d.workoutRunning) {
    return (
      move: CoachMove.finish,
      title: 'Finish your workout',
      why: 'It\'s still running. Pick up where you left off.',
    );
  }
  final hour = d.now.hour;
  if (hour >= 22 || hour < 5) {
    return (
      move: CoachMove.sleep,
      title: 'Time to sleep',
      why: d.trainedToday
          ? 'You trained today. Muscles grow while you sleep.'
          : 'A good night does more for tomorrow than a late session.',
    );
  }

  final left = d.kcalLeft;
  final roomToEat = left == null || left > 150;
  final sinceMeal = d.lastMeal == null ? null : d.now.difference(d.lastMeal!);
  final sinceTraining = d.lastTrainingEnd == null
      ? null
      : d.now.difference(d.lastTrainingEnd!);

  // Just trained and nothing eaten since: that's when food counts most.
  if (d.logsFood &&
      roomToEat &&
      sinceTraining != null &&
      sinceTraining < const Duration(hours: 2) &&
      (d.lastMeal == null || d.lastMeal!.isBefore(d.lastTrainingEnd!))) {
    return (
      move: CoachMove.eat,
      title: 'Eat something with protein',
      why: 'You\'ve just trained and haven\'t eaten since.',
    );
  }
  if (d.logsFood && roomToEat) {
    if (sinceMeal == null && hour >= 8) {
      return (
        move: CoachMove.eat,
        title: hour < 11 ? 'Start with breakfast' : 'Eat something',
        why: 'Nothing logged yet today.',
      );
    }
    if (sinceMeal != null && sinceMeal >= const Duration(hours: 5)) {
      return (
        move: CoachMove.eat,
        title: 'Time to eat',
        why: 'Your last meal was ${sinceMeal.inHours} hours ago.',
      );
    }
  }

  final ready = d.readiness?.score;
  if (!d.trainedToday) {
    if (ready != null && ready < 50) {
      return (
        move: CoachMove.easy,
        title: 'Go easy today',
        why:
            '${d.readiness!.reasons.join('. ')}. A walk or some stretching '
            'beats a hard session.',
      );
    }
    if (d.restDayOf != null) {
      return (
        move: CoachMove.easy,
        title: 'Rest day',
        why: '${d.restDayOf} has today off. A walk keeps you loose.',
      );
    }
    if (d.trainedThisWeek < d.weekTarget) {
      final more = d.weekTarget - d.trainedThisWeek;
      return (
        move: CoachMove.train,
        title: 'Time to train',
        why: sinceMeal != null && sinceMeal < const Duration(minutes: 45)
            ? 'Give your last meal an hour to settle first.'
            : more == 1
            ? 'One more session and your week is done.'
            : '$more more sessions to go this week.',
      );
    }
  }

  final protein = d.proteinLeft;
  if (d.logsFood &&
      roomToEat &&
      protein != null &&
      protein >= 25 &&
      hour >= 17) {
    return (
      move: CoachMove.eat,
      title: 'Get your protein in',
      why: '$protein g to go today.',
    );
  }
  if (d.stepGoal > 0 && d.steps < d.stepGoal) {
    return (
      move: CoachMove.walk,
      title: 'Go for a walk',
      why: d.trainedToday
          ? 'Training\'s done. A walk helps you recover.'
          : 'Your training week is done. Steps still count.',
    );
  }
  return (
    move: CoachMove.done,
    title: 'You\'re all set',
    why: 'Training and steps are done. Enjoy the rest of the day.',
  );
}

// ── Tips ────────────────────────────────────────────────────────────────────

enum CoachTipKind { protein, water, steps, sleep, muscle, calories }

typedef CoachTip = ({CoachTipKind kind, String title, String detail});

/// What else is worth knowing, most useful first.
List<CoachTip> coachTips(CoachDay d) => [
  if (d.waterBehindMl >= 400 && d.waterMl < d.waterGoalMl)
    (
      kind: CoachTipKind.water,
      title: 'Drink some water',
      detail: '${_litres(d.waterBehindMl)} behind for this time of day',
    ),
  if (d.logsFood &&
      d.now.hour >= 15 &&
      d.proteinLeft != null &&
      d.proteinLeft! >= 25)
    (
      kind: CoachTipKind.protein,
      title: '${d.proteinLeft} g of protein to go',
      detail: 'Build your next meal around it',
    ),
  if (d.kcalLeft != null && d.kcalLeft! < -150)
    (
      kind: CoachTipKind.calories,
      title: '${-d.kcalLeft!} kcal over today',
      detail: 'One day doesn\'t matter. Keep the next meal light',
    ),
  if (d.projectedSteps != null &&
      d.stepGoal > 0 &&
      d.steps < d.stepGoal &&
      d.projectedSteps! < d.stepGoal * 0.9 &&
      d.now.hour >= 12)
    (
      kind: CoachTipKind.steps,
      title: 'Steps are heading for ${d.projectedSteps}',
      detail:
          'About ${math.max(5, ((d.stepGoal - d.projectedSteps!) / 100 / 5).ceil() * 5)} '
          'minutes of walking gets you to your goal',
    ),
  if (d.averageSleep != null &&
      d.averageSleep! < const Duration(hours: 6, minutes: 30))
    (
      kind: CoachTipKind.sleep,
      title: 'Short on sleep this week',
      detail:
          'Averaging ${d.averageSleep!.inHours} h '
          '${d.averageSleep!.inMinutes % 60} min a night',
    ),
  if (d.neglected != null)
    (
      kind: CoachTipKind.muscle,
      title: '${d.neglected!.muscle} could use some work',
      detail: 'Last trained ${d.neglected!.days} days ago',
    ),
];

String _litres(int ml) =>
    ml >= 1000 ? '${(ml / 1000).toStringAsFixed(1)} L' : '$ml ml';

// ── Food ideas ──────────────────────────────────────────────────────────────

const _meat = [
  'chicken', 'mutton', 'fish', 'prawn', 'tuna', //
];
const _egg = ['egg', 'omelette'];

/// Library foods too plain, sugary or dry to suggest as something to eat.
const _notIdeas = [
  'dry', 'butter,', 'ghee', 'cola', 'chips', 'jalebi', 'gulab', 'rasgulla', //
  'biscuits',
  'namkeen',
  'fries',
  'pizza',
  'burger',
  'ice cream',
  'black coffee',
];

/// The strictest diet [food] fits, going by its name.
DietType dietOf(LibraryFood food) {
  final name = food.name.toLowerCase();
  if (_meat.any(name.contains)) return DietType.nonVegetarian;
  if (_egg.any(name.contains)) return DietType.eggetarian;
  return DietType.vegetarian;
}

/// Up to [count] things to eat now that fit what's left of the day: high in
/// protein while there's protein to go, light when there's little room.
/// The [seed] turns the list over from day to day.
List<LibraryFood> foodIdeas({
  required int? kcalLeft,
  required int? proteinLeft,
  required DietType? diet,
  int seed = 0,
  int count = 3,
}) {
  final room = kcalLeft == null ? 500 : math.max(120, kcalLeft);
  final wantsProtein = proteinLeft == null || proteinLeft > 10;
  double score(LibraryFood f) {
    final perKcal = f.protein * 4 / math.max(f.kcal, 1);
    // A meal, not a nibble, when there's room for one.
    final size = math.min(f.kcal, math.min(room, 400)) / 400;
    return (wantsProtein ? perKcal * 1.6 : 0.4 - f.fat * 9 / f.kcal) + size;
  }

  final fits = [
    for (final f in foodLibrary)
      if (f.kcal <= room &&
          f.kcal >= 60 &&
          (diet ?? DietType.vegetarian).allows(dietOf(f)) &&
          !_notIdeas.any('${f.name} ${f.serving}'.toLowerCase().contains))
        f,
  ]..sort((a, b) => score(b).compareTo(score(a)));
  final best = fits.take(count * 3).toList();
  if (best.length <= count) return best;
  return {
    for (var i = 0; i < count; i++) best[(seed + i * 2) % best.length],
  }.toList();
}
