import 'dart:async';
import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:fitns/core/dates.dart';
import 'package:fitns/features/settings/settings_screen.dart'
    show AppearanceScreen, SettingsScreen;
import 'package:fitns/features/workouts/active_workout_screen.dart';
import 'package:fitns/features/cycling/cycling_screen.dart';
import 'package:fitns/core/motion/rep_detectors.dart';
import 'package:fitns/core/routing/floating_tab_bar.dart';
import 'package:fitns/core/theme/app_theme.dart';
import 'package:fitns/core/steps/step_sensor.dart';
import 'package:fitns/core/widgets/faded_art.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'app_harness.dart';

void main() {
  testWidgets('a new install opens the setup guide, once', (tester) async {
    final db = await pumpApp(tester, setUp: false);
    // Welcome slides to swipe or step through.
    expect(find.text('Welcome to FITNS'), findsOneWidget);
    await tester.drag(
      find.byKey(const Key('setup-slides')),
      const Offset(-500, 0),
    );
    await settle(tester);
    expect(find.text('A plan made for you'), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-next')));
    await settle(tester);
    expect(find.text('Yours, on this phone'), findsOneWidget);
    expect(find.text("Let's start"), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-next')));
    await settle(tester);

    // Then one question a screen. A choice that answers it moves on.
    expect(find.byKey(const Key('setup-progress')), findsOneWidget);
    expect(find.text('Which units do you use?'), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-units-metric')));
    await settle(tester);
    expect(find.text('Your body'), findsOneWidget);
    // Next waits for an answer here.
    expect(
      tester
          .widget<FilledButton>(find.byKey(const Key('setup-next')))
          .onPressed,
      isNull,
    );
    await tester.tap(find.byKey(const Key('setup-sex-female')));
    await settle(tester);
    expect(find.text('When were you born?'), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-next')));
    await settle(tester);
    expect(find.text('How tall are you?'), findsOneWidget);
    expect(find.text('170 cm'), findsOneWidget);
    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    expect(find.text('171 cm'), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-next')));
    await settle(tester);
    expect(find.text('What do you weigh?'), findsOneWidget);
    expect(find.textContaining('BMI'), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-next')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('setup-activity-moderate')));
    await settle(tester);
    expect(find.text("What's your goal?"), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-goal-lose')));
    await settle(tester);
    expect(find.byKey(const Key('setup-target')), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-next')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('setup-days-4')));
    await settle(tester);
    expect(find.text('4 days'), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-next')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('setup-diet-eggetarian')));
    await settle(tester);

    // The plan they add up to, saved in one tap.
    expect(find.text('Your daily plan'), findsOneWidget);
    expect(find.byKey(const Key('setup-plan-kcal')), findsOneWidget);
    await tester.tap(find.byKey(const Key('setup-save-plan')));
    await settle(tester);
    final saved = (await tester.runAsync(db.getSettings))!;
    expect(saved.sex, Sex.female);
    expect(saved.heightMm, 1710);
    expect(saved.activityLevel, ActivityLevel.moderate);
    expect(saved.weightGoal, WeightGoal.lose);
    expect(saved.trainingDaysPerWeek, 4);
    expect(saved.dietType, DietType.eggetarian);
    expect(saved.calorieGoal, isNotNull);

    for (final page in [
      'Where do you train?',
      'Count your steps',
      'Reminders',
    ]) {
      expect(find.text(page), findsWidgets);
      if (page != 'Reminders') {
        await tester.tap(find.byKey(const Key('setup-next')));
        await settle(tester);
      }
    }
    expect(find.text('Bedtime reminder'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await settle(tester);
    // A new install has the tab bar.
    expect(find.byKey(const Key('tab-bar')), findsOneWidget);
    expect(find.byKey(const Key('quick-add')), findsNothing);
    // Then, once, the tips: swipe first, then the tabs, then where the
    // FITNS button and more are — animated, three steps.
    expect(find.text('Swipe between pages'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await settle(tester);
    expect(find.text('Or tap a tab'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await settle(tester);
    expect(find.text('Want one button instead?'), findsOneWidget);
    expect(find.textContaining('Settings → Navigation'), findsOneWidget);
    await tester.tap(find.text('Got it'));
    await settle(tester);
    expect(find.byKey(const Key('first-run-tips')), findsNothing);
    expect((await tester.runAsync(db.getSettings))!.tipsSeen, isTrue);
    expect(find.text('Log food'), findsOneWidget);
    expect((await tester.runAsync(db.getSettings))!.setupDone, isTrue);

    // It opens again from Settings, and Skip all leaves it. The page's
    // first-time peek (swipe hint) plays out first.
    await tester.pump(const Duration(seconds: 4));
    await settle(tester);
    await openSettings(tester);
    await scrollToMiddle(tester, find.text('Setup guide'));
    await tester.tap(find.text('Setup guide'));
    await settle(tester);
    expect(find.text('Welcome to FITNS'), findsOneWidget);
    await tester.tap(find.text('Skip all'));
    await settle(tester);
    expect(find.text('Welcome to FITNS'), findsNothing);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('swiping moves between the tabs; the FITNS button jumps', (
    tester,
  ) async {
    await pumpApp(tester);
    // No tab bar any more.
    expect(find.byKey(const Key('tab-bar')), findsNothing);
    int selected() => tester
        .widget<PageView>(find.byType(PageView))
        .controller!
        .page!
        .round();
    expect(selected(), 0);

    // Swipe left on Today: Workouts.
    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1500);
    await settle(tester);
    expect(selected(), 1);
    expect(find.byKey(const Key('dream-body')), findsOneWidget);

    // On to Food, then back right to Workouts.
    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1500);
    await settle(tester);
    expect(selected(), 2);
    await tester.fling(find.byType(PageView), const Offset(300, 0), 1500);
    await settle(tester);
    expect(selected(), 1);

    // The FITNS button jumps straight to a tab.
    await goToTab(tester, 'Body');
    expect(selected(), 3);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('quick actions on Today do the everyday things in one tap', (
    tester,
  ) async {
    final db = await pumpApp(tester);

    // How far down they sit depends on the time of day's greeting.
    await tester.ensureVisible(find.text('+250 ml'));
    await settle(tester);
    await tester.tap(find.text('+250 ml'));
    await settle(tester);
    expect(find.text('Added 250 ml of water'), findsOneWidget);
    expect(
      await tester.runAsync(() => db.select(db.waterLogs).get()),
      hasLength(1),
    );
    await tester.tap(find.text('Undo'));
    await settle(tester);
    expect(await tester.runAsync(() => db.select(db.waterLogs).get()), isEmpty);

    await tester.tap(find.text('Log food'));
    await settle(tester);
    expect(find.textContaining('Add to '), findsOneWidget);
    await tester.pageBack();
    await settle(tester);

    await tester.ensureVisible(find.text('Workout'));
    await settle(tester);
    await tester.tap(find.text('Workout'));
    await settle(tester);
    expect(find.text('Add an exercise to start logging.'), findsOneWidget);
    await tester.pageBack();
    await settle(tester);
    // A workout is open: the action takes you back to it.
    await tester.drag(pageScrollable, const Offset(0, 2000));
    await settle(tester);
    expect(find.text('Continue'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('log a workout from empty to finished', (tester) async {
    await pumpApp(tester);
    // The everyday things come first on Today.
    for (final action in ['Workout', 'Log food', '+250 ml', 'Weigh in']) {
      expect(find.text(action), findsOneWidget);
    }

    await tester.ensureVisible(find.text('Workout'));
    await settle(tester);
    await tester.ensureVisible(find.text('Workout'));
    await settle(tester);
    await tester.tap(find.text('Workout'));
    await settle(tester);
    expect(find.text('Add an exercise to start logging.'), findsOneWidget);

    await tester.tap(find.text('Add exercises'));
    await settle(tester);
    await scrollToMiddle(tester, find.text('Bench Press (Barbell)'));
    await tester.tap(find.text('Bench Press (Barbell)'));
    await settle(tester);
    await tester.tap(find.text('Add 1'));
    await settle(tester);
    expect(find.text('Bench Press (Barbell)'), findsOneWidget);

    // Removing an exercise can be undone.
    await tester.tap(find.byType(PopupMenuButton<String>).first);
    await settle(tester);
    await tester.tap(find.text('Remove exercise'));
    await settle(tester);
    expect(find.text('Bench Press (Barbell)'), findsNothing);
    await tester.tap(find.text('Undo'));
    await settle(tester);
    expect(find.text('Bench Press (Barbell)'), findsOneWidget);

    // Still setting up: no clock, no ticks, no rest timer yet.
    expect(find.text('Setting up · clock not started'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_outline), findsNothing);
    // Setup tools: a time estimate, warm-up and cool-down.
    expect(find.textContaining('About '), findsOneWidget);
    expect(find.text('Add warm-up'), findsOneWidget);
    expect(find.text('Add cool-down'), findsOneWidget);
    await scrollToMiddle(tester, find.text('Start workout'));
    await tester.tap(find.text('Start workout'));
    await settle(tester);
    expect(find.text('Setting up · clock not started'), findsNothing);
    expect(find.text('Finish'), findsOneWidget);
    // The first exercise's own timer is running.
    expect(find.byTooltip('Pause this exercise'), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '60');
    await tester.enterText(fields.at(1), '8');
    await settle(tester);
    await tester.tap(find.byIcon(Icons.check_circle_outline));
    await settle(tester);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.text('Rest'), findsOneWidget);
    // How hard was it? One tap, then it goes away.
    expect(find.text('Reps left in the tank?'), findsOneWidget);
    await tester.tap(find.widgetWithText(ActionChip, '2'));
    await settle(tester);
    expect(find.text('Reps left in the tank?'), findsNothing);

    await tester.tap(find.widgetWithText(FilledButton, 'Finish'));
    await settle(tester);
    expect(find.text('Finish workout?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Finish'));
    await settle(tester);

    expect(find.text('60 kg × 8'), findsOneWidget);
    expect(find.text('Workout complete'), findsOneWidget);
    expect(find.text('Volume'), findsOneWidget);
    expect(find.text('Muscles worked'), findsOneWidget);

    await tester.pageBack();
    await settle(tester);
    await goToTab(tester, 'Workouts');
    await settle(tester);
    await tester.scrollUntilVisible(
      find.textContaining('· 1 workout'),
      200,
      scrollable: pageScrollable,
    );
    expect(find.textContaining('· 1 workout'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a routine starts with its exercises and target sets', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    final squat = await tester.runAsync(
      () => (db.select(
        db.exercises,
      )..where((e) => e.name.equals('Squat (Barbell)'))).getSingle(),
    );
    await tester.runAsync(
      () => db.saveRoutine(
        name: 'Legs',
        items: [
          (
            exerciseId: squat!.id,
            targetSets: 4,
            targetReps: 5,
            restSeconds: 180,
          ),
        ],
      ),
    );
    await settle(tester);

    await scrollToMiddle(tester, find.text('Legs'));
    await tester.tap(find.text('Legs')); // the quick-start chip on Today
    await settle(tester);
    expect(find.text('Squat (Barbell)'), findsOneWidget);
    // Never logged: a light weight to start with.
    expect(
      find.text(
        'First time? Start with 20 kg for 5 reps — go heavier next time if '
        'it felt easy',
      ),
      findsOneWidget,
    );
    await scrollToMiddle(tester, find.text('Start workout'));
    await tester.tap(find.text('Start workout'));
    await settle(tester);
    expect(find.byIcon(Icons.check_circle_outline), findsNWidgets(4));
    // Target reps are only a hint until typed or ticked.
    final repsField = tester.widget<TextField>(find.byType(TextField).at(1));
    expect(repsField.controller!.text, isEmpty);
    expect(repsField.decoration!.hintText, '5');

    // Ticking an empty set takes the hint as what was done.
    await tester.tap(find.byIcon(Icons.check_circle_outline).first);
    await settle(tester);
    final sets = await tester.runAsync(() => db.select(db.workoutSets).get());
    expect(sets!.where((s) => s.done).single.reps, 5);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('log a weigh-in on the Body tab', (tester) async {
    await pumpApp(tester);
    await goToTab(tester, 'Body');
    await settle(tester);

    await tester.tap(find.text('Log'));
    await settle(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Weight'), '72.5');
    await tester.tap(find.text('Save'));
    await settle(tester);

    expect(find.text('72.5 kg'), findsWidgets);
    expect(find.text('Add your height to see your BMI.'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('push-ups counted by the proximity sensor become a set', (
    tester,
  ) async {
    final motion = FakeMotionSensors();
    final db = await pumpApp(
      tester,
      motion: motion,
      seed: (db) async {
        final pushUp = await (db.select(
          db.exercises,
        )..where((e) => e.name.equals('Push-up'))).getSingle();
        final id = await db.startWorkout();
        await db.addExercisesToWorkout(id, [pushUp.id]);
        await db.beginWorkout(id);
      },
    );

    await scrollToMiddle(tester, find.text('Resume'));
    await tester.tap(find.text('Resume'));
    await settle(tester);
    await tester.tap(find.byTooltip('Count with sensors'));
    await settle(tester);
    expect(find.text('Phone on the floor, face up'), findsOneWidget);

    await tester.tap(find.text('Start counting'));
    await settle(tester);
    expect(find.text('Get into position'), findsOneWidget);
    expect(motion.screenOn, isTrue);
    for (var i = 0; i < 3; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await settle(tester);

    // Five push-ups: chest away, then near, each ~1.2 s.
    var t = Duration.zero;
    motion.samples$.add(ProximitySample(t, near: false));
    for (var i = 0; i < 5; i++) {
      t += const Duration(milliseconds: 700);
      motion.samples$.add(ProximitySample(t, near: true));
      t += const Duration(milliseconds: 500);
      motion.samples$.add(ProximitySample(t, near: false));
    }
    await settle(tester);
    expect(find.text('5'), findsOneWidget);

    await tester.tap(find.text('+1')); // one the sensor missed
    await settle(tester);
    await tester.tap(find.text('Done — log set'));
    await settle(tester);

    final sets = await tester.runAsync(() => db.select(db.workoutSets).get());
    expect(sets!.single.done, isTrue);
    expect(sets.single.reps, 6);
    expect(motion.screenOn, isFalse);
    expect(find.text('Rest'), findsOneWidget); // rest timer started
    expect(tester.takeException(), isNull);
    await motion.samples$.close();
    await unmount(tester);
  });

  testWidgets('a finished workout can be corrected from history', (
    tester,
  ) async {
    final db = await pumpApp(
      tester,
      seed: (db) async {
        final bench = await (db.select(
          db.exercises,
        )..where((e) => e.name.equals('Bench Press (Barbell)'))).getSingle();
        final id = await db.startWorkout(now: DateTime(2026, 10, 27, 18));
        await db.addExercisesToWorkout(id, [bench.id]);
        final set =
            (await db.watchWorkoutDetail(id).first)!.entries.single.sets.single;
        await db.updateSet(
          set.id,
          const WorkoutSetsCompanion(reps: Value(8), weightGrams: Value(6000)),
        );
        await db.setDone(set.id, done: true);
        await db.finishWorkout(id, now: DateTime(2026, 10, 27, 19));
      },
    );

    await goToTab(tester, 'Workouts');
    await settle(tester);
    await scrollToMiddle(tester, find.text('Evening workout'));
    await tester.tap(find.text('Evening workout'));
    await settle(tester);
    expect(find.text('6 kg × 8'), findsOneWidget); // meant 60

    await tester.tap(find.byTooltip('Edit workout'));
    await settle(tester);
    expect(find.text('Done'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_outline), findsNothing); // no ticks
    await tester.enterText(find.byType(TextField).first, '60');
    await settle(tester);
    await tester.tap(find.text('Done'));
    await settle(tester);

    expect(find.text('60 kg × 8'), findsOneWidget);
    final sets = await tester.runAsync(() => db.select(db.workoutSets).get());
    expect(sets!.single.weightGrams, 60000);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('back up from Settings, then restore over newer changes', (
    tester,
  ) async {
    final files = FakeDocumentFiles();
    final db = await pumpApp(
      tester,
      files: files,
      seed: (db) => db.addBodyEntries(DateTime(2026, 10, 27, 7), {
        BodyMetric.weight: 72500,
      }),
    );

    await openSettings(tester);
    await openSettingsPage(tester, 'settings-data');
    await scrollToMiddle(tester, find.text('Back up'));
    await tester.tap(find.text('Back up'));
    await settle(tester);
    expect(files.saved, contains('"formatVersion"'));
    expect(files.savedName, startsWith('fitns-backup-'));
    expect(find.text('Backup saved'), findsOneWidget);

    // Something logged after the backup — the restore takes it away.
    await tester.runAsync(
      () => db.addBodyEntries(DateTime(2026, 10, 28, 7), {
        BodyMetric.weight: 71000,
      }),
    );
    await tester.tap(find.text('Restore'));
    await settle(tester);
    expect(find.text('Restore this backup?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Restore'));
    await settle(tester);

    final entries = await tester.runAsync(
      () => db.select(db.bodyEntries).get(),
    );
    expect(entries!.map((e) => e.value), [72500]);
    expect(find.text('Backup restored'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the water page sets reminders and the notification bar', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    await goToTab(tester, 'Food');
    await settle(tester);
    await scrollToMiddle(tester, find.byTooltip('Water reminders').first);
    await tester.tap(find.byTooltip('Water reminders').first);
    await settle(tester);
    expect(find.text('Water'), findsWidgets);

    await scrollToMiddle(tester, find.text('Water reminders'));
    await tester.tap(find.text('Water reminders'));
    await settle(tester);
    await scrollToMiddle(tester, find.text('Show in notification bar'));
    await tester.tap(find.text('Show in notification bar'));
    await settle(tester);

    final settings = (await tester.runAsync(db.getSettings))!;
    expect(settings.waterReminders, isTrue);
    expect(settings.waterInNotificationBar, isTrue);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('water, quick add and a saved food on the Food tab', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    await goToTab(tester, 'Food');
    await settle(tester);

    // Water: one tap per glass.
    await scrollToMiddle(
      tester,
      find.widgetWithText(ActionChip, '250 ml').first,
    );
    await tester.tap(find.widgetWithText(ActionChip, '250 ml').first);
    await settle(tester);
    expect(find.text('250 ml / 2 L'), findsOneWidget);

    /// The Add button on a meal's own row.
    Future<void> addTo(String meal) async {
      final label = find.textContaining(meal);
      await scrollToMiddle(tester, label);
      await tester.tap(
        find.descendant(
          of: find.ancestor(of: label, matching: find.byType(Row)).first,
          matching: find.text('Add'),
        ),
      );
    }

    // Quick add to breakfast.
    await addTo('Breakfast');
    await settle(tester);
    await tester.tap(find.text('Quick add'));
    await settle(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Calories'), '300');
    await tester.tap(find.widgetWithText(FilledButton, 'Add to Breakfast'));
    await settle(tester);
    expect(find.text('300 kcal · 1 food'), findsOneWidget);

    // A new saved food, logged as 2 servings at lunch.
    await addTo('Lunch');
    await settle(tester);
    await tester.tap(find.text('New food').first);
    await settle(tester);
    await tester.enterText(find.widgetWithText(TextField, 'Name'), 'Roti');
    await tester.enterText(find.widgetWithText(TextField, 'Calories'), '120');
    await tester.enterText(find.widgetWithText(TextField, 'Protein'), '3');
    await tester.tap(find.text('Save food'));
    await settle(tester);
    // Servings 1 → 2, half a serving per tap.
    await tester.tap(find.widgetWithIcon(IconButton, Icons.add));
    await tester.tap(find.widgetWithIcon(IconButton, Icons.add));
    await settle(tester);
    await tester.ensureVisible(
      find.widgetWithText(FilledButton, 'Add to Lunch'),
    );
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Add to Lunch'));
    await settle(tester);

    expect(find.text('240 kcal · 1 food'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Calories'),
      -200,
      scrollable: pageScrollable,
    );
    expect(
      find.textContaining('540', findRichText: true),
      findsOneWidget,
    ); // the day's calories
    final logs = await tester.runAsync(() => db.select(db.foodLogs).get());
    expect(logs!.map((l) => l.kcal), [300, 240]);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the calorie goal can be worked out from the profile', (
    tester,
  ) async {
    final db = await pumpApp(
      tester,
      seed: (db) async {
        await db.updateSettings(const SettingsCompanion(heightMm: Value(1750)));
        await db.addBodyEntries(DateTime(2026, 10, 28), {
          BodyMetric.weight: 70000,
        });
      },
    );
    await goToTab(tester, 'Food');
    await settle(tester);
    await tester.tap(find.text('Set a daily goal'));
    await settle(tester);

    final year = DateTime.now().year - 30;
    await tester.enterText(
      find.widgetWithText(TextField, 'Year you were born'),
      '$year',
    );
    await tester.tap(find.text('Male'));
    await tester.tap(find.text('How active you are'));
    await settle(tester);
    await tester.tap(find.text('Exercise 3–5 days a week').last);
    await settle(tester);
    await tester.ensureVisible(find.text('Calculate'));
    await tester.tap(find.text('Calculate'));
    await settle(tester);
    expect(find.textContaining('About 2556 kcal a day'), findsOneWidget);

    await tester.tap(find.text('Save'));
    await settle(tester);
    expect(
      find.textContaining('/ 2,556 kcal', findRichText: true),
      findsOneWidget,
    );
    final settings = await tester.runAsync(db.getSettings);
    expect(settings!.calorieGoal, 2556);
    expect(settings.proteinGoalG, 160);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the steps card opens the full Steps page', (tester) async {
    final now = DateTime.now();
    await pumpApp(
      tester,
      seed: (db) async {
        final boot = now.subtract(const Duration(days: 3));
        final start = DateTime(now.year, now.month, now.day);
        await db.recordStepCounter(counter: 100, bootTime: boot, now: start);
        await db.recordStepCounter(
          counter: 2600,
          bootTime: boot,
          now: start.add(const Duration(minutes: 30)),
        );
      },
    );
    await scrollToMiddle(tester, find.text('Steps'));
    await tester.tap(find.text('Steps'));
    await settle(tester);

    expect(find.text('By the hour'), findsOneWidget);
    expect(find.text('2,500'), findsOneWidget);
    expect(find.text('Distance'), findsOneWidget);
    expect(find.textContaining('Most active'), findsOneWidget);

    await tester.tap(find.text('Week'));
    await settle(tester);
    expect(find.text('This week'), findsOneWidget);
    expect(find.text('Daily average'), findsOneWidget);

    await tester.tap(find.text('Month'));
    await settle(tester);
    expect(find.text('This month'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Longest streak'),
      200,
      scrollable: pageScrollable,
    );
    expect(find.text('Records'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('smart tracking shows up across the tabs', (tester) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    await pumpApp(
      tester,
      seed: (db) async {
        // Two bench sessions: the second beats the first.
        for (final (i, grams) in [(20, 60000), (10, 62500)].indexed) {
          final start = today.subtract(Duration(days: grams.$1));
          final id = await db.startWorkout(now: start);
          await db.addExercisesToWorkout(id, [1]);
          final set = (await db.watchWorkoutDetail(id).first)!
              .entries
              .single
              .sets
              .single;
          await db.updateSet(
            set.id,
            WorkoutSetsCompanion(
              weightGrams: Value(grams.$2),
              reps: const Value(8),
              done: const Value(true),
            ),
          );
          await db.renameWorkout(id, 'Bench $i');
          await db.finishWorkout(id, now: start.add(const Duration(hours: 1)));
        }
        // A month of slowly falling weigh-ins.
        for (var d = 28; d >= 0; d -= 4) {
          await db.addBodyEntries(today.subtract(Duration(days: d)), {
            BodyMetric.weight: 80000 - (28 - d) * 50,
          });
        }
        await db.quickAddFood(
          day: yesterday,
          meal: Meal.breakfast,
          kcal: 350,
          name: 'Oats',
        );
      },
    );

    await goToTab(tester, 'Workouts');
    await settle(tester);
    await scrollToMiddle(tester, find.text('Bench 1'));
    await tester.tap(find.text('Bench 1'));
    await settle(tester);
    expect(find.text('Record'), findsOneWidget);
    expect(find.textContaining('PR · Heaviest'), findsOneWidget);
    await tester.pageBack();
    await settle(tester);

    await goToTab(tester, 'Body');
    await settle(tester);
    await scrollToMiddle(tester, find.textContaining('Losing about'));
    expect(find.textContaining('Losing about'), findsOneWidget);

    await goToTab(tester, 'Food');
    await settle(tester);
    await tester.scrollUntilVisible(
      find.text('Same as the day before?'),
      200,
      scrollable: pageScrollable,
    );
    await settle(tester);
    expect(find.text('Same as the day before?'), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.widgetWithText(ListTile, 'Same as the day before?'),
        matching: find.byType(TextButton),
      ),
    );
    await settle(tester);
    expect(find.text('Oats'), findsOneWidget);
    expect(find.text('Same as the day before?'), findsNothing);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a program day at home swaps the barbell, and back', (
    tester,
  ) async {
    final db = await pumpApp(
      tester,
      seed: (db) async {
        final bench = await (db.select(
          db.exercises,
        )..where((e) => e.seedKey.equals('bench_press_bb'))).getSingle();
        final routine = await db.saveRoutine(
          name: 'Chest day',
          items: [
            (
              exerciseId: bench.id,
              targetSets: 3,
              targetReps: 8,
              restSeconds: null,
            ),
          ],
        );
        await db.saveProgram(name: 'My week', routineIds: [routine, null]);
      },
    );

    await goToTab(tester, 'Workouts');
    await settle(tester);
    // Below the burn section.
    await scrollToMiddle(tester, find.text('Training at'));
    expect(find.text('Training at'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Home'));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.activePlaceId, isNotNull);

    await tester.scrollUntilVisible(
      find.text('My week'),
      200,
      scrollable: pageScrollable,
    );
    await settle(tester);
    expect(find.text('My week'), findsOneWidget);
    expect(find.text('Up next: Day 1 of 2 · Chest day'), findsOneWidget);
    await tester.tap(find.byTooltip('Start Chest day').first);
    await settle(tester);
    expect(find.text('Bench Press (Dumbbell)'), findsOneWidget);
    expect(find.text('Instead of Bench Press (Barbell)'), findsOneWidget);

    // Back to the routine's own, by hand.
    await tester.tap(
      find.descendant(
        of: find
            .ancestor(
              of: find.text('Bench Press (Dumbbell)'),
              matching: find.byType(Row),
            )
            .last,
        matching: find.byType(PopupMenuButton<String>),
      ),
    );
    await settle(tester);
    await tester.tap(find.text('Swap exercise'));
    await settle(tester);
    expect(find.text('Back to Bench Press (Barbell)'), findsOneWidget);
    await tester.tap(find.text('Back to Bench Press (Barbell)'));
    await settle(tester);
    expect(find.text('Instead of Bench Press (Barbell)'), findsNothing);
    expect(find.textContaining('No barbell at Home'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a place lists the exact weights it has', (tester) async {
    final db = await pumpApp(tester);
    await goToTab(tester, 'Workouts');
    await settle(tester);
    await scrollToMiddle(tester, find.text('Edit places'));
    await tester.tap(find.text('Edit places'));
    await settle(tester);
    await tester.tap(find.text('New place'));
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'Flat');
    await tester.tap(find.widgetWithText(FilterChip, 'Dumbbell'));
    await settle(tester);
    expect(find.text('Dumbbell weights'), findsOneWidget);
    expect(find.text('None listed: any weight.'), findsOneWidget);

    await tester.tap(find.text('Add weight'));
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, '4 8');
    await settle(tester);
    // Dumbbells default to a pair.
    expect(find.text('A pair'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await settle(tester);
    expect(find.widgetWithText(InputChip, 'Pair · 4 kg'), findsOneWidget);
    expect(find.widgetWithText(InputChip, 'Pair · 8 kg'), findsOneWidget);

    // Taking one away.
    await tester.tap(
      find.descendant(
        of: find.widgetWithText(InputChip, 'Pair · 8 kg'),
        matching: find.byTooltip('Remove'),
      ),
    );
    await settle(tester);
    expect(find.widgetWithText(InputChip, 'Pair · 8 kg'), findsNothing);

    // Only one 10 kg dumbbell.
    await tester.tap(find.text('Add weight'));
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, '10');
    await tester.tap(find.text('Just one'));
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await settle(tester);
    expect(find.widgetWithText(InputChip, 'Single · 10 kg'), findsOneWidget);
    // A tap switches it to a pair and back.
    await tester.tap(find.widgetWithText(InputChip, 'Single · 10 kg'));
    await settle(tester);
    expect(find.widgetWithText(InputChip, 'Pair · 10 kg'), findsOneWidget);
    await tester.tap(find.widgetWithText(InputChip, 'Pair · 10 kg'));
    await settle(tester);

    await tester.tap(find.text('Create'));
    await settle(tester);
    expect(find.text('Dumbbell (2 × 4, 1 × 10 kg)'), findsOneWidget);
    final flat = (await tester.runAsync(
      () => db.watchPlaces().first,
    ))!.firstWhere((p) => p.name == 'Flat');
    expect(flat.weights, 'dumbbell:4000x2,10000x1');
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('with only 4 kg dumbbells at home, it asks for more reps', (
    tester,
  ) async {
    await pumpApp(
      tester,
      seed: (db) async {
        final fly = await (db.select(
          db.exercises,
        )..where((e) => e.seedKey.equals('chest_fly_db'))).getSingle();
        final routine = await db.saveRoutine(
          name: 'Chest',
          items: [
            (
              exerciseId: fly.id,
              targetSets: 2,
              targetReps: 10,
              restSeconds: null,
            ),
          ],
        );
        // Last time: every set at 4 kg × 10.
        final last = await db.startWorkout(
          routineId: routine,
          now: DateTime(2026, 11, 1, 9),
        );
        final entry = (await db.watchWorkoutDetail(last).first)!.entries.single;
        for (final set in entry.sets) {
          await db.updateSet(
            set.id,
            const WorkoutSetsCompanion(
              weightGrams: Value(4000),
              reps: Value(10),
              done: Value(true),
            ),
          );
        }
        await db.finishWorkout(last, now: DateTime(2026, 11, 1, 10));

        final home = (await db.watchPlaces().first)[1];
        await db.savePlace(
          id: home.id,
          name: home.name,
          equipment: {Equipment.dumbbell},
          weights: {
            Equipment.dumbbell: [(grams: 4000, count: 2)],
          },
        );
        await db.updateSettings(
          SettingsCompanion(activePlaceId: Value(home.id)),
        );
        await db.startWorkout(routineId: routine);
      },
    );
    await scrollToMiddle(tester, find.text('Resume'));
    await tester.tap(find.text('Resume'));
    await settle(tester);
    expect(
      find.text('4 kg is the heaviest you have at Home — go for 12 reps'),
      findsOneWidget,
    );
    await tester.tap(find.text('Use'));
    await settle(tester);
    expect(find.text('Applied'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('places and programs can be created', (tester) async {
    await pumpApp(
      tester,
      seed: (db) => db.saveRoutine(
        name: 'Legs',
        items: [
          (exerciseId: 1, targetSets: 3, targetReps: null, restSeconds: null),
        ],
      ),
    );
    await goToTab(tester, 'Workouts');
    await settle(tester);

    await scrollToMiddle(tester, find.text('Edit places'));
    await tester.tap(find.text('Edit places'));
    await settle(tester);
    await tester.tap(find.text('New place'));
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'Hotel');
    await tester.tap(find.widgetWithText(FilterChip, 'Band'));
    await settle(tester);
    await tester.tap(find.text('Create'));
    await settle(tester);
    expect(find.text('Hotel'), findsOneWidget);
    expect(find.text('Band'), findsOneWidget);
    await tester.pageBack();
    await settle(tester);

    await tester.scrollUntilVisible(
      find.text('Create a program'),
      200,
      scrollable: pageScrollable,
    );
    await settle(tester);
    await tester.tap(find.text('Create a program'));
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'Simple');
    await tester.tap(find.text('Workout day'));
    await settle(tester);
    await tester.tap(find.text('Rest day').last);
    await settle(tester);
    await tester.tap(find.text('Save'));
    await settle(tester);
    // Programs sit above where the list was left: scroll up to it.
    await scrollToMiddle(tester, find.text('Simple'), up: true);
    expect(find.text('Simple'), findsOneWidget);
    // A new day starts with the first routine — the ready-made Leg day.
    expect(find.text('Up next: Day 1 of 2 · Leg day'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('an overweight user is asked for a goal and gets a plan', (
    tester,
  ) async {
    final db = await pumpApp(
      tester,
      seed: (db) async {
        await db.addBodyEntries(DateTime(2026, 11, 1), {
          BodyMetric.weight: 85000,
        });
        await db.updateSettings(
          SettingsCompanion(
            heightMm: const Value(1750),
            birthYear: Value(DateTime.now().year - 30),
            sex: const Value(Sex.male),
            activityLevel: const Value(ActivityLevel.moderate),
          ),
        );
      },
    );

    // Today asks, and says why.
    await scrollToMiddle(tester, find.text("What's your goal?"));
    expect(find.text("What's your goal?"), findsOneWidget);
    expect(find.textContaining('above the healthy range'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Start'));
    await settle(tester);

    expect(find.text('Overweight'), findsOneWidget);
    // Lose is suggested, with a target in range.
    final target = tester.widget<TextField>(
      find.widgetWithText(TextField, 'Target weight'),
    );
    expect(target.controller!.text, '76.5');

    await scrollToMiddle(tester, find.text('Save my plan'));
    expect(find.textContaining('kcal under the'), findsOneWidget);
    await tester.tap(find.text('Save my plan'));
    await settle(tester);
    final s = (await tester.runAsync(db.getSettings))!;
    expect(s.weightGoal, WeightGoal.lose);
    expect(s.targetWeightGrams, 76500);
    expect(s.calorieGoal, isNotNull);
    expect(s.dailyStepGoal, 10000);

    // Meals to save, and a program to set up.
    await scrollToMiddle(tester, find.text('A day of eating'));
    await tester.tap(find.byTooltip('Save to my foods').first);
    await settle(tester);
    expect((await tester.runAsync(() => db.watchFoods().first))!, hasLength(1));

    await scrollToMiddle(tester, find.text('Set up this program'));
    await tester.tap(find.text('Set up this program'));
    await settle(tester);
    final programs = (await tester.runAsync(() => db.watchPrograms().first))!;
    expect(programs.single.program.name, 'Full body · 3 days');

    // Back on Today: progress instead of the question.
    await tester.pageBack();
    await settle(tester);
    expect(find.text("What's your goal?"), findsNothing);
    expect(find.text('Goal: lose to 76.5 kg'), findsOneWidget);
    expect(find.text('8.5 kg to go'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('progress shows streaks, the month, balance and badges', (
    tester,
  ) async {
    await pumpApp(
      tester,
      seed: (db) async {
        final bench = await (db.select(
          db.exercises,
        )..where((e) => e.seedKey.equals('bench_press_bb'))).getSingle();
        final now = DateTime.now();
        final id = await db.startWorkout(now: now);
        await db.addExercisesToWorkout(id, [bench.id]);
        final set =
            (await db.watchWorkoutDetail(id).first)!.entries.single.sets.single;
        await db.updateSet(
          set.id,
          const WorkoutSetsCompanion(reps: Value(8), weightGrams: Value(60000)),
        );
        await db.setDone(set.id, done: true, now: now);
        await db.finishWorkout(id, now: now.add(const Duration(minutes: 40)));
      },
    );
    await tester.tap(find.byTooltip('Progress'));
    await settle(tester);
    expect(find.text('Streaks'), findsOneWidget);
    expect(find.text('1 week'), findsOneWidget);
    // Habit strength: one workout is a start.
    await scrollToMiddle(tester, find.text('Habit strength'));
    expect(find.text('Training'), findsWidgets);
    await scrollToMiddle(tester, find.text('Time training'));
    expect(find.text('40m'), findsOneWidget);
    await scrollToMiddle(tester, find.textContaining('Little or nothing'));
    expect(
      find.textContaining('Little or nothing for chest, back'),
      findsOneWidget,
    );
    await scrollToMiddle(tester, find.text('First workout'));
    expect(find.text('Badges · 1 of 12'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('every tab renders without errors', (tester) async {
    await pumpApp(tester, steps: StepSensorStatus.denied);
    await scrollToMiddle(tester, find.text('Turn on step counting'));
    expect(find.text('Turn on step counting'), findsOneWidget);
    for (final tab in ['Workouts', 'Food', 'Body', 'Today']) {
      await goToTab(tester, tab);
      await settle(tester);
    }
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the Glass theme is picked in Settings and every tab renders', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    await openSettings(tester);
    await openAppearance(tester);
    await tester.tap(find.byKey(const Key('theme-glass')));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.themeMode, 'glass:light');
    expect(find.text(AppStyle.glass.blurb), findsOneWidget);
    // Always on black: there's no light or dark to pick.
    expect(find.byKey(const Key('theme-mode')), findsNothing);
    final page = Theme.of(tester.element(find.byType(AppearanceScreen)));
    expect(page.brightness, Brightness.dark);
    expect(page.scaffoldBackgroundColor, Colors.black);
    await tester.pageBack();
    await settle(tester);
    await tester.pageBack();
    await settle(tester);

    for (final tab in ['Today', 'Workouts', 'Food', 'Body', 'Coach']) {
      await goToTab(tester, tab);
      await settle(tester);
    }
    // A pushed page wears the glass back button.
    await goToTab(tester, 'Food');
    await settle(tester);
    await scrollToMiddle(tester, find.byTooltip('Water reminders').first);
    await tester.tap(find.byTooltip('Water reminders').first);
    await settle(tester);
    expect(find.byType(BackButton), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('ready-made workouts: picked for you, by body part, start '
      'or save', (tester) async {
    final db = await pumpApp(tester);
    await goToTab(tester, 'Workouts');
    await settle(tester);
    await scrollToMiddle(tester, find.text('PICKED FOR YOU'));
    // Nothing trained yet: a full-body session to start.
    expect(find.text('Total body strength'), findsOneWidget);

    // Arms: a gym and a home workout.
    await scrollToMiddle(tester, find.widgetWithText(ChoiceChip, 'Arms'));
    await tester.tap(find.widgetWithText(ChoiceChip, 'Arms'));
    await settle(tester);
    await scrollToMiddle(tester, find.text('Home arms'));
    expect(find.text('Arm day'), findsOneWidget);

    // Saved as a routine from its sheet.
    await tester.tap(find.text('Home arms'));
    await settle(tester);
    await tester.tap(find.text('Save as my routine'));
    await settle(tester);
    final routines = (await tester.runAsync(() => db.watchRoutines().first))!;
    expect(routines.map((r) => r.routine.name), contains('Home arms'));

    // Started in one tap, without a routine.
    await scrollToMiddle(tester, find.byTooltip('Start Arm day'));
    await tester.tap(find.byTooltip('Start Arm day'));
    await settle(tester);
    final active = (await tester.runAsync(db.activeWorkout))!;
    expect(active.name, 'Arm day');
    expect(active.routineId, isNull);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a tap on the FITNS button opens tabs and Quick add', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    await tester.tap(find.byKey(const Key('quick-add')));
    await settle(tester);
    expect(find.text('Quick add'), findsOneWidget);
    expect(find.text('Go to'), findsOneWidget);
    await tester.tap(find.text('Add water'));
    await settle(tester);
    // It asks how much first: nothing is added yet.
    expect(find.text('How much did you drink?'), findsOneWidget);
    expect(
      await tester.runAsync(() => db.watchWaterSince(DateTime(2000)).first),
      isEmpty,
    );
    await tester.tap(find.widgetWithText(ActionChip, '250 ml'));
    await settle(tester);
    final water = (await tester.runAsync(
      () => db.watchWaterSince(DateTime(2000)).first,
    ))!;
    expect(water.single.ml, 250);
    expect(find.text('Added 250 ml of water'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  /// Holds the FITNS button, slides by [offset] and lets go.
  Future<void> holdAndSlide(WidgetTester tester, Offset offset) async {
    final gesture = await tester.startGesture(
      tester.getCenter(find.byKey(const Key('quick-add'))),
    );
    await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Slide to one · let go on ✕ to cancel'), findsOne);
    // The page behind is blurred in every theme.
    expect(find.byKey(const Key('hold-menu-blur')), findsOne);
    // The legend tells the two zones apart, and each tab says its name.
    expect(find.text('Quick add'), findsOne);
    expect(find.text('Go to'), findsOne);
    expect(find.text('Workouts'), findsWidgets);
    // Settings is on the tap sheet, not the hold menu.
    expect(find.text('Settings'), findsNothing);
    // In steps, as a thumb moves.
    for (var i = 1; i <= 4; i++) {
      await gesture.moveBy(offset / 4);
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await settle(tester);
  }

  testWidgets(
    'holding the FITNS button fans out actions: slide to one, or cancel',
    (tester) async {
      final db = await pumpApp(tester);
      // Straight back down onto the button: nothing happens.
      await holdAndSlide(tester, const Offset(0, 5));
      expect(find.text('Quick add'), findsNothing);
      expect(await tester.runAsync(db.activeWorkout), isNull);

      // Straight up, the innermost bubble: Start workout.
      await holdAndSlide(tester, const Offset(-4, -100));
      final active = await tester.runAsync(db.activeWorkout);
      expect(active, isNotNull);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    },
  );

  testWidgets('under Glass the button sits in the same corner; its outer '
      'ring is the tabs', (tester) async {
    final db = await pumpApp(
      tester,
      seed: (db) =>
          db.updateSettings(const SettingsCompanion(themeMode: Value('glass'))),
    );
    expect(find.byKey(const Key('tab-bar')), findsNothing);
    final button = tester.getCenter(find.byKey(const Key('quick-add')));
    expect(button.dx, greaterThan(300));
    expect(button.dy, greaterThan(700));
    // The last page on the outer ring, a little above straight left: Coach.
    await holdAndSlide(tester, const Offset(-236, -63));
    expect(
      tester.widget<PageView>(find.byType(PageView)).controller!.page!.round(),
      4,
    );
    // The innermost bubble, straight up: Start workout.
    await holdAndSlide(tester, const Offset(-4, -100));
    expect(await tester.runAsync(db.activeWorkout), isNotNull);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Cycling opens from the FITNS button; rides show and total up', (
    tester,
  ) async {
    final now = DateTime.now();
    await pumpApp(
      tester,
      seed: (db) => db.addBikeRide(
        BikeRidesCompanion.insert(
          startedAt: now.subtract(const Duration(minutes: 40)),
          endedAt: now.subtract(const Duration(minutes: 5)),
          movingSeconds: 1800,
          revolutions: 2400,
          distanceMeters: 12000,
          kcal: 300,
        ),
      ),
    );
    // On Today, a Cycling card with today's ride.
    await scrollToMiddle(tester, find.text('Cycling'));
    expect(find.textContaining('12.0 km today'), findsOneWidget);
    await scrollToMiddle(tester, find.text('Cycling'), up: true);

    await tester.tap(find.byKey(const Key('quick-add')));
    await settle(tester);
    await tester.tap(find.text('Cycling').last);
    await settle(tester);
    expect(find.text('Ready to ride?'), findsOneWidget);
    expect(find.text('Start ride'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('12.0 km · 30m'),
      200,
      scrollable: find
          .descendant(
            of: find.byType(CyclingScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('12.0 km · 30m'), findsOneWidget);
    expect(find.text('This month'), findsOneWidget);

    // The bin on the ride's right deletes it, and Undo brings it back.
    // (Up from under the FITNS button first.)
    final rides = tester.state<ScrollableState>(
      find
          .descendant(
            of: find.byType(CyclingScreen),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    rides.position.jumpTo(rides.position.maxScrollExtent);
    await settle(tester);
    await tester.tap(find.byTooltip('Delete ride'));
    await settle(tester);
    expect(find.text('12.0 km · 30m'), findsNothing);
    expect(find.text('Ride deleted'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await settle(tester);
    expect(find.text('12.0 km · 30m'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('sleep logs itself unless turned off, in Settings → Sleep or '
      'on the sleep card at any time; a tap on the big title goes back to '
      'the top', (tester) async {
    final db = await pumpApp(tester);
    expect((await tester.runAsync(db.getSettings))!.autoSleep, isTrue);
    await openSettings(tester);
    await openSettingsPage(tester, 'settings-sleep');
    expect(find.text('Track sleep automatically'), findsOneWidget);
    await tester.tap(find.byKey(const Key('auto-sleep')));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.autoSleep, isFalse);
    await tester.pageBack();
    await settle(tester);
    await tester.pageBack();
    await settle(tester);

    // The card on Today still has the switch, off now, and turns it back on.
    await scrollToMiddle(tester, find.byKey(const Key('sleep-auto-switch')));
    expect(find.text('Sleep tracking is off'), findsOneWidget);
    await tester.tap(find.byKey(const Key('sleep-auto-switch')));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.autoSleep, isTrue);
    await scrollToMiddle(
      tester,
      find.byKey(const Key('sleep-auto-switch')),
      up: true,
    );

    await goToTab(tester, 'Food');
    final title = find.byKey(const Key('page-title')).hitTestable().first;
    final list = Scrollable.of(tester.element(title)).position;
    await tester.dragFrom(
      tester.getCenter(title) + const Offset(0, 260),
      const Offset(0, -300),
    );
    await settle(tester);
    expect(list.pixels, greaterThan(0));
    await tester.tap(find.byKey(const Key('page-title')).hitTestable().first);
    await settle(tester);
    expect(list.pixels, 0);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('looks, light or dark and fonts are picked in Appearance; the '
      'dream body and the sleep card show up', (tester) async {
    final db = await pumpApp(tester);
    // Today: the sleep card offers to track by itself (no tracker in tests).
    await scrollToMiddle(
      tester,
      find.byKey(const Key('sleep-tracking-turn-on')),
    );
    expect(find.text('Track sleep automatically'), findsOneWidget);
    await scrollToMiddle(
      tester,
      find.byKey(const Key('sleep-tracking-turn-on')),
      up: true,
    );

    await openSettings(tester);
    await openAppearance(tester);
    await tester.tap(find.byKey(const Key('theme-noir')));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.themeMode, 'noir:light');
    TextStyle? body() => Theme.of(
      tester.element(find.byType(AppearanceScreen)),
    ).textTheme.bodyMedium;
    expect(body()!.fontFamily, 'Manrope');
    await tester.tap(find.text('Dark'));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.themeMode, 'noir:dark');
    final list = find
        .descendant(
          of: find.byType(AppearanceScreen),
          matching: find.byType(Scrollable),
        )
        .first;
    await tester.scrollUntilVisible(
      find.byKey(const Key('font-outfit')),
      200,
      scrollable: list,
    );
    await tester.tap(find.byKey(const Key('font-outfit')));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.fontFamily, 'outfit');
    // A font picked by hand wins over the look's own.
    expect(body()!.fontFamily, AppFont.outfit.family);
    expect(
      Theme.of(tester.element(find.byType(AppearanceScreen))).brightness,
      Brightness.dark,
    );
    await tester.pageBack();
    await settle(tester);
    await tester.pageBack();
    await settle(tester);

    // Workouts: the dream body, with a nudge; no goal yet, so it asks.
    await goToTab(tester, 'Workouts');
    expect(find.byKey(const Key('dream-body')), findsOneWidget);
    expect(find.byKey(const Key('motivation-line')), findsOneWidget);
    expect(find.text('Set my goal'), findsOneWidget);
    // The dream body fades in behind the title, like every tab's art.
    expect(
      find.byWidgetPredicate(
        (w) => w is FadedArt && w.asset == 'assets/art/fighter.png',
      ),
      findsOneWidget,
    );
    await goToTab(tester, 'Food');
    expect(find.byKey(const Key('page-art')), findsWidgets);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Add with AI from the round button over the FITNS button', (
    tester,
  ) async {
    await pumpApp(tester);
    await goToTab(tester, 'Food');
    await settle(tester);
    final ai = tester.getCenter(find.byKey(const Key('food-ai-fab')));
    final fitns = tester.getCenter(find.byKey(const Key('quick-add')));
    expect((ai.dx - fitns.dx).abs(), lessThan(2));
    expect(ai.dy, lessThan(fitns.dy - 50));
    await tester.tap(find.byKey(const Key('food-ai-fab')));
    await settle(tester);
    expect(find.text('Send the prompt to an AI'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('water from the FITNS button: a typed amount', (tester) async {
    final db = await pumpApp(tester);
    await tester.tap(find.byKey(const Key('quick-add')));
    await settle(tester);
    await tester.tap(find.text('Add water'));
    await settle(tester);
    await tester.enterText(find.byKey(const Key('water-amount')), '400');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await settle(tester);
    final water = (await tester.runAsync(
      () => db.watchWaterSince(DateTime(2000)).first,
    ))!;
    expect(water.single.ml, 400);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a running workout is a clock on the FITNS button, not a bar '
      'beside it, and Resume leads the quick actions', (tester) async {
    final db = await pumpApp(tester);
    expect(find.byKey(const Key('workout-badge')), findsNothing);
    final id = (await tester.runAsync(() => db.startWorkout()))!;
    await settle(tester);
    // Still being set up: nothing on the button yet.
    expect(find.byKey(const Key('workout-badge')), findsNothing);
    await tester.runAsync(() => db.beginWorkout(id));
    await settle(tester);
    expect(find.byKey(const Key('workout-badge')), findsOneWidget);
    // Nothing else along the bottom: the badge sits on the button.
    final badge = tester.getCenter(find.byKey(const Key('workout-badge')));
    final button = tester.getCenter(find.byKey(const Key('quick-add')));
    expect((badge.dx - button.dx).abs(), lessThan(40));

    await tester.tap(find.byKey(const Key('quick-add')));
    await settle(tester);
    expect(find.text('Resume workout'), findsOneWidget);
    expect(find.text('Start workout'), findsNothing);
    await tester.tap(find.text('Resume workout'));
    await settle(tester);
    expect(
      tester
          .widget<ActiveWorkoutScreen>(find.byType(ActiveWorkoutScreen))
          .workoutId,
      id,
    );
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a new install is light, with big titles; the tips come back '
      'from Settings and Skip ends them', (tester) async {
    final db = await pumpApp(tester);
    final settings = (await tester.runAsync(db.getSettings))!;
    expect(settings.themeMode, 'light');
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.light);
    // The tab's large title, XPENC's size.
    final heights = [
      for (final e in find.text('Today').evaluate())
        (e.renderObject! as RenderBox).size.height,
    ];
    expect(heights.reduce(math.max), greaterThanOrEqualTo(36));

    await openSettings(tester);
    await scrollToMiddle(tester, find.text('Show the tips again'));
    await tester.tap(find.text('Show the tips again'));
    await settle(tester);
    expect(find.text('Swipe between pages'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await settle(tester);
    expect(find.byKey(const Key('first-run-tips')), findsNothing);
    expect((await tester.runAsync(db.getSettings))!.tipsSeen, isTrue);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the first tip names every page you can swipe to', (
    tester,
  ) async {
    await pumpApp(
      tester,
      seed: (db) =>
          db.updateSettings(const SettingsCompanion(tipsSeen: Value(false))),
    );
    final tip = tester
        .widget<Text>(find.textContaining('Swipe left or right'))
        .data!;
    for (final page in ['Today', 'Workouts', 'Food', 'Body', 'Coach']) {
      expect(tip, contains(page));
    }
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a picked food opens with its photo, calories and macros', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    final today = DateTime.now();
    unawaited(
      GoRouter.of(
        tester.element(find.byType(PageView)),
      ).push<void>('/food/add/${dayKey(today)}/lunch'),
    );
    await settle(tester);
    await tester.tap(find.text('Roti / chapati').first);
    await settle(tester);
    expect(find.byKey(const Key('food-hero-photo')), findsOneWidget);
    expect(find.text('1 serving = 1 roti (40 g)'), findsOneWidget);
    expect(find.text('Protein'), findsOneWidget);
    // Two servings with a tap on the "2" chip, then added.
    await tester.tap(find.widgetWithText(ChoiceChip, '2'));
    await settle(tester);
    expect(find.text('240 kcal', findRichText: true), findsOneWidget);
    // Fibre, sugar and sodium for the two.
    expect(find.byKey(const Key('serving-micros')), findsOneWidget);
    await tester.ensureVisible(
      find.widgetWithText(FilledButton, 'Add to Lunch'),
    );
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Add to Lunch'));
    await settle(tester);
    final logs = (await tester.runAsync(() => db.select(db.foodLogs).get()))!;
    expect(logs.single.kcal, 240);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('hints in place: swipe and hold, each gone once done; the '
      'tips replay from the button', (tester) async {
    final db = await pumpApp(
      tester,
      seed: (db) => db.updateSettings(
        const SettingsCompanion(
          swipeHintDone: Value(false),
          holdHintDone: Value(false),
        ),
      ),
    );
    expect(find.byKey(const Key('swipe-hint')), findsOneWidget);
    expect(find.byKey(const Key('hold-hint')), findsOneWidget);
    expect(find.text('Hold & slide'), findsOneWidget);
    // Let the page peek, then swipe by hand.
    await settle(tester);
    await settle(tester);
    await tester.fling(find.byType(PageView), const Offset(-300, 0), 1500);
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.swipeHintDone, isTrue);
    expect(find.byKey(const Key('swipe-hint')), findsNothing);
    expect(find.byKey(const Key('hold-hint')), findsOneWidget);

    // Using the hold menu once retires its hint.
    await holdAndSlide(tester, const Offset(-4, -100));
    expect((await tester.runAsync(db.getSettings))!.holdHintDone, isTrue);
    expect(find.byKey(const Key('hold-hint')), findsNothing);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('"Show me how" in the button sheet replays the tips', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const Key('quick-add')));
    await settle(tester);
    await tester.ensureVisible(find.text('Show me how'));
    await settle(tester);
    await tester.tap(find.text('Show me how'));
    await settle(tester);
    expect(find.text('Swipe between pages'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await settle(tester);
    expect(find.byKey(const Key('first-run-tips')), findsNothing);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a meal combo adds every food of it in one tap', (tester) async {
    final db = await pumpApp(tester);
    unawaited(
      GoRouter.of(
        tester.element(find.byType(PageView)),
      ).push<void>('/food/add/${dayKey(DateTime.now())}/lunch'),
    );
    await settle(tester);
    expect(find.text('Lunch combos'), findsOneWidget);
    expect(find.text('Dal chawal'), findsOneWidget);
    // Its details first, then the + on the card.
    await tester.tap(find.text('Dal chawal'));
    await settle(tester);
    expect(find.text('Add all to Lunch'), findsOneWidget);
    expect(find.text('Rice, white, cooked'), findsWidgets);
    await tester.tapAt(const Offset(180, 40));
    await settle(tester);
    await tester.tap(find.byTooltip('Add Dal chawal'));
    await settle(tester);
    final logs = (await tester.runAsync(() => db.select(db.foodLogs).get()))!;
    expect(logs.map((l) => l.name).toSet(), {
      'Dal tadka',
      'Rice, white, cooked',
      'Green salad',
    });
    expect(logs.every((l) => l.meal == Meal.lunch), isTrue);
    expect(find.text('Added Dal chawal'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('burned / to burn on Today, and the burn in full on Workouts', (
    tester,
  ) async {
    final now = DateTime.now();
    await pumpApp(
      tester,
      seed: (db) async {
        await db.updateSettings(
          const SettingsCompanion(
            heightMm: Value(1800),
            birthYear: Value(1996),
            sex: Value(Sex.male),
            weightGoal: Value(WeightGoal.lose),
            weeklyChangeGrams: Value(500),
            calorieGoal: Value(2000),
          ),
        );
        await db.addBodyEntries(now.subtract(const Duration(days: 1)), {
          BodyMetric.weight: 80000,
        });
        await db.addBikeRide(
          BikeRidesCompanion.insert(
            startedAt: now.subtract(const Duration(minutes: 50)),
            endedAt: now.subtract(const Duration(minutes: 10)),
            movingSeconds: 2400,
            revolutions: 2400,
            distanceMeters: 12000,
            kcal: 300,
          ),
        );
      },
    );
    // Top right of Today: burned / to burn.
    expect(find.byKey(const Key('burn-pill')), findsOneWidget);
    expect(find.textContaining('300 / '), findsOneWidget);
    // A tap opens the Workouts tab, with the burn in full.
    await tester.tap(find.byKey(const Key('burn-pill')));
    await settle(tester);
    expect(
      tester.widget<PageView>(find.byType(PageView)).controller!.page!.round(),
      1,
    );
    expect(find.text('Calories burned today'), findsOneWidget);
    expect(find.textContaining('to lose about 0.5 kg a week'), findsOneWidget);
    await scrollToMiddle(tester, find.text('How your target is worked out'));
    expect(find.text('Burn through activity'), findsOneWidget);
    expect(find.text('300 kcal'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a 60-minute run from a watch, logged by hand, counts toward '
      'the burn; the burn sections fold away', (tester) async {
    final db = await pumpApp(tester);
    await goToTab(tester, 'Workouts');
    await scrollToMiddle(tester, find.byKey(const Key('log-activity')));
    await tester.tap(find.byKey(const Key('log-activity')));
    await settle(tester);
    expect(find.text('Log an activity'), findsOneWidget);
    // Running is picked; 60 minutes; the watch said 537 kcal.
    await tester.ensureVisible(find.widgetWithText(ActionChip, '60 min'));
    await settle(tester);
    await tester.tap(find.widgetWithText(ActionChip, '60 min'));
    await settle(tester);
    // The estimate for 70 kg first, beyond resting: (9.8 − 1) MET x 70 kg
    // x 1 h — a watch's "active calories".
    expect(
      tester
          .widget<TextField>(find.byKey(const Key('activity-kcal')))
          .controller!
          .text,
      '616',
    );
    await tester.enterText(find.byKey(const Key('activity-kcal')), '537');
    // The sheet's button (the page behind has one too).
    await tester.ensureVisible(
      find.widgetWithText(FilledButton, 'Log activity').last,
    );
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Log activity').last);
    await settle(tester);
    final logged = (await tester.runAsync(
      () => db.select(db.activities).get(),
    ))!;
    expect(logged.single.kind, ActivityKind.running);
    expect(logged.single.minutes, 60);
    expect(logged.single.kcal, 537);

    // In the burn: "Running · 60 min · 537 kcal", and the total.
    expect(
      find.textContaining('Running  60 min', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('537 kcal'), findsOneWidget);
    expect(find.text('537'), findsWidgets);

    // Folded away, and back.
    await tester.tap(find.byTooltip('Hide').first);
    await settle(tester);
    expect(
      find.textContaining('Running  60 min', findRichText: true),
      findsNothing,
    );
    await tester.tap(find.byTooltip('Show').first);
    await settle(tester);
    expect(
      find.textContaining('Running  60 min', findRichText: true),
      findsOneWidget,
    );

    // Removed by mistake? Gone from the burn.
    await tester.tap(find.byTooltip('Remove Running'));
    await settle(tester);
    expect(
      await tester.runAsync(() => db.select(db.activities).get()),
      isEmpty,
    );
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('slide to "Tab bar" while holding: a tab bar replaces the '
      'button; a long press on it, or Settings, brings the button back', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    // The switch, bottom left, level with the button.
    await holdAndSlide(tester, const Offset(-235, 0));
    expect((await tester.runAsync(db.getSettings))!.navStyle, 'bar');
    expect(find.byKey(const Key('tab-bar')), findsOneWidget);
    expect(find.byKey(const Key('quick-add')), findsNothing);
    // The bar works.
    await tester.tap(find.text('Food').last);
    await settle(tester);
    expect(
      tester.widget<PageView>(find.byType(PageView)).controller!.page!.round(),
      2,
    );
    // A long press on the bar turns it straight into the button — no
    // question first.
    await tester.longPress(find.byKey(const Key('tab-bar')));
    await settle(tester);
    expect(find.text('Switch to the FITNS button'), findsNothing);
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.navStyle, 'button');
    expect(find.byKey(const Key('quick-add')), findsOneWidget);
    expect(find.byKey(const Key('tab-bar')), findsNothing);

    // And in Settings, both ways — once the "Tab bar on" note has gone.
    await tester.pump(const Duration(seconds: 6));
    await settle(tester);
    Future<void> pickNav(String label) async {
      await openSettings(tester);
      await openSettingsPage(tester, 'settings-navigation');
      await tester.tap(
        find.descendant(
          of: find.byKey(const Key('nav-mode')),
          matching: find.text(label),
        ),
      );
      await settle(tester);
      await tester.pageBack();
      await settle(tester);
      await tester.pageBack();
      await settle(tester);
    }

    await pickNav('Tab bar');
    expect(find.byKey(const Key('tab-bar')), findsOneWidget);
    await pickNav('FITNS button');
    expect(find.byKey(const Key('quick-add')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Today has the day at a glance, under what to do next', (
    tester,
  ) async {
    await pumpApp(tester);
    expect(find.byKey(const Key('coach-hero')), findsOneWidget);
    expect(find.byKey(const Key('quick-log')), findsOneWidget);
    await scrollToMiddle(tester, find.byKey(const Key('glance-workouts')));
    for (final key in [
      'glance-steps',
      'glance-food',
      'glance-water',
      'glance-sleep',
      'glance-weight',
      'glance-workouts',
    ]) {
      expect(find.byKey(Key(key)), findsOneWidget, reason: key);
    }
    // Each one a tap from its page: water, here.
    await tester.tap(find.byKey(const Key('glance-water')));
    await settle(tester);
    expect(find.text('Water reminders'), findsWidgets);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the hold menu holds only the shortcuts picked, in order', (
    tester,
  ) async {
    await pumpApp(
      tester,
      seed: (db) => db.updateSettings(
        const SettingsCompanion(
          holdShortcuts: Value('water,food'),
          holdTabs: Value(false),
        ),
      ),
    );
    final gesture = await tester.startGesture(
      tester.getCenter(find.byKey(const Key('quick-add'))),
    );
    await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Quick add'), findsOne);
    // No pages, so no "Go to".
    expect(find.text('Go to'), findsNothing);
    // Straight up, the innermost bubble: the first pick, Add water.
    for (var i = 1; i <= 4; i++) {
      await gesture.moveBy(const Offset(-4, -100) / 4);
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await settle(tester);
    expect(find.text('Add water'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Settings → Navigation → Customize: hold menu shortcuts, the '
      'tab bar\'s style and labels', (tester) async {
    final db = await pumpApp(tester);
    await openSettings(tester);
    await openSettingsPage(tester, 'settings-navigation');
    // The FITNS button: untick Add water, and the pages.
    await tester.tap(find.byKey(const Key('hold-water')));
    await settle(tester);
    expect(
      (await tester.runAsync(db.getSettings))!.holdShortcuts,
      'workout,food,weight,sleep,steps,cycling',
    );
    await scrollToMiddle(tester, find.byKey(const Key('hold-tabs')));
    await tester.tap(find.byKey(const Key('hold-tabs')));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.holdTabs, isFalse);

    // The tab bar: classic, then no labels.
    await tester.drag(find.byType(ListView).last, const Offset(0, 2000));
    await settle(tester);
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('nav-mode')),
        matching: find.text('Tab bar'),
      ),
    );
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.navStyle, 'bar');
    await tester.tap(find.text('Classic'));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.tabBarStyle, 'classic');
    await tester.tap(find.byKey(const Key('tab-labels')));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.tabLabels, isFalse);

    // Back on the tabs: Material's bar, icons only.
    await tester.pageBack();
    await settle(tester);
    await tester.pageBack();
    await settle(tester);
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).labelBehavior,
      NavigationDestinationLabelBehavior.alwaysHide,
    );
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the floating tab bar: a capsule over the page, labels on, '
      'tabs that switch', (tester) async {
    await pumpApp(
      tester,
      seed: (db) =>
          db.updateSettings(const SettingsCompanion(navStyle: Value('bar'))),
    );
    expect(find.byType(FloatingTabBar), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    await tester.tap(find.byKey(const Key('tab-2')));
    await settle(tester);
    expect(
      tester.widget<PageView>(find.byType(PageView)).controller!.page!.round(),
      2,
    );
    // Settings has its own place at the bar's end, as XPENC's More: it
    // opens over the tabs and the tab stays as it was.
    await tester.tap(find.byKey(const Key('tab-5')));
    await settle(tester);
    expect(find.byType(SettingsScreen), findsOneWidget);
    await tester.pageBack();
    await settle(tester);
    expect(
      tester.widget<PageView>(find.byType(PageView)).controller!.page!.round(),
      2,
    );
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('with the plain tab bar too, Settings is the last item', (
    tester,
  ) async {
    await pumpApp(
      tester,
      seed: (db) => db.updateSettings(
        const SettingsCompanion(
          navStyle: Value('bar'),
          tabBarStyle: Value('classic'),
        ),
      ),
    );
    expect(find.byType(NavigationBar), findsOneWidget);
    await tester.tap(find.byKey(const Key('tab-5')));
    await settle(tester);
    expect(find.byType(SettingsScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a theme from before the three looks opens as the closest one', (
    tester,
  ) async {
    final db = await pumpApp(
      tester,
      seed: (db) => db.updateSettings(
        const SettingsCompanion(
          themeMode: Value('midnight'),
          navStyle: Value('bar'),
        ),
      ),
    );
    ThemeData theme() => Theme.of(tester.element(find.byType(FloatingTabBar)));
    expect(theme().brightness, Brightness.dark);
    expect(theme().extension<AppLook>()!.style, AppStyle.classic);

    // Whichever wallpaper Glass had, it's on black now.
    await tester.runAsync(
      () => db.updateSettings(
        const SettingsCompanion(
          themeMode: Value('glass'),
          glassBackdrop: Value('aurora'),
        ),
      ),
    );
    await settle(tester);
    expect(theme().extension<AppLook>()!.style, AppStyle.glass);
    expect(theme().brightness, Brightness.dark);
    expect(theme().scaffoldBackgroundColor, Colors.black);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the weight guide fills in this person\'s numbers', (
    tester,
  ) async {
    await pumpApp(
      tester,
      seed: (db) async {
        await db.updateSettings(
          const SettingsCompanion(
            heightMm: Value(1750),
            birthYear: Value(1996),
            sex: Value(Sex.male),
            activityLevel: Value(ActivityLevel.moderate),
          ),
        );
        await db.addBodyEntries(DateTime(2026, 11, 20), {
          BodyMetric.weight: 70000,
        });
      },
    );
    await goToTab(tester, 'Body');
    await scrollToMiddle(tester, find.byKey(const Key('weight-guide')));
    await tester.tap(find.byKey(const Key('weight-guide')));
    await settle(tester);
    expect(find.text('How weight change works'), findsOneWidget);
    expect(find.byKey(const Key('guide-yours')), findsOneWidget);
    // 1.6–2.2 g a kg at 70 kg.
    expect(find.text('112–154 g a day'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('an accent colour from Settings takes over the app', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    await openSettings(tester);
    await openAppearance(tester);
    await scrollToMiddle(tester, find.byKey(const Key('accent-blue')));
    await tester.tap(find.byKey(const Key('accent-blue')));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.accentColor, 'blue');
    await tester.pageBack();
    await settle(tester);
    await tester.pageBack();
    await settle(tester);
    expect(
      Theme.of(
        tester.element(find.byKey(const Key('quick-add'))),
      ).colorScheme.secondary,
      AccentColor.blue.light,
    );
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('under Glass, with the floating bar, a page\'s button sits '
      'above it', (tester) async {
    await pumpApp(
      tester,
      seed: (db) => db.updateSettings(
        const SettingsCompanion(
          themeMode: Value('glass'),
          navStyle: Value('bar'),
        ),
      ),
    );
    await goToTab(tester, 'Body');
    // Scrolled: the title rides into the bar, nothing breaks.
    await tester.drag(
      find.byType(CustomScrollView).last,
      const Offset(0, -400),
    );
    await settle(tester);
    final fab = tester.getRect(find.byType(FloatingActionButton).last);
    final bar = tester.getRect(find.byType(FloatingTabBar));
    expect(fab.bottom, lessThanOrEqualTo(bar.top + 1));
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('progress photos: Before and Now by pose, with the weight '
      'change, open a comparison', (tester) async {
    await pumpApp(
      tester,
      seed: (db) async {
        await db.addBodyEntries(DateTime(2026, 10, 1, 8), {
          BodyMetric.weight: 60000,
        });
        await db.addBodyEntries(DateTime(2026, 11, 12, 8), {
          BodyMetric.weight: 62500,
        });
        await db.addProgressPhoto(
          '/nowhere/a.jpg',
          at: DateTime(2026, 10, 1, 9),
          pose: 'front',
        );
        await db.addProgressPhoto(
          '/nowhere/b.jpg',
          at: DateTime(2026, 10, 20, 9),
          pose: 'side',
        );
        await db.addProgressPhoto(
          '/nowhere/c.jpg',
          at: DateTime(2026, 11, 12, 9),
          pose: 'front',
        );
      },
    );
    await goToTab(tester, 'Body');
    await scrollToMiddle(tester, find.byKey(const Key('photo-hero')));
    // Front with front: the side photo between them is skipped.
    expect(find.text('6 weeks apart · +2.5 kg'), findsOneWidget);
    expect(find.text('See all (3)'), findsOneWidget);
    await tester.tap(find.byKey(const Key('photo-hero')));
    await settle(tester);
    expect(find.text('6 weeks apart'), findsOneWidget);
    expect(find.textContaining('60 kg → 62.5 kg'), findsOneWidget);
    await tester.tap(find.text('Slider'));
    await settle(tester);
    expect(find.byKey(const Key('compare-slider')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Settings is on the FITNS button (as in XPENC) and the gear: '
      'sorted into pages, each opens, and search finds a setting', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    // On the FITNS button's sheet, after the tabs: it opens the page.
    await tester.tap(find.byKey(const Key('quick-add')));
    await settle(tester);
    await tester.tap(find.text('Settings').last);
    await settle(tester);
    expect(find.byKey(const Key('settings-search')), findsOneWidget);
    // The PageView stays on Today: Settings isn't a tab.
    await tester.pageBack();
    await settle(tester);
    expect(
      tester.widget<PageView>(find.byType(PageView)).controller!.page!.round(),
      0,
    );

    // Daily reminders: one switch for workout, water and meals.
    await openSettings(tester);
    await openSettingsPage(tester, 'settings-notifications');
    await tester.tap(find.byKey(const Key('daily-reminders')));
    await settle(tester);
    final s = (await tester.runAsync(db.getSettings))!;
    expect(s.workoutReminderMinute, 18 * 60);
    expect(s.waterReminders, isTrue);
    expect(s.mealReminders, isTrue);
    expect(find.text('Meal reminders'), findsOneWidget);
    await tester.pageBack();
    await settle(tester);
    for (final (key, title) in const [
      ('settings-you', 'You'),
      ('settings-activity', 'Steps & activity'),
      ('settings-workouts', 'Workouts'),
      ('settings-cycling', 'Cycling'),
      ('settings-navigation', 'Navigation'),
      ('settings-plan', 'Goal, food & water'),
      ('settings-notifications', 'Notifications'),
      ('settings-data', 'Your data'),
    ]) {
      await openSettingsPage(tester, key);
      expect(
        find.descendant(of: find.byType(AppBar), matching: find.text(title)),
        findsOneWidget,
      );
      if (key == 'settings-activity') {
        // Walks, runs, rides and sleep that log themselves, each a switch.
        await scrollToMiddle(tester, find.byKey(const Key('auto-cycle')));
        for (final k in ['auto-walk', 'auto-run', 'auto-cycle']) {
          expect(find.byKey(Key(k)), findsOneWidget);
        }
        expect(find.byKey(const Key('auto-detect-sleep')), findsOneWidget);
      }
      await tester.pageBack();
      await settle(tester);
    }

    // Bike ride in the notification bar: in Cycling and in Notifications.
    await openSettingsPage(tester, 'settings-cycling', up: true);
    expect(find.byKey(const Key('ride-bar')), findsOneWidget);
    await tester.pageBack();
    await settle(tester);

    await scrollToMiddle(
      tester,
      find.byKey(const Key('settings-search')),
      up: true,
    );
    await tester.enterText(find.byKey(const Key('settings-search')), 'bike');
    await settle(tester);
    await tester.tap(
      find.byKey(const Key('found-Bike ride in notification bar')),
    );
    await settle(tester);
    expect(find.text('Bike ride in notification bar'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Add with AI: paste the reply, and the foods are saved and '
      'logged; a food already saved is reused', (tester) async {
    final db = await pumpApp(
      tester,
      seed: (db) => db.saveFood(
        name: 'Poha',
        servingLabel: '1 plate',
        kcal: 250,
        proteinTenths: 50,
        carbsTenths: 400,
        fatTenths: 80,
      ),
    );
    final today = DateTime.now();
    unawaited(
      GoRouter.of(
        tester.element(find.byType(PageView)),
      ).push<void>('/food/add/${dayKey(today)}/breakfast'),
    );
    await settle(tester);
    await tester.tap(find.byKey(const Key('food-ai')));
    await settle(tester);
    expect(find.text('Send the prompt to an AI'), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('ai-answer')),
      'FOOD | Poha | 1 plate | 1 | 250 | 5 | 40 | 8\n'
      'FOOD | Masala chai | 1 cup (150 ml) | 2 | 90 | 3 | 12 | 3',
    );
    await settle(tester);
    expect(find.text('Found 2'), findsOneWidget);
    // To the bottom of the page (a drag would land in the text box).
    final list = tester.state<ScrollableState>(
      find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    for (var i = 0; i < 3; i++) {
      list.position.jumpTo(list.position.maxScrollExtent);
      await settle(tester);
    }
    await tester.tap(find.byKey(const Key('ai-add')));
    await settle(tester);
    expect(
      find.text('Added 2 foods to Breakfast · 1 new food saved'),
      findsOneWidget,
    );

    final foods = await tester.runAsync(() => db.select(db.foods).get());
    expect(foods!.map((f) => f.name), unorderedEquals(['Poha', 'Masala chai']));
    final logs = await tester.runAsync(() => db.select(db.foodLogs).get());
    expect(
      logs!.map((l) => (l.name, l.kcal, l.meal)),
      unorderedEquals([
        ('Poha', 250, Meal.breakfast),
        ('Masala chai', 180, Meal.breakfast),
      ]),
    );
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Add with AI from the Food page: a whole thali at once, '
      'new items created, the plate saved as one food', (tester) async {
    final db = await pumpApp(tester);
    await goToTab(tester, 'Food');
    await tester.tap(find.byKey(const Key('food-tab-ai')));
    await settle(tester);
    expect(find.text('Send the prompt to an AI'), findsOneWidget);
    // Pasted with its line breaks lost, as chat apps sometimes do.
    await tester.enterText(
      find.byKey(const Key('ai-answer')),
      'PLATE | Veg thali FOOD | Roti | 1 roti (40 g) | 3 | 120 | 3.5 | 20 | 3 '
      'FOOD | Dal tadka | 1 bowl (200 g) | 1 | 210 | 11 | 28 | 6 '
      'FOOD | Rice | 1 cup (160 g) | 1 | 205 | 4.3 | 45 | 0.4',
    );
    await settle(tester);
    expect(find.text('Found 3'), findsOneWidget);
    final list = tester.state<ScrollableState>(
      find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    Future<void> toBottom() async {
      for (var i = 0; i < 3; i++) {
        list.position.jumpTo(list.position.maxScrollExtent);
        await settle(tester);
      }
    }

    await toBottom();
    await tester.tap(find.byKey(const Key('ai-meal-lunch')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('ai-plate')));
    await settle(tester);
    expect(find.widgetWithText(TextField, 'Veg thali'), findsOneWidget);
    await toBottom();
    expect(find.text('Add the plate (3 foods)'), findsOneWidget);
    await tester.tap(find.byKey(const Key('ai-add')));
    await settle(tester);
    expect(
      find.text('Added Veg thali to Lunch · 4 new foods saved'),
      findsOneWidget,
    );

    final foods = await tester.runAsync(() => db.select(db.foods).get());
    expect(
      foods!.map((f) => f.name),
      unorderedEquals(['Roti', 'Dal tadka', 'Rice', 'Veg thali']),
    );
    final plate = foods.firstWhere((f) => f.name == 'Veg thali');
    expect(plate.kcal, 360 + 210 + 205);
    final logs = await tester.runAsync(() => db.select(db.foodLogs).get());
    expect(logs!.map((l) => (l.name, l.kcal, l.meal)), [
      ('Veg thali', 775, Meal.lunch),
    ]);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Start ride asks for location first, then starts the ride', (
    tester,
  ) async {
    final calls = <String>[];
    var allowed = false;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(const MethodChannel('fitns/ride'), (
      call,
    ) async {
      calls.add(call.method);
      return switch (call.method) {
        'available' || 'hasGps' || 'locationOn' || 'start' => true,
        'locationAllowed' => allowed,
        'locationBlocked' => false,
        'requestLocation' => allowed = true,
        _ => null,
      };
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(
        const MethodChannel('fitns/ride'),
        null,
      ),
    );
    await pumpApp(tester);
    unawaited(
      GoRouter.of(tester.element(find.byType(PageView))).push('/cycling'),
    );
    await settle(tester);
    calls.clear();
    await tester.tap(find.text('Start ride').first);
    await settle(tester);
    // Why, before Android asks.
    expect(find.text('Allow location for your ride'), findsOneWidget);
    expect(calls, isNot(contains('start')));
    await tester.tap(find.text('Allow'));
    await settle(tester);
    expect(calls, containsAllInOrder(['requestLocation', 'start']));
    // Allowed now: the next ride starts without asking.
    calls.clear();
    await tester.tap(find.text('Start ride').first);
    await settle(tester);
    expect(find.text('Allow location for your ride'), findsNothing);
    expect(calls, contains('start'));
    expect(calls, isNot(contains('requestLocation')));
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the gear on Today opens Settings, whose first card holds '
      'the three looks', (tester) async {
    final db = await pumpApp(tester);
    await tester.tap(find.byKey(const Key('today-settings')));
    await settle(tester);
    await openAppearance(tester);
    expect(find.text('Themes & appearance'), findsOneWidget);
    for (final look in AppStyle.values) {
      expect(find.byKey(Key('theme-${look.name}')), findsOneWidget);
    }
    await tester.tap(find.text('Dark'));
    await settle(tester);
    expect((await tester.runAsync(db.getSettings))!.themeMode, 'classic:dark');
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('gaining has no burn target: the plan covers activity, and '
      'burning past it is eaten back', (tester) async {
    final now = DateTime.now();
    await pumpApp(
      tester,
      seed: (db) async {
        await db.updateSettings(
          SettingsCompanion(
            heightMm: const Value(1800),
            // Thirty, whatever the year.
            birthYear: Value(now.year - 30),
            sex: const Value(Sex.male),
            weightGoal: const Value(WeightGoal.gain),
            weeklyChangeGrams: const Value(500),
            calorieGoal: const Value(3000),
          ),
        );
        await db.addBodyEntries(now.subtract(const Duration(days: 1)), {
          BodyMetric.weight: 80000,
        });
        await db.addBikeRide(
          BikeRidesCompanion.insert(
            startedAt: now.subtract(const Duration(minutes: 50)),
            endedAt: now.subtract(const Duration(minutes: 10)),
            movingSeconds: 2400,
            revolutions: 2400,
            distanceMeters: 12000,
            kcal: 600,
          ),
        );
      },
    );
    // Today's pill: just what's burned, no "of" a target.
    expect(find.textContaining('600 / '), findsNothing);
    await tester.tap(find.byKey(const Key('burn-pill')));
    await settle(tester);
    // 3,000 − 2,136 − 500 = 364 covered; 600 burned → 236 to eat back.
    expect(find.text('Plan covers'), findsOneWidget);
    expect(find.text('Eat back'), findsOneWidget);
    expect(find.text('236'), findsOneWidget);
    expect(find.textContaining('eat it back today'), findsOneWidget);
    expect(find.text('How your target is worked out'), findsNothing);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('sheets open above the tab bar', (tester) async {
    await pumpApp(
      tester,
      seed: (db) => db.updateSettings(
        const SettingsCompanion(
          themeMode: Value('glass'),
          navStyle: Value('bar'),
        ),
      ),
    );
    await goToTab(tester, 'Body');
    await tester.tap(find.byType(FloatingActionButton).last);
    await settle(tester);
    final sheet = find.byType(BottomSheet);
    expect(sheet, findsOneWidget);
    // On the app's own navigator, over the shell and its bar.
    final root = tester.state<NavigatorState>(find.byType(Navigator).first);
    expect(Navigator.of(tester.element(sheet)), root);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('photos: select several in the gallery and delete them; the '
      'viewer has its buttons in view', (tester) async {
    final db = await pumpApp(
      tester,
      seed: (db) async {
        for (var i = 0; i < 4; i++) {
          await db.addProgressPhoto(
            '/nowhere/$i.jpg',
            at: DateTime(2026, 11, 1 + i * 7, 9),
            pose: 'front',
          );
        }
      },
    );
    await goToTab(tester, 'Body');
    await scrollToMiddle(tester, find.byKey(const Key('photos-all')));
    await tester.tap(find.byKey(const Key('photos-all')));
    await settle(tester);
    final photos = (await tester.runAsync(
      () => db.watchProgressPhotos().first,
    ))!;
    // Hold one to start picking, tap another.
    await tester.longPress(find.byKey(Key('photo-${photos[0].id}')));
    await settle(tester);
    await tester.tap(find.byKey(Key('photo-${photos[1].id}')));
    await settle(tester);
    expect(find.text('2 selected'), findsOneWidget);
    await tester.tap(find.byKey(const Key('photos-delete-selected')));
    await settle(tester);
    expect(find.text('Delete 2 photos?'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Delete'));
    await settle(tester);
    expect(
      (await tester.runAsync(() => db.watchProgressPhotos().first))!,
      hasLength(2),
    );
    // A photo full screen: zoomable, with Compare / Date / Pose / Delete.
    await tester.tap(find.byKey(Key('photo-${photos[3].id}')));
    await settle(tester);
    expect(find.byType(InteractiveViewer), findsOneWidget);
    for (final k in ['compare', 'date', 'pose', 'delete']) {
      expect(find.byKey(Key('viewer-$k')), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a fast starts from the Food page, shows on Today, and ends', (
    tester,
  ) async {
    final db = await pumpApp(tester);
    await goToTab(tester, 'Food');
    await settle(tester);
    await scrollToMiddle(tester, find.byKey(const Key('fast-start')));
    await tester.tap(find.byKey(const Key('fast-start')));
    await settle(tester);
    // The first time, a word of care before fasting.
    expect(find.textContaining('Skip fasting if'), findsOneWidget);
    await tester.tap(find.byKey(const Key('fast-18')));
    await tester.pump();
    await tester.tap(find.byKey(const Key('fast-go')));
    await settle(tester);
    final s = (await tester.runAsync(db.getSettings))!;
    expect(s.fastStartedAt, isNotNull);
    expect(s.fastHours, 18);
    expect(find.byKey(const Key('fast-elapsed')), findsOneWidget);

    await goToTab(tester, 'Today');
    await settle(tester);
    await scrollToMiddle(tester, find.byKey(const Key('fast-end')));
    expect(find.text('18:6'), findsOneWidget);
    await tester.tap(find.byKey(const Key('fast-end')));
    await settle(tester);
    // Ended within a minute: a mistake, not a fast to keep.
    expect(find.text('Fast cancelled'), findsOneWidget);
    expect((await tester.runAsync(db.getSettings))!.fastStartedAt, isNull);
    expect(find.byKey(const Key('fast-end')), findsNothing);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('food is planned ahead, and a logged food repeats by itself', (
    tester,
  ) async {
    final db = await pumpApp(
      tester,
      seed: (db) => db.quickAddFood(
        day: DateTime.now(),
        meal: Meal.breakfast,
        kcal: 120,
        name: 'Masala chai',
      ),
    );
    await goToTab(tester, 'Food');
    await settle(tester);

    // Repeat today's chai on every day.
    await scrollToMiddle(tester, find.text('Masala chai'));
    await tester.tap(find.text('Masala chai'));
    await settle(tester);
    await tester.tap(find.byKey(const Key('food-log-repeat')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('weekdays-ok')));
    await settle(tester);
    expect(
      find.textContaining('Masala chai repeats · Every day'),
      findsOneWidget,
    );
    final repeats = (await tester.runAsync(() => db.watchRepeatFoods().first))!;
    expect(repeats.single.name, 'Masala chai');
    // Already in today: not logged twice.
    final today = (await tester.runAsync(
      () => db.watchFoodLogs(DateTime.now()).first,
    ))!;
    expect(today, hasLength(1));

    // Tomorrow: a plan, with no water to log.
    await scrollToMiddle(tester, find.byTooltip('Next day'), up: true);
    await tester.tap(find.byTooltip('Next day'));
    await settle(tester);
    expect(find.text('Tomorrow'), findsOneWidget);
    expect(find.byKey(const Key('food-planned-note')), findsOneWidget);
    expect(find.byKey(const Key('repeat-foods-card')), findsOneWidget);
    expect(find.widgetWithText(ActionChip, '250 ml'), findsNothing);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a superset shows A1 and A2, and only the last one rests', (
    tester,
  ) async {
    late int workoutId;
    await pumpApp(
      tester,
      seed: (db) async {
        final ids = [
          for (final key in ['bench_press_bb', 'bent_over_row_bb'])
            (await (db.select(
              db.exercises,
            )..where((e) => e.seedKey.equals(key))).getSingle()).id,
        ];
        final routine = await db.saveRoutine(
          name: 'Push pull',
          items: [
            for (final id in ids)
              (exerciseId: id, targetSets: 2, targetReps: 8, restSeconds: 90),
          ],
          supersets: [0, 0],
        );
        workoutId = await db.startWorkout(routineId: routine);
        await db.beginWorkout(workoutId);
      },
    );
    unawaited(
      GoRouter.of(
        tester.element(find.byType(PageView)),
      ).push<void>('/workout/$workoutId/log'),
    );
    await settle(tester);
    expect(find.text('SUPERSET A1'), findsOneWidget);
    expect(
      find.textContaining('straight to the next, no rest'),
      findsOneWidget,
    );
    await scrollToMiddle(tester, find.text('SUPERSET A2'));
    expect(find.text('SUPERSET A2'), findsOneWidget);
    expect(find.textContaining('rest 1 min 30 s'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the weight trend says when the goal is reached, and calms a '
      'sudden jump', (tester) async {
    final today = startOfDay(DateTime.now());
    await pumpApp(
      tester,
      seed: (db) async {
        await db.updateSettings(
          const SettingsCompanion(
            weightGoal: Value(WeightGoal.lose),
            targetWeightGrams: Value(75000),
            weeklyChangeGrams: Value(500),
          ),
        );
        for (var d = 28; d >= 2; d -= 2) {
          await db.addBodyEntries(today.subtract(Duration(days: d)), {
            BodyMetric.weight: 80000 - (28 - d) * 70,
          });
        }
        // Yesterday's dinner was salty.
        await db.addBodyEntries(today, {BodyMetric.weight: 79400});
      },
    );
    await goToTab(tester, 'Body');
    await settle(tester);
    await scrollToMiddle(tester, find.byKey(const Key('weight-forecast')));
    expect(
      find.textContaining('At this pace you reach 75 kg around'),
      findsOneWidget,
    );
    expect(find.textContaining('On your plan (0.5 kg a week)'), findsOneWidget);
    expect(find.byKey(const Key('weight-water-note')), findsOneWidget);
    expect(find.textContaining('too fast to be fat'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });
}
