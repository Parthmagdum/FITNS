import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/fasting/fasting.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/providers.dart';

/// The fasting timer: while fasting, the time gone round a ring, what's left
/// and an End button; otherwise a Start button. Tapping opens the Fasting
/// page. [onlyWhileFasting] hides it when there's no fast — Today shows it
/// only then, the Food page always.
class FastingCard extends ConsumerWidget {
  const FastingCard({super.key, this.onlyWhileFasting = false});

  final bool onlyWhileFasting;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fast = ref.watch(activeFastProvider);
    if (fast == null && onlyWhileFasting) return const SizedBox.shrink();
    final theme = Theme.of(context);
    if (fast == null) {
      final last = ref.watch(fastsProvider).valueOrNull?.firstOrNull;
      return SectionCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          key: const Key('fasting-card'),
          contentPadding: const EdgeInsets.fromLTRB(16, 6, 12, 6),
          leading: CircleAvatar(
            backgroundColor: theme.accent.withValues(alpha: 0.15),
            child: Icon(Icons.hourglass_empty_rounded, color: theme.accent),
          ),
          title: const Text('Fasting timer'),
          subtitle: Text(
            last == null
                ? 'Track a 16:8 or any fast. FITNS tells you when it’s done.'
                : 'Last fast: '
                      '${formatFastTime(last.endedAt.difference(last.startedAt))}'
                      ' · ${DateFormat('EEE d MMM').format(last.endedAt)}',
          ),
          trailing: FilledButton.tonal(
            key: const Key('fast-start'),
            onPressed: () => startFastFlow(context, ref),
            child: const Text('Start'),
          ),
          onTap: () => context.push('/fasting'),
        ),
      );
    }
    return SectionCard(
      onTap: () => context.push('/fasting'),
      child: TickerBuilder(
        builder: (context, now) => Row(
          children: [
            SizedBox.square(
              dimension: 72,
              child: CustomPaint(
                painter: _Ring(
                  fraction: fastFraction(fast.start, fast.hours, now),
                  color: theme.accent,
                  track: theme.track,
                ),
                child: Center(
                  child: Text(
                    fastLabel(fast.hours),
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Fasting',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.muted,
                    ),
                  ),
                  Text(
                    formatFastTime(now.difference(fast.start)),
                    key: const Key('fast-elapsed'),
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  Text(
                    '${fastStatus(fast.start, fast.hours, now)} · ends '
                    '${DateFormat('h:mm a').format(fastEnd(fast.start, fast.hours))}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.muted,
                    ),
                  ),
                ],
              ),
            ),
            FilledButton.tonal(
              key: const Key('fast-end'),
              onPressed: () => endFastWithUndo(context, ref),
              child: const Text('End'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Asks how long, and starts the fast. The first time, a word of care: not
/// everyone should fast.
Future<void> startFastFlow(BuildContext context, WidgetRef ref) async {
  final db = ref.read(dbProvider);
  final settings = await db.getSettings();
  if (!context.mounted) return;
  final first = (ref.read(fastsProvider).valueOrNull ?? const []).isEmpty;
  final hours = await showModalBottomSheet<int>(
    context: context,
    useRootNavigator: true,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) =>
        _FastLengthSheet(initial: settings.fastHours, showCare: first),
  );
  if (hours == null) return;
  await db.startFast(hours: hours);
}

/// Ends the fast running now, with Undo to carry on.
Future<void> endFastWithUndo(BuildContext context, WidgetRef ref) async {
  final db = ref.read(dbProvider);
  final messenger = ScaffoldMessenger.of(context);
  final id = await db.endFast();
  if (id == null) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Fast cancelled')));
    return;
  }
  final fasts = await db.watchFasts().first;
  final kept = fasts.where((f) => f.id == id).firstOrNull;
  if (kept == null) return;
  showUndo(
    messenger,
    'Fast saved · ${formatFastTime(kept.endedAt.difference(kept.startedAt))}',
    () => db.resumeFast(kept),
  );
}

class _FastLengthSheet extends StatefulWidget {
  const _FastLengthSheet({required this.initial, required this.showCare});

  final int initial;
  final bool showCare;

  @override
  State<_FastLengthSheet> createState() => _FastLengthSheetState();
}

class _FastLengthSheetState extends State<_FastLengthSheet> {
  late var _hours = fastPresets.contains(widget.initial) ? widget.initial : 16;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Start a fast', style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Hours without food, then eat within the rest of the day.',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final h in fastPresets)
                  ChoiceChip(
                    key: Key('fast-$h'),
                    label: Text(fastLabel(h)),
                    selected: _hours == h,
                    onSelected: (_) => setState(() => _hours = h),
                  ),
              ],
            ),
            if (widget.showCare) ...[
              const SizedBox(height: 16),
              Text(
                'Skip fasting if you’re pregnant or breastfeeding, diabetic, '
                'underweight, or have had an eating disorder — and ask a '
                'doctor if you take medicine with food.',
                style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              key: const Key('fast-go'),
              onPressed: () => Navigator.pop(context, _hours),
              child: Text('Start ${fastLabel(_hours)} fast'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Ring extends CustomPainter {
  _Ring({required this.fraction, required this.color, required this.track});

  final double fraction;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final stroke = size.shortestSide * 0.11;
    final inner = rect.deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(inner, 0, math.pi * 2, false, paint..color = track);
    if (fraction > 0) {
      canvas.drawArc(
        inner,
        -math.pi / 2,
        math.pi * 2 * fraction,
        false,
        paint..color = color,
      );
    }
  }

  @override
  bool shouldRepaint(_Ring old) =>
      old.fraction != fraction || old.color != color || old.track != track;
}
