import 'package:drift/native.dart';
import 'package:fitns/core/platform/heart_rate.dart';
import 'package:fitns/core/theme/app_theme.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:fitns/features/heart/heart_rate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeHeart extends HeartRateBridge {
  void Function(HeartState)? onState;
  void Function(FoundStrap)? onFound;
  final calls = <String>[];
  HeartSummary? result = (avg: 132, max: 171);

  @override
  void listen({
    required void Function(HeartState) onState,
    required void Function(FoundStrap) onFound,
  }) {
    this.onState = onState;
    this.onFound = onFound;
  }

  @override
  Future<bool> request() async => true;
  @override
  Future<bool> enabled() async => true;
  @override
  Future<bool> scan() async {
    calls.add('scan');
    return true;
  }

  @override
  Future<void> stopScan() async {}
  @override
  Future<void> connect(String address, String name) async =>
      calls.add('connect $address');
  @override
  Future<void> connectSaved() async {}
  @override
  Future<void> forget() async => calls.add('forget');
  @override
  Future<HeartState> state() async => (bpm: null, connected: false, name: null);
  @override
  Future<HeartSummary?> summary(DateTime from, DateTime to) async => result;
}

void main() {
  test('a finished workout keeps its average and peak', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final id = await db.startWorkout(now: DateTime(2026, 12, 30, 7));
    await db.finishWorkout(id, now: DateTime(2026, 12, 30, 8));
    final w = await (db.select(
      db.workouts,
    )..where((w) => w.id.equals(id))).getSingle();
    await saveWorkoutHeart(db, FakeHeart(), w);
    final after = await (db.select(
      db.workouts,
    )..where((w) => w.id.equals(id))).getSingle();
    expect(after.avgHeartRate, 132);
    expect(after.maxHeartRate, 171);
  });

  testWidgets('find a strap, pair it, see it read', (tester) async {
    final fake = FakeHeart();
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(() => tester.runAsync(db.close));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dbProvider.overrideWithValue(db),
          heartBridgeProvider.overrideWithValue(fake),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(56),
              child: HeartRateChip(),
            ),
            body: HeartRateScreen(),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('heart-scan')));
    await tester.pump();
    expect(fake.calls, ['scan']);
    fake.onFound!((address: 'AA:BB', name: 'Polar H10', rssi: -50));
    await tester.pump();
    await tester.tap(find.text('Polar H10'));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump();
    expect(fake.calls.last, 'connect AA:BB');
    expect((await tester.runAsync(db.getSettings))!.heartRateName, 'Polar H10');
    fake.onState!((bpm: 128, connected: true, name: 'Polar H10'));
    await tester.pump();
    expect(find.text('128 bpm now'), findsOneWidget);
    expect(find.byKey(const Key('heart-chip')), findsOneWidget);
    await tester.pump(const Duration(seconds: 16));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
