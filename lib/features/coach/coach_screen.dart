import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/coach/coach.dart';
import '../../core/quick_log/apply_quick_log.dart';
import '../../core/quick_log/quick_log.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/food_library.dart';
import '../../data/pictures.dart';
import '../../data/providers.dart';
import '../../data/tables.dart' show Meal;
import '../sleep/sleep_card.dart' show showSleepSheet;
import '../trips/trip_tile.dart';
import 'coach_data.dart';
import 'coach_hero.dart';
import 'quick_log_sheet.dart';
import 'todays_workout.dart';
import 'waiting_cards.dart';
import '../../core/energy.dart';

/// The Coach tab: train or eat, and what. Everything on it is worked out on
/// this phone from what's logged; what the user's own AI apps suggest comes
/// in through CONECTR and waits here for a yes.
class CoachScreen extends ConsumerWidget {
  const CoachScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tips = coachTips(ref.watch(coachDayProvider));
    final trips = ref.watch(tripsProvider).valueOrNull ?? const [];
    return AppPage(
      art: 'assets/art/coach.png',
      title: 'Coach',
      children: [
        const CoachHero(),
        const WaitingCards(padding: EdgeInsets.only(top: 12)),
        const SizedBox(height: 12),
        const QuickLogField(),
        const _WhatToEat(),
        SectionLabel(
          'What to train',
          trailing: TextButton(
            onPressed: () => context.go('/workouts'),
            child: const Text('More workouts'),
          ),
        ),
        const TodaysWorkoutCard(),
        if (tips.isNotEmpty) ...[
          const SectionLabel('Worth knowing'),
          SectionCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(children: [for (final t in tips) _TipRow(t)]),
          ),
        ],
        if (trips.isNotEmpty) ...[
          SectionLabel(
            'Where you went',
            trailing: TextButton(
              onPressed: () => context.push('/trips'),
              child: const Text('See all'),
            ),
          ),
          TripTile(trips.first),
        ],
        const SectionLabel('Your AI apps'),
        const _AiApps(),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 20, 4, 0),
          child: Text(
            'The coach works on this phone, from what you log. It sends '
            'nothing anywhere.',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
          ),
        ),
      ],
    );
  }
}

// ── What to eat ─────────────────────────────────────────────────────────────

/// Three foods that fit what's left of the day. A tap logs one.
class _WhatToEat extends ConsumerStatefulWidget {
  const _WhatToEat();

  @override
  ConsumerState<_WhatToEat> createState() => _WhatToEatState();
}

class _WhatToEatState extends ConsumerState<_WhatToEat> {
  /// How often "Other ideas" was tapped.
  var _turn = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final day = ref.watch(coachDayProvider);
    final settings = ref.watch(settingsProvider).valueOrNull;
    final ideas = foodIdeas(
      kcalLeft: day.kcalLeft,
      proteinLeft: day.proteinLeft,
      diet: settings?.dietType,
      seed: day.now.day + _turn,
      count: 4,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(
          'What to eat',
          trailing: TextButton(
            onPressed: () => setState(() => _turn++),
            child: const Text('Other ideas'),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
          child: day.kcalLeft == null
              ? InkWell(
                  onTap: () => context.push('/settings/goals'),
                  child: Text(
                    'Set a calorie goal and these will fit your day.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.muted,
                      decoration: TextDecoration.underline,
                      decorationColor: theme.muted,
                    ),
                  ),
                )
              : Text(
                  _leftToday(day),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.muted,
                  ),
                ),
        ),
        SizedBox(
          height: 212 * MediaQuery.textScalerOf(context).scale(1).clamp(1, 1.4),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            itemCount: ideas.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, i) => _FoodIdea(ideas[i]),
          ),
        ),
      ],
    );
  }
}

String _leftToday(CoachDay day) {
  final n = NumberFormat('#,##0');
  final kcal = day.kcalLeft!;
  if (kcal <= 0) {
    return 'You\'ve had your calories for today. Something light if you\'re '
        'hungry.';
  }
  final protein = day.proteinLeft;
  return protein == null || protein <= 0
      ? '${n.format(inEnergy(kcal))} $energyName to go today.'
      : '${n.format(inEnergy(kcal))} $energyName and $protein g of protein to go today.';
}

class _FoodIdea extends ConsumerWidget {
  const _FoodIdea(this.food);

  final LibraryFood food;

  Future<void> _log(BuildContext context, WidgetRef ref) async {
    HapticFeedback.mediumImpact();
    final messenger = ScaffoldMessenger.of(context);
    final now = ref.read(clockProvider)();
    final meal = Meal.at(now);
    final done = await logQuickEntries(
      ref.read(dbProvider),
      [
        QuickFood(food.name, (
          name: food.name,
          serving: food.serving,
          savedId: null,
          kcal: food.kcal,
        ), 1),
      ],
      now: now,
      meal: meal,
      estimateKcal: (_, _) => 0,
    );
    showUndo(
      messenger,
      '${food.name} added to ${meal.label.toLowerCase()}',
      done.undo,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final photo = foodPhoto(food.name);
    return SizedBox(
      width: 168,
      child: SectionCard(
        padding: EdgeInsets.zero,
        onTap: () => _log(context, ref),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (photo == null)
                    ColoredBox(
                      color: theme.track,
                      child: Center(
                        child: Text(
                          foodEmoji(food.name),
                          style: const TextStyle(fontSize: 44),
                        ),
                      ),
                    )
                  else
                    Image.asset(photo, fit: BoxFit.cover, cacheWidth: 504),
                  Positioned(
                    right: 8,
                    bottom: 8,
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Icon(
                          Icons.add_rounded,
                          size: 20,
                          color: const Color(0xFF17131C),
                          semanticLabel: 'Log ${food.name}',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${inEnergy(food.kcal)} $energyName, ${food.protein.round()} g protein',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.muted,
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

// ── Worth knowing ───────────────────────────────────────────────────────────

class _TipRow extends ConsumerWidget {
  const _TipRow(this.tip);

  final CoachTip tip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final (IconData icon, VoidCallback open) = switch (tip.kind) {
      CoachTipKind.water => (
        Icons.water_drop_outlined,
        () => context.push('/water'),
      ),
      CoachTipKind.protein => (
        Icons.egg_outlined,
        () => openFoodLog(context, ref),
      ),
      CoachTipKind.calories => (Icons.restaurant, () => context.go('/food')),
      CoachTipKind.steps => (
        Icons.directions_walk,
        () => context.push('/steps'),
      ),
      CoachTipKind.sleep => (
        Icons.bedtime_outlined,
        () => showSleepSheet(context),
      ),
      CoachTipKind.muscle => (
        Icons.fitness_center,
        () => context.go('/workouts'),
      ),
    };
    return ListTile(
      leading: Icon(icon, color: theme.accent),
      title: Text(tip.title),
      subtitle: Text(tip.detail),
      trailing: Icon(Icons.chevron_right, color: theme.muted),
      onTap: open,
    );
  }
}

// ── The user's AI apps ──────────────────────────────────────────────────────

/// What Claude, ChatGPT or Gemini can do here, and the way to switch it on.
class _AiApps extends ConsumerWidget {
  const _AiApps();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final on = ref.watch(settingsProvider).valueOrNull?.conectrAi ?? false;
    final waiting = ref.watch(aiSuggestionsProvider).length;
    return SectionCard(
      key: const Key('ai-apps'),
      padding: const EdgeInsets.all(16),
      onTap: () => context.push('/settings/conectr'),
      child: Row(
        children: [
          Icon(Icons.auto_awesome, color: theme.accent),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  !on
                      ? 'Let your AI app log for you'
                      : waiting == 0
                      ? 'Nothing waiting'
                      : '$waiting waiting for your answer above',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  on
                      ? 'Tell Claude “I ate an ice cream” and it shows up '
                            'here for you to confirm.'
                      : 'Tell Claude “I ate an ice cream” and it shows up '
                            'here for you to confirm. Works through CONECTR, '
                            'and is off until you switch it on.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: theme.muted),
        ],
      ),
    );
  }
}
