import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'nutrition.dart';

/// Every day of the week, as the weekday bits repeats use (bit 0 Monday).
const everyDay = 0x7f;

const _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

/// "Every day", "Weekdays", "Weekends", or the days: "Mon, Wed, Fri".
String weekdaysLabel(int mask) => switch (mask & everyDay) {
  everyDay => 'Every day',
  0x1f => 'Weekdays',
  0x60 => 'Weekends',
  0 => 'Never',
  final m => [
    for (var d = 0; d < 7; d++)
      if (m & (1 << d) != 0) _dayNames[d],
  ].join(', '),
};

/// Asks which days. Null when cancelled; never an empty pick.
Future<int?> pickWeekdays(
  BuildContext context, {
  int initial = everyDay,
  String title = 'Repeat on',
}) => showDialog<int>(
  context: context,
  builder: (context) => _WeekdaysDialog(initial: initial, title: title),
);

class _WeekdaysDialog extends StatefulWidget {
  const _WeekdaysDialog({required this.initial, required this.title});

  final int initial;
  final String title;

  @override
  State<_WeekdaysDialog> createState() => _WeekdaysDialogState();
}

class _WeekdaysDialogState extends State<_WeekdaysDialog> {
  late var _mask = widget.initial & everyDay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var d = 0; d < 7; d++)
                FilterChip(
                  key: Key('weekday-$d'),
                  label: Text(_dayNames[d]),
                  selected: _mask & (1 << d) != 0,
                  onSelected: (on) => setState(
                    () => _mask = on ? _mask | (1 << d) : _mask & ~(1 << d),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'It goes in by itself on those days, the first time FITNS is '
            'opened. Delete it that day if you skip it.',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          key: const Key('weekdays-ok'),
          onPressed: _mask == 0 ? null : () => Navigator.pop(context, _mask),
          child: const Text('Repeat'),
        ),
      ],
    );
  }
}

/// On the Food page, once something repeats: what goes in by itself, and
/// a way to change or stop it.
class RepeatFoodsCard extends ConsumerWidget {
  const RepeatFoodsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repeats =
        ref.watch(repeatFoodsProvider).valueOrNull ?? const <RepeatFoodRow>[];
    if (repeats.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SectionCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          key: const Key('repeat-foods-card'),
          contentPadding: const EdgeInsets.fromLTRB(16, 6, 12, 6),
          leading: CircleAvatar(
            backgroundColor: theme.accent.withValues(alpha: 0.15),
            child: Icon(Icons.repeat_rounded, color: theme.accent),
          ),
          title: Text(
            repeats.length == 1
                ? '1 food repeats by itself'
                : '${repeats.length} foods repeat by themselves',
          ),
          subtitle: Text(
            repeats.map((r) => r.name).join(', '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => showModalBottomSheet<void>(
            context: context,
            useRootNavigator: true,
            showDragHandle: true,
            isScrollControlled: true,
            builder: (_) => const _RepeatsSheet(),
          ),
        ),
      ),
    );
  }
}

class _RepeatsSheet extends ConsumerWidget {
  const _RepeatsSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final repeats =
        ref.watch(repeatFoodsProvider).valueOrNull ?? const <RepeatFoodRow>[];
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text('Repeating foods', style: theme.textTheme.titleLarge),
          ),
          if (repeats.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text('Nothing repeats now.'),
            ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final r in repeats)
                  ListTile(
                    title: Text(r.name),
                    subtitle: Text(
                      '${r.meal.label} · ${weekdaysLabel(r.weekdays)} · '
                      '${formatKcal(r.kcal)}',
                    ),
                    onTap: () async {
                      final mask = await pickWeekdays(
                        context,
                        initial: r.weekdays,
                      );
                      if (mask != null) {
                        await ref
                            .read(dbProvider)
                            .setRepeatWeekdays(r.id, mask);
                      }
                    },
                    trailing: IconButton(
                      tooltip: 'Stop repeating',
                      icon: const Icon(Icons.close),
                      onPressed: () async {
                        final db = ref.read(dbProvider);
                        final messenger = ScaffoldMessenger.of(context);
                        await db.deleteRepeatFood(r.id);
                        showUndo(
                          messenger,
                          '${r.name} stops repeating',
                          () => db.restoreRepeatFood(r),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
