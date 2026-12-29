import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/fasting/fasting.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'fasting_card.dart';

/// Everything about fasting: the timer, moving its start ("I stopped eating
/// at 8"), how the fasts have gone, and each one before.
class FastingScreen extends ConsumerWidget {
  const FastingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final fast = ref.watch(activeFastProvider);
    final fasts = ref.watch(fastsProvider).valueOrNull ?? const <FastRow>[];
    final today = ref.watch(todayProvider);
    final past = [
      for (final f in fasts)
        (start: f.startedAt, end: f.endedAt, goalHours: f.goalHours),
    ];
    final recent = past.take(7).toList();
    final average = recent.isEmpty
        ? null
        : Duration(
            minutes:
                recent.fold(
                  0,
                  (s, f) => s + f.end.difference(f.start).inMinutes,
                ) ~/
                recent.length,
          );
    final longest = past.isEmpty
        ? null
        : past
              .map((f) => f.end.difference(f.start))
              .reduce((a, b) => a > b ? a : b);

    return AppPage(
      title: 'Fasting',
      children: [
        const FastingCard(),
        if (fast != null)
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              key: const Key('fast-move-start'),
              onPressed: () => _moveStart(context, ref, fast.start),
              icon: const Icon(Icons.edit_calendar_outlined),
              label: Text(
                'Started ${DateFormat('EEE h:mm a').format(fast.start)} · change',
              ),
            ),
          ),
        if (past.isNotEmpty) ...[
          const SectionLabel('How it’s going'),
          SectionCard(
            child: Row(
              children: [
                Expanded(
                  child: StatTile(
                    label: 'Streak',
                    value: '${fastStreak(past, today)} days',
                  ),
                ),
                Expanded(
                  child: StatTile(
                    label: 'Average',
                    value: formatFastTime(average!),
                  ),
                ),
                Expanded(
                  child: StatTile(
                    label: 'Longest',
                    value: formatFastTime(longest!),
                  ),
                ),
              ],
            ),
          ),
          const SectionLabel('Past fasts'),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [for (final f in fasts.take(30)) _FastTile(fast: f)],
            ),
          ),
        ] else
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 16, 4, 0),
            child: Text(
              'Start a fast, and when you eat again tap End. FITNS keeps '
              'each one here, sends a notification when the hours are '
              'done, and counts days in a row you reach your goal.',
              style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
            ),
          ),
      ],
    );
  }

  Future<void> _moveStart(
    BuildContext context,
    WidgetRef ref,
    DateTime start,
  ) async {
    final now = DateTime.now();
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(start),
      helpText: 'When did you last eat?',
    );
    if (time == null) return;
    var at = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    // A time later than now was last night's.
    if (at.isAfter(now)) at = at.subtract(const Duration(days: 1));
    await ref.read(dbProvider).moveFastStart(at);
  }
}

class _FastTile extends ConsumerWidget {
  const _FastTile({required this.fast});

  final FastRow fast;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final length = fast.endedAt.difference(fast.startedAt);
    final reached = fastReachedGoal((
      start: fast.startedAt,
      end: fast.endedAt,
      goalHours: fast.goalHours,
    ));
    return ListTile(
      leading: Icon(
        reached ? Icons.check_circle : Icons.timelapse,
        color: reached ? theme.accent : theme.muted,
      ),
      title: Text(formatFastTime(length)),
      subtitle: Text(
        '${DateFormat('EEE d MMM, h:mm a').format(fast.startedAt)} · goal '
        '${fastLabel(fast.goalHours)}',
      ),
      trailing: IconButton(
        tooltip: 'Delete',
        icon: const Icon(Icons.delete_outline),
        onPressed: () async {
          final db = ref.read(dbProvider);
          final messenger = ScaffoldMessenger.of(context);
          await db.deleteFast(fast.id);
          showUndo(messenger, 'Fast deleted', () => db.restoreFast(fast));
        },
      ),
    );
  }
}
