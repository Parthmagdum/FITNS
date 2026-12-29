/// Intermittent fasting: how long the fast running now has gone, how long is
/// left, and a line about the ones before. Plain functions, tested without a
/// database or a widget.
library;

/// The fast lengths offered, in hours: 12:12 up to a full day.
const fastPresets = [12, 14, 16, 18, 20, 24];

/// "16:8" for a 16-hour fast, "24 h" for a day or more.
String fastLabel(int hours) => hours < 24 ? '$hours:${24 - hours}' : '$hours h';

/// When a fast that began at [start] and lasts [hours] is done.
DateTime fastEnd(DateTime start, int hours) =>
    start.add(Duration(hours: hours));

/// How far through, 0–1.
double fastFraction(DateTime start, int hours, DateTime now) {
  final total = Duration(hours: hours).inSeconds;
  if (total <= 0) return 1;
  return (now.difference(start).inSeconds / total).clamp(0.0, 1.0);
}

/// "13h 05m" — hours and minutes, the way a fast is talked about.
String formatFastTime(Duration d) {
  final minutes = d.isNegative ? 0 : d.inMinutes;
  return '${minutes ~/ 60}h ${(minutes % 60).toString().padLeft(2, '0')}m';
}

/// One line under the timer: time left, or how far past the goal.
String fastStatus(DateTime start, int hours, DateTime now) {
  final left = fastEnd(start, hours).difference(now);
  if (left > Duration.zero) return '${formatFastTime(left)} to go';
  return 'Goal reached · ${formatFastTime(-left)} over';
}

/// A finished fast, reduced to what the summary needs.
typedef PastFast = ({DateTime start, DateTime end, int goalHours});

/// Whether a past fast lasted as long as it was meant to.
bool fastReachedGoal(PastFast f) =>
    f.end.difference(f.start) >= Duration(hours: f.goalHours);

/// Fasts that reached their goal on consecutive days, counting back from the
/// newest — a fast counts for the day it ended. 0 if the newest ended before
/// yesterday.
int fastStreak(List<PastFast> fasts, DateTime today) {
  final days = {
    for (final f in fasts)
      if (fastReachedGoal(f)) DateTime(f.end.year, f.end.month, f.end.day),
  };
  var day = DateTime(today.year, today.month, today.day);
  if (!days.contains(day)) day = DateTime(day.year, day.month, day.day - 1);
  var streak = 0;
  while (days.contains(day)) {
    streak++;
    day = DateTime(day.year, day.month, day.day - 1);
  }
  return streak;
}
