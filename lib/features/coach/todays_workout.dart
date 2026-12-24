import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';
import '../../data/providers.dart';
import '../workouts/suggested_workouts_section.dart';
import '../workouts/workout_actions.dart';
import '../workouts/workout_art.dart';
import 'coach_data.dart';

/// Starts the workout [pick] stands for: the user's own routine, in its
/// place in the program, or a ready-made one.
Future<void> startPick(BuildContext context, WidgetRef ref, WorkoutPick pick) =>
    startWorkout(
      context,
      ref,
      routineId: pick.routineId,
      programDayId: pick.programDayId,
      template: pick.ready == null
          ? null
          : (name: pick.name, items: suggestionInputs(pick.items)),
    );

/// The one workout to do today: why this one, and a big picture card that
/// starts it in one tap. A tap beside the button shows its exercises.
class TodaysWorkoutCard extends ConsumerWidget {
  const TodaysWorkoutCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pick = ref.watch(workoutPickProvider);
    if (pick == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final rest =
        ref.watch(settingsProvider).valueOrNull?.defaultRestSeconds ?? 90;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
          child: Text(
            pick.why,
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
          ),
        ),
        PhotoBanner(
          key: const Key('todays-workout'),
          height: 190,
          cover: coverExercise(pick.items),
          title: pick.name,
          subtitle: routineSummary(pick.items, defaultRest: rest),
          chips: [for (final m in routineMuscles(pick.items)) m.label],
          onTap: () => switch (pick.ready) {
            final ready? => showSuggestionSheet(
              context,
              ref,
              ready,
              pick.items,
            ),
            null => context.push('/routine/${pick.routineId}'),
          },
          playTooltip: 'Start ${pick.name}',
          onPlay: () => startPick(context, ref, pick),
        ),
      ],
    );
  }
}
