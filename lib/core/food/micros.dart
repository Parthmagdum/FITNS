import '../../data/database.dart';

/// Fibre, sugar and sodium eaten, from the foods that say: [known] of
/// [items] logged had numbers.
typedef MicroTotals = ({
  int fiberTenths,
  int sugarTenths,
  int sodiumMg,
  int known,
  int items,
});

/// The day's (or days') totals in [logs].
MicroTotals microTotals(Iterable<FoodLogRow> logs) {
  var fiber = 0, sugar = 0, sodium = 0, known = 0, items = 0;
  for (final l in logs) {
    items++;
    if (l.fiberTenths == null && l.sugarTenths == null && l.sodiumMg == null) {
      continue;
    }
    known++;
    fiber += l.fiberTenths ?? 0;
    sugar += l.sugarTenths ?? 0;
    sodium += l.sodiumMg ?? 0;
  }
  return (
    fiberTenths: fiber,
    sugarTenths: sugar,
    sodiumMg: sodium,
    known: known,
    items: items,
  );
}

/// A day's average over the days in [logs] that had any food logged.
MicroTotals microAverage(Iterable<FoodLogRow> logs) {
  final byDay = <String, List<FoodLogRow>>{};
  for (final l in logs) {
    (byDay[l.day] ??= []).add(l);
  }
  if (byDay.isEmpty) return microTotals(const []);
  final t = microTotals(logs);
  final n = byDay.length;
  return (
    fiberTenths: (t.fiberTenths / n).round(),
    sugarTenths: (t.sugarTenths / n).round(),
    sodiumMg: (t.sodiumMg / n).round(),
    known: t.known,
    items: t.items,
  );
}

/// Daily guides: fibre to reach (ICMR-NIN suggests ~30 g a day on 2000
/// kcal), sugar and sodium to stay under (WHO: free sugars under 10% of
/// energy, ~50 g; sodium under 2 g, which is 5 g of salt).
const fiberGoalTenths = 300;
const sugarLimitTenths = 500;
const sodiumLimitMg = 2000;
