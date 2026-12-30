import 'package:drift/drift.dart';

import '../../data/database.dart';
import '../../data/food_library.dart';
import '../dates.dart';
import 'quick_log.dart';

/// What came of logging a line: how many things went in, and how to take
/// them all out again.
typedef QuickLogged = ({
  int count,

  /// Last night was logged already, so the sleep in the line wasn't.
  bool sleepSkipped,
  Future<void> Function() undo,
});

/// Logs everything in [entries], together: all of it goes in, or none.
/// Food goes to [meal]; words FITNS couldn't place are left out.
Future<QuickLogged> logQuickEntries(
  AppDatabase db,
  List<QuickEntry> entries, {
  required DateTime now,
  required Meal meal,
  required int Function(ActivityKind kind, int minutes) estimateKcal,
}) => db.transaction(() async {
  final undo = <Future<void> Function()>[];
  var sleepSkipped = false;
  // Weigh-ins are told apart by their time.
  var at = now;
  for (final e in entries) {
    switch (e) {
      case QuickUnknown():
        break;
      case QuickFood():
        final food = await db.foodById(
          e.food.savedId ?? await _saveFood(db, e.food.name),
        );
        if (food == null) break;
        final id = await db.logFood(
          food,
          servingsHundredths: (e.servings * 100).round(),
          day: startOfDay(now),
          meal: meal,
          at: now,
        );
        undo.add(() => db.deleteFoodLog(id));
      case QuickWater():
        final id = await db.addWater(e.ml, at: now);
        undo.add(() => db.deleteWaterLog(id));
      case QuickWeight():
        final when = at;
        at = at.add(const Duration(seconds: 1));
        await db.addBodyEntries(when, {BodyMetric.weight: e.grams});
        undo.add(() => db.deleteBodyLog(when));
      case QuickSleep():
        final nights = await (db.select(
          db.sleepLogs,
        )..where((n) => n.wokeAt.isBiggerOrEqualValue(startOfDay(now)))).get();
        if (nights.isNotEmpty) {
          sleepSkipped = true;
          break;
        }
        // Up at seven, unless it isn't seven yet.
        final seven = DateTime(now.year, now.month, now.day, 7);
        final woke = now.isBefore(seven) ? now : seven;
        final id = await db.addSleep(
          sleptAt: woke.subtract(e.length),
          wokeAt: woke,
        );
        undo.add(() => db.deleteSleep(id));
      case QuickActivity():
        final start = now.subtract(Duration(minutes: e.minutes));
        final id = await db.addActivity(
          ActivitiesCompanion.insert(
            // Just finished, but today's, even just after midnight.
            startedAt: isSameDay(start, now) ? start : startOfDay(now),
            kind: e.kind,
            minutes: e.minutes,
            kcal: estimateKcal(e.kind, e.minutes),
            distanceMeters: Value(e.meters),
          ),
        );
        undo.add(() => db.deleteActivity(id));
    }
  }
  return (
    count: undo.length,
    sleepSkipped: sleepSkipped,
    undo: () => db.transaction(() async {
      for (final u in undo) {
        await u();
      }
    }),
  );
});

/// The built-in food called [name], as one of the user's own: the one they
/// already have, or a new one.
Future<int> _saveFood(AppDatabase db, String name) async {
  final mine = await db.select(db.foods).get();
  final known = mine
      .where((f) => f.name.toLowerCase() == name.toLowerCase())
      .firstOrNull;
  if (known != null) return known.id;
  return saveLibraryFood(db, foodLibrary.firstWhere((f) => f.name == name));
}

/// Keeps a built-in food in Your foods, to log it from there.
Future<int> saveLibraryFood(AppDatabase db, LibraryFood food) => db.saveFood(
  name: food.name,
  servingLabel: food.serving,
  kcal: food.kcal,
  proteinTenths: (food.protein * 10).round(),
  carbsTenths: (food.carbs * 10).round(),
  fatTenths: (food.fat * 10).round(),
  fiberTenths: Value(
    food.micros == null ? null : (food.micros!.fiber * 10).round(),
  ),
  sugarTenths: Value(
    food.micros == null ? null : (food.micros!.sugar * 10).round(),
  ),
  sodiumMg: Value(food.micros?.sodiumMg),
);
