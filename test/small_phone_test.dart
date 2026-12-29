import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:fitns/data/database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_harness.dart';

/// Busy days on a small phone, large text included: nothing runs off the
/// edge, covers something else or loses its words. In the app's own font,
/// since the tests' stand-in is far wider.
void main() {
  setUpAll(() async {
    final font = File('assets/fonts/Inter-Variable.ttf').readAsBytesSync();
    await (FontLoader(
      'Inter',
    )..addFont(Future.value(ByteData.sublistView(font)))).load();
  });

  /// Losing weight, slower than planned, with a big ride done today.
  Future<void> busy(AppDatabase db) async {
    final now = DateTime.now();
    await db.updateSettings(
      SettingsCompanion(
        heightMm: const Value(1800),
        birthYear: const Value(1996),
        sex: const Value(Sex.male),
        weightGoal: const Value(WeightGoal.lose),
        weeklyChangeGrams: const Value(500),
        goalSetAt: Value(now.subtract(const Duration(days: 40))),
        calorieGoal: const Value(2600),
      ),
    );
    for (var week = 0; week < 5; week++) {
      await db.addBodyEntries(now.subtract(Duration(days: 1 + 7 * week)), {
        BodyMetric.weight: 80000 + 50 * week,
      });
    }
    await db.addBikeRide(
      BikeRidesCompanion.insert(
        startedAt: now.subtract(const Duration(minutes: 3)),
        endedAt: now.subtract(const Duration(minutes: 1)),
        movingSeconds: 120,
        revolutions: 200,
        distanceMeters: 1000,
        kcal: 1240,
      ),
    );
  }

  Future<AppDatabase> pump(
    WidgetTester tester, {
    double width = 360,
    double text = 1,
    Future<void> Function(AppDatabase db)? seed,
  }) async {
    tester.platformDispatcher.textScaleFactorTestValue = text;
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final db = await pumpApp(tester, seed: seed ?? busy);
    tester.view.physicalSize = Size(width * 3, 2340);
    await settle(tester);
    return db;
  }

  for (final (width, text) in [(360.0, 1.3), (320.0, 1.0)]) {
    testWidgets('the check-in\'s buttons stay on its card '
        '($width wide, text ×$text)', (tester) async {
      await pump(tester, width: width, text: text);
      final apply = find.widgetWithText(FilledButton, 'Apply 2,400 kcal');
      await scrollToMiddle(tester, apply);
      expect(tester.takeException(), isNull);
      expect(tester.getRect(apply).right, lessThanOrEqualTo(width - 32));
      expect(find.widgetWithText(TextButton, 'Not now'), findsOneWidget);
      await unmount(tester);
    });

    testWidgets('scrolled, the burn makes room for the title '
        '($width wide, text ×$text)', (tester) async {
      await pump(tester, width: width, text: text);
      final pill = find.byKey(const Key('burn-pill'));
      final title = find.byKey(const Key('page-title'));
      final open = tester.getSize(pill);
      await tester.drag(pageScrollable, const Offset(0, -500));
      await settle(tester);
      expect(
        tester.getRect(title).overlaps(tester.getRect(pill)),
        isFalse,
        reason: '${tester.getRect(title)} and ${tester.getRect(pill)}',
      );
      // Its numbers are back at the top of the page.
      await tester.drag(pageScrollable, const Offset(0, 900));
      await settle(tester);
      expect(tester.getSize(pill), open);
      expect(tester.takeException(), isNull);
      await unmount(tester);
    });
  }

  testWidgets('the burn says its numbers to a screen reader, scrolled or '
      'not', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester);
    final said = find.bySemanticsLabel(RegExp(r'^1,240 of [\d,]+ kcal burned'));
    expect(said, findsOneWidget);
    await tester.drag(pageScrollable, const Offset(0, -500));
    await settle(tester);
    expect(said, findsOneWidget);
    semantics.dispose();
    await unmount(tester);
  });

  testWidgets('"Target reached" keeps clear of the words beside it', (
    tester,
  ) async {
    await pump(tester);
    await goToTab(tester, 'Workouts');
    final what = tester.renderObject<RenderParagraph>(
      find.text('Calories burned today'),
    );
    final end = what
        .getBoxesForSelection(
          const TextSelection(baseOffset: 0, extentOffset: 21),
        )
        .map((b) => what.localToGlobal(Offset(b.right, 0)).dx)
        .reduce((a, b) => a > b ? a : b);
    final reached = tester.getRect(find.text('Target reached')).left;
    expect(reached - end, greaterThanOrEqualTo(8));
    await unmount(tester);
  });

  testWidgets('the swipe hint can be read to the end', (tester) async {
    await pump(
      tester,
      width: 320,
      text: 1.3,
      seed: (db) => db.updateSettings(
        const SettingsCompanion(swipeHintDone: Value(false)),
      ),
    );
    final hint = tester.renderObject<RenderParagraph>(
      find.text('Swipe to change page'),
    );
    expect(hint.didExceedMaxLines, isFalse);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('a routine suggested for today isn\'t offered again below', (
    tester,
  ) async {
    await pump(
      tester,
      seed: (db) async {
        final bench = await (db.select(
          db.exercises,
        )..where((e) => e.seedKey.equals('bench_press_bb'))).getSingle();
        final monday = await db.saveRoutine(
          name: 'My Monday',
          items: [
            (
              exerciseId: bench.id,
              targetSets: 3,
              targetReps: 8,
              restSeconds: null,
            ),
          ],
        );
        await db.saveProgram(name: 'My week', routineIds: [monday, null]);
      },
    );
    await scrollToMiddle(tester, find.byKey(const Key('todays-workout')));
    expect(find.byTooltip('Start My Monday'), findsOneWidget);
    // The others are still there to pick from.
    expect(find.byTooltip(RegExp('^Start (?!My Monday)')), findsWidgets);
    await unmount(tester);
  });
}
