import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/core/steps/auto_detect.dart';
import 'package:fitns/data/backup.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/features/trips/speed_route.dart';
import 'package:fitns/features/workouts/active_workout_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_harness.dart';
import 'fake_conectr.dart';

/// The coach in the whole app: what waits for a yes, what to do next, and
/// what comes in through CONECTR.
void main() {
  // Early afternoon, so the coach isn't sending anyone to bed.
  final now = DateTime(2026, 12, 24, 13);
  late FakeConectr conectr;
  setUp(() => conectr = FakeConectr());

  Future<void> aiOn(AppDatabase db) =>
      db.updateSettings(const SettingsCompanion(conectrAi: Value(true)));

  Future<List<T>> rows<T>(
    WidgetTester tester,
    Future<List<T>> Function() get,
  ) async => (await tester.runAsync(get))!;

  group('from an AI app', () {
    void iceCream() => conectr.suggest('ice', 'add_food', {
      'name': 'Ice cream',
      'serving': '1 bowl',
      'kcal': 210,
      'proteinG': 3.5,
      'meal': 'snack',
    });

    testWidgets('"I ate ice cream" waits on Today, and one tap logs it', (
      tester,
    ) async {
      iceCream();
      final db = await pumpApp(tester, conectr: conectr, now: now, seed: aiOn);
      expect(find.text('Claude suggests'), findsOneWidget);
      expect(find.text('Ice cream, 1 bowl'), findsOneWidget);
      // Not in the log until it's answered.
      expect(await rows(tester, db.select(db.foodLogs).get), isEmpty);

      await tester.tap(find.text('Add to log'));
      await settle(tester);
      expect(find.text('Claude suggests'), findsNothing);
      final log = (await rows(tester, db.select(db.foodLogs).get)).single;
      expect((log.name, log.kcal, log.meal), ('Ice cream', 210, Meal.snacks));
      expect(conectr.answers.single.status, 'applied');

      await tester.tap(find.text('Undo'));
      await settle(tester);
      expect(await rows(tester, db.select(db.foodLogs).get), isEmpty);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });

    testWidgets('one that comes in while FITNS is open shows at once; No '
        'logs nothing', (tester) async {
      final db = await pumpApp(tester, conectr: conectr, now: now, seed: aiOn);
      expect(find.text('Claude suggests'), findsNothing);
      iceCream();
      await settle(tester);
      expect(find.text('Claude suggests'), findsOneWidget);
      await tester.tap(find.text('No'));
      await settle(tester);
      expect(find.text('Claude suggests'), findsNothing);
      expect(conectr.answers.single.status, 'rejected');
      expect(await rows(tester, db.select(db.foodLogs).get), isEmpty);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });

    testWidgets('Accept on CONECTR\'s notification adds it, once, without '
        'asking again', (tester) async {
      iceCream();
      conectr.accepted = 'ice';
      final db = await pumpApp(tester, conectr: conectr, now: now, seed: aiOn);
      expect(find.text('Claude suggests'), findsNothing);
      expect(find.text('Added Ice cream, 1 bowl'), findsOneWidget);
      expect(await rows(tester, db.select(db.foodLogs).get), hasLength(1));
      expect(conectr.answers.single.status, 'applied');

      await tester.tap(find.text('Undo'));
      await settle(tester);
      expect(await rows(tester, db.select(db.foodLogs).get), isEmpty);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });

    testWidgets('a tip accepted there stays to be read, and one that makes no '
        'sense says why', (tester) async {
      conectr
        ..suggest('tip', 'add_tip', {'text': 'Walk after lunch'})
        ..suggest('odd', 'add_food', {'name': 'Air', 'kcal': 99999})
        ..accepted = 'tip';
      final db = await pumpApp(tester, conectr: conectr, now: now, seed: aiOn);
      expect(find.text('Walk after lunch'), findsOneWidget);
      conectr.accepted = 'odd';
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await settle(tester);
      expect(find.text('Dismiss'), findsOneWidget);
      expect(conectr.accepted, isNull);
      expect(conectr.answers, isEmpty);
      expect(await rows(tester, db.select(db.foodLogs).get), isEmpty);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });

    testWidgets('with AI suggestions off, an Accept adds nothing', (
      tester,
    ) async {
      iceCream();
      conectr.accepted = 'ice';
      final db = await pumpApp(tester, conectr: conectr, now: now);
      expect(await rows(tester, db.select(db.foodLogs).get), isEmpty);
      expect(conectr.answers, isEmpty);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });

    testWidgets('water mentioned last night says so, and counts for then', (
      tester,
    ) async {
      final night = DateTime(2026, 12, 23, 22, 40);
      conectr.suggest('w', 'add_water', {'ml': 250}, at: night);
      final db = await pumpApp(tester, conectr: conectr, now: now, seed: aiOn);
      expect(find.text('For yesterday'), findsOneWidget);
      await tester.tap(find.text('Add to log'));
      await settle(tester);
      final log = (await rows(tester, db.select(db.waterLogs).get)).single;
      expect(log.loggedAt, night);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });

    testWidgets('one that makes no sense says why, and the AI app hears it', (
      tester,
    ) async {
      conectr.suggest('odd', 'add_food', {
        'name': 'Cake',
        'kcal': 99999,
      }, summary: 'Log a cake');
      final db = await pumpApp(tester, conectr: conectr, now: now, seed: aiOn);
      expect(find.text('Log a cake'), findsOneWidget);
      expect(find.text('Add to log'), findsNothing);
      await tester.tap(find.text('Dismiss'));
      await settle(tester);
      expect(conectr.answers.single.status, 'failed');
      expect(conectr.answers.single.result, contains('error'));
      expect(await rows(tester, db.select(db.foodLogs).get), isEmpty);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });

    testWidgets('with the switch off nothing is shared and nothing shows', (
      tester,
    ) async {
      iceCream();
      await pumpApp(tester, conectr: conectr, now: now);
      expect(find.text('Claude suggests'), findsNothing);
      expect(conectr.snapshots, isEmpty);
      await unmount(tester);
    });
  });

  group('logged by itself', () {
    testWidgets('a walk is in the log and on Today; the cross takes it out, '
        'Undo puts it back', (tester) async {
      final db = await pumpApp(
        tester,
        conectr: conectr,
        now: now,
        seed: (db) => bookDetected(db, [
          (
            kind: ActivityKind.walking,
            start: DateTime(2026, 12, 24, 8),
            end: DateTime(2026, 12, 24, 8, 34),
            steps: 3700,
          ),
        ]),
      );
      await scrollToMiddle(tester, find.text('Walk, 34 min'));
      expect(find.text('Logged by itself'), findsOneWidget);
      expect(find.textContaining('3,700 steps, 8:00'), findsOneWidget);

      await tester.tap(find.byTooltip('Not a workout'));
      await settle(tester);
      expect(find.text('Walk, 34 min'), findsNothing);
      expect(find.text('Logged by itself'), findsNothing);
      expect(await rows(tester, db.select(db.activities).get), isEmpty);

      await tester.tap(find.text('Undo'));
      await settle(tester);
      expect(find.text('Walk, 34 min'), findsOneWidget);
      final walk = (await rows(tester, db.select(db.activities).get)).single;
      expect((walk.kind, walk.minutes), (ActivityKind.walking, 34));
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });

    testWidgets('a ride opens its details; one from the day before yesterday '
        'is no longer news', (tester) async {
      BikeRidesCompanion ride(DateTime start) => BikeRidesCompanion.insert(
        startedAt: start,
        endedAt: start.add(const Duration(minutes: 26)),
        movingSeconds: 22 * 60,
        revolutions: 1300,
        distanceMeters: 6500,
        kcal: 170,
        auto: const Value(true),
      );
      await pumpApp(
        tester,
        conectr: conectr,
        now: now,
        seed: (db) async {
          await db.addBikeRide(ride(DateTime(2026, 12, 23, 18)));
          await db.addBikeRide(ride(DateTime(2026, 12, 22, 18)));
        },
      );
      await scrollToMiddle(tester, find.text('Bike ride, 22 min'));
      expect(find.textContaining('6.5 km, yesterday 6:00'), findsOneWidget);
      await tester.tap(find.text('Bike ride, 22 min'));
      await settle(tester);
      expect(find.text('Burned'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });

    testWidgets('a ride recorded in ExoMaps comes in with its way', (
      tester,
    ) async {
      conectr.tripsFile = someTrips(day: now);
      final db = await pumpApp(
        tester,
        conectr: conectr,
        now: now,
        seed: (db) => db.updateSettings(
          const SettingsCompanion(conectrTrips: Value(true)),
        ),
      );
      await scrollToMiddle(tester, find.textContaining('Bike ride, '));
      final ride = (await rows(tester, db.select(db.bikeRides).get)).single;
      expect(ride.auto, isTrue);
      expect(ride.route, isNotEmpty);
      // Yesterday evening's walk is in the log too.
      expect(find.textContaining('Walk, '), findsOneWidget);
      expect(find.textContaining('from ExoMaps'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });
  });

  testWidgets('the coach on Today starts the workout it suggests', (
    tester,
  ) async {
    final db = await pumpApp(tester, conectr: conectr, now: now);
    final start = find.byKey(const Key('coach-action'));
    expect(
      find.descendant(of: start, matching: find.textContaining('Start ')),
      findsOneWidget,
    );
    await tester.tap(start);
    await settle(tester);
    expect(find.byType(ActiveWorkoutScreen), findsOneWidget);
    final sets = await rows(tester, db.select(db.workoutExercises).get);
    expect(sets, isNotEmpty);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('one line logs food, water and sleep together', (tester) async {
    final db = await pumpApp(tester, conectr: conectr, now: now);
    await scrollToMiddle(tester, find.byKey(const Key('quick-log')));
    await tester.tap(find.byKey(const Key('quick-log')));
    await settle(tester);
    // Nothing to log yet.
    expect(
      tester
          .widget<FilledButton>(find.byKey(const Key('quick-log-save')))
          .onPressed,
      isNull,
    );
    await tester.enterText(
      find.byKey(const Key('quick-log-text')),
      '2 eggs, 500 ml water, slept 7h, blorf',
    );
    await settle(tester);
    expect(find.text('Water'), findsWidgets);
    expect(find.textContaining('doesn\'t know this one'), findsOneWidget);
    await scrollIntoSheet(tester, find.text('Log 3 things'));
    await tester.tap(find.text('Log 3 things'));
    await settle(tester);
    expect((await rows(tester, db.select(db.waterLogs).get)).single.ml, 500);
    expect(await rows(tester, db.select(db.foodLogs).get), hasLength(1));
    expect(await rows(tester, db.select(db.sleepLogs).get), hasLength(1));
    await tester.tap(find.text('Undo'));
    await settle(tester);
    expect(await rows(tester, db.select(db.foodLogs).get), isEmpty);
    expect(await rows(tester, db.select(db.waterLogs).get), isEmpty);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the Coach tab: what to eat is logged in one tap', (
    tester,
  ) async {
    final db = await pumpApp(
      tester,
      conectr: conectr,
      now: now,
      seed: (db) => db.updateSettings(
        const SettingsCompanion(
          calorieGoal: Value(2200),
          proteinGoalG: Value(120),
        ),
      ),
    );
    await goToTab(tester, 'Coach');
    await scrollToMiddle(tester, find.text('What to eat'));
    expect(
      find.text('2,200 kcal and 120 g of protein to go today.'),
      findsOneWidget,
    );
    final add = find.byWidgetPredicate(
      (w) => w is Icon && (w.semanticLabel ?? '').startsWith('Log '),
    );
    await tester.tap(add.first);
    await settle(tester);
    expect(await rows(tester, db.select(db.foodLogs).get), hasLength(1));
    // Off to the AI apps' settings from here too.
    await scrollToMiddle(tester, find.byKey(const Key('ai-apps')));
    await tester.tap(find.byKey(const Key('ai-apps')));
    await settle(tester);
    expect(find.byKey(const Key('conectr-ai')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Settings, CONECTR: every switch starts off and does what it '
      'says', (tester) async {
    conectr.tripsFile = someTrips(day: DateTime.now());
    final db = await pumpApp(tester, conectr: conectr);
    await openSettings(tester);
    await openSettingsPage(tester, 'settings-conectr');
    expect(find.text('CONECTR is installed'), findsOneWidget);
    for (final key in ['conectr-ai', 'conectr-backup', 'conectr-trips']) {
      await scrollToMiddle(tester, find.byKey(Key(key)));
      expect(
        tester.widget<SwitchListTile>(find.byKey(Key(key))).value,
        isFalse,
        reason: key,
      );
    }
    expect(conectr.snapshots, isEmpty);
    expect(conectr.backups, isEmpty);

    // ExoMaps: the trips come over, and can be deleted again.
    await tester.tap(find.byKey(const Key('conectr-trips')));
    await settle(tester);
    expect(find.text('2 trips brought over'), findsOneWidget);
    await scrollToMiddle(tester, find.text('Delete these trips from FITNS'));
    await tester.tap(find.text('Delete these trips from FITNS'));
    await settle(tester);
    await tester.tap(find.widgetWithText(TextButton, 'Delete'));
    await settle(tester);
    expect(await rows(tester, db.select(db.trips).get), isEmpty);
    // Off again too, or they'd be back the next time FITNS opens.
    expect((await tester.runAsync(db.getSettings))!.conectrTrips, isFalse);

    // Backups: one at once.
    await scrollToMiddle(
      tester,
      find.byKey(const Key('conectr-backup')),
      up: true,
    );
    await tester.tap(find.byKey(const Key('conectr-backup')));
    await settle(tester);
    expect(conectr.backups.keys.single, endsWith('FITNSBACKUP.json'));

    // AI apps: on hands over a summary, off takes it back.
    await scrollToMiddle(tester, find.byKey(const Key('conectr-ai')), up: true);
    await tester.tap(find.byKey(const Key('conectr-ai')));
    await settle(tester);
    expect(conectr.snapshots.single, contains('fitns-ai'));
    await tester.tap(find.byKey(const Key('conectr-ai')));
    await settle(tester);
    expect(conectr.snapshots.last, isNull);
    expect((await tester.runAsync(db.getSettings))!.conectrAi, isFalse);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('Delete all data takes back what AI apps could read', (
    tester,
  ) async {
    conectr.suggest('w', 'add_water', {'ml': 250});
    final db = await pumpApp(tester, conectr: conectr, now: now, seed: aiOn);
    expect(find.text('Claude suggests'), findsOneWidget);
    expect(conectr.snapshots.last, isNotNull);

    await openSettings(tester);
    await openSettingsPage(tester, 'settings-data');
    await scrollToMiddle(tester, find.text('Delete all data'));
    await tester.tap(find.text('Delete all data'));
    await settle(tester);
    await tester.tap(find.text('Continue'));
    await settle(tester);
    await tester.tap(find.text('Delete everything'));
    await settle(tester);
    expect(conectr.snapshots.last, isNull);
    expect((await tester.runAsync(db.getSettings))!.conectrAi, isFalse);
    expect(find.text('Claude suggests', skipOffstage: false), findsNothing);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a ride from ExoMaps: the way by speed, area by area', (
    tester,
  ) async {
    conectr.tripsFile = someTrips(day: now);
    await pumpApp(
      tester,
      conectr: conectr,
      now: now,
      seed: (db) =>
          db.updateSettings(const SettingsCompanion(conectrTrips: Value(true))),
    );
    await goToTab(tester, 'Coach');
    await scrollToMiddle(tester, find.text('Where you went'));
    await tester.tap(find.text('See all'));
    await settle(tester);
    expect(find.text('Morning ride'), findsWidgets);
    expect(find.text('Evening walk'), findsOneWidget);
    await tester.tap(find.text('Morning ride').last);
    await settle(tester);
    expect(find.byType(SpeedRoute), findsWidgets);
    expect(find.byType(SpeedLegend), findsOneWidget);
    await scrollToMiddle(tester, find.text('Area by area'));
    // Named after the place saved there in ExoMaps.
    expect(find.text('River road'), findsOneWidget);
    await scrollToMiddle(tester, find.textContaining('Fastest'));
    await tester.tap(find.textContaining('Fastest'));
    await settle(tester);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a backup from another phone: Not now leaves it in Settings, '
      'and restoring it tells CONECTR', (tester) async {
    // What the other phone had: 72 kg.
    final json = (await tester.runAsync(() async {
      final other = AppDatabase(NativeDatabase.memory());
      await other.addBodyEntries(DateTime(2026, 12, 20), {
        BodyMetric.weight: 72000,
      });
      final text = await BackupService(other).export(now: now);
      await other.close();
      return text;
    }))!;
    conectr.pending = (sha: 'abc', device: 'Pixel 8', json: json);
    final db = await pumpApp(
      tester,
      conectr: conectr,
      now: now,
      seed: (db) => db.updateSettings(
        const SettingsCompanion(conectrBackup: Value(true)),
      ),
    );
    expect(find.text('Your backup from Pixel 8'), findsOneWidget);
    await tester.tap(find.text('Not now'));
    await settle(tester);
    expect(find.text('Your backup from Pixel 8'), findsNothing);

    await openSettings(tester);
    await openSettingsPage(tester, 'settings-conectr');
    await scrollToMiddle(tester, find.byKey(const Key('conectr-restore')));
    await tester.tap(find.byKey(const Key('conectr-restore')));
    await settle(tester);
    // It says what's in it, and what it replaces, before doing anything.
    expect(conectr.confirmed, isEmpty);
    await tester.tap(find.text('Restore'));
    await settle(tester);
    expect(conectr.confirmed, ['abc']);
    expect(
      (await rows(tester, db.select(db.bodyEntries).get)).single.value,
      72000,
    );
    expect(find.byKey(const Key('conectr-restore')), findsNothing);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });
}
