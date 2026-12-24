import 'dart:convert';

import 'package:drift/native.dart';
import 'package:fitns/core/conectr/conectr.dart';
import 'package:fitns/core/conectr/fitns_ai.dart';
import 'package:fitns/core/conectr/trips.dart';
import 'package:fitns/core/dates.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter_test/flutter_test.dart';

final _now = DateTime(2026, 12, 24, 13);

AiSuggestion _ask(String action, Map<String, Object?> payload) =>
    AiSuggestion('id', action, payload, 'summary', null);

String _trips(Object track, {String mode = 'Cycle', Object? places}) =>
    jsonEncode({
      'format': 'exomaps-trips',
      'version': 2,
      'trips': [
        {
          'id': 't1',
          'start': 1000000,
          'end': 1600000,
          'mode': mode,
          'distance_m': 2000.0,
          'moving_s': 480,
          'top_kmh': 24.5,
          'track': track,
          'places': ?places,
        },
      ],
    });

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  AiChange plan(AiSuggestion s, [List<ExerciseRow> exercises = const []]) =>
      planSuggestion(s, now: _now, exercises: exercises);

  test(
    '"I ate ice cream" lands in the food log, and Undo takes it out',
    () async {
      final change = plan(
        _ask('add_food', {
          'name': 'Ice cream',
          'kcal': 210,
          'proteinG': 3.5,
          'meal': 'snack',
        }),
      );
      final undo = await applyChange(
        db,
        change,
        now: _now,
        estimateKcal: (_, _) => 0,
      );
      final log = (await db.select(db.foodLogs).get()).single;
      expect(log.name, 'Ice cream');
      expect(log.kcal, 210);
      expect(log.proteinTenths, 35);
      expect(log.day, '2026-12-24');
      await undo();
      expect(await db.select(db.foodLogs).get(), isEmpty);
    },
  );

  test(
    'said at night and added in the morning, it is still last night\'s',
    () async {
      final night = DateTime(2026, 12, 23, 22, 40);
      String conectrSays(Map<String, Object?> request) => jsonEncode({
        'signedIn': true,
        'requests': [
          {
            'id': 'a',
            'action': 'add_food',
            'payload': {'name': 'Ice cream', 'kcal': 210},
            'summary': 'x',
            ...request,
          },
        ],
      });
      final s = parseSuggestions(
        conectrSays({'createdAt': night.toUtc().toIso8601String()}),
      ).single;
      final at = s.momentFor(_now);
      expect(at, night);
      final change = planSuggestion(s, now: at, exercises: const []);
      await applyChange(db, change, now: at, estimateKcal: (_, _) => 0);
      final log = (await db.select(db.foodLogs).get()).single;
      expect(
        (log.day, log.meal, log.loggedAt),
        ('2026-12-23', Meal.dinner, night),
      );

      // No time, or one that can't be right: now.
      for (final odd in [
        <String, Object?>{},
        {'createdAt': 'soon'},
        {'createdAt': _now.add(const Duration(hours: 1)).toIso8601String()},
        {'createdAt': DateTime(2026, 11, 1).toIso8601String()},
      ]) {
        expect(parseSuggestions(conectrSays(odd)).single.momentFor(_now), _now);
      }
    },
  );

  test('tomorrow is today, by the clock of an AI app further east', () {
    final food = {'name': 'X', 'kcal': 100};
    for (final (said, day) in [
      ('2026-12-25', DateTime(2026, 12, 24)),
      ('2026-12-24', DateTime(2026, 12, 24)),
      ('2026-12-23', DateTime(2026, 12, 23)),
    ]) {
      final change = plan(_ask('add_food', {...food, 'date': said}));
      expect((change as AddFood).day, day, reason: said);
    }
  });

  test('odd numbers, days and actions are refused, not logged', () {
    for (final s in [
      _ask('add_food', {'name': 'X', 'kcal': 99999}),
      _ask('add_food', {'name': 'X'}),
      _ask('add_food', {'kcal': 100}),
      _ask('add_food', {'name': 'X', 'kcal': 100, 'date': '2026-12-26'}),
      _ask('add_food', {'name': 'X', 'kcal': 100, 'date': '2026-01-01'}),
      _ask('add_water', {'ml': -5}),
      _ask('add_weight', {'kg': 'heavy'}),
      _ask('delete_everything', {}),
    ]) {
      expect(
        () => plan(s),
        throwsA(isA<SuggestionException>()),
        reason: '${s.action} ${s.payload}',
      );
    }
  });

  test('a routine uses exercises FITNS knows and names the rest', () async {
    final exercises = await db.watchExercises().first;
    final change =
        plan(
              _ask('add_routine', {
                'name': 'Push',
                'exercises': [
                  {'name': exercises.first.name.toUpperCase(), 'sets': 4},
                  'Moon press',
                ],
              }),
              exercises,
            )
            as AddRoutine;
    expect(change.items.single.targetSets, 4);
    expect(change.missing, ['Moon press']);
  });

  test('requests are read only when signed in, and junk is skipped', () {
    String json(bool signedIn) => jsonEncode({
      'signedIn': signedIn,
      'requests': [
        {
          'id': 'a',
          'action': 'add_water',
          'payload': {'ml': 250},
          'summary': 'Add  250 ml\nof water',
        },
        {'id': 5},
      ],
    });
    expect(parseSuggestions(json(true)).single.summary, 'Add 250 ml of water');
    expect(parseSuggestions(json(false)), isEmpty);
    expect(parseSuggestions('not json'), isEmpty);
    expect(parseSuggestions(null), isEmpty);
  });

  test('the AI summary has the numbers but never where anyone went', () async {
    await db.addWater(500, at: _now);
    await db.saveTrips([
      ...parseTrips(
        _trips(
          [
            [18.51, 73.85, 12, 0],
            [18.52, 73.86, 14, 300],
          ],
          places: [
            {'name': 'Secret Home', 'lat': 18.51, 'lon': 73.85},
          ],
        ),
      ),
    ]);
    final text = await buildFitnsSnapshot(db, now: _now);
    final json = jsonDecode(text) as Map<String, dynamic>;
    expect(json['format'], 'fitns-ai');
    expect((json['days'] as List).first['waterMl'], 500);
    expect((json['trips'] as List).single['distanceM'], 2000);
    expect(text, isNot(contains('Secret Home')));
    expect(text, isNot(contains('73.85')));
  });

  test('a food log filled by the thousand still fits, newest first', () async {
    await db.batch((b) {
      for (var i = 0; i < 3000; i++) {
        b.insert(
          db.foodLogs,
          FoodLogsCompanion.insert(
            day: dayKey(_now),
            meal: Meal.lunch,
            loggedAt: _now,
            name: 'Food $i ${'with a long name ' * 4}'.trim(),
            kcal: 100,
          ),
        );
      }
    });
    final text = await buildFitnsSnapshot(db, now: _now);
    expect(text.length, lessThan(maxSnapshotLength));
    final foods = (jsonDecode(text) as Map)['foodLog'] as List;
    expect((foods.first as Map)['name'], startsWith('Food 2999 '));
  });

  group('trips', () {
    test('cars are left out, and broken files are empty', () {
      final track = [
        [18.5, 73.8],
        [18.6, 73.9],
      ];
      expect(parseTrips(_trips(track, mode: 'Car')), isEmpty);
      expect(
        parseTrips(_trips(track, mode: 'Walk')).single.kind,
        ActivityKind.running,
      );
      expect(parseTrips('{'), isEmpty);
      expect(parseTrips('{"format":"other"}'), isEmpty);
    });

    test('speed area by area, named after places nearby', () {
      // North in steps of ~111 m: a slow kilometre by the market, then fast.
      final track = <List<num>>[];
      var second = 0;
      for (var i = 0; i <= 30; i++) {
        track.add([18.5 + i * 0.001, 73.8, i < 6 ? 10 : 25, second]);
        second += i < 6 ? 40 : 16;
      }
      final trip = parseTrips(
        _trips(
          track,
          places: [
            {'name': 'Market', 'lat': 18.502, 'lon': 73.8},
          ],
        ),
      ).single;
      final areas = tripAreas(pointsOf(trip), placesOf(trip));
      expect(areas.first.name, 'Market');
      expect(areas.first.averageKmh, closeTo(10, 1.5));
      expect(areas.last.averageKmh, closeTo(25, 1.5));
      expect(
        areas.fold(0.0, (sum, a) => sum + a.meters),
        closeTo(30 * 111.32, 5),
      );
    });

    test('an older trip without speeds still has its areas', () {
      final trip = parseTrips(
        _trips([
          [18.5, 73.8],
          [18.51, 73.8],
        ]),
      ).single;
      final areas = tripAreas(pointsOf(trip), const []);
      expect(areas.single.averageKmh, isNull);
      expect(areas.single.topKmh, isNull);
    });
  });

  test('backup names are what CONECTR looks for', () {
    expect(conectrBackupName(DateTime(2026, 3, 9)), '090326FITNSBACKUP.json');
  });

  test('without CONECTR every call is quiet', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    const conectr = Conectr();
    expect(await conectr.status(), ConectrStatus.notInstalled);
    expect(await conectr.sendSnapshot('{}'), isFalse);
    expect(await conectr.pendingBackup(), isNull);
  });

  test('a weight can be undone too', () async {
    final undo = await applyChange(
      db,
      const AddWeight(70500),
      now: _now,
      estimateKcal: (_, _) => 0,
    );
    expect((await db.watchBodyEntries().first).single.value, 70500);
    await undo();
    expect(await db.watchBodyEntries().first, isEmpty);
  });
}
