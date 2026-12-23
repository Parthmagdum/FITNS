import 'dart:math' as math;

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../data/database.dart';
import 'step_stats.dart';

/// Walks and runs that log themselves.
///
/// The all-day step service finds them in the step counter's pace
/// (`AutoDetect.kt`, `ActivityBouts.kt`) and keeps them until FITNS opens;
/// here they're saved as activities. Bike rides found the same way are
/// saved by the ride booking (`bookStoppedRides`), like a ride stopped from
/// the notification.
///
/// The steps of a walk or run already count toward the day's burn (the
/// Steps part), so an auto-logged walk or run only adds what it burned
/// beyond them — for a walk that's next to nothing, for a run the extra
/// effort of running.

/// A walk or run the phone found.
typedef DetectedBout = ({
  ActivityKind kind,
  DateTime start,
  DateTime end,
  int steps,
});

/// What can be detected, what's switched on, and whether it can work.
typedef AutoDetectState = ({
  bool walk,
  bool run,
  bool cycle,

  /// The all-day step service is running — detection lives in it.
  bool service,

  /// Bike rides need the accelerometer.
  bool accelerometer,
});

/// The kinds that can be switched on and off, as `AutoDetect.kt` names them.
enum AutoDetectKind {
  walk('walk'),
  run('run'),
  cycle('cycle');

  const AutoDetectKind(this.key);
  final String key;
}

const _autoPrefix = 'Auto-detected';

/// The note an auto-logged walk or run carries: "Auto-detected · 3,240 steps".
String autoNote(int steps) =>
    '$_autoPrefix · ${NumberFormat('#,##0').format(steps)} steps';

/// Whether [note] marks an activity that logged itself.
bool isAutoNote(String? note) => note?.startsWith(_autoPrefix) ?? false;

/// The steps in an [autoNote], or null for any other note.
int? stepsInAutoNote(String? note) {
  if (!isAutoNote(note)) return null;
  final m = RegExp(r'([\d,]+) steps').firstMatch(note!);
  return m == null ? null : int.tryParse(m.group(1)!.replaceAll(',', ''));
}

/// Effort of a walk at [stepsPerMinute], in METs: a stroll about 3, a
/// steady walk 3.5, a brisk one 4.3 (Compendium of Physical Activities).
double walkMet(double stepsPerMinute) => stepsPerMinute < 90
    ? 3.0
    : stepsPerMinute < 110
    ? 3.5
    : 4.3;

/// Effort of a run at [stepsPerMinute]: a jog 8, a steady run 9.8, faster
/// 11.
double runMet(double stepsPerMinute) => stepsPerMinute < 150
    ? 8.0
    : stepsPerMinute < 170
    ? 9.8
    : 11.0;

/// What [bout] burned beyond what its steps already count for: active kcal
/// ((MET − 1) × kg × hours) less the steps' own kcal, never below zero.
int extraKcal(DetectedBout bout, {int? weightGrams, int? heightMm}) {
  final minutes = bout.end.difference(bout.start).inSeconds / 60;
  if (minutes <= 0) return 0;
  final spm = bout.steps / minutes;
  final met = bout.kind == ActivityKind.running ? runMet(spm) : walkMet(spm);
  final kg = (weightGrams ?? defaultWeightGrams) / 1000;
  final total = (met - 1) * kg * minutes / 60;
  final steps = stepCalories(
    bout.steps,
    weightGrams: weightGrams,
    heightMm: heightMm,
  );
  return math.max(0, (total - steps).round());
}

/// Metres covered: a running stride is about 0.65 × height, a walking one
/// about 0.415 × height.
int boutMeters(DetectedBout bout, {int? heightMm}) {
  final h = (heightMm ?? defaultHeightMm) / 1000;
  final stride = bout.kind == ActivityKind.running ? h * 0.65 : h * 0.415;
  return (bout.steps * stride).round();
}

/// Saves [bouts] as activities, unless something else is already logged
/// at that time — an activity, a bike ride or a workout (a treadmill run
/// logged by hand, say) — so nothing counts twice. Returns those saved.
Future<List<DetectedBout>> bookDetected(
  AppDatabase db,
  List<DetectedBout> bouts, {
  int? weightGrams,
  int? heightMm,
}) async {
  final saved = <DetectedBout>[];
  for (final b in bouts) {
    if (!b.end.isAfter(b.start)) continue;
    bool overlaps(DateTime s, DateTime e) =>
        s.isBefore(b.end) && e.isAfter(b.start);
    final activities =
        await (db.select(db.activities)..where(
              (a) => a.startedAt.isBetweenValues(
                b.start.subtract(const Duration(hours: 12)),
                b.end,
              ),
            ))
            .get();
    if (activities.any(
      (a) =>
          overlaps(a.startedAt, a.startedAt.add(Duration(minutes: a.minutes))),
    )) {
      continue;
    }
    final rides =
        await (db.select(db.bikeRides)..where(
              (r) => r.startedAt.isBetweenValues(
                b.start.subtract(const Duration(hours: 12)),
                b.end,
              ),
            ))
            .get();
    if (rides.any((r) => overlaps(r.startedAt, r.endedAt))) continue;
    final workouts =
        await (db.select(db.workouts)..where(
              (w) => w.startedAt.isBetweenValues(
                b.start.subtract(const Duration(hours: 4)),
                b.end,
              ),
            ))
            .get();
    if (workouts.any(
      (w) => overlaps(
        w.startedAt,
        w.endedAt ?? w.startedAt.add(const Duration(hours: 1)),
      ),
    )) {
      continue;
    }
    await db.addActivity(
      ActivitiesCompanion.insert(
        startedAt: b.start,
        kind: b.kind,
        minutes: math.max(1, b.end.difference(b.start).inMinutes),
        kcal: extraKcal(b, weightGrams: weightGrams, heightMm: heightMm),
        distanceMeters: Value(boutMeters(b, heightMm: heightMm)),
        note: Value(autoNote(b.steps)),
      ),
    );
    saved.add(b);
  }
  return saved;
}

/// The Dart end of `AutoDetect.kt`, on the step channel.
class AutoDetectBridge {
  const AutoDetectBridge();

  static const _methods = MethodChannel('fitns/steps');

  /// Walks and runs found since last asked; Android forgets them once sent.
  Future<List<DetectedBout>> drain() async {
    try {
      final rows =
          await _methods.invokeListMethod<Object?>('drainDetected') ?? const [];
      return [
        for (final row in rows)
          if (row is List && row.length == 4)
            (
              kind: row[0] == 'run'
                  ? ActivityKind.running
                  : ActivityKind.walking,
              start: DateTime.fromMillisecondsSinceEpoch(
                (row[1] as num).toInt(),
              ),
              end: DateTime.fromMillisecondsSinceEpoch((row[2] as num).toInt()),
              steps: (row[3] as num).toInt(),
            ),
      ];
    } on MissingPluginException {
      return const [];
    } on PlatformException {
      return const [];
    }
  }

  Future<AutoDetectState> state() async {
    try {
      final m = await _methods.invokeMapMethod<String, Object?>('autoDetect');
      return (
        walk: m?['walk'] != false,
        run: m?['run'] != false,
        cycle: m?['cycle'] != false,
        service: m?['service'] == true,
        accelerometer: m?['accelerometer'] == true,
      );
    } on MissingPluginException {
      return _off;
    } on PlatformException {
      return _off;
    }
  }

  Future<void> set(AutoDetectKind kind, bool on) async {
    try {
      await _methods.invokeMethod<void>('setAutoDetect', {
        'kind': kind.key,
        'on': on,
      });
    } on MissingPluginException {
      // Not Android: nothing to switch.
    } on PlatformException {
      // Same.
    }
  }

  static const AutoDetectState _off = (
    walk: false,
    run: false,
    cycle: false,
    service: false,
    accelerometer: false,
  );
}
