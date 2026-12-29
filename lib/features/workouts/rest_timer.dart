import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/notifications/rest_alerts.dart';
import '../../core/voice/cues.dart';
import '../../data/providers.dart';
import 'workout_voice.dart';

@immutable
class RestTimerState {
  const RestTimerState({required this.endsAt, required this.total});

  /// Wall-clock end, not a countdown — so it stays right through the app
  /// being backgrounded, where a ticking counter would stall.
  final DateTime endsAt;
  final Duration total;

  Duration remaining(DateTime now) {
    final left = endsAt.difference(now);
    return left.isNegative ? Duration.zero : left;
  }

  /// 1 at the start, 0 when done.
  double fraction(DateTime now) {
    if (total <= Duration.zero) return 0;
    return (remaining(now).inMilliseconds / total.inMilliseconds).clamp(0, 1);
  }
}

/// The rest between sets. App-wide rather than per screen, so it keeps
/// running — and still buzzes at the end — wherever the user is in the app.
/// [RestAlerts] covers the phone being locked or FITNS being in the
/// background.
class RestTimerController extends StateNotifier<RestTimerState?> {
  RestTimerController({
    DateTime Function()? clock,
    RestAlerts? alerts,
    VoidCallback? onFinished,
    VoidCallback? onWarning,
    void Function(DateTime endsAt)? onEndChanged,
  }) : _clock = clock ?? DateTime.now,
       _alerts = alerts,
       _onFinished = onFinished,
       _onWarning = onWarning,
       _onEndChanged = onEndChanged,
       super(null);

  /// How long before the end [onWarning] goes — for rests longer than
  /// twice that.
  static const warnBefore = Duration(seconds: 10);

  final DateTime Function() _clock;
  final RestAlerts? _alerts;
  final VoidCallback? _onFinished;

  /// Rest is nearly over: [warnBefore] left.
  final VoidCallback? _onWarning;
  Timer? _warnTimer;

  /// When the rest will now end: on start, ±15 s, and on a skip (now).
  final void Function(DateTime endsAt)? _onEndChanged;
  Timer? _timer;

  void start(Duration duration) {
    if (duration <= Duration.zero) {
      stop();
      return;
    }
    _run(RestTimerState(endsAt: _clock().add(duration), total: duration));
  }

  /// ±15 s buttons. Taking it to zero or below ends it.
  void adjust(Duration by) {
    final current = state;
    if (current == null) return;
    final endsAt = current.endsAt.add(by);
    if (!endsAt.isAfter(_clock())) {
      stop();
      return;
    }
    _run(RestTimerState(endsAt: endsAt, total: current.total + by));
  }

  void stop() {
    final wasRunning = state != null;
    _timer?.cancel();
    _timer = null;
    _warnTimer?.cancel();
    _warnTimer = null;
    state = null;
    _alerts?.cancel();
    if (wasRunning) _onEndChanged?.call(_clock());
  }

  void _run(RestTimerState next) {
    _timer?.cancel();
    state = next;
    final left = next.endsAt.difference(_clock());
    _timer = Timer(left, _finish);
    _warnTimer?.cancel();
    _warnTimer = left > warnBefore * 2 && _onWarning != null
        ? Timer(left - warnBefore, _onWarning)
        : null;
    _alerts?.schedule(next.endsAt);
    _onEndChanged?.call(next.endsAt);
  }

  /// Rest is over. The system alert is left alone: if FITNS is in front it
  /// shows nothing anyway, and if it isn't, it is the one that has to buzz.
  void _finish() {
    _timer = null;
    _warnTimer?.cancel();
    _warnTimer = null;
    state = null;
    _onFinished?.call();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _warnTimer?.cancel();
    super.dispose();
  }
}

final restTimerProvider =
    StateNotifierProvider<RestTimerController, RestTimerState?>(
      (ref) => RestTimerController(
        alerts: ref.watch(restAlertsProvider),
        // The phone's alarm sound and a buzz: a silent timer goes unnoticed.
        onFinished: () {
          ref.read(restAlertsProvider).ring();
          if (ref.read(voiceCuesProvider)) {
            final next = ref.read(pendingRestCueProvider);
            ref.read(voiceProvider).say(restOverCue(next));
          }
        },
        onWarning: () {
          if (ref.read(voiceCuesProvider)) {
            ref.read(voiceProvider).say(tenSecondsCue);
          }
        },
        // The next exercise's clock waits for the rest, wherever it ends.
        onEndChanged: (endsAt) =>
            ref.read(dbProvider).movePendingExerciseTimers(endsAt),
      ),
    );
