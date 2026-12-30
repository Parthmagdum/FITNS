import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/conectr/book_trips.dart' show clearFound;
import '../../core/dates.dart';
import '../../core/theme/app_theme.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../activities/activity_sheet.dart' show activityKcal;
import '../moments/moments.dart';
import '../../core/energy.dart';

/// Freestyle: no plan, no sets — start the clock, move however you like
/// (shadow boxing, a dance, a stretch, a game in the park), and stop. The
/// time is logged as an activity, with its calories, and can be kept as a
/// moment.
class FreestyleScreen extends ConsumerStatefulWidget {
  const FreestyleScreen({super.key, @visibleForTesting this.clock});

  /// Stands in for the stopwatch in tests.
  final Stopwatch? clock;

  @override
  ConsumerState<FreestyleScreen> createState() => _FreestyleScreenState();
}

class _FreestyleScreenState extends ConsumerState<FreestyleScreen> {
  static const _ideas = [
    'Shadow boxing',
    'Dance',
    'Stretching',
    'Animal flow',
    'Skipping',
    'Calisthenics',
  ];

  final _what = TextEditingController();
  late final _clock = widget.clock ?? Stopwatch();
  Timer? _timer;

  /// Ticks once a second while the clock runs; only the clock listens.
  final _now = ValueNotifier<Duration>(Duration.zero);
  DateTime? _startedAt;

  /// Saved: ([minutes], [kcal]); null until Finish.
  ({int minutes, int kcal})? _saved;

  @override
  void dispose() {
    _timer?.cancel();
    _now.dispose();
    _what.dispose();
    super.dispose();
  }

  String get _title {
    final t = _what.text.trim();
    return t.isEmpty ? 'Freestyle' : t;
  }

  void _toggle() {
    HapticFeedback.selectionClick();
    setState(() {
      if (_clock.isRunning) {
        _clock.stop();
        _timer?.cancel();
      } else {
        _startedAt ??= DateTime.now();
        _clock.start();
        _timer = Timer.periodic(
          const Duration(seconds: 1),
          (_) => _now.value = _clock.elapsed,
        );
      }
    });
  }

  Future<void> _finish() async {
    _clock.stop();
    _timer?.cancel();
    final minutes = (_clock.elapsed.inSeconds / 60).round();
    if (minutes < 1) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Under a minute: keep going a little longer.'),
          ),
        );
      setState(() {});
      return;
    }
    final weights = ref.read(weightHistoryProvider);
    final kcal = activityKcal(
      ActivityKind.freestyle,
      minutes,
      weights.isEmpty ? 70000 : weights.first.value,
    );
    final db = ref.read(dbProvider);
    final began = _startedAt ?? DateTime.now();
    final note = _what.text.trim();
    await db.transaction(() async {
      await clearFound(db, began, began.add(Duration(minutes: minutes)));
      await db.addActivity(
        ActivitiesCompanion.insert(
          startedAt: began,
          kind: ActivityKind.freestyle,
          minutes: minutes,
          kcal: kcal,
          note: Value(note.isEmpty ? null : note),
        ),
      );
    });
    HapticFeedback.heavyImpact();
    if (mounted) setState(() => _saved = (minutes: minutes, kcal: kcal));
  }

  void _again() {
    _clock.reset();
    setState(() {
      _startedAt = null;
      _saved = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final saved = _saved;
    final running = _clock.isRunning;
    final begun = _startedAt != null;
    return Scaffold(
      appBar: AppBar(title: const Text('Freestyle')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            if (saved == null) ...[
              Text(
                'No plan, no sets. Start the clock and move however you '
                'like; FITNS logs the time and calories when you finish.',
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
              ),
              const SizedBox(height: 16),
              TextField(
                key: const Key('freestyle-what'),
                controller: _what,
                maxLength: 60,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'What are you doing? (optional)',
                ),
                onChanged: (_) => setState(() {}),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final idea in _ideas)
                    ActionChip(
                      label: Text(idea),
                      onPressed: () => setState(() => _what.text = idea),
                    ),
                ],
              ),
              const SizedBox(height: 40),
              Center(
                child: ValueListenableBuilder(
                  valueListenable: _now,
                  builder: (context, _, _) => Text(
                    formatClock(_clock.elapsed),
                    key: const Key('freestyle-clock'),
                    style: theme.textTheme.displayLarge?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      key: const Key('freestyle-toggle'),
                      onPressed: _toggle,
                      icon: Icon(
                        running
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
                      label: Text(
                        running
                            ? 'Pause'
                            : begun
                            ? 'Carry on'
                            : 'Start',
                      ),
                    ),
                  ),
                  if (begun) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        key: const Key('freestyle-finish'),
                        onPressed: _finish,
                        icon: const Icon(Icons.flag_outlined),
                        label: const Text('Finish'),
                      ),
                    ),
                  ],
                ],
              ),
            ] else ...[
              const SizedBox(height: 32),
              Icon(Icons.bolt, size: 64, color: theme.accent),
              const SizedBox(height: 12),
              Text(
                _title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
              Text(
                '${saved.minutes} min · ${inEnergy(saved.kcal)} $energyName, logged in '
                "today's activities.",
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
              ),
              const SizedBox(height: 24),
              CaptureMomentButton(
                title: _title,
                detail:
                    '${saved.minutes} min · ${inEnergy(saved.kcal)} $energyName',
              ),
              const SizedBox(height: 8),
              TextButton(
                key: const Key('freestyle-again'),
                onPressed: _again,
                child: const Text('Start another'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
