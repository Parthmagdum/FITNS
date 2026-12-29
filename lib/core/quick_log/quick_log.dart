/// "Log anything": a line like `2 roti, dal, 500ml water, slept 7h` turned
/// into what to log. All on the phone, by rules — nothing is sent anywhere.
library;

import '../../data/food_library.dart';
import '../../data/tables.dart' show ActivityKind, Meal;

/// A food that can be matched by name: one the user saved, or built in.
typedef KnownFood = ({String name, String serving, int? savedId, int kcal});

sealed class QuickEntry {
  const QuickEntry(this.said);

  /// The words it came from.
  final String said;
}

class QuickFood extends QuickEntry {
  const QuickFood(super.said, this.food, this.servings);
  final KnownFood food;
  final double servings;
}

class QuickWater extends QuickEntry {
  const QuickWater(super.said, this.ml);
  final int ml;
}

class QuickWeight extends QuickEntry {
  const QuickWeight(super.said, this.grams);
  final int grams;
}

class QuickSleep extends QuickEntry {
  const QuickSleep(super.said, this.length);
  final Duration length;
}

class QuickActivity extends QuickEntry {
  const QuickActivity(super.said, this.kind, this.minutes, this.meters);
  final ActivityKind kind;
  final int minutes;
  final int? meters;
}

/// Words FITNS couldn't place, shown so nothing goes missing quietly.
class QuickUnknown extends QuickEntry {
  const QuickUnknown(super.said);
}

const _numbers = {
  'a': 1.0, 'an': 1.0, 'one': 1.0, 'two': 2.0, 'three': 3.0, 'four': 4.0, //
  'five': 5.0, 'six': 6.0, 'seven': 7.0, 'eight': 8.0, 'nine': 9.0,
  'ten': 10.0, 'half': 0.5,
  'ek': 1.0, 'do': 2.0, 'teen': 3.0, 'char': 4.0, 'paanch': 5.0, 'aadha': 0.5,
};

/// Everyday names → the library's.
const _alsoCalled = {
  'chawal': 'rice', 'anda': 'egg', 'ande': 'egg', 'doodh': 'milk', //
  'dahi': 'curd', 'curd': 'curd', 'chai': 'tea', 'kela': 'banana',
  'seb': 'apple', 'aam': 'mango', 'chapati': 'roti', 'chapatti': 'roti',
  'icecream': 'ice cream', 'chaas': 'buttermilk', 'badam': 'almonds',
  'kaju': 'cashews', 'murgh': 'chicken', 'protein': 'whey', 'shake': 'whey',
  'coke': 'cola', 'pepsi': 'cola', 'yoghurt': 'yogurt',
};

const _activities = {
  'ran': ActivityKind.running, 'run': ActivityKind.running, //
  'running': ActivityKind.running, 'jog': ActivityKind.running,
  'jogged': ActivityKind.running, 'jogging': ActivityKind.running,
  'walk': ActivityKind.walking, 'walked': ActivityKind.walking,
  'walking': ActivityKind.walking, 'cycled': ActivityKind.cycling,
  'cycling': ActivityKind.cycling, 'cycle': ActivityKind.cycling,
  'swim': ActivityKind.swimming, 'swam': ActivityKind.swimming,
  'swimming': ActivityKind.swimming, 'skipping': ActivityKind.skipping,
  'yoga': ActivityKind.yoga, 'stretching': ActivityKind.yoga,
  'badminton': ActivityKind.badminton, 'tennis': ActivityKind.badminton,
  'cricket': ActivityKind.sports, 'football': ActivityKind.sports,
  'dance': ActivityKind.dancing, 'danced': ActivityKind.dancing,
  'zumba': ActivityKind.dancing, 'hike': ActivityKind.hiking,
  'hiked': ActivityKind.hiking, 'trek': ActivityKind.hiking,
  'hiit': ActivityKind.hiit,
};

/// Minutes a kilometre takes, for "ran 5 km" with no time.
const _minutesPerKm = {
  ActivityKind.running: 6.5,
  ActivityKind.walking: 12.0,
  ActivityKind.cycling: 4.0,
  ActivityKind.hiking: 15.0,
};

final _mealWord = RegExp(
  r'\b(?:(?:for|at|in|as)\s+(?:my\s+)?)?(breakfast|nashta|lunch|dinner|snacks?)\b',
  caseSensitive: false,
);

/// The meal [text] names — "2 roti for lunch" — or null.
Meal? mealIn(String text) =>
    switch (_mealWord.firstMatch(text)?[1]?.toLowerCase()) {
      'breakfast' || 'nashta' => Meal.breakfast,
      'lunch' => Meal.lunch,
      'dinner' => Meal.dinner,
      'snack' || 'snacks' => Meal.snacks,
      _ => null,
    };

/// [text] as things to log, in the order said. Foods are looked up in
/// [saved] first — the user's own numbers — then the built-in library.
List<QuickEntry> parseQuickLog(
  String text, {
  List<KnownFood> saved = const [],
}) {
  final known = [
    ...saved,
    for (final f in foodLibrary)
      (name: f.name, serving: f.serving, savedId: null, kcal: f.kcal),
  ];
  // A comma inside a number (1,500 ml) doesn't split.
  final parts = text
      .replaceAll(_mealWord, ' ')
      .replaceAllMapped(RegExp(r'(\d),(\d{3})\b'), (m) => '${m[1]}${m[2]}')
      .split(
        RegExp(
          r'[,;\n+&]+|\s(?:and|with|aur|then|plus)\s',
          caseSensitive: false,
        ),
      );
  return [
    for (final raw in parts)
      if (raw.trim() case final part when part.isNotEmpty) _entry(part, known),
  ];
}

QuickEntry _entry(String part, List<KnownFood> known) {
  final s = part.toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  final words = s.split(RegExp(r'[^a-z]+')).where((w) => w.isNotEmpty).toList();
  double? unit(String pattern) {
    final m = RegExp('(\\d+(?:\\.\\d+)?)\\s*(?:$pattern)\\b').firstMatch(s);
    return m == null ? null : double.parse(m[1]!);
  }

  final hours = unit('h|hr|hrs|hour|hours');
  final mins = unit('m|min|mins|minute|minutes');
  Duration? length() => hours == null && mins == null
      ? null
      : Duration(minutes: ((hours ?? 0) * 60 + (mins ?? 0)).round());

  if (words.any((w) => w == 'slept' || w == 'sleep')) {
    // "slept 7" means hours.
    final bare = RegExp(r'(\d+(?:\.\d+)?)').firstMatch(s);
    final slept =
        length() ??
        (bare == null
            ? null
            : Duration(minutes: (double.parse(bare[1]!) * 60).round()));
    return slept != null && slept.inMinutes >= 30 && slept.inHours <= 16
        ? QuickSleep(part, slept)
        : QuickUnknown(part);
  }
  final kg = unit('kg|kgs|kilo|kilos');
  if (words.any((w) => w == 'weight' || w == 'weigh' || w == 'weighed') ||
      (kg != null && kg >= 30 && words.length == 1)) {
    final n =
        kg ?? double.tryParse(RegExp(r'\d+(\.\d+)?').stringMatch(s) ?? '');
    return n != null && n >= 25 && n <= 350
        ? QuickWeight(part, (n * 1000).round())
        : QuickUnknown(part);
  }
  if ((words.contains('water') && !words.contains('coconut')) ||
      words.contains('pani')) {
    final ml = unit('ml');
    final l = unit('l|litre|litres|liter|liters');
    final glasses = _count(s);
    final drunk = ml ?? (l == null ? null : l * 1000);
    final amount = drunk ?? (glasses ?? 1) * (s.contains('bottle') ? 500 : 250);
    return amount >= 10 && amount <= 6000
        ? QuickWater(part, amount.round())
        : QuickUnknown(part);
  }
  for (final w in words) {
    final kind = _activities[w];
    if (kind == null) continue;
    final km = unit('km|kms|kilometer|kilometers|kilometre|kilometres');
    final pace = _minutesPerKm[kind];
    final minutes =
        length()?.inMinutes ??
        (km == null || pace == null ? null : (km * pace).round());
    if (minutes == null || minutes < 1 || minutes > 1440) {
      return QuickUnknown(part);
    }
    return QuickActivity(
      part,
      kind,
      minutes,
      km == null ? null : (km * 1000).round(),
    );
  }
  return _food(part, s, words, known) ?? QuickUnknown(part);
}

double? _count(String s) {
  final digits = RegExp(
    r'(\d+(?:\.\d+)?)(?!\s*(?:g|gm|gms|grams?|ml|l)\b)',
  ).firstMatch(s);
  if (digits != null) return double.parse(digits[1]!);
  for (final w in s.split(' ')) {
    if (_numbers[w] case final n?) return n;
  }
  return null;
}

const _filler = {
  'of', 'the', 'some', 'i', 'ate', 'had', 'eat', 'drank', 'my', 'for', 'g', //
  'gm', 'gms', 'gram', 'grams', 'ml', 'l', 'bowl', 'bowls', 'plate', 'plates',
  'cup', 'cups', 'glass', 'glasses', 'piece', 'pieces', 'slice', 'slices',
  'scoop', 'scoops', 'katori', 'small', 'large', 'medium', 'cooked',
};

String _stem(String w) =>
    w.length > 3 && w.endsWith('s') ? w.substring(0, w.length - 1) : w;

Set<String> _nameWords(String name) => {
  for (final w in name.toLowerCase().split(RegExp(r'[^a-z]+')))
    if (w.isNotEmpty) _stem(w),
};

QuickFood? _food(
  String said,
  String s,
  List<String> words,
  List<KnownFood> known,
) {
  final wanted = <String>{
    for (final w in words)
      if (!_filler.contains(w) && !_numbers.containsKey(w))
        for (final n in (_alsoCalled[w] ?? w).split(' ')) _stem(n),
  };
  if (wanted.isEmpty) return null;
  KnownFood? best;
  var bestScore = 0.0;
  for (final f in known) {
    final name = _nameWords(f.name);
    final hits = wanted.where(name.contains).length;
    // Every word said has to be in the name: "paneer roll" isn't paneer.
    if (hits < wanted.length) continue;
    // The plainest match wins: "dal" is Dal, not Dal makhani.
    final first = name.first == wanted.first ? 0.5 : 0.0;
    // What's in brackets or after a comma only describes it.
    final plain = _nameWords(f.name.split(RegExp(r'[(,]')).first).length;
    final score =
        hits / (plain == 0 ? name.length : plain) +
        first +
        (f.savedId != null ? 1 : 0);
    if (score > bestScore) {
      best = f;
      bestScore = score;
    }
  }
  if (best == null) return null;
  // "200 g rice" against a serving that says its weight.
  final said_ = RegExp(
    r'(\d+(?:\.\d+)?)\s*(g|gm|gms|grams?|ml)\b',
  ).firstMatch(s);
  final per = RegExp(r'(\d+(?:\.\d+)?)\s*(?:g|ml)\b').firstMatch(best.serving);
  if (said_ != null) {
    if (per == null) return QuickFood(said, best, 1);
    return QuickFood(
      said,
      best,
      double.parse(said_[1]!) / double.parse(per[1]!),
    );
  }
  final count = _count(s) ?? 1;
  // "6 almonds" against "10 almonds", "2 eggs" against "1 large".
  final perCount = RegExp(r'^(\d+) (?!g\b|ml\b)').firstMatch(best.serving);
  final each = perCount == null || !RegExp(r'\d').hasMatch(s)
      ? 1.0
      : double.parse(perCount[1]!);
  final servings = count / each;
  if (servings <= 0 || servings > 30) return null;
  return QuickFood(said, best, servings);
}
