import 'dart:convert';

import 'package:drift/drift.dart' show Value;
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

/// In the small hours a longer spell awake — a feed, a bad dream, the
/// phone in bed — still sits inside one night.
const smallHoursGap = Duration(minutes: 45);

/// The longest a break can be from the last and still join it, for a
/// spell awake starting at [at].
Duration gapAt(DateTime at) =>
    at.hour >= 23 || at.hour < 5 ? smallHoursGap : nightCheckGap;

/// The shortest and longest stretches counted as a night's sleep.
const minNight = Duration(hours: 3);
const maxNight = Duration(hours: 14);

/// Breaks joined where only [gapAt] apart, oldest first.
List<ScreenBreak> joinBreaks(List<ScreenBreak> breaks) {
  final sorted = [...breaks]..sort((a, b) => a.off.compareTo(b.off));
  final joined = <ScreenBreak>[];
  for (final b in sorted) {
    if (!b.on.isAfter(b.off)) continue;
    final last = joined.isEmpty ? null : joined.last;
    if (last != null &&
        b.off.difference(last.on) <= gapAt(last.on) &&
        _upTo(last.off, b.on.isAfter(last.on) ? b.on : last.on)) {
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

/// [from] to [to] isn't longer than any night.
bool _upTo(DateTime from, DateTime to) => to.difference(from) <= maxNight;

/// Whether [b] lies across the night: its middle between 10 pm and 9 am.
bool _overnight(ScreenBreak b) {
  final middle = b.off.add(b.on.difference(b.off) ~/ 2);
  return middle.hour >= 22 || middle.hour < 9;
}

/// Whether some of [b] falls in the night, 9 pm to 10 am: a piece that may
/// yet join others into a night.
bool _nightish(ScreenBreak b) {
  for (
    var t = b.off;
    !t.isAfter(b.on);
    t = t.add(const Duration(minutes: 30))
  ) {
    if (t.hour >= 21 || t.hour < 10) return true;
  }
  return b.on.hour >= 21 || b.on.hour < 10;
}

bool _isNight(ScreenBreak b) =>
    b.on.difference(b.off) >= minNight &&
    b.on.difference(b.off) <= maxNight &&
    _overnight(b);

/// The nights in [breaks]: joined stretches of 3 to 14 hours across the
/// night.
List<Night> nightsFrom(List<ScreenBreak> breaks) => [
  for (final b in joinBreaks(breaks))
    if (_isNight(b)) (slept: b.off, woke: b.on),
];

/// Pieces of a night kept between drains are dropped after this long.
const _pendingFor = Duration(hours: 20);

/// [Settings.sleepPending] ↔ breaks.
List<ScreenBreak> decodePending(String? raw) {
  if (raw == null || raw.isEmpty) return const [];
  try {
    final list = jsonDecode(raw);
    return [
      if (list is List)
        for (final row in list)
          if (row is List && row.length == 2)
            (
              off: DateTime.fromMillisecondsSinceEpoch((row[0] as num).toInt()),
              on: DateTime.fromMillisecondsSinceEpoch((row[1] as num).toInt()),
            ),
    ];
  } on FormatException {
    return const [];
  }
}

String? encodePending(List<ScreenBreak> breaks) => breaks.isEmpty
    ? null
    : jsonEncode([
        for (final b in breaks)
          [b.off.millisecondsSinceEpoch, b.on.millisecondsSinceEpoch],
      ]);

/// Books the nights in [breaks] that aren't logged yet.
///
/// A stretch next to or across a night booked by itself grows that night
/// instead (opened FITNS at 3 am, then slept on); a night logged by hand
/// is left alone. Pieces too short to be a night on their own — dark from
/// 11 pm, FITNS opened at 1 am — are kept in [Settings.sleepPending] to
/// join the rest of the night when it comes in. Returns the nights added
/// or grown.
Future<List<Night>> bookAutoSleep(
  AppDatabase db,
  List<ScreenBreak> breaks, {
  DateTime? now,
}) async {
  final settings = await db.getSettings();
  final pending = decodePending(settings.sleepPending);
  final all = [...pending, ...breaks];
  if (all.isEmpty) return const [];
  final joined = joinBreaks(all);
  final from = joined.first.off.subtract(const Duration(days: 1));
  final logged = [...await db.watchSleepSince(from).first];
  final booked = <Night>[];
  final keep = <ScreenBreak>[];
  for (final b in joined) {
    // Next to or across a night already logged.
    final near = logged.where(
      (s) =>
          s.sleptAt.subtract(gapAt(b.on)).isBefore(b.on) &&
          s.wokeAt.add(gapAt(s.wokeAt)).isAfter(b.off),
    );
    if (near.isNotEmpty) {
      final night = near.first;
      if (!night.auto || near.length > 1) continue;
      final slept = b.off.isBefore(night.sleptAt) ? b.off : night.sleptAt;
      final woke = b.on.isAfter(night.wokeAt) ? b.on : night.wokeAt;
      if (!_upTo(slept, woke) || !_overnight((off: slept, on: woke))) continue;
      if (slept == night.sleptAt && woke == night.wokeAt) continue;
      await db.updateSleepTimes(night.id, sleptAt: slept, wokeAt: woke);
      logged
        ..remove(night)
        ..add(night.copyWith(sleptAt: slept, wokeAt: woke));
      booked.add((slept: slept, woke: woke));
      continue;
    }
    if (_isNight(b)) {
      final id = await db.addSleep(sleptAt: b.off, wokeAt: b.on, auto: true);
      logged.add(SleepLogRow(id: id, sleptAt: b.off, wokeAt: b.on, auto: true));
      booked.add((slept: b.off, woke: b.on));
    } else if (b.on.difference(b.off) < minNight && _nightish(b)) {
      keep.add(b);
    }
  }
  final until = now ?? DateTime.now();
  final kept = [
    for (final b in keep)
      if (until.difference(b.on) <= _pendingFor) b,
  ];
  final stored = encodePending(kept);
  if (stored != settings.sleepPending) {
    await db.updateSettings(SettingsCompanion(sleepPending: Value(stored)));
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
