import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/dates.dart';
import '../../core/sleep/auto_sleep.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';

/// `7 h 30 m`.
String formatSleep(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes % 60;
  return m == 0 ? '$h h' : '$h h ${m.toString().padLeft(2, '0')} m';
}

Duration sleepLength(SleepLogRow s) => s.wokeAt.difference(s.sleptAt);

/// Last night's sleep and the week's average on a night-sky card, with
/// whether tonight tracks itself — and a button to turn it on if not.
class SleepCard extends ConsumerWidget {
  const SleepCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final today = ref.watch(todayProvider);
    final nights = ref.watch(recentSleepProvider).valueOrNull ?? const [];
    final auto = ref.watch(autoSleepProvider);
    final tracking = ref.watch(sleepTrackingProvider).valueOrNull;
    final lastNight = nights
        .where((s) => isSameDay(s.wokeAt, today))
        .firstOrNull;
    final week = [
      for (final s in nights)
        if (!s.wokeAt.isBefore(today.subtract(const Duration(days: 6)))) s,
    ];
    final average = week.isEmpty
        ? null
        : Duration(
            minutes:
                week.fold(0, (sum, s) => sum + sleepLength(s).inMinutes) ~/
                week.length,
          );
    const white = Colors.white;
    final soft = white.withValues(alpha: 0.72);
    final radius = BorderRadius.circular(AppLook.of(context).cardRadius);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E1B4B), Color(0xFF312E81), Color(0xFF4C1D95)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF312E81).withValues(alpha: 0.35),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => showSleepSheet(context),
          child: Stack(
            children: [
              // A few stars.
              for (final (x, y, r) in const [
                (0.62, 0.18, 1.6),
                (0.74, 0.42, 1.1),
                (0.86, 0.14, 2.0),
                (0.92, 0.55, 1.2),
                (0.55, 0.62, 0.9),
              ])
                Positioned.fill(
                  child: Align(
                    alignment: Alignment(x * 2 - 1, y * 2 - 1),
                    child: Container(
                      width: r * 2,
                      height: r * 2,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: white.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.nightlight_round, color: white),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Sleep',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: white,
                            ),
                          ),
                        ),
                        if (lastNight?.auto ?? false)
                          _Pill(text: 'Auto', color: white),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lastNight == null
                                    ? 'How did you sleep?'
                                    : formatSleep(sleepLength(lastNight)),
                                style:
                                    (lastNight == null
                                            ? theme.textTheme.titleLarge
                                            : theme.textTheme.headlineMedium)
                                        ?.copyWith(
                                          color: white,
                                          fontWeight: FontWeight.w800,
                                        ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                [
                                  if (lastNight != null)
                                    'Last night · '
                                        '${DateFormat('h:mm a').format(lastNight.sleptAt)}'
                                        ' – '
                                        '${DateFormat('h:mm a').format(lastNight.wokeAt)}',
                                  if (average != null)
                                    '${formatSleep(average)} average this week',
                                  if (lastNight == null && average == null)
                                    'Log last night to see your sleep over time',
                                ].join('\n'),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: soft,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (lastNight == null)
                          FilledButton.tonal(
                            style: FilledButton.styleFrom(
                              backgroundColor: white.withValues(alpha: 0.18),
                              foregroundColor: white,
                              minimumSize: const Size(64, 40),
                            ),
                            onPressed: () => showSleepSheet(context),
                            child: const Text('Log'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Always here, so tracking can be turned on or off at
                    // any time, not just the first time (also Settings →
                    // Sleep).
                    Row(
                      key: const Key('sleep-tracking-row'),
                      children: [
                        Icon(Icons.auto_awesome, size: 16, color: soft),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            !auto
                                ? 'Sleep tracking is off'
                                : tracking == null || tracking.works
                                ? 'Tracks itself: lock your phone at bedtime, '
                                      'unlock it when you wake.'
                                : 'Needs usage access to track itself',
                            key: Key(
                              auto && (tracking?.works ?? true)
                                  ? 'sleep-tracking-on'
                                  : 'sleep-tracking-off',
                            ),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: soft,
                            ),
                          ),
                        ),
                        Switch(
                          key: const Key('sleep-auto-switch'),
                          value: auto,
                          activeThumbColor: white,
                          onChanged: (on) => setAutoSleep(ref, on),
                        ),
                      ],
                    ),
                    if (auto && tracking != null && !tracking.works)
                      OutlinedButton.icon(
                        key: const Key('sleep-tracking-turn-on'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: white,
                          side: BorderSide(color: white.withValues(alpha: 0.5)),
                          minimumSize: const Size(64, 40),
                        ),
                        onPressed: () =>
                            ref.read(screenBreaksProvider).openUsageAccess(),
                        icon: const Icon(Icons.auto_awesome, size: 18),
                        label: const Text('Track sleep automatically'),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.16),
      borderRadius: BorderRadius.circular(999),
    ),
    child: Text(
      text,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
        color: color,
        fontWeight: FontWeight.w700,
      ),
    ),
  );
}

/// Logs a night, and lists the last two weeks (long-press to delete).
Future<void> showSleepSheet(BuildContext context) => showModalBottomSheet(
  useRootNavigator: true,
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) => const _SleepSheet(),
);

class _SleepSheet extends ConsumerStatefulWidget {
  const _SleepSheet();

  @override
  ConsumerState<_SleepSheet> createState() => _SleepSheetState();
}

class _SleepSheetState extends ConsumerState<_SleepSheet> {
  var _bed = const TimeOfDay(hour: 23, minute: 0);
  var _wake = const TimeOfDay(hour: 7, minute: 0);
  int? _quality;

  /// Woke this morning; slept the evening before unless bedtime was after
  /// midnight (earlier on the clock than waking).
  (DateTime, DateTime) _times() {
    final today = ref.read(todayProvider);
    final woke = DateTime(
      today.year,
      today.month,
      today.day,
      _wake.hour,
      _wake.minute,
    );
    var slept = DateTime(
      today.year,
      today.month,
      today.day,
      _bed.hour,
      _bed.minute,
    );
    if (!slept.isBefore(woke)) slept = slept.subtract(const Duration(days: 1));
    return (slept, woke);
  }

  Future<void> _pick(bool bed) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: bed ? _bed : _wake,
    );
    if (picked != null) setState(() => bed ? _bed = picked : _wake = picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final nights = ref.watch(recentSleepProvider).valueOrNull ?? const [];
    final (slept, woke) = _times();
    final db = ref.read(dbProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Last night', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pick(true),
                  icon: const Icon(Icons.bedtime_outlined),
                  label: Text('Slept ${_bed.format(context)}'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _pick(false),
                  icon: const Icon(Icons.wb_sunny_outlined),
                  label: Text('Woke ${_wake.format(context)}'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            formatSleep(woke.difference(slept)),
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          Text('How was it?', style: theme.textTheme.labelLarge),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: [
              for (final (i, label) in [
                'Poor',
                'Fair',
                'OK',
                'Good',
                'Great',
              ].indexed)
                ChoiceChip(
                  label: Text(label),
                  selected: _quality == i + 1,
                  onSelected: (on) =>
                      setState(() => _quality = on ? i + 1 : null),
                ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () async {
              await db.addSleep(
                sleptAt: slept,
                wokeAt: woke,
                quality: _quality,
              );
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
          if (nights.isNotEmpty) ...[
            const SectionLabel('Recent nights'),
            for (final s in nights)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(formatSleep(sleepLength(s))),
                subtitle: Text(
                  '${DateFormat('EEE d MMM').format(s.wokeAt)} · '
                  '${DateFormat('h:mm a').format(s.sleptAt)} – '
                  '${DateFormat('h:mm a').format(s.wokeAt)}'
                  '${s.quality == null ? '' : ' · ${['Poor', 'Fair', 'OK', 'Good', 'Great'][s.quality! - 1]}'}'
                  '${s.auto ? ' · tracked automatically' : ''}',
                ),
                trailing: IconButton(
                  tooltip: 'Delete',
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    final undo = await db.deleteSleepUndoable(s);
                    showUndo(messenger, 'Night deleted', undo);
                  },
                  icon: const Icon(Icons.delete_outline),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
