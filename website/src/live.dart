/// What the website runs from the app itself: the "log anything" box and the
/// coach, compiled to JavaScript by build.dart. Text in, plain objects out;
/// nothing here talks to a network.
library;

import 'dart:js_interop';

import 'package:fitns/core/coach/coach.dart';
import 'package:fitns/core/quick_log/quick_log.dart';
import 'package:fitns/data/tables.dart' show DietType, Meal;

@JS('fitns')
external set _fitns(_Live value);

extension type _Live._(JSObject _) implements JSObject {
  external factory _Live({JSFunction log, JSFunction coach});
}

/// One thing the line said. [kind] is food, water, weight, sleep, activity
/// or unknown.
extension type _Row._(JSObject _) implements JSObject {
  external factory _Row({
    String kind,
    String name,
    String detail,
    num amount,
    String unit,
  });
}

extension type _Log._(JSObject _) implements JSObject {
  external factory _Log({String meal, JSArray<_Row> rows});
}

/// What the page knows of the visitor's day.
extension type _Day._(JSObject _) implements JSObject {
  external int get hour;
  external double get slept;
  external double get lastMeal;
  external bool get trained;
  external int get diet;
}

extension type _Idea._(JSObject _) implements JSObject {
  external factory _Idea({String name, String serving, int kcal, num protein});
}

extension type _Call._(JSObject _) implements JSObject {
  external factory _Call({
    String move,
    String title,
    String why,
    int ready,
    String readyWord,
    JSArray<_Idea> ideas,
  });
}

String _trim(num n) => n.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');

/// "2 × roti (40 g)", worded as the app does.
String _servings(QuickFood e) {
  final serving = e.food.serving;
  if (e.servings == 1) return serving;
  final one = serving.startsWith('1 ') ? serving.substring(2) : serving;
  return '${_trim(e.servings)} × $one';
}

_Row _row(QuickEntry e) => switch (e) {
  QuickFood() => _Row(
    kind: 'food',
    name: e.food.name,
    detail: _servings(e),
    amount: (e.food.kcal * e.servings).round(),
    unit: 'kcal',
  ),
  QuickWater(:final ml) => _Row(
    kind: 'water',
    name: 'Water',
    detail: '',
    amount: ml,
    unit: 'ml',
  ),
  QuickWeight(:final grams) => _Row(
    kind: 'weight',
    name: 'Weight',
    detail: '',
    amount: grams / 1000,
    unit: 'kg',
  ),
  QuickSleep(:final length) => _Row(
    kind: 'sleep',
    name: 'Sleep',
    detail: 'last night',
    amount: length.inMinutes,
    unit: 'min',
  ),
  QuickActivity(:final kind, :final minutes, :final meters) => _Row(
    kind: 'activity',
    name: kind.label,
    detail: meters == null ? '' : '${_trim(meters / 1000)} km',
    amount: minutes,
    unit: 'min',
  ),
  QuickUnknown(:final said) => _Row(
    kind: 'unknown',
    name: said,
    detail: '',
    amount: 0,
    unit: '',
  ),
};

_Log _log(JSString text) {
  final said = text.toDart;
  return _Log(
    meal: (mealIn(said) ?? Meal.at(DateTime.now())).label.toLowerCase(),
    rows: [for (final e in parseQuickLog(said)) _row(e)].toJS,
  );
}

/// The coach on an ordinary day: someone who logs food, trains three times a
/// week with one session to go, and has the calories left that the hour
/// suggests. The page sets the rest.
_Call _coach(_Day day) {
  final now = DateTime(2026, 1, 1, day.hour);
  final meal = now.subtract(Duration(minutes: (day.lastMeal * 60).round()));
  final share = ((day.hour - 6) / 16).clamp(0.0, 1.0);
  final ready = readiness(
    lastNight: Duration(minutes: (day.slept * 60).round()),
    quality: null,
    daysInARow: 1,
    daysSinceTraining: 1,
  );
  final kcalLeft = (2200 * (1 - share * .85)).round();
  final proteinLeft = (120 * (1 - share * .8)).round();
  final call = coachCall(
    CoachDay(
      now: now,
      trainedToday: day.trained,
      lastTrainingEnd: day.trained
          ? now.subtract(const Duration(hours: 1))
          : null,
      trainedThisWeek: day.trained ? 3 : 2,
      readiness: ready,
      logsFood: true,
      lastMeal: meal.day == now.day ? meal : null,
      kcalGoal: 2200,
      eatenKcal: 2200 - kcalLeft,
      proteinGoal: 120,
      proteinG: 120 - proteinLeft,
      steps: 6200,
      stepGoal: 8000,
    ),
  );
  return _Call(
    move: call.move.name,
    title: call.title,
    why: call.why,
    ready: ready?.score ?? 0,
    readyWord: readinessWord(ready?.score ?? 0),
    ideas: [
      for (final f in foodIdeas(
        kcalLeft: kcalLeft,
        proteinLeft: proteinLeft,
        diet: DietType.values[day.diet],
        seed: day.hour,
      ))
        _Idea(
          name: f.name,
          serving: f.serving,
          kcal: f.kcal,
          protein: f.protein,
        ),
    ].toJS,
  );
}

void main() => _fitns = _Live(log: _log.toJS, coach: _coach.toJS);
