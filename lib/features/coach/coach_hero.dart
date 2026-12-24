import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/coach/coach.dart';
import '../../core/dates.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../sleep/sleep_card.dart';
import 'coach_data.dart';
import 'todays_workout.dart';

/// The coach's one answer — train, eat, walk or rest — with why, how ready
/// the body is, and a button that does it. A running workout takes its
/// place until it's finished.
class CoachHero extends ConsumerWidget {
  const CoachHero({super.key, this.onTap});

  /// Where a tap beside the button goes: the Coach tab, from Today.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeWorkoutProvider).valueOrNull;
    if (active != null) return _RunningWorkout(active);
    // Not before what it goes by is in, or it would change its mind on
    // screen.
    final ready =
        ref.watch(settingsProvider).hasValue &&
        ref.watch(workoutHistoryProvider).hasValue &&
        ref.watch(exercisesProvider).hasValue;
    if (!ready) return const SizedBox(height: 200);

    final theme = Theme.of(context);
    final day = ref.watch(coachDayProvider);
    final call = coachCall(day);
    final action = _action(context, ref, call.move);
    return HeroCard(
      key: const Key('coach-hero'),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  call.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    height: 1.15,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Icon(_icon(call.move), size: 30),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            call.why,
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 18),
          _Readiness(day.readiness),
          if (action != null) ...[
            const SizedBox(height: 18),
            FilledButton.icon(
              key: const Key('coach-action'),
              style: _onHero,
              onPressed: action.run,
              icon: Icon(action.icon),
              label: Text(
                action.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }

  static IconData _icon(CoachMove move) => switch (move) {
    CoachMove.finish || CoachMove.train => Icons.fitness_center,
    CoachMove.eat => Icons.restaurant,
    CoachMove.walk => Icons.directions_walk,
    CoachMove.easy => Icons.self_improvement,
    CoachMove.sleep => Icons.bedtime,
    CoachMove.done => Icons.check_circle_outline_rounded,
  };

  /// What the button does about it.
  ({String label, IconData icon, VoidCallback run})? _action(
    BuildContext context,
    WidgetRef ref,
    CoachMove move,
  ) {
    switch (move) {
      case CoachMove.train:
        final pick = ref.watch(workoutPickProvider);
        if (pick == null) return null;
        return (
          label: 'Start ${pick.name}',
          icon: Icons.play_arrow_rounded,
          run: () => startPick(context, ref, pick),
        );
      case CoachMove.eat:
        return (
          label: 'Log food',
          icon: Icons.add_rounded,
          run: () => openFoodLog(context, ref),
        );
      case CoachMove.walk:
        return (
          label: 'See your steps',
          icon: Icons.directions_walk,
          run: () => context.push('/steps'),
        );
      case CoachMove.easy || CoachMove.sleep:
        return (
          label: move == CoachMove.sleep ? 'Wind down' : 'Breathe and stretch',
          icon: Icons.air_rounded,
          run: () => context.push('/breathing'),
        );
      case CoachMove.finish || CoachMove.done:
        return null;
    }
  }
}

/// Opens the food list for the meal it's time for.
void openFoodLog(BuildContext context, WidgetRef ref) {
  final now = ref.read(clockProvider)();
  context.push('/food/add/${dayKey(now)}/${Meal.at(now).name}');
}

/// A white button that reads on the hero card, whichever look it wears.
final _onHero = FilledButton.styleFrom(
  backgroundColor: Colors.white,
  foregroundColor: const Color(0xFF17131C),
);

/// How ready the body is, 0–100, as a number and a thin bar, with what
/// moved it. Without a night or a workout logged there's no number to show.
class _Readiness extends StatelessWidget {
  const _Readiness(this.readiness);

  final Readiness? readiness;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final r = readiness;
    if (r == null) {
      return InkWell(
        onTap: () => showSleepSheet(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              const Icon(Icons.bedtime_outlined, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Log last night\'s sleep to see how ready you are.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Semantics(
      label: 'Readiness ${r.score} out of 100. ${readinessWord(r.score)}.',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '${r.score}',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  height: 1,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Readiness',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    Text(
                      readinessWord(r.score),
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: r.score / 100,
              minHeight: 6,
              color: Colors.white,
              backgroundColor: Colors.white24,
            ),
          ),
          if (r.reasons.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              r.reasons.join('. '),
              style: theme.textTheme.bodySmall?.copyWith(color: Colors.white70),
            ),
          ],
        ],
      ),
    );
  }
}

/// The workout under way, with its clock and the way back to it.
class _RunningWorkout extends StatelessWidget {
  const _RunningWorkout(this.active);

  final WorkoutRow active;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    void resume() => context.push('/workout/${active.id}/log');
    return HeroCard(
      onTap: resume,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  active.inSetup ? 'Setting up' : 'In progress',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  active.name,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                  ),
                ),
                if (!active.inSetup)
                  TickerBuilder(
                    builder: (context, now) => Text(
                      formatClock(now.difference(active.startedAt)),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          FilledButton(
            style: _onHero,
            onPressed: resume,
            child: const Text('Resume'),
          ),
        ],
      ),
    );
  }
}
