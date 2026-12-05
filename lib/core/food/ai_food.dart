import '../../data/database.dart';
import '../../data/food_library.dart';

/// Adding food with an AI chat app (ChatGPT, Gemini, …): FITNS writes the
/// prompt — every food it knows, and the exact reply format — the person
/// sends it with a photo of their plate, and pastes the reply back here,
/// where [parseAiFoods] reads it. FITNS itself sends nothing anywhere.

/// One food the AI found: per serving, and how many servings were eaten.
typedef AiFood = ({
  String name,
  String serving,
  double eaten,
  int kcal,
  double protein,
  double carbs,
  double fat,
});

/// The prompt for the AI: what to do, the reply format, and FITNS's food
/// list ([saved] — the person's own — then the built-in ones not saved
/// yet), so a food it already knows comes back with the same name and
/// numbers instead of as a near-duplicate.
String aiFoodPrompt(List<FoodRow> saved) {
  String n(num v) =>
      v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(1);
  final savedNames = {for (final f in saved) f.name.toLowerCase()};
  final list = [
    for (final f in saved)
      '${f.name} | ${f.servingLabel} | ${f.kcal} | ${n(f.proteinTenths / 10)}'
          ' | ${n(f.carbsTenths / 10)} | ${n(f.fatTenths / 10)}',
    for (final f in foodLibrary)
      if (!savedNames.contains(f.name.toLowerCase()))
        '${f.name} | ${f.serving} | ${f.kcal} | ${n(f.protein)}'
            ' | ${n(f.carbs)} | ${n(f.fat)}',
  ];
  return '''
I'm logging food in my nutrition app, FITNS. I will send you a photo of what I ate (or describe it).

1. Identify every food and drink in the photo, and estimate how much there is. For a thali or a full plate, list EACH item separately (every roti, dal, sabzi, rice, salad, sweet, drink...).
2. If a food is already in MY FOOD LIST below, use exactly the same name, serving and numbers from the list.
3. Otherwise give typical nutrition for one serving, using common Indian portions where it fits.
4. Reply ONLY with lines in this exact format, no table, no other text. First one PLATE line naming the whole meal, then one FOOD line per item:

PLATE | short name for the whole meal
FOOD | name | serving | servings eaten | kcal | protein g | carbs g | fat g

- name: short, at most 40 characters
- serving: one serving in plain words with its size, e.g. 1 bowl (200 g)
- servings eaten: how many of that serving are in the photo, e.g. 1 or 1.5
- kcal, protein, carbs, fat: for ONE serving, numbers only

Example:
PLATE | Veg thali
FOOD | Roti / chapati | 1 roti (40 g) | 3 | 120 | 3.5 | 20 | 3
FOOD | Dal tadka | 1 bowl (200 g) | 1 | 210 | 11 | 28 | 6
FOOD | Rice, white, cooked | 1 cup (160 g) | 1 | 205 | 4.3 | 45 | 0.4

MY FOOD LIST (name | serving | kcal | protein g | carbs g | fat g):
${list.join('\n')}
''';
}

/// The reply's lines. A copy from a chat app sometimes loses the line
/// breaks, leaving a whole thali on one line: every FOOD or PLATE item
/// starts a new line.
List<String> _lines(String reply) => reply
    .replaceAll(
      // Upper case only, as the format has it: "1 plate |" is a serving.
      RegExp(r'[ \t]+(?=FOOD\s*\|)|(?<!\d)[ \t]+(?=PLATE\s*\|)'),
      '\n',
    )
    .split(RegExp(r'\r?\n'));

/// The first number in [text] — "250 kcal", "5g", "1,5" — or null.
double? _number(String text) {
  final m = RegExp(r'\d+(?:[.,]\d+)?').firstMatch(text);
  return m == null ? null : double.tryParse(m[0]!.replaceAll(',', '.'));
}

/// The foods in an AI's reply: lines `FOOD | name | serving | eaten | kcal
/// | protein | carbs | fat`. Forgiving of what chat apps add — bullets,
/// numbering, code fences, a Markdown table's outer bars and header, units
/// after the numbers, a missing "FOOD" or "eaten" column. Anything else is
/// skipped.
List<AiFood> parseAiFoods(String reply) {
  final found = <AiFood>[];
  for (var line in _lines(reply)) {
    line = line
        .trim()
        .replaceAll('`', '')
        .replaceAll('**', '')
        .replaceFirst(RegExp(r'^([-*•]|\d+[.)])\s+'), '');
    if (!line.contains('|')) continue;
    var parts = line.split('|').map((p) => p.trim()).toList();
    if (parts.isNotEmpty && parts.first.isEmpty) parts = parts.sublist(1);
    if (parts.isNotEmpty && parts.last.isEmpty) {
      parts = parts.sublist(0, parts.length - 1);
    }
    if (parts.isNotEmpty && parts.first.toUpperCase() == 'FOOD') {
      parts = parts.sublist(1);
    }
    // name, serving, [eaten], kcal, protein, carbs, fat.
    if (parts.length != 7 && parts.length != 6) continue;
    final numbers = [for (final p in parts.sublist(2)) _number(p)];
    if (numbers.any((v) => v == null)) continue;
    final name = parts[0];
    final serving = parts[1];
    if (name.isEmpty || serving.isEmpty) continue;
    final [eaten, kcal, protein, carbs, fat] = parts.length == 7
        ? numbers.cast<double>()
        : [1.0, ...numbers.cast<double>()];
    if (kcal > 5000 || eaten <= 0 || eaten > 20) continue;
    found.add((
      name: name.length > 80 ? name.substring(0, 80).trim() : name,
      serving: serving.length > 40 ? serving.substring(0, 40).trim() : serving,
      eaten: eaten,
      kcal: kcal.round(),
      protein: protein,
      carbs: carbs,
      fat: fat,
    ));
  }
  return found;
}

/// The name the AI gave the whole meal (`PLATE | Veg thali`), if any.
String? parseAiPlate(String reply) {
  for (final line in _lines(reply)) {
    final m = RegExp(
      r'^[\s`*>-]*\|?\s*PLATE\s*\|\s*([^|`*]+)',
      caseSensitive: false,
    ).firstMatch(line);
    final name = m?[1]?.trim();
    if (name != null && name.isNotEmpty) {
      return name.length > 80 ? name.substring(0, 80).trim() : name;
    }
  }
  return null;
}

/// The whole plate as one food — one serving is everything on it, as
/// eaten — for logging a thali in one tap next time.
AiFood plateOf(String name, List<AiFood> foods) {
  double sum(double Function(AiFood f) v) =>
      foods.fold(0.0, (t, f) => t + v(f) * f.eaten);
  double r(double v) => (v * 10).round() / 10;
  return (
    name: name,
    serving: '1 plate',
    eaten: 1,
    kcal: sum((f) => f.kcal.toDouble()).round(),
    protein: r(sum((f) => f.protein)),
    carbs: r(sum((f) => f.carbs)),
    fat: r(sum((f) => f.fat)),
  );
}

/// The person's saved food with [name], if there is one.
FoodRow? savedFoodNamed(List<FoodRow> saved, String name) {
  final key = name.trim().toLowerCase();
  return saved.where((f) => f.name.toLowerCase() == key).firstOrNull;
}
