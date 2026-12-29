import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/breathing/breathing.dart';
import '../../core/dates.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../activities/activity_sheet.dart' show activityKcal;

/// Guided breathing: pick a pattern and a length, then follow the circle —
/// it swells as you breathe in and shrinks as you breathe out, with a
/// buzz at each change so you can close your eyes. A session of a minute
/// or more is logged as an activity.
class BreathingScreen extends ConsumerStatefulWidget {
  const BreathingScreen({super.key});

  @override
  ConsumerState<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends ConsumerState<BreathingScreen>
    with SingleTickerProviderStateMixin {
  static const _minutes = [1, 3, 5, 10];

  var _pattern = BreathPattern.box;
  var _length = 3;

  /// Time breathed, pauses left out; null before Start.
  final _clock = Stopwatch();

  /// The time the circle shows. Each frame moves only this, so only the
  /// circle and the line under it redraw, not the whole screen.
  final _now = ValueNotifier<Duration>(Duration.zero);
  var _started = false;
  var _finished = false;
  late final Ticker _ticker = createTicker((_) => _tick());
  BreathStep? _lastStep;
  Duration _goal = Duration.zero;

  late final _sensors = ref.read(motionSensorsProvider);

  @override
  void initState() {
    super.initState();
    _sensors;
  }

  @override
  void dispose() {
    _ticker.dispose();
    _now.dispose();
    if (_started && !_finished) _sensors.keepScreenOn(false);
    super.dispose();
  }

  void _start() {
    _goal = sessionLength(_pattern, _length);
    _clock
      ..reset()
      ..start();
    _lastStep = null;
    setState(() {
      _started = true;
      _finished = false;
    });
    _ticker.start();
    _sensors.keepScreenOn(true);
  }

  void _tick() {
    if (_clock.elapsed >= _goal) {
      unawaited(_finish());
      return;
    }
    final step = breathPhaseAt(_pattern, _clock.elapsed).step;
    if (step != _lastStep) {
      if (_lastStep != null) HapticFeedback.mediumImpact();
      _lastStep = step;
    }
    _now.value = _clock.elapsed;
  }

  void _togglePause() {
    setState(() {
      if (_clock.isRunning) {
        _clock.stop();
        _ticker.stop();
      } else {
        _clock.start();
        _ticker.start();
      }
    });
  }

  Future<void> _finish() async {
    if (_finished) return;
    _clock.stop();
    if (_ticker.isActive) _ticker.stop();
    _sensors.keepScreenOn(false);
    HapticFeedback.heavyImpact();
    final minutes = (_clock.elapsed.inSeconds / 60).round();
    setState(() => _finished = true);
    if (minutes < 1) return;
    final weights = ref.read(weightHistoryProvider);
    await ref
        .read(dbProvider)
        .addActivity(
          ActivitiesCompanion.insert(
            startedAt: DateTime.now().subtract(_clock.elapsed),
            kind: ActivityKind.breathing,
            minutes: minutes,
            kcal: activityKcal(
              ActivityKind.breathing,
              minutes,
              weights.isEmpty ? 70000 : weights.first.value,
            ),
            note: Value(_pattern.label),
          ),
        );
  }

  void _reset() {
    _clock
      ..stop()
      ..reset();
    setState(() {
      _started = false;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Breathing')),
    body: !_started
        ? _setup(context)
        : _finished
        ? _done(context)
        : _session(context),
  );

  Widget _setup(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: [
        for (final p in BreathPattern.values)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SectionCard(
              onTap: () => setState(() => _pattern = p),
              child: Row(
                children: [
                  Icon(
                    p == _pattern
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    color: p == _pattern ? theme.accent : theme.muted,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${p.label}  ·  ${p.rhythm}',
                          key: Key('breath-${p.name}'),
                          style: theme.textTheme.titleMedium,
                        ),
                        Text(
                          p.description,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SectionLabel('How long'),
        Wrap(
          spacing: 8,
          children: [
            for (final m in _minutes)
              ChoiceChip(
                label: Text('$m min'),
                selected: m == _length,
                onSelected: (_) => setState(() => _length = m),
              ),
          ],
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          key: const Key('breath-start'),
          onPressed: _start,
          icon: const Icon(Icons.play_arrow_rounded),
          label: const Text('Start'),
        ),
        const SizedBox(height: 16),
        Text(
          'Breathe through your nose if you can, and let your belly rise. '
          'Feeling dizzy? Stop and breathe normally.',
          style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
        ),
      ],
    );
  }

  Widget _session(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              _pattern.label,
              style: theme.textTheme.titleMedium?.copyWith(color: theme.muted),
            ),
            Expanded(
              child: Center(
                child: LayoutBuilder(
                  builder: (context, box) => ValueListenableBuilder(
                    valueListenable: _now,
                    builder: (context, now, _) {
                      final phase = breathPhaseAt(_pattern, now);
                      final max = box.biggest.shortestSide * 0.9;
                      final size = max * (0.35 + 0.65 * phase.fill);
                      return SizedBox.square(
                        dimension: max,
                        child: Center(
                          child: Container(
                            key: const Key('breath-circle'),
                            width: size,
                            height: size,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  theme.accentOnWhite.withValues(alpha: 0.85),
                                  theme.accentOnWhite.withValues(alpha: 0.35),
                                ],
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  phase.step.label,
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${phase.secondsLeft}',
                                  style: theme.textTheme.displaySmall?.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            ValueListenableBuilder(
              valueListenable: _now,
              builder: (context, now, _) {
                final left = _goal - now;
                return Text(
                  '${formatClock(left.isNegative ? Duration.zero : left)} left'
                  ' · ${breathPhaseAt(_pattern, now).breaths} breaths',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.muted,
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    key: const Key('breath-pause'),
                    onPressed: _togglePause,
                    child: Text(_clock.isRunning ? 'Pause' : 'Carry on'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    key: const Key('breath-stop'),
                    onPressed: _finish,
                    child: const Text('Finish'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _done(BuildContext context) {
    final theme = Theme.of(context);
    final minutes = (_clock.elapsed.inSeconds / 60).round();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.self_improvement, size: 64, color: theme.accent),
            const SizedBox(height: 16),
            Text('Well breathed', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              minutes >= 1
                  ? '${formatDuration(_clock.elapsed)} of ${_pattern.label}, '
                        "logged in today's activities."
                  : 'Under a minute, so nothing was logged.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
            ),
            const SizedBox(height: 24),
            FilledButton(
              key: const Key('breath-again'),
              onPressed: _reset,
              child: const Text('Breathe again'),
            ),
          ],
        ),
      ),
    );
  }
}
