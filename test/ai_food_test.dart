import 'package:fitns/core/food/ai_food.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/food_library.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  FoodRow saved(String name) => FoodRow(
    id: 1,
    name: name,
    servingLabel: '1 bowl',
    kcal: 300,
    proteinTenths: 125,
    carbsTenths: 400,
    fatTenths: 80,
    createdAt: DateTime(2026),
  );

  test('the prompt has the format, then your foods and the built-in ones', () {
    final prompt = aiFoodPrompt([saved('Mom\'s dal'), saved('Banana')]);
    expect(
      prompt,
      contains(
        'FOOD | name | serving | servings eaten | kcal | protein g | carbs g '
        '| fat g',
      ),
    );
    expect(prompt, contains("Mom's dal | 1 bowl | 300 | 12.5 | 40 | 8"));
    expect(
      prompt,
      contains('Roti / chapati | 1 roti (40 g) | 120 | 3.5 | 20 | 3'),
    );
    // A saved food isn't listed twice.
    expect('Banana |'.allMatches(prompt), hasLength(1));
    // Every built-in food is there.
    for (final f in foodLibrary.take(20)) {
      expect(prompt, contains('${f.name} | ${f.serving} |'));
    }
  });

  test('the reply is read however the chat app dresses it up', () {
    final foods = parseAiFoods('''
Here's what I see:

```
FOOD | name | serving | servings eaten | kcal | protein g | carbs g | fat g
FOOD | Poha | 1 plate (150 g) | 1 | 250 | 5 | 40 | 8
```
- FOOD | Masala chai | 1 cup (150 ml) | 2 | 90 kcal | 3g | 12 g | 3,5
| FOOD | Idli | 1 idli (40 g) | 3 | 58 | 2 | 12 | 0.4 |
|---|---|---|---|---|---|---|---|
2. **FOOD | Sambar | 1 bowl (150 g) | 1 | 130 | 6 | 18 | 4**
Banana | 1 medium | 105 | 1.3 | 27 | 0.4
Enjoy your meal!
''');
    expect(
      [for (final f in foods) f.name],
      ['Poha', 'Masala chai', 'Idli', 'Sambar', 'Banana'],
    );
    final chai = foods[1];
    expect(chai.eaten, 2);
    expect(chai.kcal, 90);
    expect(chai.protein, 3);
    expect(chai.fat, 3.5);
    expect(foods[2].eaten, 3);
    // No "servings eaten" column: one serving.
    expect(foods.last.eaten, 1);
    expect(foods.last.kcal, 105);
  });

  test('nonsense lines are skipped', () {
    expect(
      parseAiFoods('FOOD | Rice | 1 cup | lots | 200 | 4 | 45 | 0'),
      isEmpty,
    );
    expect(parseAiFoods('FOOD | | 1 cup | 1 | 200 | 4 | 45 | 0'), isEmpty);
    expect(parseAiFoods('FOOD | Feast | 1 | 1 | 99999 | 4 | 45 | 0'), isEmpty);
    expect(parseAiFoods('just some text'), isEmpty);
  });

  test('a saved food is found by name, any case', () {
    final foods = [saved('Poha')];
    expect(savedFoodNamed(foods, ' poha ')?.name, 'Poha');
    expect(savedFoodNamed(foods, 'Upma'), isNull);
  });
}
