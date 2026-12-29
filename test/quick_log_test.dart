import 'package:fitns/core/quick_log/quick_log.dart';
import 'package:fitns/data/tables.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a whole line, split into what to log', () {
    final e = parseQuickLog('2 roti, dal, 500ml water, slept 7h');
    expect(e, hasLength(4));
    expect((e[0] as QuickFood).food.name, 'Roti / chapati');
    expect((e[0] as QuickFood).servings, 2);
    expect((e[1] as QuickFood).food.name, startsWith('Dal (toor'));
    expect((e[2] as QuickWater).ml, 500);
    expect((e[3] as QuickSleep).length, const Duration(hours: 7));
  });

  test('ice cream, however it is written', () {
    for (final s in ['I ate icecream', 'ice cream', 'had an ice cream']) {
      expect(
        (parseQuickLog(s).single as QuickFood).food.name,
        'Ice cream',
        reason: s,
      );
    }
  });

  test('Hindi words and number words', () {
    final e = parseQuickLog('do roti aur chawal');
    expect((e[0] as QuickFood).servings, 2);
    expect((e[1] as QuickFood).food.name.toLowerCase(), contains('rice'));
  });

  test('grams go by the serving, counts by the piece', () {
    final rice = parseQuickLog('200g paneer').single as QuickFood;
    expect(rice.food.name.toLowerCase(), startsWith('paneer'));
    final per = double.parse(
      RegExp(r'(\d+) ?g').firstMatch(rice.food.serving)![1]!,
    );
    expect(rice.servings, closeTo(200 / per, 0.01));
  });

  test('water in glasses, litres and with a comma in the number', () {
    expect((parseQuickLog('2 glasses water').single as QuickWater).ml, 500);
    expect((parseQuickLog('1.5 l water').single as QuickWater).ml, 1500);
    expect((parseQuickLog('1,500 ml water').single as QuickWater).ml, 1500);
  });

  test('weight and activities', () {
    expect((parseQuickLog('weight 72.4').single as QuickWeight).grams, 72400);
    expect((parseQuickLog('72.4 kg').single as QuickWeight).grams, 72400);
    final run = parseQuickLog('ran 5 km').single as QuickActivity;
    expect(run.kind, ActivityKind.running);
    expect(run.meters, 5000);
    expect(run.minutes, closeTo(33, 1));
    expect(
      (parseQuickLog('walked 30 min').single as QuickActivity).minutes,
      30,
    );
  });

  test('the user\'s own food wins over the built-in one', () {
    final e = parseQuickLog(
      'dal',
      saved: [(name: 'Dal', serving: '1 bowl', savedId: 7, kcal: 210)],
    );
    expect((e.single as QuickFood).food.savedId, 7);
  });

  test('what it cannot place is handed back, never guessed', () {
    expect(parseQuickLog('flurble').single, isA<QuickUnknown>());
    expect(parseQuickLog('slept 40h').single, isA<QuickUnknown>());
    expect(parseQuickLog('water 90000 ml').single, isA<QuickUnknown>());
    expect(parseQuickLog('  ,, '), isEmpty);
  });

  test('a meal named in the line is where it goes', () {
    expect(mealIn('2 roti and dal for lunch'), Meal.lunch);
    expect(mealIn('Breakfast: 2 eggs'), Meal.breakfast);
    expect(mealIn('2 roti'), isNull);
    final e = parseQuickLog('2 roti and dal for lunch');
    expect(e, hasLength(2));
    expect(e, everyElement(isA<QuickFood>()));
  });
}
