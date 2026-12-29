import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/cycling/ride_math.dart' show formatRideDistance;
import '../../core/quick_log/apply_quick_log.dart';
import '../../core/quick_log/quick_log.dart';
import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../activities/activity_sheet.dart' show activityIcon, activityKcal;
import '../food/food_picker_screen.dart' show FoodPicture;
import '../food/nutrition.dart';
import '../sleep/sleep_card.dart' show formatSleep;
import 'coach_hero.dart' show openFoodLog;

/// The way into [showQuickLogSheet]: looks like the field it opens.
class QuickLogField extends StatelessWidget {
  const QuickLogField({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(AppLook.of(context).controlRadius);
    return Material(
      color: theme.track,
      borderRadius: radius,
      child: InkWell(
        key: const Key('quick-log'),
        borderRadius: radius,
        onTap: () => showQuickLogSheet(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(Icons.edit_outlined, size: 20, color: theme.muted),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Log anything, like “2 roti, dal”',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Type what you ate, drank or did in one line; FITNS shows how it reads
/// it while you type, then logs it all in one tap.
Future<void> showQuickLogSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      useRootNavigator: true,
      context: context,
      isScrollControlled: true,
      builder: (_) => const _QuickLogSheet(),
    );

class _QuickLogSheet extends ConsumerStatefulWidget {
  const _QuickLogSheet();

  @override
  ConsumerState<_QuickLogSheet> createState() => _QuickLogSheetState();
}

class _QuickLogSheetState extends ConsumerState<_QuickLogSheet> {
  static const _examples = [
    '2 eggs and toast',
    'dal, rice, 2 roti',
    '500 ml water',
    'slept 7h',
    'ran 5 km',
  ];

  final _text = TextEditingController();
  var _saving = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  List<QuickEntry> _entries(List<FoodRow> foods) => parseQuickLog(
    _text.text,
    saved: [
      for (final f in foods)
        (name: f.name, serving: f.servingLabel, savedId: f.id, kcal: f.kcal),
    ],
  );

  Future<void> _log(List<QuickEntry> entries, Meal meal) async {
    if (_saving) return;
    setState(() => _saving = true);
    HapticFeedback.mediumImpact();
    final messenger = ScaffoldMessenger.of(context);
    final weight = ref.read(weightHistoryProvider).firstOrNull?.value ?? 70000;
    final done = await logQuickEntries(
      ref.read(dbProvider),
      entries,
      now: ref.read(clockProvider)(),
      meal: meal,
      estimateKcal: (kind, minutes) => activityKcal(kind, minutes, weight),
    );
    if (mounted) Navigator.pop(context);
    final skipped = done.sleepSkipped ? 'Last night is already logged' : null;
    if (done.count == 0) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(skipped ?? 'Nothing logged')));
      return;
    }
    showUndo(
      messenger,
      [
        done.count == 1 ? 'Logged' : 'Logged ${done.count} things',
        ?skipped,
      ].join('. '),
      done.undo,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final foods = ref.watch(foodsProvider).valueOrNull ?? const [];
    final entries = _entries(foods);
    final known = entries.where((e) => e is! QuickUnknown).length;
    final meal = mealIn(_text.text) ?? Meal.at(ref.watch(clockProvider)());
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Log anything', style: theme.textTheme.titleLarge),
              const SizedBox(height: 12),
              TextField(
                key: const Key('quick-log-text'),
                controller: _text,
                autofocus: true,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(
                  hintText: '2 roti, dal, 500 ml water, slept 7h',
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              if (entries.isEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final e in _examples)
                      ActionChip(
                        label: Text(e),
                        onPressed: () => setState(() {
                          _text.text = e;
                          _text.selection = TextSelection.collapsed(
                            offset: e.length,
                          );
                        }),
                      ),
                  ],
                ),
              for (final e in entries) _EntryRow(e, units: units, meal: meal),
              if (entries.length > known) ...[
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      openFoodLog(context, ref);
                    },
                    icon: const Icon(Icons.search),
                    label: const Text('Search the food list'),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              FilledButton(
                key: const Key('quick-log-save'),
                onPressed: known == 0 || _saving
                    ? null
                    : () => _log(entries, meal),
                child: Text(known <= 1 ? 'Log it' : 'Log $known things'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// `1 bowl`, `2 × roti (40 g)`.
String _servings(QuickFood e) {
  final serving = e.food.serving;
  if (e.servings == 1) return serving;
  final n = formatServings((e.servings * 100).round());
  return '$n × ${serving.startsWith('1 ') ? serving.substring(2) : serving}';
}

/// How one part of the line was read.
class _EntryRow extends StatelessWidget {
  const _EntryRow(this.entry, {required this.units, required this.meal});

  final QuickEntry entry;
  final UnitSystem units;
  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final e = entry;
    final (Widget lead, String title, String detail) = switch (e) {
      QuickFood() => (
        FoodPicture(e.food.name, size: 40),
        e.food.name,
        '${_servings(e)}, '
            '${formatKcal((e.food.kcal * e.servings).round())}, '
            '${meal.label.toLowerCase()}',
      ),
      QuickWater() => (
        const _Dot(Icons.water_drop_outlined),
        'Water',
        formatVolume(e.ml, units),
      ),
      QuickWeight() => (
        const _Dot(Icons.monitor_weight_outlined),
        'Weight',
        formatMass(e.grams, units),
      ),
      QuickSleep() => (
        const _Dot(Icons.bedtime_outlined),
        'Sleep',
        '${formatSleep(e.length)} last night',
      ),
      QuickActivity() => (
        _Dot(activityIcon(e.kind)),
        e.kind.label,
        [
          '${e.minutes} min',
          if (e.meters case final m?) formatRideDistance(m, units),
        ].join(', '),
      ),
      QuickUnknown() => (
        const _Dot(Icons.help_outline_rounded, quiet: true),
        e.said,
        'FITNS doesn\'t know this one, so it won\'t be logged',
      ),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          lead,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.titleMedium),
                Text(
                  detail,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot(this.icon, {this.quiet = false});

  final IconData icon;
  final bool quiet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: quiet ? theme.track : theme.accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 22, color: quiet ? theme.muted : theme.accent),
    );
  }
}
