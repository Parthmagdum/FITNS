import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../core/widgets/app_page.dart';
import '../../data/providers.dart';
import '../body/body_log_sheet.dart';
import '../body/body_screen.dart';
import '../coach/coach_data.dart';
import '../coach/coach_hero.dart';
import '../coach/quick_log_sheet.dart';
import '../coach/todays_workout.dart';
import '../coach/waiting_cards.dart';
import '../cycling/cycling_screen.dart';
import '../fasting/fasting_card.dart';
import '../food/calories_card.dart';
import '../food/water_card.dart';
import '../plan/check_in_card.dart';
import '../plan/cycle_card.dart';
import '../plan/goal_card.dart';
import '../sleep/sleep_card.dart';
import '../steps/steps_card.dart';
import '../music/music_sheet.dart';
import '../workouts/workout_actions.dart';
import '../workouts/workout_art.dart';
import '../workouts/workouts_screen.dart';
import 'burn_card.dart';
import 'found_card.dart';
import 'glance.dart';

/// The home screen, in the order the day needs it: what wants an answer,
/// the coach's one suggestion, a line to log anything, the day's numbers,
/// a workout to start, then every part of the day in full.
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final today = ref.watch(todayProvider);
    final hasWeight = ref.watch(weightHistoryProvider).isNotEmpty;

    return AppPage(
      art: 'assets/art/today.png',
      title: 'Today',
      actions: [
        // Burned / to burn, at a glance; the Workouts tab has it in full.
        const BurnPill(),
        const MusicButton(),
        IconButton(
          tooltip: 'Progress',
          onPressed: () => context.push('/progress'),
          icon: const Icon(Icons.insights),
        ),
        // One way into Settings; the tab bar has another.
        IconButton(
          key: const Key('today-settings'),
          tooltip: 'Settings',
          onPressed: () => context.push('/settings'),
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _greeting(ref.watch(clockProvider)().hour),
                style: theme.textTheme.headlineSmall,
              ),
              const SizedBox(height: 2),
              Text(
                DateFormat('EEEE, d MMMM').format(today),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.muted,
                ),
              ),
            ],
          ),
        ),
        // What an AI app suggested, or a backup: gone once answered.
        const WaitingCards(max: 3, padding: EdgeInsets.only(bottom: 12)),
        CoachHero(onTap: () => context.go('/coach')),
        const SizedBox(height: 12),
        const QuickLogField(),
        const SizedBox(height: 12),
        const _QuickActions(),
        const SizedBox(height: 16),
        // The whole day at a glance.
        const TodayGlance(),
        // Walks, runs and rides nobody had to log.
        const FoundCard(),
        const _WorkoutSection(),
        const SizedBox(height: 12),
        const FastingCard(onlyWhileFasting: true),
        if (ref.watch(activeFastProvider) != null) const SizedBox(height: 12),
        const CheckInCard(),
        const CycleCard(),
        const GoalCard(),
        const SizedBox(height: 12),
        const StepBatteryNotice(),
        const StepsCard(),
        const CyclingCard(),
        const SectionLabel('Food'),
        CaloriesCard(day: today, onTap: () => context.go('/food')),
        const SizedBox(height: 12),
        WaterCard(day: today),
        const SectionLabel('Sleep'),
        const SleepCard(),
        SectionLabel(
          'Body',
          trailing: hasWeight
              ? TextButton(
                  onPressed: () => context.go('/body'),
                  child: const Text('See all'),
                )
              : null,
        ),
        WeightCard(onTap: () => context.go('/body')),
      ],
    );
  }
}

String _greeting(int hour) => switch (hour) {
  < 5 => 'Up late? 🌙',
  < 12 => 'Good morning ☀️',
  < 17 => 'Good afternoon 👋',
  _ => 'Good evening 🌆',
};

/// The everyday things, one tap each, before anything else on Today.
class _QuickActions extends ConsumerWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeWorkoutProvider).valueOrNull;
    final presets = ref.watch(waterPresetsProvider);
    final water = presets.isEmpty ? 250 : presets.first;
    final units = ref.watch(unitsProvider);
    return Row(
      children: [
        _QuickAction(
          icon: active == null
              ? Icons.play_arrow_rounded
              : Icons.fitness_center,
          label: active == null ? 'Workout' : 'Continue',
          onTap: () => active == null
              ? startWorkout(context, ref)
              : context.push('/workout/${active.id}/log'),
        ),
        _QuickAction(
          icon: Icons.restaurant,
          label: 'Log food',
          onTap: () => openFoodLog(context, ref),
        ),
        _QuickAction(
          icon: Icons.water_drop_outlined,
          label: '+${formatVolume(water, units)}',
          onTap: () async {
            final db = ref.read(dbProvider);
            final messenger = ScaffoldMessenger.of(context);
            final id = await db.addWater(water);
            messenger
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text('Added ${formatVolume(water, units)} of water'),
                  action: SnackBarAction(
                    label: 'Undo',
                    onPressed: () => db.deleteWaterLog(id),
                  ),
                ),
              );
          },
        ),
        _QuickAction(
          icon: Icons.monitor_weight_outlined,
          label: 'Weigh in',
          onTap: () => showBodyLogSheet(context),
        ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Material(
          color: theme.accent.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: theme.accent),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The workout to do today, the user's own routines, and the last one done.
class _WorkoutSection extends ConsumerWidget {
  const _WorkoutSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // One at a time: the workout under way is the card on top.
    if (ref.watch(activeWorkoutProvider).valueOrNull != null) {
      return const SizedBox.shrink();
    }
    final routines = ref.watch(routinesProvider).valueOrNull ?? const [];
    final last = ref.watch(lastWorkoutProvider).valueOrNull;
    final units = ref.watch(unitsProvider);

    // Most recently done first, then the newest — so the user's own
    // routines come before the ready-made ones they've never started.
    final history = ref.watch(workoutHistoryProvider).valueOrNull ?? const [];
    final lastDone = <int, DateTime>{};
    for (final h in history) {
      final id = h.workout.routineId;
      if (id != null) lastDone.putIfAbsent(id, () => h.workout.startedAt);
    }
    // Not the one already suggested above them.
    final picked = ref.watch(workoutPickProvider.select((p) => p?.routineId));
    final startable =
        [
          for (final r in routines)
            if (r.items.isNotEmpty && r.routine.id != picked) r,
        ]..sort((a, b) {
          final da = lastDone[a.routine.id], db = lastDone[b.routine.id];
          if (da != null || db != null) {
            if (da == null) return 1;
            if (db == null) return -1;
            return db.compareTo(da);
          }
          return b.routine.id.compareTo(a.routine.id);
        });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(
          'Suggested workout',
          trailing: TextButton(
            onPressed: () => context.go('/workouts'),
            child: const Text('More workouts'),
          ),
        ),
        const TodaysWorkoutCard(),
        if (startable.isNotEmpty) ...[
          const SizedBox(height: 12),
          SizedBox(
            height: 156,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: startable.take(6).length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, i) {
                final r = startable[i];
                return SizedBox(
                  width: 260,
                  child: PhotoBanner(
                    height: 156,
                    cover: coverExercise(r.items),
                    title: r.routine.name,
                    subtitle: routineSummary(
                      r.items,
                      defaultRest:
                          ref
                              .watch(settingsProvider)
                              .valueOrNull
                              ?.defaultRestSeconds ??
                          90,
                    ),
                    chips: [
                      for (final m in routineMuscles(r.items, max: 2)) m.label,
                    ],
                    onTap: () =>
                        startWorkout(context, ref, routineId: r.routine.id),
                    playTooltip: 'Start ${r.routine.name}',
                    onPlay: () =>
                        startWorkout(context, ref, routineId: r.routine.id),
                  ),
                );
              },
            ),
          ),
        ],
        if (last != null) ...[
          const SizedBox(height: 12),
          WorkoutSummaryCard(summary: last, units: units),
        ],
      ],
    );
  }
}
