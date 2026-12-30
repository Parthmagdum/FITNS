import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/core/food/micros.dart';
import 'package:fitns/core/quick_log/apply_quick_log.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/food_library.dart';
import 'package:fitns/data/food_micros.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  final day = DateTime(2026, 12, 30);

  test('every built-in food has fibre, sugar and sodium', () {
    for (final f in foodLibrary) {
      expect(f.micros, isNotNull, reason: f.name);
    }
    expect(foodMicros.length, foodLibrary.length);
  });

  test('a built-in food keeps its numbers, scaled when logged', () async {
    final roti = foodLibrary.firstWhere((f) => f.name == 'Roti / chapati');
    final id = await saveLibraryFood(db, roti);
    final food = (await db.foodById(id))!;
    expect(food.fiberTenths, 30);
    expect(food.sodiumMg, 120);
    await db.logFood(food, servingsHundredths: 200, day: day, meal: Meal.lunch);
    final log = (await db.watchFoodLogs(day).first).single;
    expect(log.fiberTenths, 60);
    expect(log.sodiumMg, 240);
    // Eating less scales them too.
    await db.updateFoodLog(log, servingsHundredths: 100);
    final after = (await db.watchFoodLogs(day).first).single;
    expect(after.fiberTenths, 30);
    expect(after.sugarTenths, 3);
  });

  test("a food without the numbers doesn't count as zero", () async {
    final id = await db.saveFood(
      name: 'Mystery',
      servingLabel: '1',
      kcal: 100,
      proteinTenths: 0,
      carbsTenths: 0,
      fatTenths: 0,
    );
    await db.logFood(
      (await db.foodById(id))!,
      servingsHundredths: 100,
      day: day,
      meal: Meal.snacks,
    );
    final t = microTotals(await db.watchFoodLogs(day).first);
    expect(t.items, 1);
    expect(t.known, 0);
  });

  test('foods saved before the numbers came get them, unless edited', () async {
    final apple = foodLibrary.firstWhere((f) => f.name == 'Apple');
    await db.saveFood(
      name: 'Apple',
      servingLabel: apple.serving,
      kcal: apple.kcal,
      proteinTenths: 0,
      carbsTenths: 0,
      fatTenths: 0,
    );
    // Changed by the user: left alone.
    await db.saveFood(
      name: 'Banana',
      servingLabel: '1',
      kcal: 300,
      proteinTenths: 0,
      carbsTenths: 0,
      fatTenths: 0,
    );
    await db.quickAddFood(day: day, meal: Meal.snacks, kcal: 95, name: 'Apple');
    await db.fillLibraryMicros();
    final foods = await db.select(db.foods).get();
    expect(foods.firstWhere((f) => f.name == 'Apple').fiberTenths, 44);
    expect(foods.firstWhere((f) => f.name == 'Banana').fiberTenths, isNull);
    // A log of it gets them too.
    final log = (await db.watchFoodLogs(day).first).single;
    expect(log.fiberTenths, 44);
  });

  test('the week averages over days with food', () {
    FoodLogRow log(String d, int fiber) => FoodLogRow(
      id: 0,
      day: d,
      meal: Meal.lunch,
      loggedAt: day,
      name: 'x',
      kcal: 0,
      proteinTenths: 0,
      carbsTenths: 0,
      fatTenths: 0,
      fiberTenths: fiber,
    );
    final avg = microAverage([
      log('2026-12-29', 100),
      log('2026-12-30', 200),
      log('2026-12-30', 0),
    ]);
    expect(avg.fiberTenths, 150);
  });

  test('a food has its own measures, with undo', () async {
    final id = await db.saveFood(
      name: 'Dal',
      servingLabel: '100 g',
      kcal: 100,
      proteinTenths: 0,
      carbsTenths: 0,
      fatTenths: 0,
      sodiumMg: const Value(300),
    );
    final unit = await db.addFoodUnit(
      id,
      label: '1 katori',
      servingsHundredths: 150,
    );
    expect((await db.watchFoodUnits(id).first).single.label, '1 katori');
    final undo = await db.deleteFoodUnit(unit);
    expect(await db.watchFoodUnits(id).first, isEmpty);
    await undo();
    expect(await db.watchFoodUnits(id).first, hasLength(1));
    // Deleting the food takes its measures.
    await db.deleteFood(id);
    expect(await db.watchFoodUnits(id).first, isEmpty);
  });
}
