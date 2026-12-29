/// What the voice says, as plain text for the phone's text-to-speech. Kept
/// apart from the speaking so every line is tested.
library;

/// A length the way it's said: "90 seconds" reads badly, so "1 minute 30".
String spokenDuration(Duration d) {
  final total = d.inSeconds;
  if (total < 60) return total == 1 ? '1 second' : '$total seconds';
  final minutes = total ~/ 60;
  final seconds = total % 60;
  final m = minutes == 1 ? '1 minute' : '$minutes minutes';
  return seconds == 0 ? m : '$m $seconds';
}

/// "Rest 1 minute 30."
String restCue(Duration rest) => 'Rest ${spokenDuration(rest)}.';

/// "Next: Bench press, set 3 of 4."
String nextCue(String exercise, {required int set, required int of}) =>
    'Next: $exercise, set $set of $of.';

/// Every set ticked.
const allDoneCue = 'All sets done. Great work.';

/// Rest is nearly over.
const tenSecondsCue = '10 seconds.';

/// "Rest over. Next: Squat, set 2 of 3." — or just "Rest over." when
/// nothing is left.
String restOverCue(String? next) =>
    next == null ? 'Rest over.' : 'Rest over. $next';
