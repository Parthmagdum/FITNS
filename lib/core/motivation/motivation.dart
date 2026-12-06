import '../../data/database.dart' show WeightGoal;

/// Cheeky nudges, the way food apps talk to their customers: one line on
/// the dream-body card, in the workout reminder, on the home-screen widget.
/// Picked by the goal and the time of day, changing through the day but the
/// same within a few hours, so it doesn't flicker.

const _gain = [
  'Workout kar le bhai, biceps miss kar rahe hain 💪',
  'Protein shake is ready. So is the bench, bro.',
  'Dream body loading… don\'t close the app 😤',
  'Skip leg day? Your jeans will notice 👖',
  'Gym ka dost bano, sofa ka nahi 🛋️',
  'Muscles are built in the gym, not in your saved reels 📸',
  'One more set. Future you is already flexing.',
  'Thoda aur bhai, abhi toh party shuru hui hai 🔥',
  'Heavy today, happy tomorrow. Chal uth! 🏋️',
  'Your T-shirt sleeves have been asking for a challenge 😏',
];

const _lose = [
  'Calories burn karne ka time, boss 🔥',
  'Every step counts. Literally, we\'re counting 👣',
  'Abs are made in the kitchen… and finished here 😎',
  'Sweat now, shine at the next wedding 💃',
  'Pizza called. We said you\'re busy 🍕',
  'Thoda pasina, bahut saara confidence 💦',
  'Your old jeans believe in you. Do it for them 👖',
  'Cardio karo, khush raho 🏃',
  'Lighter every week. Don\'t stop now, champ.',
  'Burn it like it\'s Monday motivation, every day 🔥',
];

const _keep = [
  'Consistency is the real flex 💯',
  'Show up today. That\'s the whole secret.',
  'Fit rehna is a lifestyle, not a phase 😌',
  'Ek chhota workout > zero workout. Chalo!',
  'Strong body, calm mind. Let\'s go 🧘',
  'You don\'t have to go hard. Just go.',
  'Feel good mode: on. Workout pending 😄',
  'Your body did a lot for you. Return the favour 💪',
];

const _morning = [
  'Good morning champ ☀️ Body ready, mind ready, shuru karein?',
  'Rise and grind, bro ☀️ The gym opened before you did.',
];

const _night = [
  'Late-night snack? Your goal says "bhai, please" 🙏',
  'Sleep is part of the plan. Phone down soon 😴',
];

const _done = [
  'Done for today. Respect 🫡 Now eat, sleep, grow.',
  'Workout ho gaya ✅ Ab aaram bhi zaroori hai.',
  'You showed up. That\'s what champions do 🏆',
];

/// The day's line for [goal] at [now]. [trainedToday] swaps it for a
/// well-done.
String motivationLine({
  required WeightGoal? goal,
  required DateTime now,
  bool trainedToday = false,
}) {
  final day = now.difference(DateTime(now.year)).inDays;
  final slot = now.hour ~/ 4; // changes every four hours
  if (trainedToday) return _done[(day + slot) % _done.length];
  if (now.hour >= 5 && now.hour < 9) return _morning[day % _morning.length];
  if (now.hour >= 22 || now.hour < 5) return _night[day % _night.length];
  final lines = linesFor(goal);
  return lines[(day * 3 + slot) % lines.length];
}

/// Every line for [goal], for reminders that rotate through them.
List<String> linesFor(WeightGoal? goal) => switch (goal) {
  WeightGoal.gain => _gain,
  WeightGoal.lose => _lose,
  _ => _keep,
};

/// The workout reminder for [weekday] (1 Monday … 7 Sunday): a title and a
/// line, different each day.
({String title, String text}) workoutNudge(WeightGoal? goal, int weekday) {
  const titles = [
    'Workout kar le bhai 💪',
    'Gym is calling 📞',
    'Time to train, champ 🔥',
    'Your dream body called 😎',
    'Chal, ek workout ho jaye?',
    'No excuses today 🙅',
    'Sunday? Still a workout day 😏',
  ];
  final lines = linesFor(goal);
  return (
    title: titles[(weekday - 1) % titles.length],
    text: lines[(weekday * 2) % lines.length],
  );
}

/// What the goal is, in a few words.
String goalHeadline(WeightGoal? goal) => switch (goal) {
  WeightGoal.gain => 'Build muscle',
  WeightGoal.lose => 'Get lean',
  WeightGoal.maintain => 'Stay fit',
  null => 'Your dream body',
};
