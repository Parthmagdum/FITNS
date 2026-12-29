import 'package:drift/native.dart';
import 'package:fitns/core/steps/auto_detect.dart';
import 'package:fitns/core/theme/app_theme.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:fitns/features/freestyle/freestyle_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// A stopwatch that reads whatever the test says.
class _Clock implements Stopwatch {
  @override
  Duration elapsed = Duration.zero;
  @override
  bool isRunning = false;
  @override
  void start() => isRunning = true;
  @override
  void stop() => isRunning = false;
  @override
  void reset() => elapsed = Duration.zero;
  @override
  dynamic noSuchMethod(Invocation i) => super.noSuchMethod(i);
}

void main() {
  testWidgets('a session is logged once, in place of the run found during it', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final clock = _Clock();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [dbProvider.overrideWithValue(db)],
        child: MaterialApp(
          theme: AppTheme.light,
          home: FreestyleScreen(clock: clock),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start'));
    await tester.pump();
    final began = DateTime.now();
    clock.elapsed = const Duration(minutes: 30);
    // A game in the park; the phone notices the running in it.
    await bookDetected(db, [
      (
        kind: ActivityKind.running,
        start: began.add(const Duration(minutes: 5)),
        end: began.add(const Duration(minutes: 17)),
        steps: 1900,
      ),
    ]);
    expect(await db.select(db.activities).get(), hasLength(1));
    await tester.tap(find.text('Finish'));
    await tester.pumpAndSettle();
    final a = (await db.select(db.activities).get()).single;
    expect((a.kind, a.minutes), (ActivityKind.freestyle, 30));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
