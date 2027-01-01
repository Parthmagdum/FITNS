import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/dates.dart';
import '../../core/habits.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/providers.dart';
import '../sleep/sleep_card.dart';

/// A habit to score: its name, icon, the days it was done, how often it's
/// meant to be.
typedef Habit = ({
  String name,
  IconData icon,
  Set<String> days,
  double timesPerDay,
  String often,
});

/// The everyday habits, scored like Loop: how strong each has become, not
/// just the streak. A missed day dents it; weeks of misses wear it away.
class HabitStrengthCard extends ConsumerWidget {
  const HabitStrengthCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final settings = ref.watch(settingsProvider).valueOrNull;
    final history = ref.watch(workoutHistoryProvider).valueOrNull ?? const [];
    final steps = ref.watch(stepHistoryProvider).valueOrNull ?? const {};
    final nutrition =
        ref.watch(allDailyNutritionProvider).valueOrNull ?? const {};
    final sleep = ref.watch(allSleepProvider).valueOrNull ?? const [];
    final water = ref.watch(waterByDayProvider).valueOrNull ?? const {};
    final stepGoal = settings?.dailyStepGoal ?? 8000;
    final waterGoal = settings?.waterGoalMl ?? 2000;
    final protein = settings?.proteinGoalG;
    final perWeek = (settings?.trainingDaysPerWeek ?? 3).clamp(1, 7);

    final habits = <Habit>[
      (
        name: 'Training',
        icon: Icons.fitness_center,
        days: {for (final h in history) dayKey(h.workout.startedAt)},
        timesPerDay: perWeek / 7,
        often: '$perWeek× a week',
      ),
      (
        name: 'Step goal',
        icon: Icons.directions_walk,
        days: {
          for (final e in steps.entries)
            if (e.value >= stepGoal) e.key,
        },
        timesPerDay: 1,
        often: 'every day',
      ),
      (
        name: 'Food logged',
        icon: Icons.restaurant,
        days: nutrition.keys.toSet(),
        timesPerDay: 1,
        often: 'every day',
      ),
      (
        name: '7 h of sleep',
        icon: Icons.bedtime,
        days: {
          for (final s in sleep)
            if (sleepLength(s) >= const Duration(hours: 7)) dayKey(s.wokeAt),
        },
        timesPerDay: 1,
        often: 'every night',
      ),
      (
        name: 'Water goal',
        icon: Icons.water_drop,
        days: {
          for (final e in water.entries)
            if (e.value >= waterGoal) e.key,
        },
        timesPerDay: 1,
        often: 'every day',
      ),
      if (protein != null)
        (
          name: 'Protein goal',
          icon: Icons.egg_alt,
          days: {
            for (final e in nutrition.entries)
              if (e.value.proteinTenths >= protein * 10) e.key,
          },
          timesPerDay: 1,
          often: 'every day',
        ),
    ].where((h) => h.days.isNotEmpty).toList();
    if (habits.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionLabel('Habit strength'),
        SectionCard(
          key: const Key('habit-strength'),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            children: [
              for (final h in habits)
                _HabitRow(
                  habit: h,
                  score: habitStrength(
                    h.days,
                    today,
                    timesPerDay: h.timesPerDay,
                  ),
                ),
              Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 4),
                child: Text(
                  'Grows each day you keep it, fades slowly when you miss — '
                  'one off day never wipes out months.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).muted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HabitRow extends StatelessWidget {
  const _HabitRow({required this.habit, required this.score});

  final Habit habit;
  final HabitScore score;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pct = (score.strength * 100).round();
    final change = ((score.strength - score.monthAgo) * 100).round();
    final color = Color.lerp(
      theme.colorScheme.error,
      const Color(0xFF22C55E),
      score.strength,
    )!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              alignment: Alignment.center,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(end: score.strength),
                  duration: const Duration(milliseconds: 700),
                  curve: Curves.easeOutCubic,
                  builder: (_, v, _) => CircularProgressIndicator(
                    value: v,
                    strokeWidth: 4,
                    color: color,
                    backgroundColor: theme.track,
                  ),
                ),
                Icon(habit.icon, size: 18, color: color),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(habit.name, style: theme.textTheme.titleSmall),
                Text(
                  '${habit.often} · '
                  '${change == 0 ? 'steady' : '${change > 0 ? '+' : ''}$change% this month'}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 64,
            height: 24,
            child: CustomPaint(painter: _Spark(score.weekly, color: color)),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 44,
            child: Text(
              '$pct%',
              textAlign: TextAlign.end,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Spark extends CustomPainter {
  _Spark(this.values, {required this.color});

  final List<double> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;
    final path = Path();
    for (final (i, v) in values.indexed) {
      final o = Offset(
        size.width * i / (values.length - 1),
        size.height * (1 - v.clamp(0, 1)),
      );
      i == 0 ? path.moveTo(o.dx, o.dy) : path.lineTo(o.dx, o.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_Spark old) => old.values != values || old.color != color;
}
