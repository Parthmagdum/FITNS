import 'package:flutter/services.dart';

import '../../data/database.dart';

/// Automatic sleep: the phone left dark overnight is a night's sleep.
///
/// Android notes when the screen goes off (or the phone shuts down) and
/// when it's next unlocked — `ScreenLog.kt`, run by the all-day step
/// service — keeping each break of 15 minutes or more. Here those breaks
/// become nights: breaks only a short check of the phone apart join up,
/// and a long-enough stretch across the night is booked, unless a night
/// is already logged there.

/// The screen off from [off] until it was unlocked at [on].
typedef ScreenBreak = ({DateTime off, DateTime on});

/// A night found in the breaks.
typedef Night = ({DateTime slept, DateTime woke});

/// Awake for less than this between two breaks — checking the time —
/// and they're still one night.
const nightCheckGap = Duration(minutes: 20);

/// The shortest and longest stretches counted as a night's sleep.
const minNight = Duration(hours: 3);
const maxNight = Duration(hours: 14);

/// Breaks joined where only [nightCheckGap] apart, oldest first.
List<ScreenBreak> joinBreaks(List<ScreenBreak> breaks) {
  final sorted = [...breaks]..sort((a, b) => a.off.compareTo(b.off));
  final joined = <ScreenBreak>[];
  for (final b in sorted) {
    if (!b.on.isAfter(b.off)) continue;
    final last = joined.isEmpty ? null : joined.last;
    if (last != null && b.off.difference(last.on) <= nightCheckGap) {
      joined[joined.length - 1] = (
        off: last.off,
        on: b.on.isAfter(last.on) ? b.on : last.on,
      );
    } else {
      joined.add(b);
    }
  }
  return joined;
}

/// Whether [b] lies across the night: its middle between 10 pm and 9 am.
bool _overnight(ScreenBreak b) {
  final middle = b.off.add(b.on.difference(b.off) ~/ 2);
  return middle.hour >= 22 || middle.hour < 9;
}

/// The nights in [breaks]: joined stretches of 3 to 14 hours across the
/// night.
List<Night> nightsFrom(List<ScreenBreak> breaks) => [
  for (final b in joinBreaks(breaks))
    if (b.on.difference(b.off) >= minNight &&
        b.on.difference(b.off) <= maxNight &&
        _overnight(b))
      (slept: b.off, woke: b.on),
];

/// Books the nights in [breaks] that aren't logged yet; a stretch that
/// follows a logged night by a quick look at the phone (opened FITNS at
/// 3 am, say) carries that night on instead. Returns the nights added or
/// carried on.
Future<List<Night>> bookAutoSleep(
  AppDatabase db,
  List<ScreenBreak> breaks,
) async {
  if (breaks.isEmpty) return const [];
  final joined = joinBreaks(breaks);
  final from = joined.first.off.subtract(const Duration(days: 1));
  final logged = [...await db.watchSleepSince(from).first];
  final booked = <Night>[];
  for (final b in joined) {
    // Carries on a night that ended just before.
    final before = logged
        .where(
          (s) =>
              !s.wokeAt.isAfter(b.off) &&
              b.off.difference(s.wokeAt) <= nightCheckGap &&
              b.on.isAfter(s.wokeAt) &&
              b.on.difference(s.sleptAt) <= maxNight &&
              b.on.hour < 13,
        )
        .firstOrNull;
    if (before != null) {
      await db.updateSleepWoke(before.id, b.on);
      logged
        ..remove(before)
        ..add(before.copyWith(wokeAt: b.on));
      booked.add((slept: before.sleptAt, woke: b.on));
      continue;
    }
    final length = b.on.difference(b.off);
    if (length < minNight || length > maxNight || !_overnight(b)) continue;
    final clash = logged.any(
      (s) => s.sleptAt.isBefore(b.on) && s.wokeAt.isAfter(b.off),
    );
    if (clash) continue;
    final id = await db.addSleep(sleptAt: b.off, wokeAt: b.on, auto: true);
    logged.add(SleepLogRow(id: id, sleptAt: b.off, wokeAt: b.on, auto: true));
    booked.add((slept: b.off, woke: b.on));
  }
  return booked;
}

/// The screen breaks Android kept since last asked (`fitns/steps`).
class ScreenBreaks {
  const ScreenBreaks();

  static const _methods = MethodChannel('fitns/steps');

  Future<List<ScreenBreak>> drain() async {
    try {
      final rows =
          await _methods.invokeListMethod<Object?>('drainScreen') ?? const [];
      return [
        for (final row in rows)
          if (row is List && row.length == 2)
            (
              off: DateTime.fromMillisecondsSinceEpoch((row[0] as num).toInt()),
              on: DateTime.fromMillisecondsSinceEpoch((row[1] as num).toInt()),
            ),
      ];
    } on MissingPluginException {
      return const [];
    } on PlatformException {
      return const [];
    }
  }

  /// What can see the screen go dark: the all-day step service, and
  /// Android's own record (Usage access). Neither: nothing is tracked.
  Future<SleepTracking> status() async {
    try {
      final m = await _methods.invokeMapMethod<String, Object?>('sleepStatus');
      return (
        usageAccess: m?['usageAccess'] == true,
        service: m?['service'] == true,
      );
    } on MissingPluginException {
      return (usageAccess: false, service: false);
    } on PlatformException {
      return (usageAccess: false, service: false);
    }
  }

  /// Android's Usage access page, to allow FITNS.
  Future<void> openUsageAccess() async {
    try {
      await _methods.invokeMethod<void>('openUsageAccess');
    } on MissingPluginException {
      // Not on Android.
    }
  }
}

/// See [ScreenBreaks.status].
typedef SleepTracking = ({bool usageAccess, bool service});

extension SleepTrackingOn on SleepTracking {
  /// Something will notice tonight.
  bool get works => usageAccess || service;
}
