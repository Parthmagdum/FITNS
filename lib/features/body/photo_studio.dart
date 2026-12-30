import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/dates.dart';
import '../../core/photos/photo_plan.dart';
import '../../core/platform/photo_source.dart';
import '../../core/theme/app_theme.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'progress_photos.dart';

void openPhotoGuide(BuildContext context) => Navigator.of(
  context,
).push(MaterialPageRoute<void>(builder: (_) => const PhotoGuideScreen()));

void openTransformationVideo(BuildContext context) =>
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const TransformationVideoScreen(),
      ),
    );

/// Today's photos, guided: front, side and back one after another in the
/// FITNS camera, each with the last photo of that pose as a ghost to line
/// up with. Falls back to the plain add sheet where there's no camera.
Future<void> startPhotoSession(BuildContext context, WidgetRef ref) async {
  final studio = ref.read(photoStudioProvider);
  final db = ref.read(dbProvider);
  final messenger = ScaffoldMessenger.of(context);
  if (!await studio.hasCamera()) {
    if (context.mounted) await addProgressPhoto(context, ref);
    return;
  }
  final photos = ref.read(progressPhotosProvider).valueOrNull ?? const [];
  var saved = 0;
  for (final (i, pose) in sessionPoses.indexed) {
    final shot = await studio.shoot(
      pose: pose,
      ghost: latestOfPose(photos, pose)?.path,
      step: '${i + 1} of ${sessionPoses.length}',
    );
    if (shot is PoseCancelled) break;
    if (shot is PoseTaken) {
      await db.addProgressPhoto(shot.path, pose: pose);
      saved++;
    }
  }
  if (saved == 0) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          saved == 1 ? 'Photo saved.' : '$saved photos saved — nice work.',
        ),
      ),
    );
}

/// The blueprint for photos worth comparing: how, where and when, a daily
/// reminder, the streak, and the button to start.
class PhotoGuideScreen extends ConsumerWidget {
  const PhotoGuideScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final photos = ref.watch(progressPhotosProvider).valueOrNull ?? const [];
    final settings = ref.watch(settingsProvider).valueOrNull;
    final today = ref.watch(todayProvider);
    final streak = photoStreak(photos, today);
    final doneToday = photoTakenOn(photos, today);
    final reminder = settings?.photoReminderMinute;
    final db = ref.read(dbProvider);

    Future<void> setReminder(bool on) async {
      if (!on) {
        await db.updateSettings(
          const SettingsCompanion(photoReminderMinute: Value(null)),
        );
        return;
      }
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(
          hour: (reminder ?? 7 * 60 + 30) ~/ 60,
          minute: (reminder ?? 7 * 60 + 30) % 60,
        ),
        helpText: 'Remind me every day at',
      );
      if (t == null) return;
      await db.updateSettings(
        SettingsCompanion(photoReminderMinute: Value(t.hour * 60 + t.minute)),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Your photo routine')),
      body: ListView(
        key: const Key('photo-guide'),
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          _GuideHero(
            streak: streak,
            doneToday: doneToday,
            total: photos.length,
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            key: const Key('photo-session-start'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
            ),
            onPressed: () => startPhotoSession(context, ref),
            icon: const Icon(Icons.photo_camera_outlined),
            label: Text(
              doneToday ? "Retake today's photos" : "Take today's photos",
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Front, side and back, about a minute. The last photo of each '
            'pose shows faintly over the camera, so you stand exactly where '
            'you stood.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
          ),
          const SizedBox(height: 18),
          Card(
            margin: EdgeInsets.zero,
            child: SwitchListTile(
              key: const Key('photo-reminder'),
              value: reminder != null,
              onChanged: setReminder,
              secondary: const Icon(Icons.alarm_outlined),
              title: const Text('Daily reminder'),
              subtitle: Text(
                reminder == null
                    ? 'Same time every day makes the best video'
                    : 'Every day at '
                          '${TimeOfDay(hour: reminder ~/ 60, minute: reminder % 60).format(context)}',
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text('The blueprint', style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Change shows only when everything else stays the same. Set it up '
            'once, then repeat it.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
          ),
          const SizedBox(height: 12),
          for (final (i, step) in _steps.indexed)
            _StepCard(number: i + 1, step: step),
          const SizedBox(height: 8),
          const _PoseDiagram(),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            key: const Key('photo-guide-video'),
            onPressed: photos.length < 2
                ? null
                : () => openTransformationVideo(context),
            icon: const Icon(Icons.movie_creation_outlined),
            label: const Text('Make my transformation video'),
          ),
        ],
      ),
    );
  }
}

typedef _Step = ({IconData icon, String title, String text});

const _steps = <_Step>[
  (
    icon: Icons.place_outlined,
    title: 'One spot, marked',
    text:
        'A plain wall, nothing behind you. Put a strip of tape on the floor '
        'where your toes go, and one where the phone stands.',
  ),
  (
    icon: Icons.wb_sunny_outlined,
    title: 'Same light',
    text:
        'Face a window, or the same lamp every time. No flash and no light '
        'from straight above — it carves shadows that come and go.',
  ),
  (
    icon: Icons.schedule_outlined,
    title: 'Same time',
    text:
        'Morning, after the bathroom and before food or water. Weigh in '
        'right after, so each photo has its weight.',
  ),
  (
    icon: Icons.checkroom_outlined,
    title: 'Same clothes',
    text:
        'Fitted shorts, a sports bra or nothing on top — the same ones each '
        'time. Loose clothes hide the change.',
  ),
  (
    icon: Icons.stay_current_portrait,
    title: 'Phone at waist height, 2–3 m away',
    text:
        'Upright, propped on a shelf or tripod, back camera, whole body in '
        'the frame. The 10-second timer gives you time to step back.',
  ),
  (
    icon: Icons.accessibility_new,
    title: 'Three relaxed poses',
    text:
        'Front, side (always the same side) and back. Stand tall, arms a '
        'little away from the body, breathe out, don’t flex or suck in.',
  ),
  (
    icon: Icons.event_repeat_outlined,
    title: 'Every day, or at least weekly',
    text:
        'Daily photos make a smooth video; compare a month apart to really '
        'see it. Day to day you won’t — that’s normal.',
  ),
];

class _GuideHero extends StatelessWidget {
  const _GuideHero({
    required this.streak,
    required this.doneToday,
    required this.total,
  });

  final int streak;
  final bool doneToday;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [theme.accent, Color.lerp(theme.accent, Colors.black, 0.45)!],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doneToday ? 'Done for today ✓' : 'Today’s photos',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  total == 0
                      ? 'Your first photo is day 1 of your transformation.'
                      : '$total photos so far. Each one is a frame of your '
                            'video.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            children: [
              Text(
                '$streak',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                streak == 1 ? 'day streak' : 'day streak',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard({required this.number, required this.step});

  final int number;
  final _Step step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest.withValues(
            alpha: 0.6,
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: theme.accent.withValues(alpha: 0.15),
                child: Icon(step.icon, size: 20, color: theme.accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$number. ${step.title}',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: 3),
                    Text(step.text, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The set-up from above: the wall, your mark, the phone's mark.
class _PoseDiagram extends StatelessWidget {
  const _PoseDiagram();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('From above', style: theme.textTheme.titleSmall),
            const SizedBox(height: 10),
            AspectRatio(
              aspectRatio: 2.2,
              child: CustomPaint(
                painter: _SetupPainter(
                  accent: theme.accent,
                  ink: theme.colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SetupPainter extends CustomPainter {
  _SetupPainter({required this.accent, required this.ink});

  final Color accent;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final line = Paint()
      ..color = ink.withValues(alpha: 0.5)
      ..strokeWidth = 3;
    final mark = Paint()
      ..color = accent
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    // The wall.
    canvas.drawLine(
      Offset(w * 0.06, h * 0.12),
      Offset(w * 0.06, h * 0.88),
      line,
    );
    // You, on your tape.
    canvas.drawCircle(Offset(w * 0.2, h * 0.5), h * 0.12, Paint()..color = ink);
    canvas.drawLine(
      Offset(w * 0.27, h * 0.36),
      Offset(w * 0.27, h * 0.64),
      mark,
    );
    // The distance.
    final dash = Paint()
      ..color = ink.withValues(alpha: 0.4)
      ..strokeWidth = 2;
    for (var x = w * 0.32; x < w * 0.74; x += 14) {
      canvas.drawLine(Offset(x, h * 0.5), Offset(x + 7, h * 0.5), dash);
    }
    // The phone, on its tape, facing you.
    final phone = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(w * 0.82, h * 0.5),
        width: h * 0.14,
        height: h * 0.34,
      ),
      const Radius.circular(4),
    );
    canvas.drawRRect(phone, Paint()..color = accent);
    canvas.drawLine(Offset(w * 0.9, h * 0.32), Offset(w * 0.9, h * 0.68), mark);
    void label(String text, Offset at) {
      final p = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            color: ink,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      p.paint(canvas, at - Offset(p.width / 2, 0));
    }

    label('wall', Offset(w * 0.06, h * 0.9 - 4));
    label('you', Offset(w * 0.2, h * 0.68));
    label('2–3 m', Offset(w * 0.53, h * 0.56));
    label('phone at waist', Offset(w * 0.82, h * 0.72));
  }

  @override
  bool shouldRepaint(_SetupPainter old) =>
      old.accent != accent || old.ink != ink;
}

/// The transformation video: which pose, how far back, how fast — then
/// made on the phone and saved to Movies/FITNS.
class TransformationVideoScreen extends ConsumerStatefulWidget {
  const TransformationVideoScreen({super.key});

  @override
  ConsumerState<TransformationVideoScreen> createState() =>
      _TransformationVideoState();
}

enum _Range {
  all('All time', null),
  year('1 year', 365),
  quarter('90 days', 90),
  month('30 days', 30);

  const _Range(this.label, this.days);
  final String label;
  final int? days;
}

enum _Speed {
  fast('Fast', 0.35),
  normal('Normal', 0.7),
  slow('Slow', 1.3);

  const _Speed(this.label, this.seconds);
  final String label;
  final double seconds;
}

class _TransformationVideoState
    extends ConsumerState<TransformationVideoScreen> {
  String? _pose;
  var _range = _Range.all;
  var _speed = _Speed.normal;
  double? _progress;
  String? _made;
  var _failed = false;
  var _picked = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final all = ref.watch(progressPhotosProvider).valueOrNull ?? const [];
    final units = ref.watch(unitsProvider);
    final weights = ref.watch(weightHistoryProvider);
    if (!_picked && all.isNotEmpty) {
      // The pose with the most photos.
      final counts = <String, int>{};
      for (final p in all) {
        if (p.pose != null) counts[p.pose!] = (counts[p.pose!] ?? 0) + 1;
      }
      _pose = counts.entries
          .fold<MapEntry<String, int>?>(
            null,
            (best, e) => best == null || e.value > best.value ? e : best,
          )
          ?.key;
      _picked = true;
    }
    final now = ref.watch(todayProvider);
    final photos = videoPhotos(
      all,
      pose: _pose,
      from: _range.days == null
          ? null
          : now.subtract(Duration(days: _range.days!)),
    );
    final seconds = photos.isEmpty
        ? 0.0
        : 1.8 + photos.length * _speed.seconds + 2.6;
    final busy = _progress != null && _made == null && !_failed;

    Future<void> make() async {
      setState(() {
        _progress = 0;
        _made = null;
        _failed = false;
      });
      int? weightAt(DateTime at) => weightNear(weights, at);
      final cards = videoCards(photos, weightAt: weightAt, units: units);
      final link = await ref
          .read(photoStudioProvider)
          .makeVideo(
            (
              frames: videoFrames(photos, weightAt: weightAt, units: units),
              title: cards.title,
              subtitle: cards.subtitle,
              endTitle: cards.endTitle,
              endSubtitle: cards.endSubtitle,
              secondsEach: _speed.seconds,
            ),
            onProgress: (p) {
              if (mounted) setState(() => _progress = p);
            },
          );
      if (!mounted) return;
      setState(() {
        _made = link;
        _failed = link == null;
      });
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Transformation video')),
      body: ListView(
        key: const Key('video-screen'),
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          AspectRatio(
            aspectRatio: 9 / 12,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: photos.isEmpty
                  ? ColoredBox(
                      color: theme.colorScheme.surfaceContainerHighest,
                      child: const Center(
                        child: Text('No photos for this choice yet.'),
                      ),
                    )
                  : _Flipbook(photos: photos),
            ),
          ),
          const SizedBox(height: 16),
          Text('Pose', style: theme.textTheme.labelLarge),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: [
              for (final p in [null, ...PhotoPose.values])
                ChoiceChip(
                  label: Text(p?.label ?? 'All'),
                  selected: _pose == p?.name,
                  onSelected: busy
                      ? null
                      : (_) => setState(() {
                          _pose = p?.name;
                          _made = null;
                        }),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text('From', style: theme.textTheme.labelLarge),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            children: [
              for (final r in _Range.values)
                ChoiceChip(
                  label: Text(r.label),
                  selected: _range == r,
                  onSelected: busy
                      ? null
                      : (_) => setState(() {
                          _range = r;
                          _made = null;
                        }),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text('Speed', style: theme.textTheme.labelLarge),
          const SizedBox(height: 6),
          SegmentedButton<_Speed>(
            showSelectedIcon: false,
            segments: [
              for (final s in _Speed.values)
                ButtonSegment(value: s, label: Text(s.label)),
            ],
            selected: {_speed},
            onSelectionChanged: busy
                ? null
                : (s) => setState(() {
                    _speed = s.first;
                    _made = null;
                  }),
          ),
          const SizedBox(height: 10),
          Text(
            photos.isEmpty
                ? 'Take photos for a few days and come back.'
                : '${photos.length} photos, one per day · about '
                      '${seconds.round()} seconds · made on this phone, '
                      'offline',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
          ),
          const SizedBox(height: 16),
          if (busy) ...[
            LinearProgressIndicator(value: _progress),
            const SizedBox(height: 8),
            Text(
              'Making your video… ${((_progress ?? 0) * 100).round()}%',
              textAlign: TextAlign.center,
            ),
          ] else if (_made != null) ...[
            FilledButton.icon(
              key: const Key('video-play'),
              onPressed: () =>
                  ref.read(photoStudioProvider).open(_made!, 'video/mp4'),
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Play'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              key: const Key('video-share'),
              onPressed: () =>
                  ref.read(photoStudioProvider).share(_made!, 'video/mp4'),
              icon: const Icon(Icons.share_outlined),
              label: const Text('Share'),
            ),
            const SizedBox(height: 8),
            Text(
              'Saved in your gallery, in Movies › FITNS.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
            ),
          ] else ...[
            FilledButton.icon(
              key: const Key('video-make'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(54),
              ),
              onPressed: photos.length < 2 ? null : make,
              icon: const Icon(Icons.movie_creation_outlined),
              label: const Text('Make video'),
            ),
            if (_failed)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  "Couldn't make the video on this phone.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

/// A live preview: the photos playing through, like the video will.
class _Flipbook extends StatefulWidget {
  const _Flipbook({required this.photos});

  final List<ProgressPhotoRow> photos;

  @override
  State<_Flipbook> createState() => _FlipbookState();
}

class _FlipbookState extends State<_Flipbook>
    with SingleTickerProviderStateMixin {
  late final _ticker = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: 500 * widget.photos.length.clamp(2, 60)),
  )..repeat();

  @override
  void didUpdateWidget(_Flipbook old) {
    super.didUpdateWidget(old);
    if (old.photos.length != widget.photos.length) {
      _ticker.duration = Duration(
        milliseconds: 500 * widget.photos.length.clamp(2, 60),
      );
      _ticker.repeat();
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _ticker,
    builder: (context, _) {
      final photos = widget.photos;
      final i = (_ticker.value * photos.length).floor().clamp(
        0,
        photos.length - 1,
      );
      final p = photos[i];
      return Stack(
        fit: StackFit.expand,
        children: [
          PhotoImage(p, thumbnailWidth: 360),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0, 0.3, 0.7, 1],
                colors: [
                  Color(0x99000000),
                  Colors.transparent,
                  Colors.transparent,
                  Color(0xAA000000),
                ],
              ),
            ),
          ),
          Positioned(
            left: 18,
            top: 16,
            child: Text(
              dayNumber(photos.first.takenAt, p.takenAt),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: 16,
            child: LinearProgressIndicator(
              value: (i + 1) / photos.length,
              color: Colors.white,
              backgroundColor: Colors.white24,
            ),
          ),
        ],
      );
    },
  );
}

/// A one-line summary for Body: streak and whether today's are taken.
String photoRoutineLine(List<ProgressPhotoRow> photos, DateTime today) {
  final streak = photoStreak(photos, today);
  if (photoTakenOn(photos, today)) {
    return streak > 1 ? "Today's done · $streak days in a row" : "Today's done";
  }
  if (streak > 0) return 'Keep your $streak-day streak — take today’s';
  return photos.isEmpty
      ? 'Front, side and back, guided'
      : 'Last one ${relativeDay(photos.last.takenAt).toLowerCase()}';
}
