import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/dates.dart';
import '../../core/motivation/motivation.dart';
import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../core/widgets/faded_art.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'workout_actions.dart';

/// The body the user is working towards, at the top of Workouts: FITNS's
/// own comic-style fighter fading into the card, a line to get them moving,
/// how far they've come, and a button to start.
class DreamBodyCard extends ConsumerWidget {
  const DreamBodyCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final settings = ref.watch(settingsProvider).valueOrNull;
    if (settings == null) return const SizedBox.shrink();
    final goal = settings.weightGoal;
    final units = ref.watch(unitsProvider);
    final weights = ref.watch(weightHistoryProvider);
    final history = ref.watch(workoutHistoryProvider).valueOrNull ?? const [];
    final active = ref.watch(activeWorkoutProvider).valueOrNull;
    final today = ref.watch(todayProvider);
    final trainedToday = history.any(
      (h) => isSameDay(h.workout.startedAt, today),
    );
    final line = motivationLine(
      goal: goal,
      now: DateTime.now(),
      trainedToday: trainedToday,
    );

    // How far from where the goal was set to the target.
    final start = settings.goalStartWeightGrams;
    final target = settings.targetWeightGrams;
    final latest = weights.isEmpty ? null : weights.first.value;
    double? progress;
    String? toGo;
    if (goal != null &&
        goal != WeightGoal.maintain &&
        start != null &&
        target != null &&
        latest != null &&
        start != target) {
      progress = ((latest - start) / (target - start)).clamp(0.0, 1.0);
      final left = (target - latest).abs();
      toGo = progress >= 1
          ? 'Goal reached 🏆'
          : '${formatMass(left, units)} to go';
    }

    const white = Colors.white;
    final radius = BorderRadius.circular(AppTheme.cardRadius);

    return Container(
      key: const Key('dream-body'),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F0F14), Color(0xFF1F1A2E), Color(0xFF2A1408)],
        ),
        boxShadow: [
          BoxShadow(
            color: theme.accent.withValues(alpha: 0.28),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            // The goal's glow, and the fighter fading into the dark.
            Positioned(
              right: -60,
              top: -40,
              bottom: -40,
              width: 280,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      theme.accent.withValues(alpha: 0.4),
                      theme.accent.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
            const Positioned(
              right: -18,
              top: 0,
              bottom: 0,
              width: 210,
              child: FadedArt(
                'assets/art/fighter.png',
                key: Key('dream-art'),
                opacity: 0.85,
                fadeFrom: 0.05,
                fadeTo: 0.55,
                alignment: Alignment.topCenter,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 112, 20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          goalHeadline(goal).toUpperCase(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.accent,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.4,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          line,
                          key: const Key('motivation-line'),
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: white,
                            fontWeight: FontWeight.w800,
                            height: 1.15,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (progress != null) ...[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(99),
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: progress),
                              duration: const Duration(milliseconds: 900),
                              curve: Curves.easeOutCubic,
                              builder: (context, v, _) =>
                                  LinearProgressIndicator(
                                    value: v,
                                    minHeight: 8,
                                    color: theme.accent,
                                    backgroundColor: white.withValues(
                                      alpha: 0.14,
                                    ),
                                  ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${(progress * 100).round()}% there · $toGo',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: white.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ] else if (goal == null) ...[
                          Text(
                            'Set your goal and FITNS shows the way there.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: white.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton(
                                key: const Key('dream-go'),
                                style: FilledButton.styleFrom(
                                  minimumSize: const Size(0, 46),
                                ),
                                onPressed: goal == null
                                    ? () => context.push('/plan')
                                    : active != null
                                    ? () => context.push(
                                        '/workout/${active.id}/log',
                                      )
                                    : () => startWorkout(context, ref),
                                child: Text(
                                  goal == null
                                      ? 'Set my goal'
                                      : active != null
                                      ? 'Back to it 🔥'
                                      : trainedToday
                                      ? 'Go again 💪'
                                      : "Let's go 💪",
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
