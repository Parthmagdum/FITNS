import 'package:drift/native.dart';
import 'package:fitns/core/quick_log/apply_quick_log.dart';
import 'package:fitns/core/quick_log/quick_log.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  final now = DateTime(2026, 12, 24, 13, 5);

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<QuickLogged> log(String text) => logQuickEntries(
    db,
    parseQuickLog(text),
    now: now,
    meal: mealIn(text) ?? Meal.at(now),
    estimateKcal: (_, minutes) => minutes * 10,
  );

  test('one line fills the food, water, weight, sleep and activity logs, '
      'and one undo empties them', () async {
    final done = await log(
      '2 eggs and 1 roti for dinner, 500 ml water, weight 72.4 kg, '
      'slept 7h, ran 30 min',
    );
    expect(done.count, 6);
    expect(done.sleepSkipped, isFalse);

    final food = await db.select(db.foodLogs).get();
    expect(food, hasLength(2));
    expect(food.map((l) => l.meal).toSet(), {Meal.dinner});
    expect((await db.select(db.waterLogs).get()).single.ml, 500);
    expect((await db.select(db.bodyEntries).get()).single.value, 72400);
    final night = (await db.select(db.sleepLogs).get()).single;
    expect(night.wokeAt, DateTime(2026, 12, 24, 7));
    expect(night.sleptAt, DateTime(2026, 12, 24));
    final run = (await db.select(db.activities).get()).single;
    expect((run.kind, run.minutes, run.kcal), (ActivityKind.running, 30, 300));

    await done.undo();
    expect(await db.select(db.foodLogs).get(), isEmpty);
    expect(await db.select(db.waterLogs).get(), isEmpty);
    expect(await db.select(db.bodyEntries).get(), isEmpty);
    expect(await db.select(db.sleepLogs).get(), isEmpty);
    expect(await db.select(db.activities).get(), isEmpty);
  });

  test('a night logged already is not logged twice', () async {
    await db.addSleep(
      sleptAt: DateTime(2026, 12, 23, 23),
      wokeAt: DateTime(2026, 12, 24, 6, 30),
    );
    final done = await log('slept 7h, 250 ml water');
    expect((done.count, done.sleepSkipped), (1, true));
    expect(await db.select(db.sleepLogs).get(), hasLength(1));
  });

  test('a built-in food is saved once, however often it is logged', () async {
    await log('2 eggs');
    await log('1 egg');
    expect(await db.select(db.foods).get(), hasLength(1));
    expect(await db.select(db.foodLogs).get(), hasLength(2));
  });
}
