import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/core/conectr/conectr_sync.dart';
import 'package:fitns/core/conectr/fitns_ai.dart';
import 'package:fitns/data/backup.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_conectr.dart';

void main() {
  final now = DateTime(2026, 12, 24, 13);
  late AppDatabase db;
  late FakeConectr conectr;
  late ConectrSync sync;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    conectr = FakeConectr();
    sync = ConectrSync(db, conectr);
  });
  tearDown(() => db.close());

  Future<void> switchOn({
    bool ai = false,
    bool backup = false,
    bool trips = false,
  }) => db.updateSettings(
    SettingsCompanion(
      conectrAi: Value(ai),
      conectrBackup: Value(backup),
      conectrTrips: Value(trips),
    ),
  );

  Future<Future<void> Function()?> accept(AiSuggestion s) => sync.accept(
    s,
    planSuggestion(s, now: now, exercises: const []),
    now: now,
    estimateKcal: (_, _) => 0,
  );

  test('nothing goes out or comes in until a switch is on', () async {
    conectr
      ..suggest('a', 'add_water', {'ml': 250})
      ..tripsFile = someTrips(day: now)
      ..pending = (sha: 'x', device: 'Old phone', json: '{}');
    expect(await sync.ai(now: now), isEmpty);
    expect(await sync.suggestions(), isEmpty);
    expect(await sync.trips(), isEmpty);
    expect(await sync.backup(BackupService(db), now: now), isNull);
    expect(await sync.pendingBackup(), isNull);
    expect(conectr.snapshots, isEmpty);
    expect(conectr.backups, isEmpty);
  });

  group('AI suggestions', () {
    setUp(() => switchOn(ai: true));

    test('the summary goes again only when something in it changed', () async {
      await sync.ai(now: now);
      await sync.ai(now: now.add(const Duration(minutes: 5)));
      expect(conectr.snapshots, hasLength(1));
      await db.addWater(300, at: now);
      await sync.ai(now: now.add(const Duration(minutes: 6)));
      expect(conectr.snapshots, hasLength(2));
    });

    test('turned off, CONECTR is told to delete its copy', () async {
      await sync.ai(now: now);
      expect(await sync.stopAi(), isTrue);
      expect(conectr.snapshots.last, isNull);
      // On again: the same summary goes once more.
      await sync.ai(now: now);
      expect(conectr.snapshots, hasLength(3));
      expect(conectr.snapshots.last, isNotNull);
    });

    test('a yes logs it once and tells the AI app', () async {
      conectr.suggest('a', 'add_water', {'ml': 250});
      final s = (await sync.ai(now: now)).single;
      expect(await accept(s), isNotNull);
      expect(conectr.answers.single, (
        id: 'a',
        status: 'applied',
        result: null,
      ));
      // A second tap before the card is gone.
      expect(await accept(s), isNull);
      expect(await db.select(db.waterLogs).get(), hasLength(1));
    });

    test('answered while CONECTR was away: told later, never logged '
        'twice', () async {
      conectr.suggest('a', 'add_water', {'ml': 250});
      final s = (await sync.ai(now: now)).single;
      conectr.here = false;
      expect(await accept(s), isNotNull);
      expect(conectr.answers, isEmpty);

      // FITNS starts again with CONECTR back: a new sync, the same database.
      conectr.here = true;
      final later = ConectrSync(db, conectr);
      expect(await later.ai(now: now), isEmpty);
      expect(conectr.answers.single.status, 'applied');
      expect(await db.select(db.waterLogs).get(), hasLength(1));
    });

    test('a no, and a reason when it can\'t be done', () async {
      conectr
        ..suggest('a', 'add_water', {'ml': 250})
        ..suggest('b', 'add_water', {'ml': -5});
      final [a, b] = await sync.ai(now: now);
      await sync.reject(a);
      await sync.fail(b, 'That isn\'t an amount.');
      expect(conectr.answers.map((x) => x.status), ['rejected', 'failed']);
      expect(jsonDecode(conectr.answers.last.result!), {
        'error': 'That isn\'t an amount.',
      });
      expect(await db.select(db.waterLogs).get(), isEmpty);
      expect(await sync.suggestions(), isEmpty);
    });

    test('only the latest answers are kept', () async {
      for (var i = 0; i < 120; i++) {
        await sync.reject(
          AiSuggestion('id$i', 'add_tip', const {'text': 'x'}, 'x', null),
        );
      }
      final kept = jsonDecode((await db.getSettings()).aiAnswers) as Map;
      expect(kept, hasLength(100));
      expect(kept.keys, contains('id119'));
      expect(kept.keys, isNot(contains('id0')));
    });
  });

  test(
    'trips come over once, and bringing them again changes nothing',
    () async {
      await switchOn(trips: true);
      conectr.tripsFile = someTrips(day: now);
      expect(await sync.trips(), hasLength(2));
      expect(await sync.trips(), isEmpty);
      expect(await db.watchTrips().first, hasLength(2));
      // Gone from FITNS, say after restoring an older backup: they're
      // brought over again, though ExoMaps' file is the same.
      await db.deleteTrips();
      expect(await sync.trips(), hasLength(2));
    },
  );

  test('a long history is read too', () async {
    await switchOn(trips: true);
    final trips = [
      for (var i = 0; i < 150; i++)
        (jsonDecode(someTrips(day: DateTime(2026, 7, 1 + i))) as Map)['trips']
            as List,
    ];
    conectr.tripsFile = jsonEncode({
      'format': 'exomaps-trips',
      'version': 2,
      'trips': [
        for (final (i, day) in trips.indexed)
          for (final t in day) {...(t as Map), 'id': '${t['id']}-$i'},
      ],
    });
    expect(conectr.tripsFile!.length, greaterThan(200 * 1000));
    expect(await sync.trips(), hasLength(300));
  });

  test('a backup is written when something changed, once a day at '
      'least', () async {
    await switchOn(backup: true);
    final service = BackupService(db);
    expect(await sync.backup(service, now: now), isTrue);
    expect(conectr.backups.keys, ['241226FITNSBACKUP.json']);
    expect(await sync.backup(service, now: now), isNull);
    await db.addWater(300, at: now);
    expect(await sync.backup(service, now: now), isTrue);
    expect(conectr.backups['241226FITNSBACKUP.json'], contains('300'));
    await sync.backup(service, now: now.add(const Duration(days: 1)));
    expect(conectr.backups.keys, contains('251226FITNSBACKUP.json'));
  });
}
