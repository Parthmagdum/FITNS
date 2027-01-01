import 'package:drift/native.dart';
import 'package:fitns/core/sleep/auto_sleep.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter_test/flutter_test.dart';

ScreenBreak b(DateTime off, DateTime on) => (off: off, on: on);

void main() {
  final night = DateTime(2026, 12, 4);
  DateTime at(int hour, [int minute = 0, int day = 0]) =>
      DateTime(night.year, night.month, night.day + day, hour, minute);

  test('a phone left dark overnight is a night', () {
    expect(nightsFrom([b(at(23, 15), at(6, 50, 1))]), [
      (slept: at(23, 15), woke: at(6, 50, 1)),
    ]);
  });

  test('a quick look at night still makes one night', () {
    final nights = nightsFrom([
      b(at(23), at(3, 0, 1)),
      b(at(3, 4, 1), at(7, 0, 1)),
    ]);
    expect(nights, [(slept: at(23), woke: at(7, 0, 1))]);
  });

  test('daytime breaks, short nights and long gaps are not sleep', () {
    expect(nightsFrom([b(at(13), at(17))]), isEmpty);
    expect(nightsFrom([b(at(1, 0, 1), at(2, 30, 1))]), isEmpty);
    expect(nightsFrom([b(at(20), at(16, 0, 1))]), isEmpty);
  });

  test('booked once; a logged night is left alone, and carried on after a '
      'look at the phone', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    // Opened FITNS at 3 am: the first part is booked...
    var booked = await bookAutoSleep(db, [b(at(23), at(3, 0, 1))]);
    expect(booked, [(slept: at(23), woke: at(3, 0, 1))]);
    // ...and the rest of the night carries it on.
    booked = await bookAutoSleep(db, [b(at(3, 5, 1), at(7, 10, 1))]);
    var logs = await db.watchSleepSince(night).first;
    expect(logs.map((s) => (s.sleptAt, s.wokeAt)), [(at(23), at(7, 10, 1))]);
    // The same night again, or one already logged by hand: nothing new.
    await bookAutoSleep(db, [b(at(23, 30), at(7, 0, 1))]);
    logs = await db.watchSleepSince(night).first;
    expect(logs, hasLength(1));
  });

  test('up for half an hour in the small hours is still one night', () {
    expect(
      nightsFrom([b(at(23), at(2, 30, 1)), b(at(3, 10, 1), at(7, 0, 1))]),
      [(slept: at(23), woke: at(7, 0, 1))],
    );
    // In the evening, the same gap is two separate things.
    expect(
      joinBreaks([b(at(18), at(20)), b(at(20, 40), at(21))]),
      hasLength(2),
    );
  });

  test('a short first piece waits for the rest of the night', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    // FITNS opened at 1 am: two hours dark, not a night yet.
    var booked = await bookAutoSleep(db, [
      b(at(23), at(1, 0, 1)),
    ], now: at(1, 0, 1));
    expect(booked, isEmpty);
    expect((await db.getSettings()).sleepPending, isNotNull);
    // The morning brings the rest: one whole night.
    booked = await bookAutoSleep(db, [
      b(at(1, 20, 1), at(6, 45, 1)),
    ], now: at(6, 50, 1));
    expect(booked, [(slept: at(23), woke: at(6, 45, 1))]);
    expect((await db.getSettings()).sleepPending, isNull);
  });

  test('a night grows both ways; one logged by hand is never moved', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await bookAutoSleep(db, [b(at(0, 30, 1), at(6, 0, 1))]);
    await bookAutoSleep(db, [b(at(22, 50), at(7, 30, 1))]);
    var logs = await db.watchSleepSince(night).first;
    expect(logs.map((s) => (s.sleptAt, s.wokeAt)), [
      (at(22, 50), at(7, 30, 1)),
    ]);

    await db.addSleep(sleptAt: at(23, 0, 1), wokeAt: at(6, 0, 2));
    await bookAutoSleep(db, [b(at(22, 0, 1), at(7, 0, 2))]);
    logs = await db.watchSleepSince(night.add(const Duration(days: 1))).first;
    expect(logs.where((s) => !s.auto).map((s) => (s.sleptAt, s.wokeAt)), [
      (at(23, 0, 1), at(6, 0, 2)),
    ]);
    expect(logs.where((s) => s.auto && s.sleptAt.day == 5), isEmpty);
  });
}
