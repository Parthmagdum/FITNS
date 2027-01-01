import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/breathing/breathing_screen.dart';
import '../../features/fasting/fasting_screen.dart';
import '../../features/freestyle/freestyle_screen.dart';
import '../../features/moments/moments_screen.dart';
import '../../features/music/music_screen.dart';
import '../../features/music/now_playing.dart';
import '../../features/about/about_screen.dart';
import '../../features/body/body_screen.dart';
import '../../data/database.dart' show Meal;
import '../../features/coach/coach_screen.dart';
import '../../features/cycling/cycling_screen.dart';
import '../../features/exercises/exercise_picker_screen.dart';
import '../../features/food/ai_food_screen.dart';
import '../../features/food/food_picker_screen.dart';
import '../../features/food/food_screen.dart';
import '../../features/food/goals_screen.dart';
import '../../features/food/water_screen.dart';
import '../../features/places/places_screen.dart';
import '../../features/plan/plan_screen.dart';
import '../../features/plan/weight_guide_screen.dart';
import '../../features/progress/progress_screen.dart';
import '../../features/programs/program_editor_screen.dart';
import '../../features/routines/routine_editor_screen.dart';
import '../../features/settings/conectr_settings_screen.dart';
import '../../features/settings/navigation_settings_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/settings/settings_sections.dart';
import '../../features/setup/setup_screen.dart';
import '../../features/steps/steps_screen.dart';
import '../../features/today/today_screen.dart';
import '../../features/trips/trip_screen.dart';
import '../../features/trips/trips_screen.dart';
import '../../features/workouts/active_workout_screen.dart';
import '../../features/workouts/auto_count_screen.dart';
import '../../features/workouts/workout_detail_screen.dart';
import '../../features/workouts/workouts_screen.dart';
import 'app_shell.dart';

/// One router per [ProviderScope], so each widget test starts at `/today`.
final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/today',
    routes: [
      StatefulShellRoute(
        builder: (context, state, shell) => AppShell(shell: shell),
        // Side by side, so a swipe moves between neighbouring tabs.
        navigatorContainerBuilder: (context, shell, children) =>
            SwipeTabs(shell: shell, children: children),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/today', builder: (_, _) => const TodayScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/workouts',
                builder: (_, _) => const WorkoutsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/food', builder: (_, _) => const FoodScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/body', builder: (_, _) => const BodyScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/coach', builder: (_, _) => const CoachScreen()),
            ],
          ),
        ],
      ),
      // Full-screen pages, above the tabs.
      GoRoute(
        path: '/workout/:id/count/:itemId',
        builder: (_, state) => AutoCountScreen(
          workoutId: _id(state, 'id'),
          itemId: _id(state, 'itemId'),
        ),
      ),
      GoRoute(
        path: '/workout/:id/log',
        builder: (_, state) => ActiveWorkoutScreen(workoutId: _id(state, 'id')),
      ),
      GoRoute(
        path: '/workout/:id',
        builder: (_, state) => WorkoutDetailScreen(workoutId: _id(state, 'id')),
      ),
      GoRoute(
        path: '/routine/new',
        builder: (_, _) => const RoutineEditorScreen(),
      ),
      GoRoute(
        path: '/routine/:id',
        builder: (_, state) => RoutineEditorScreen(routineId: _id(state, 'id')),
      ),
      GoRoute(
        path: '/program/new',
        builder: (_, _) => const ProgramEditorScreen(),
      ),
      GoRoute(
        path: '/program/:id',
        builder: (_, state) => ProgramEditorScreen(programId: _id(state, 'id')),
      ),
      GoRoute(path: '/places', builder: (_, _) => const PlacesScreen()),
      GoRoute(path: '/plan', builder: (_, _) => const PlanScreen()),
      GoRoute(
        path: '/guide/weight',
        builder: (_, _) => const WeightGuideScreen(),
      ),
      GoRoute(path: '/progress', builder: (_, _) => const ProgressScreen()),
      GoRoute(
        path: '/exercises/pick',
        builder: (_, _) => const ExercisePickerScreen(),
      ),
      GoRoute(
        path: '/food/ai/:day/:meal',
        builder: (_, state) => AiFoodScreen(
          day: DateTime.parse(state.pathParameters['day']!),
          meal: Meal.values.byName(state.pathParameters['meal']!),
        ),
      ),
      GoRoute(
        path: '/food/add/:day/:meal',
        builder: (_, state) => FoodPickerScreen(
          day: DateTime.parse(state.pathParameters['day']!),
          meal: Meal.values.byName(state.pathParameters['meal']!),
        ),
      ),
      // Settings: not a tab — the gear at the top of Today opens it.
      GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen()),
      GoRoute(path: '/settings/goals', builder: (_, _) => const GoalsScreen()),
      GoRoute(
        path: '/settings/you',
        builder: (_, _) => const YouSettingsScreen(),
      ),
      GoRoute(
        path: '/settings/activity',
        builder: (_, _) => const ActivitySettingsScreen(),
      ),
      GoRoute(
        path: '/settings/sleep',
        builder: (_, _) => const SleepSettingsScreen(),
      ),
      GoRoute(
        path: '/settings/workouts',
        builder: (_, _) => const WorkoutSettingsScreen(),
      ),
      GoRoute(
        path: '/settings/cycling',
        builder: (_, _) => const CyclingSettingsScreen(),
      ),
      GoRoute(
        path: '/settings/plan',
        builder: (_, _) => const PlanSettingsScreen(),
      ),
      GoRoute(
        path: '/settings/notifications',
        builder: (_, _) => const NotificationSettingsScreen(),
      ),
      GoRoute(
        path: '/settings/data',
        builder: (_, _) => const DataSettingsScreen(),
      ),
      GoRoute(
        path: '/settings/conectr',
        builder: (_, _) => const ConectrSettingsScreen(),
      ),
      GoRoute(
        path: '/settings/appearance',
        builder: (_, _) => const AppearanceScreen(),
      ),
      GoRoute(
        path: '/settings/navigation',
        builder: (_, _) => const NavigationSettingsScreen(),
      ),
      GoRoute(path: '/steps', builder: (_, _) => const StepsScreen()),
      GoRoute(path: '/cycling', builder: (_, _) => const CyclingScreen()),
      GoRoute(
        path: '/cycling/start',
        builder: (_, _) => const CyclingScreen(autoStart: true),
      ),
      // Where ExoMaps' walks and rides went, and how fast.
      GoRoute(path: '/trips', builder: (_, _) => const TripsScreen()),
      GoRoute(
        path: '/trip/:id',
        builder: (_, state) => TripScreen(tripId: state.pathParameters['id']!),
      ),
      GoRoute(path: '/water', builder: (_, _) => const WaterScreen()),
      GoRoute(path: '/moments', builder: (_, _) => const MomentsScreen()),
      GoRoute(path: '/breathing', builder: (_, _) => const BreathingScreen()),
      GoRoute(path: '/fasting', builder: (_, _) => const FastingScreen()),
      GoRoute(path: '/music', builder: (_, _) => const MusicScreen()),
      GoRoute(
        path: '/music/playing',
        builder: (_, _) => const NowPlayingScreen(),
      ),
      GoRoute(path: '/freestyle', builder: (_, _) => const FreestyleScreen()),
      GoRoute(path: '/about', builder: (_, _) => const AboutScreen()),
      GoRoute(path: '/setup', builder: (_, _) => const SetupScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

int _id(GoRouterState state, String name) =>
    int.parse(state.pathParameters[name]!);
