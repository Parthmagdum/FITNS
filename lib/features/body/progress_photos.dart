import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../../core/photos/photo_plan.dart';
import 'photo_screens.dart';
import 'photo_studio.dart';

/// How a progress photo was taken. Photos compare best pose with pose, so
/// the Before / Now pair and the compare screen keep to one.
enum PhotoPose {
  front('Front'),
  side('Side'),
  back('Back');

  const PhotoPose(this.label);

  final String label;

  /// Stored by name; never rename a value.
  static PhotoPose? of(String? name) =>
      name == null ? null : values.asNameMap()[name];
}

/// "Same day", "4 days apart", "6 weeks apart", "5 months apart".
String photosApart(DateTime a, DateTime b) {
  final from = DateTime(a.year, a.month, a.day);
  final to = DateTime(b.year, b.month, b.day);
  final days = to.difference(from).inDays.abs();
  if (days == 0) return 'Same day';
  if (days == 1) return '1 day apart';
  if (days < 14) return '$days days apart';
  if (days < 61) return '${days ~/ 7} weeks apart';
  final months = (days / 30.44).round();
  if (months < 24) return '$months months apart';
  return '${(days / 365.25).toStringAsFixed(1)} years apart';
}

/// The weigh-in closest to [at], within a week either side.
int? weightNear(List<BodyEntryRow> weights, DateTime at) {
  BodyEntryRow? best;
  Duration? bestGap;
  for (final w in weights) {
    final gap = w.measuredAt.difference(at).abs();
    if (gap > const Duration(days: 7)) continue;
    if (bestGap == null || gap < bestGap) {
      best = w;
      bestGap = gap;
    }
  }
  return best?.value;
}

/// "+1.2 kg" / "−0.8 kg" between two weights, or null if either is unknown.
String? weightChange(int? before, int? after, UnitSystem units) {
  if (before == null || after == null) return null;
  final diff = after - before;
  if (diff == 0) return 'same weight';
  final sign = diff > 0 ? '+' : '−';
  return '$sign${formatMass(diff.abs(), units)}';
}

/// The pair worth showing first: the newest photo, and the oldest of the
/// same pose (or simply the oldest). Null with no photos. [photos] is
/// oldest first.
({ProgressPhotoRow before, ProgressPhotoRow after})? heroPair(
  List<ProgressPhotoRow> photos,
) {
  if (photos.isEmpty) return null;
  final after = photos.last;
  final samePose = after.pose == null
      ? null
      : photos.where((p) => p.pose == after.pose).firstOrNull;
  return (before: samePose ?? photos.first, after: after);
}

/// Progress photos on the Body tab: first and latest of a pose side by side
/// (tap to compare), today's guided photos, the video and the routine, and
/// a strip of the newest with an Add tile for photos already taken.
class ProgressPhotosSection extends ConsumerWidget {
  const ProgressPhotosSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final photos = ref.watch(progressPhotosProvider).valueOrNull ?? const [];
    final units = ref.watch(unitsProvider);
    final weights = ref.watch(weightHistoryProvider);
    final today = ref.watch(todayProvider);
    final pair = heroPair(photos);
    final newest = photos.reversed.take(12).toList();
    return Column(
      key: const Key('progress-photos'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionLabel(
          'Progress photos',
          trailing: photos.isEmpty
              ? null
              : TextButton(
                  key: const Key('photos-all'),
                  onPressed: () => openPhotoGallery(context),
                  child: Text('See all (${photos.length})'),
                ),
        ),
        SectionCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (pair != null && photos.length > 1)
                _ThenAndNow(
                  before: pair.before,
                  after: pair.after,
                  line: [
                    photosApart(pair.before.takenAt, pair.after.takenAt),
                    ?weightChange(
                      weightNear(weights, pair.before.takenAt),
                      weightNear(weights, pair.after.takenAt),
                      units,
                    ),
                  ].join(' · '),
                )
              else
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 4, 4, 12),
                  child: Text(
                    'Photos show the change the scale misses. FITNS guides you '
                    'through front, side and back, lines each one up with the '
                    'last, and turns them into a video. They stay private on '
                    'this phone (not in backups).',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.muted,
                    ),
                  ),
                ),
              const SizedBox(height: 10),
              FilledButton.icon(
                key: const Key('photos-today'),
                onPressed: () => startPhotoSession(context, ref),
                icon: const Icon(Icons.photo_camera_outlined),
                label: Text(
                  photoTakenOn(photos, today)
                      ? "Retake today's photos"
                      : "Take today's photos",
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 6, bottom: 4),
                child: Text(
                  photoRoutineLine(photos, today),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: _PhotoAction(
                      key: const Key('photos-video'),
                      icon: Icons.movie_creation_outlined,
                      label: 'Video',
                      onTap: photos.length < 2
                          ? null
                          : () => openTransformationVideo(context),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _PhotoAction(
                      key: const Key('photos-compare'),
                      icon: Icons.compare_outlined,
                      label: 'Compare',
                      onTap: pair == null || photos.length < 2
                          ? null
                          : () => openPhotoCompare(
                              context,
                              pair.before,
                              pair.after,
                            ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _PhotoAction(
                      key: const Key('photos-guide'),
                      icon: Icons.menu_book_outlined,
                      label: 'Routine',
                      onTap: () => openPhotoGuide(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 112,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: newest.length + 1,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (context, i) {
                    if (i == 0) {
                      return _AddTile(
                        onTap: () => addProgressPhoto(context, ref),
                      );
                    }
                    final p = newest[i - 1];
                    final pose = PhotoPose.of(p.pose);
                    return GestureDetector(
                      key: Key('strip-${p.id}'),
                      onTap: () => openPhotoViewer(context, p),
                      child: SizedBox(
                        width: 84,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Hero(
                                tag: 'photo-${p.id}',
                                child: PhotoImage(p, thumbnailWidth: 84),
                              ),
                              const DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    stops: [0.55, 1],
                                    colors: [
                                      Colors.transparent,
                                      Color(0xA6000000),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                left: 7,
                                right: 7,
                                bottom: 6,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      DateFormat('d MMM').format(p.takenAt),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    if (pose != null)
                                      Text(
                                        pose.label,
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 11,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The first photo and the newest of the same pose, side by side, each with
/// its day; under them how far apart and the weight change. Tap to compare.
class _ThenAndNow extends StatelessWidget {
  const _ThenAndNow({
    required this.before,
    required this.after,
    required this.line,
  });

  final ProgressPhotoRow before;
  final ProgressPhotoRow after;
  final String line;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget side(ProgressPhotoRow p, String label, bool accent) => Expanded(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AspectRatio(
          aspectRatio: 3 / 4,
          child: Stack(
            fit: StackFit.expand,
            children: [
              PhotoImage(p, thumbnailWidth: 220),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.6, 1],
                    colors: [Colors.transparent, Color(0xB3000000)],
                  ),
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: PhotoTag(label, accent: accent),
              ),
              Positioned(
                left: 10,
                bottom: 8,
                child: Text(
                  DateFormat('d MMM yyyy').format(p.takenAt),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return InkWell(
      key: const Key('photo-hero'),
      borderRadius: BorderRadius.circular(16),
      onTap: () => openPhotoCompare(context, before, after),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              side(before, 'Then', false),
              const SizedBox(width: 6),
              side(after, 'Now', true),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.compare_outlined, size: 18, color: theme.accent),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  line,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.accent,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PhotoAction extends StatelessWidget {
  const _PhotoAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final on = onTap != null;
    return Material(
      color: theme.accent.withValues(alpha: on ? 0.12 : 0.05),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              Icon(icon, color: on ? theme.accent : theme.muted, size: 22),
              const SizedBox(height: 4),
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: on ? theme.accent : theme.muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The first tile of the strip: add a photo already taken.
class _AddTile extends StatelessWidget {
  const _AddTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        key: const Key('photo-add'),
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: SizedBox(
          width: 84,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_photo_alternate_outlined, color: theme.muted),
              const SizedBox(height: 6),
              Text(
                'Add',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A small dark label over a photo.
class PhotoTag extends StatelessWidget {
  const PhotoTag(this.text, {super.key, this.accent = false});

  final String text;
  final bool accent;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: accent ? Theme.of(context).accent : const Color(0x8C000000),
      borderRadius: BorderRadius.circular(999),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

/// Asks for the pose and camera or gallery, saves the photo with the day it
/// was taken, and offers to change that day.
Future<void> addProgressPhoto(BuildContext context, WidgetRef ref) async {
  final source = ref.read(photoSourceProvider);
  final db = ref.read(dbProvider);
  final messenger = ScaffoldMessenger.of(context);
  final canTake = await source.canTakePhoto();
  if (!context.mounted) return;
  final photos = ref.read(progressPhotosProvider).valueOrNull ?? const [];
  final choice = await showModalBottomSheet<({bool take, PhotoPose? pose})>(
    useRootNavigator: true,
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => _AddPhotoSheet(
      canTake: canTake,
      lastPose: PhotoPose.of(photos.lastOrNull?.pose),
    ),
  );
  if (choice == null) return;
  try {
    final picked = choice.take ? await source.take() : await source.pick();
    if (picked == null) return;
    final at = picked.takenAt ?? DateTime.now();
    final id = await db.addProgressPhoto(
      picked.path,
      at: at,
      pose: choice.pose?.name,
    );
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Photo added, dated ${DateFormat('d MMM yyyy').format(at)}.',
          ),
          action: SnackBarAction(
            label: 'Change date',
            onPressed: () async {
              if (!context.mounted) return;
              final day = await _pickDay(context, at);
              if (day != null) await db.updateProgressPhoto(id, takenAt: day);
            },
          ),
        ),
      );
  } catch (_) {
    messenger.showSnackBar(
      const SnackBar(content: Text("Couldn't save that photo.")),
    );
  }
}

/// Pose chips, a reminder of how to take a photo worth comparing, and the
/// two ways to add one.
class _AddPhotoSheet extends StatefulWidget {
  const _AddPhotoSheet({required this.canTake, required this.lastPose});

  final bool canTake;
  final PhotoPose? lastPose;

  @override
  State<_AddPhotoSheet> createState() => _AddPhotoSheetState();
}

class _AddPhotoSheetState extends State<_AddPhotoSheet> {
  late PhotoPose? _pose = widget.lastPose ?? PhotoPose.front;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('New progress photo', style: theme.textTheme.titleLarge),
            const SizedBox(height: 14),
            Text('Pose', style: theme.textTheme.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                for (final p in PhotoPose.values)
                  ChoiceChip(
                    key: Key('pose-${p.name}'),
                    label: Text(p.label),
                    selected: _pose == p,
                    onSelected: (on) => setState(() => _pose = on ? p : null),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.lightbulb_outline,
                      size: 20,
                      color: theme.accent,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Same spot, same light, same time of day — mornings '
                        'before eating are best. Phone at chest height, '
                        'whole body in frame.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            if (widget.canTake)
              ListTile(
                key: const Key('photo-take'),
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.photo_camera_outlined),
                title: const Text('Take a photo'),
                onTap: () => Navigator.pop(context, (take: true, pose: _pose)),
              ),
            ListTile(
              key: const Key('photo-pick'),
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from gallery'),
              subtitle: const Text('Keeps the date it was taken'),
              onTap: () => Navigator.pop(context, (take: false, pose: _pose)),
            ),
          ],
        ),
      ),
    );
  }
}

Future<DateTime?> _pickDay(BuildContext context, DateTime current) async {
  final now = DateTime.now();
  final day = await showDatePicker(
    context: context,
    initialDate: current.isAfter(now) ? now : current,
    firstDate: DateTime(2000),
    lastDate: now,
    helpText: 'When was it taken?',
  );
  if (day == null) return null;
  // Keep the time of day, so photos of one day stay in order.
  return DateTime(
    day.year,
    day.month,
    day.day,
    current.hour,
    current.minute,
    current.second,
  );
}

/// Asks for the day [photo] was taken and saves it.
Future<void> editPhotoDate(
  BuildContext context,
  WidgetRef ref,
  ProgressPhotoRow photo,
) async {
  final day = await _pickDay(context, photo.takenAt);
  if (day == null) return;
  await ref.read(dbProvider).updateProgressPhoto(photo.id, takenAt: day);
}

/// Asks for [photo]'s pose and saves it.
Future<void> editPhotoPose(
  BuildContext context,
  WidgetRef ref,
  ProgressPhotoRow photo,
) async {
  final current = PhotoPose.of(photo.pose);
  final picked = await showModalBottomSheet<String>(
    useRootNavigator: true,
    context: context,
    showDragHandle: true,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final p in PhotoPose.values)
            ListTile(
              title: Text(p.label),
              trailing: p == current ? const Icon(Icons.check) : null,
              onTap: () => Navigator.pop(context, p.name),
            ),
          ListTile(
            title: const Text('No pose'),
            trailing: current == null ? const Icon(Icons.check) : null,
            onTap: () => Navigator.pop(context, ''),
          ),
        ],
      ),
    ),
  );
  if (picked == null) return;
  await ref
      .read(dbProvider)
      .updateProgressPhoto(
        photo.id,
        pose: picked.isEmpty ? null : picked,
        clearPose: picked.isEmpty,
      );
}

/// Asks, then deletes [photos] and their files. True if they went.
Future<bool> deletePhotos(
  BuildContext context,
  WidgetRef ref,
  List<ProgressPhotoRow> photos,
) async {
  if (photos.isEmpty) return false;
  final one = photos.length == 1;
  final ok = await confirm(
    context,
    title: one ? 'Delete this photo?' : 'Delete ${photos.length} photos?',
    message: one
        ? 'It is removed from FITNS and this phone.'
        : 'They are removed from FITNS and this phone.',
    action: 'Delete',
    destructive: true,
  );
  if (!ok || !context.mounted) return false;
  final db = ref.read(dbProvider);
  final messenger = ScaffoldMessenger.of(context);
  final undo = await db.deleteProgressPhotosUndoable(photos);
  var undone = false;
  messenger.hideCurrentSnackBar();
  final bar = messenger.showSnackBar(
    SnackBar(
      content: Text(one ? 'Photo deleted' : '${photos.length} photos deleted'),
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () {
          undone = true;
          undo();
        },
      ),
    ),
  );
  // The files go only once the Undo has passed.
  unawaited(
    bar.closed.then((_) async {
      if (undone) return;
      for (final p in photos) {
        try {
          await File(p.path).delete();
        } on FileSystemException {
          // Already gone.
        }
      }
    }),
  );
  return true;
}

/// A progress photo from FITNS's storage, cropped to fill its box. With
/// [thumbnailWidth], decoded small.
class PhotoImage extends StatelessWidget {
  const PhotoImage(
    this.photo, {
    super.key,
    this.thumbnailWidth,
    this.fit = BoxFit.cover,
  });

  final ProgressPhotoRow photo;
  final double? thumbnailWidth;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final file = File(photo.path);
    final missing = ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.broken_image_outlined)),
    );
    if (!file.existsSync()) return missing;
    final ratio = MediaQuery.devicePixelRatioOf(context);
    return Image.file(
      file,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      gaplessPlayback: true,
      cacheWidth: thumbnailWidth == null
          ? null
          : (thumbnailWidth! * ratio).round(),
      errorBuilder: (_, _, _) => missing,
    );
  }
}
