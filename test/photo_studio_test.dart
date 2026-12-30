import 'dart:typed_data';

import 'package:fitns/core/notifications/reminders.dart';
import 'package:fitns/core/photos/photo_plan.dart';
import 'package:fitns/core/platform/photo_source.dart';
import 'package:fitns/core/units.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'app_harness.dart';

/// The camera and video maker, without Android: hands back what the test
/// says, and keeps what it was asked.
class FakeStudio extends PhotoStudio {
  FakeStudio(this.shots);

  final List<PoseShot> shots;
  final asked = <({String pose, String? ghost})>[];
  VideoSpec? video;

  @override
  Future<bool> hasCamera() async => true;

  @override
  Future<PoseShot> shoot({
    required String pose,
    String? ghost,
    String? step,
  }) async {
    asked.add((pose: pose, ghost: ghost));
    return shots.isEmpty ? const PoseCancelled() : shots.removeAt(0);
  }

  @override
  Future<String?> makeVideo(
    VideoSpec spec, {
    void Function(double done)? onProgress,
  }) async {
    video = spec;
    onProgress?.call(0.5);
    return 'content://media/video/1';
  }

  @override
  Future<String?> saveImage(Uint8List png) async => 'content://media/image/1';

  @override
  Future<bool> share(String link, String mime) async => true;

  @override
  Future<bool> open(String link, String mime) async => true;
}

ProgressPhotoRow photo(int id, DateTime at, {String? pose = 'front'}) =>
    ProgressPhotoRow(id: id, takenAt: at, path: '/x/$id.jpg', pose: pose);

void main() {
  group('the photo plan', () {
    final today = DateTime(2026, 12, 30);

    test('a streak counts days in a row, and waits for today', () {
      final photos = [
        photo(1, DateTime(2026, 12, 26, 8)),
        photo(2, DateTime(2026, 12, 28, 8)),
        photo(3, DateTime(2026, 12, 29, 8)),
        photo(4, DateTime(2026, 12, 29, 8, 1), pose: 'side'),
      ];
      expect(photoStreak(photos, today), 2);
      expect(photoTakenOn(photos, today), isFalse);
      expect(
        photoStreak([...photos, photo(5, DateTime(2026, 12, 30, 7))], today),
        3,
      );
      expect(photoStreak(photos, DateTime(2027, 1, 2)), 0);
    });

    test('the video takes one photo a day of the pose, oldest first', () {
      final photos = [
        photo(3, DateTime(2026, 12, 3, 8)),
        photo(1, DateTime(2026, 12, 1, 8)),
        photo(2, DateTime(2026, 12, 1, 8, 5)),
        photo(4, DateTime(2026, 12, 2, 8), pose: 'side'),
      ];
      expect(videoPhotos(photos, pose: 'front').map((p) => p.id), [2, 3]);
      expect(videoPhotos(photos, onePerDay: false).map((p) => p.id), [
        1,
        2,
        4,
        3,
      ]);
      expect(
        videoPhotos(photos, from: DateTime(2026, 12, 2)).map((p) => p.id),
        [4, 3],
      );
    });

    test('each frame says the day, the date and the weight change', () {
      final photos = [
        photo(1, DateTime(2026, 10, 1, 8)),
        photo(2, DateTime(2026, 12, 23, 8)),
      ];
      int? weight(DateTime at) => at.month == 10 ? 80000 : 76500;
      final frames = videoFrames(
        photos,
        weightAt: weight,
        units: UnitSystem.metric,
      );
      expect(frames.first.top, 'Day 1');
      expect(frames.first.bottom, '80 kg');
      expect(frames.last.top, 'Day 84');
      expect(frames.last.middle, '23 Dec 2026');
      expect(frames.last.bottom, '76.5 kg · −3.5 kg');
      final cards = videoCards(
        photos,
        weightAt: weight,
        units: UnitSystem.metric,
      );
      expect(cards.endTitle, '−3.5 kg in 12 weeks');
      expect(cards.subtitle, startsWith('12 weeks · 2 photos'));
    });
  });

  testWidgets("today's photos go front, side and back, each lined up with "
      'the last of its pose; Skip moves on', (tester) async {
    final studio = FakeStudio([
      const PoseTaken('/new/front.jpg'),
      const PoseSkipped(),
      const PoseTaken('/new/back.jpg'),
    ]);
    final db = await pumpApp(
      tester,
      overrides: [photoStudioProvider.overrideWithValue(studio)],
      seed: (db) async {
        await db.addProgressPhoto(
          '/old/front.jpg',
          at: DateTime(2026, 12, 1, 8),
          pose: 'front',
        );
      },
    );
    await goToTab(tester, 'Body');
    await scrollToMiddle(tester, find.byKey(const Key('photos-today')));
    await tester.tap(find.byKey(const Key('photos-today')));
    await settle(tester);
    expect(studio.asked.map((a) => a.pose), ['front', 'side', 'back']);
    expect(studio.asked.first.ghost, '/old/front.jpg');
    expect(studio.asked[1].ghost, isNull);
    final photos = (await tester.runAsync(
      () => db.watchProgressPhotos().first,
    ))!;
    expect(photos.map((p) => p.pose), ['front', 'front', 'back']);
    expect(find.text('2 photos saved — nice work.'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('the routine page: the blueprint and a daily reminder; the '
      'video is made on the phone', (tester) async {
    final studio = FakeStudio([]);
    final db = await pumpApp(
      tester,
      overrides: [photoStudioProvider.overrideWithValue(studio)],
      seed: (db) async {
        for (var i = 0; i < 4; i++) {
          await db.addProgressPhoto(
            '/x/$i.jpg',
            at: DateTime(2026, 12, 1 + i * 7, 8),
            pose: 'front',
          );
        }
      },
    );
    await goToTab(tester, 'Body');
    await scrollToMiddle(tester, find.byKey(const Key('photos-guide')));
    await tester.tap(find.byKey(const Key('photos-guide')));
    await settle(tester);
    expect(find.text('The blueprint'), findsOneWidget);
    await tester.tap(find.byKey(const Key('photo-reminder')));
    await settle(tester);
    await tester.tap(find.text('OK'));
    await settle(tester);
    final settings = (await tester.runAsync(db.getSettings))!;
    expect(settings.photoReminderMinute, 7 * 60 + 30);
    expect(remindersFor(settings).where((r) => r.id == 700), hasLength(1));

    await tester.scrollUntilVisible(
      find.byKey(const Key('photo-guide-video')),
      300,
      scrollable: find
          .descendant(
            of: find.byKey(const Key('photo-guide')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(find.byKey(const Key('photo-guide-video')));
    await settle(tester);
    await tester.scrollUntilVisible(
      find.byKey(const Key('video-make')),
      300,
      scrollable: find
          .descendant(
            of: find.byKey(const Key('video-screen')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.textContaining('4 photos, one per day'), findsOneWidget);
    await tester.tap(find.byKey(const Key('video-make')));
    await settle(tester);
    expect(studio.video!.frames, hasLength(4));
    expect(studio.video!.frames.last.top, 'Day 22');
    expect(find.byKey(const Key('video-share')), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });

  testWidgets('compare: a timeline through every photo of the pose, and '
      'photos that line up', (tester) async {
    await pumpApp(
      tester,
      overrides: [photoStudioProvider.overrideWithValue(FakeStudio([]))],
      seed: (db) async {
        for (var i = 0; i < 3; i++) {
          await db.addProgressPhoto(
            '/x/$i.jpg',
            at: DateTime(2026, 11, 1 + i * 7, 8),
            pose: 'front',
          );
        }
      },
    );
    await goToTab(tester, 'Body');
    await scrollToMiddle(tester, find.byKey(const Key('photo-hero')));
    await tester.tap(find.byKey(const Key('photo-hero')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('compare-line-up')));
    await settle(tester);
    expect(find.textContaining('Pinch and drag'), findsOneWidget);
    await tester.tap(find.text('Timeline'));
    await settle(tester);
    expect(find.byKey(const Key('compare-timeline')), findsOneWidget);
    expect(find.text('Day 15'), findsOneWidget);
    expect(find.text('3 photos · 2 weeks'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await unmount(tester);
  });
}
