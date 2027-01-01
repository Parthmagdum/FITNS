// What the whole-app tests share: the app on a phone-sized screen, stand-ins
// for what only Android has, and moving about like a user does.

import 'dart:async';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/app.dart';
import 'package:fitns/core/conectr/conectr.dart';
import 'package:fitns/core/dates.dart';
import 'package:fitns/core/motion/motion_sensors.dart';
import 'package:fitns/core/motion/rep_detectors.dart';
import 'package:fitns/core/platform/document_files.dart';
import 'package:fitns/core/sleep/auto_sleep.dart';
import 'package:fitns/core/steps/step_sensor.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:fitns/features/coach/coach_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeStepSensor extends StepSensor {
  const FakeStepSensor(this._status);

  final StepSensorStatus _status;

  @override
  Future<StepSensorStatus> status() async => _status;

  @override
  Future<StepSensorStatus> requestPermission() async => _status;

  @override
  Stream<StepReading> readings() => const Stream.empty();

  @override
  Future<void> setBackgroundCounting(bool on) async {}

  @override
  Future<List<StepReading>> drainLog() async => const [];
}

/// Android's file pickers, replaced by one remembered file.
class FakeDocumentFiles extends DocumentFiles {
  String? saved;
  String? savedName;

  @override
  Future<bool> saveText({
    required String name,
    required String content,
    String mime = 'application/json',
  }) async {
    savedName = name;
    saved = content;
    return true;
  }

  @override
  Future<String?> openText() async => saved;
}

/// Sensors the test drives by hand.
class FakeMotionSensors extends MotionSensors {
  final samples$ = StreamController<MotionSample>.broadcast();
  bool screenOn = false;

  @override
  Future<MotionAvailability> availability() async =>
      const MotionAvailability(accelerometer: true, proximity: true);

  @override
  Stream<MotionSample> samples(MotionSensorKind kind) => samples$.stream;

  @override
  Future<void> keepScreenOn(bool on) async => screenOn = on;
}

/// The app has running clocks (workout timer, rest timer), so the tree never
/// "settles" — pump a fixed number of frames instead, letting the database
/// work happen in real async between them.
Future<void> settle(WidgetTester tester) async {
  // 10 × 100 ms outlasts any page transition.
  for (var i = 0; i < 10; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 5)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// The page's own list: the first scrollable that scrolls up and down —
/// not the sideways tab pager, nor one inside a field.
Finder get pageScrollable => find
    .byWidgetPredicate(
      (w) =>
          w is Scrollable &&
          axisDirectionToAxis(w.axisDirection) == Axis.vertical,
    )
    .first;

/// Scrolls [finder] into the middle of the screen, clear of the bars at
/// either edge, so a tap lands on it.
Future<void> scrollToMiddle(
  WidgetTester tester,
  Finder finder, {
  bool up = false,
}) async {
  // The page's own list — the first scrollable — not one inside a field.
  await tester.scrollUntilVisible(
    finder,
    up ? -200 : 200,
    scrollable: pageScrollable,
  );
  unawaited(Scrollable.ensureVisible(tester.element(finder), alignment: 0.5));
  await settle(tester);
}

/// Scrolls a sheet until [finder] is in view.
Future<void> scrollIntoSheet(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await settle(tester);
}

/// Settings' first card: Themes & appearance.
Future<void> openAppearance(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('appearance')));
  await settle(tester);
}

/// Opens [tab] the way a user does: a tap on the tab bar, or with the FITNS
/// button, a tap on it and then the tab in its sheet.
Future<void> goToTab(WidgetTester tester, String tab) async {
  // With the tab bar on (a new install), the bar.
  if (find.byKey(const Key('quick-add')).evaluate().isEmpty) {
    await tester.tap(
      find.descendant(
        of: find.byKey(const Key('tab-bar')),
        matching: find.text(tab),
      ),
    );
    await settle(tester);
    return;
  }
  await tester.tap(find.byKey(const Key('quick-add')));
  await settle(tester);
  await tester.tap(find.text(tab).last);
  await settle(tester);
}

/// Settings isn't a tab: the gear at the top of Today opens it.
Future<void> openSettings(WidgetTester tester) async {
  await goToTab(tester, 'Today');
  // The gear is in the page's header: back to the top for it.
  await scrollToMiddle(
    tester,
    find.byKey(const Key('today-settings')),
    up: true,
  );
  await tester.tap(find.byKey(const Key('today-settings')));
  await settle(tester);
}

/// A topic on the Settings page, by its key (`settings-data`, …).
Future<void> openSettingsPage(
  WidgetTester tester,
  String key, {
  bool up = false,
}) async {
  // From the top of the page, then down to it.
  await tester.drag(pageScrollable, const Offset(0, 3000));
  await settle(tester);
  await scrollToMiddle(tester, find.byKey(Key(key)), up: up);
  await tester.tap(find.byKey(Key(key)));
  await settle(tester);
}

Future<void> unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 1));
}

/// Starts the whole app on a phone-sized screen, over a database in memory
/// that [seed] can fill first. With [now], the coach and the logs keep that
/// time.
Future<AppDatabase> pumpApp(
  WidgetTester tester, {
  StepSensorStatus steps = StepSensorStatus.granted,
  MotionSensors motion = const MotionSensors(),
  DocumentFiles files = const DocumentFiles(),
  Future<void> Function(AppDatabase db)? seed,
  bool setUp = true,
  Conectr? conectr,
  DateTime? now,
  List<Override> overrides = const [],
}) async {
  // A typical phone: 360 × 780 dp.
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  final db = AppDatabase(NativeDatabase.memory());
  addTearDown(db.close);
  // Most tests start past the first-launch guide.
  if (setUp) {
    await tester.runAsync(
      () => db.updateSettings(
        const SettingsCompanion(
          setupDone: Value(true),
          tipsSeen: Value(true),
          swipeHintDone: Value(true),
          holdHintDone: Value(true),
          // Most of these drive the FITNS button; the tab bar (the
          // default) has its own tests.
          navStyle: Value('button'),
        ),
      ),
    );
  }
  if (seed != null) await tester.runAsync(() => seed(db));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        dbProvider.overrideWithValue(db),
        stepSensorProvider.overrideWithValue(FakeStepSensor(steps)),
        screenBreaksProvider.overrideWithValue(const _NoScreenBreaks()),
        motionSensorsProvider.overrideWithValue(motion),
        documentFilesProvider.overrideWithValue(files),
        if (conectr != null) conectrProvider.overrideWithValue(conectr),
        if (now != null) ...[
          clockProvider.overrideWithValue(() => now),
          todayProvider.overrideWith((ref) => startOfDay(now)),
        ],
        ...overrides,
      ],
      child: const FitnsApp(),
    ),
  );
  await settle(tester);
  return db;
}

/// No Android in tests: nothing sees the screen, so sleep can't track
/// itself yet.
class _NoScreenBreaks extends ScreenBreaks {
  const _NoScreenBreaks();

  @override
  Future<List<ScreenBreak>> drain() async => const [];

  @override
  Future<SleepTracking> status() async => (usageAccess: false, service: false);
}
