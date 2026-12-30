import 'package:intl/intl.dart';

import '../../data/database.dart';
import '../dates.dart';
import '../units.dart';

/// The poses a photo session goes through, in order. Stored by name.
const sessionPoses = ['front', 'side', 'back'];

/// The newest photo of [pose] in [photos] (oldest first), to line the next
/// one up with.
ProgressPhotoRow? latestOfPose(List<ProgressPhotoRow> photos, String pose) =>
    photos.where((p) => p.pose == pose).lastOrNull;

/// Days in a row with at least one photo, up to [today] — still counting if
/// today's isn't taken yet but yesterday's was.
int photoStreak(List<ProgressPhotoRow> photos, DateTime today) {
  final days = {for (final p in photos) dayKey(p.takenAt)};
  var day = startOfDay(today);
  if (!days.contains(dayKey(day))) {
    day = day.subtract(const Duration(days: 1));
  }
  var streak = 0;
  while (days.contains(dayKey(day))) {
    streak++;
    day = DateTime(day.year, day.month, day.day - 1);
  }
  return streak;
}

/// Whether a photo was taken on [today].
bool photoTakenOn(List<ProgressPhotoRow> photos, DateTime today) =>
    photos.any((p) => dayKey(p.takenAt) == dayKey(today));

/// The photos a transformation video shows, oldest first: one [pose] (any,
/// if null), from [from] on, and with [onePerDay] only the last of each
/// day — several shots in one morning would stall the video.
List<ProgressPhotoRow> videoPhotos(
  List<ProgressPhotoRow> photos, {
  String? pose,
  DateTime? from,
  bool onePerDay = true,
}) {
  final picked = [
    for (final p in photos)
      if ((pose == null || p.pose == pose) &&
          (from == null || !p.takenAt.isBefore(from)))
        p,
  ]..sort((a, b) => a.takenAt.compareTo(b.takenAt));
  if (!onePerDay) return picked;
  final byDay = <String, ProgressPhotoRow>{};
  for (final p in picked) {
    byDay[dayKey(p.takenAt)] = p;
  }
  return byDay.values.toList();
}

/// "Day 1", "Day 84": counted from [first].
String dayNumber(DateTime first, DateTime at) =>
    'Day ${startOfDay(at).difference(startOfDay(first)).inDays + 1}';

/// "12 weeks", "5 months", "9 days".
String spanLabel(DateTime from, DateTime to) {
  final days = startOfDay(to).difference(startOfDay(from)).inDays;
  if (days < 14) return days == 1 ? '1 day' : '$days days';
  if (days < 91) return '${(days / 7).round()} weeks';
  final months = (days / 30.44).round();
  if (months < 24) return '$months months';
  return '${(days / 365.25).toStringAsFixed(1)} years';
}

/// The three lines over each photo of the video: day, date, and the
/// weight then with the change since the first.
List<({String path, String top, String middle, String bottom})> videoFrames(
  List<ProgressPhotoRow> photos, {
  required int? Function(DateTime at) weightAt,
  required UnitSystem units,
}) {
  if (photos.isEmpty) return const [];
  final first = photos.first.takenAt;
  final start = weightAt(first);
  return [
    for (final p in photos)
      (
        path: p.path,
        top: dayNumber(first, p.takenAt),
        middle: DateFormat('d MMM yyyy').format(p.takenAt),
        bottom: switch (weightAt(p.takenAt)) {
          null => '',
          final w when start == null || w == start => formatMass(w, units),
          final w =>
            '${formatMass(w, units)} · '
                '${w < start ? '−' : '+'}${formatMass((w - start).abs(), units)}',
        },
      ),
  ];
}

/// The title card and the last one.
({String title, String subtitle, String endTitle, String endSubtitle})
videoCards(
  List<ProgressPhotoRow> photos, {
  required int? Function(DateTime at) weightAt,
  required UnitSystem units,
}) {
  final first = photos.first.takenAt;
  final last = photos.last.takenAt;
  final span = spanLabel(first, last);
  final a = weightAt(first);
  final b = weightAt(last);
  final change = a == null || b == null || a == b
      ? null
      : '${b < a ? '−' : '+'}${formatMass((b - a).abs(), units)}';
  return (
    title: 'My transformation',
    subtitle:
        '$span · ${photos.length} photos · '
        '${DateFormat('MMM yyyy').format(first)} to '
        '${DateFormat('MMM yyyy').format(last)}',
    endTitle: change == null ? '$span of showing up' : '$change in $span',
    endSubtitle: 'Made with FITNS · photos stay on this phone',
  );
}
