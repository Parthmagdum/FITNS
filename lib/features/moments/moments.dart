import 'dart:async';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';

/// Takes (or picks) a photo and keeps it as a moment, with [title] — what
/// was done — and [detail], the numbers. Says so, with a way to see it.
/// True if one was saved.
Future<bool> captureMoment(
  BuildContext context,
  WidgetRef ref, {
  required String title,
  String? detail,
  int? workoutId,
}) async {
  final source = ref.read(photoSourceProvider);
  final db = ref.read(dbProvider);
  final messenger = ScaffoldMessenger.of(context);
  final router = GoRouter.of(context);
  final canTake = await source.canTakePhoto();
  if (!context.mounted) return false;
  final choice = await showModalBottomSheet<({bool take, String title})>(
    useRootNavigator: true,
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => _CaptureSheet(title: title, canTake: canTake),
  );
  if (choice == null) return false;
  final take = choice.take;
  try {
    final picked = take ? await source.take() : await source.pick();
    if (picked == null) return false;
    await db.addMoment(
      MomentsCompanion.insert(
        // A photo just taken is this moment; one picked from the gallery
        // keeps the time it was taken, when the image says.
        takenAt: take ? DateTime.now() : (picked.takenAt ?? DateTime.now()),
        path: picked.path,
        title: momentTitle(choice.title),
        detail: Value(detail),
        workoutId: Value(workoutId),
      ),
    );
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: const Text('Moment saved'),
          action: SnackBarAction(
            label: 'View',
            onPressed: () => router.push('/moments'),
          ),
        ),
      );
    return true;
  } catch (_) {
    messenger.showSnackBar(
      const SnackBar(content: Text("Couldn't save that photo.")),
    );
    return false;
  }
}

/// [title] fitted to what a moment keeps: trimmed, never empty, at most 80
/// characters.
String momentTitle(String title) {
  final t = title.trim();
  if (t.isEmpty) return 'Moment';
  return t.length <= 80 ? t : '${t.substring(0, 79)}…';
}

class _CaptureSheet extends StatefulWidget {
  const _CaptureSheet({required this.title, required this.canTake});

  final String title;
  final bool canTake;

  @override
  State<_CaptureSheet> createState() => _CaptureSheetState();
}

class _CaptureSheetState extends State<_CaptureSheet> {
  late final _title = TextEditingController(text: widget.title);

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  void _go(bool take) =>
      Navigator.pop(context, (take: take, title: _title.text));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          0,
          24,
          24 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Capture this moment', style: theme.textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'A photo saved with the date, time and what you did. It stays '
              'on this phone.',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
            ),
            const SizedBox(height: 16),
            TextField(
              key: const Key('moment-title'),
              controller: _title,
              maxLength: 80,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'What did you do?',
                hintText: '50 push-ups',
              ),
            ),
            const SizedBox(height: 8),
            if (widget.canTake) ...[
              FilledButton.icon(
                key: const Key('moment-take'),
                onPressed: () => _go(true),
                icon: const Icon(Icons.photo_camera_outlined),
                label: const Text('Take a photo'),
              ),
              const SizedBox(height: 8),
            ],
            OutlinedButton.icon(
              key: const Key('moment-pick'),
              onPressed: () => _go(false),
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('Choose from gallery'),
            ),
          ],
        ),
      ),
    );
  }
}

/// A "Capture this moment" button, for the end of a workout, ride or
/// session.
class CaptureMomentButton extends ConsumerWidget {
  const CaptureMomentButton({
    super.key,
    required this.title,
    this.detail,
    this.workoutId,
  });

  final String title;
  final String? detail;
  final int? workoutId;

  @override
  Widget build(BuildContext context, WidgetRef ref) => OutlinedButton.icon(
    key: const Key('capture-moment'),
    onPressed: () => captureMoment(
      context,
      ref,
      title: title,
      detail: detail,
      workoutId: workoutId,
    ),
    icon: const Icon(Icons.add_a_photo_outlined),
    label: const Text('Capture this moment'),
  );
}

/// Deletes [moment] with an Undo; its file goes once the Undo has passed.
Future<void> deleteMoment(
  ScaffoldMessengerState messenger,
  AppDatabase db,
  MomentRow moment,
) async {
  final undo = await db.deleteMomentUndoable(moment);
  var undone = false;
  messenger.hideCurrentSnackBar();
  final bar = messenger.showSnackBar(
    SnackBar(
      content: const Text('Moment deleted'),
      action: SnackBarAction(
        label: 'Undo',
        onPressed: () {
          undone = true;
          undo();
        },
      ),
    ),
  );
  unawaited(
    bar.closed.then((_) async {
      if (undone) return;
      try {
        await File(moment.path).delete();
      } on FileSystemException {
        // Already gone.
      }
    }),
  );
}

/// A moment's photo, cropped to fill its box. With [thumbnailWidth],
/// decoded small.
class MomentImage extends StatelessWidget {
  const MomentImage(
    this.moment, {
    super.key,
    this.thumbnailWidth,
    this.fit = BoxFit.cover,
  });

  final MomentRow moment;
  final double? thumbnailWidth;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final file = File(moment.path);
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

/// Moments grouped by month, newest first: `(month label, moments)`.
List<(String, List<MomentRow>)> momentsByMonth(
  List<MomentRow> moments,
  String Function(DateTime month) label,
) {
  final out = <(String, List<MomentRow>)>[];
  DateTime? current;
  for (final m in moments) {
    final month = DateTime(m.takenAt.year, m.takenAt.month);
    if (current != month) {
      current = month;
      out.add((label(month), []));
    }
    out.last.$2.add(m);
  }
  return out;
}

/// An empty moments gallery's hint, with a way to add one by hand.
class MomentsEmpty extends ConsumerWidget {
  const MomentsEmpty({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => SectionCard(
    child: EmptyHint(
      icon: Icons.photo_camera_back_outlined,
      message:
          'Finished 50 push-ups? A long ride? Tap Capture this moment at the '
          'end of a workout, ride or session, and the photo lands here with '
          'the date, time and what you did.',
      action: OutlinedButton.icon(
        onPressed: () => captureMoment(context, ref, title: ''),
        icon: const Icon(Icons.add_a_photo_outlined),
        label: const Text('Add a moment'),
      ),
    ),
  );
}
