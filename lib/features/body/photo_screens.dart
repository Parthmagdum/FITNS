import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'progress_photos.dart';

void openPhotoGallery(BuildContext context) => Navigator.of(
  context,
).push(MaterialPageRoute<void>(builder: (_) => const PhotoGalleryScreen()));

void openPhotoViewer(BuildContext context, ProgressPhotoRow photo) =>
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PhotoViewerScreen(photoId: photo.id),
      ),
    );

void openPhotoCompare(
  BuildContext context,
  ProgressPhotoRow before,
  ProgressPhotoRow after,
) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (_) => PhotoCompareScreen(beforeId: before.id, afterId: after.id),
  ),
);

/// Every progress photo, newest first, by month — filtered by pose.
class PhotoGalleryScreen extends ConsumerStatefulWidget {
  const PhotoGalleryScreen({super.key});

  @override
  ConsumerState<PhotoGalleryScreen> createState() => _PhotoGalleryState();
}

class _PhotoGalleryState extends ConsumerState<PhotoGalleryScreen> {
  PhotoPose? _pose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final all = ref.watch(progressPhotosProvider).valueOrNull ?? const [];
    final shown = [
      for (final p in all.reversed)
        if (_pose == null || p.pose == _pose!.name) p,
    ];
    final months = <String, List<ProgressPhotoRow>>{};
    for (final p in shown) {
      months
          .putIfAbsent(DateFormat('MMMM yyyy').format(p.takenAt), () => [])
          .add(p);
    }
    final pair = heroPair(shown.reversed.toList());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Progress photos'),
        actions: [
          IconButton(
            tooltip: 'Add photo',
            icon: const Icon(Icons.add_a_photo_outlined),
            onPressed: () => addProgressPhoto(context, ref),
          ),
        ],
      ),
      floatingActionButton: shown.length < 2 || pair == null
          ? null
          : FloatingActionButton.extended(
              key: const Key('gallery-compare'),
              onPressed: () =>
                  openPhotoCompare(context, pair.before, pair.after),
              icon: const Icon(Icons.compare_outlined),
              label: const Text('Compare'),
            ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Row(
                children: [
                  for (final p in [null, ...PhotoPose.values])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(
                          p == null
                              ? 'All ${all.length}'
                              : '${p.label} '
                                    '${all.where((x) => x.pose == p.name).length}',
                        ),
                        selected: _pose == p,
                        onSelected: (_) => setState(() => _pose = p),
                      ),
                    ),
                ],
              ),
            ),
          ),
          if (shown.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    _pose == null
                        ? 'No photos yet.'
                        : 'No ${_pose!.label.toLowerCase()} photos yet.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.muted,
                    ),
                  ),
                ),
              ),
            ),
          for (final MapEntry(key: month, value: photos) in months.entries) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Text(month, style: theme.textTheme.titleSmall),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid.count(
                crossAxisCount: 3,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                childAspectRatio: 3 / 4,
                children: [
                  for (final p in photos)
                    _GalleryTile(
                      p,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              PhotoViewerScreen(photoId: p.id, pose: _pose),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
          SliverToBoxAdapter(
            child: SizedBox(height: 96 + MediaQuery.paddingOf(context).bottom),
          ),
        ],
      ),
    );
  }
}

class _GalleryTile extends StatelessWidget {
  const _GalleryTile(this.photo, {required this.onTap});

  final ProgressPhotoRow photo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final pose = PhotoPose.of(photo.pose);
    return GestureDetector(
      key: Key('photo-${photo.id}'),
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          fit: StackFit.expand,
          children: [
            PhotoImage(photo, thumbnailWidth: 130),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.6, 1],
                  colors: [Colors.transparent, Color(0x99000000)],
                ),
              ),
            ),
            Positioned(
              left: 6,
              bottom: 5,
              right: 6,
              child: Row(
                children: [
                  Text(
                    DateFormat('d MMM').format(photo.takenAt),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  if (pose != null)
                    Text(
                      pose.label,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// One photo at a time, full screen: pinch to zoom, swipe for the next.
/// The date, pose and the weight that day below, and what can be done
/// with it.
class PhotoViewerScreen extends ConsumerStatefulWidget {
  const PhotoViewerScreen({super.key, required this.photoId, this.pose});

  final int photoId;

  /// Only photos of this pose, if set.
  final PhotoPose? pose;

  @override
  ConsumerState<PhotoViewerScreen> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends ConsumerState<PhotoViewerScreen> {
  late int _id = widget.photoId;
  PageController? _pages;

  @override
  void dispose() {
    _pages?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(progressPhotosProvider).valueOrNull ?? const [];
    final photos = [
      for (final p in all.reversed)
        if (widget.pose == null || p.pose == widget.pose!.name) p,
    ];
    var index = photos.indexWhere((p) => p.id == _id);
    if (photos.isEmpty) {
      return const Scaffold(backgroundColor: Colors.black);
    }
    if (index < 0) index = 0;
    final pages = _pages ??= PageController(initialPage: index);
    // A new date can move the photo in the list: follow it.
    if (pages.hasClients && pages.page?.round() != index) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (pages.hasClients) pages.jumpToPage(index);
      });
    }
    final photo = photos[index];
    final units = ref.watch(unitsProvider);
    final weight = weightNear(ref.watch(weightHistoryProvider), photo.takenAt);
    final pose = PhotoPose.of(photo.pose);
    final first = heroPair([
      for (final p in all)
        if (pose == null || p.pose == photo.pose) p,
    ])?.before;
    const white = TextStyle(color: Colors.white);
    return Theme(
      data: ThemeData.dark(useMaterial3: true).copyWith(
        colorScheme: Theme.of(context).colorScheme.copyWith(
          brightness: Brightness.dark,
          surface: const Color(0xFF16171A),
          onSurface: Colors.white,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          title: Text(
            DateFormat('d MMMM yyyy').format(photo.takenAt),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          actions: [
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  '${index + 1} of ${photos.length}',
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ),
            PopupMenuButton<String>(
              key: const Key('photo-menu'),
              onSelected: (what) async {
                switch (what) {
                  case 'date':
                    await editPhotoDate(context, ref, photo);
                  case 'pose':
                    await editPhotoPose(context, ref, photo);
                  case 'delete':
                    final gone = await deletePhoto(context, ref, photo);
                    if (gone && context.mounted && photos.length == 1) {
                      Navigator.pop(context);
                    } else if (gone) {
                      final next = photos[index == 0 ? 1 : index - 1];
                      setState(() => _id = next.id);
                    }
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'date', child: Text('Change date')),
                PopupMenuItem(value: 'pose', child: Text('Change pose')),
                PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: pages,
                itemCount: photos.length,
                onPageChanged: (i) => setState(() => _id = photos[i].id),
                itemBuilder: (context, i) => InteractiveViewer(
                  maxScale: 5,
                  child: PhotoImage(photos[i], fit: BoxFit.contain),
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 12, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            [
                              pose?.label ?? 'No pose',
                              if (weight != null) formatMass(weight, units),
                            ].join(' · '),
                            style: white.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          if (first != null && first.id != photo.id)
                            Text(
                              '${photosApart(first.takenAt, photo.takenAt)} '
                              'from the first',
                              style: white.copyWith(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (first != null && first.id != photo.id)
                      FilledButton.icon(
                        key: const Key('viewer-compare'),
                        onPressed: () =>
                            openPhotoCompare(context, first, photo),
                        icon: const Icon(Icons.compare_outlined),
                        label: const Text('Compare'),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum _CompareMode { sideBySide, slider, fade }

/// Two photos against each other: side by side, a slider across them, or
/// one faded over the other. Either can be swapped for another photo.
class PhotoCompareScreen extends ConsumerStatefulWidget {
  const PhotoCompareScreen({
    super.key,
    required this.beforeId,
    required this.afterId,
  });

  final int beforeId;
  final int afterId;

  @override
  ConsumerState<PhotoCompareScreen> createState() => _PhotoCompareState();
}

class _PhotoCompareState extends ConsumerState<PhotoCompareScreen> {
  late int _beforeId = widget.beforeId;
  late int _afterId = widget.afterId;
  var _mode = _CompareMode.sideBySide;
  var _split = 0.5;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final all = ref.watch(progressPhotosProvider).valueOrNull ?? const [];
    final before = all.where((p) => p.id == _beforeId).firstOrNull;
    final after = all.where((p) => p.id == _afterId).firstOrNull;
    if (before == null || after == null || all.length < 2) {
      return Scaffold(
        appBar: AppBar(title: const Text('Compare')),
        body: const Center(child: Text('Add two photos to compare.')),
      );
    }
    // Older on the left, always.
    final swap = after.takenAt.isBefore(before.takenAt);
    final a = swap ? after : before;
    final b = swap ? before : after;
    final units = ref.watch(unitsProvider);
    final weights = ref.watch(weightHistoryProvider);
    final wa = weightNear(weights, a.takenAt);
    final wb = weightNear(weights, b.takenAt);
    final change = weightChange(wa, wb, units);

    Widget stage() => switch (_mode) {
      _CompareMode.sideBySide => Row(
        children: [
          Expanded(child: _Framed(a, label: 'Before')),
          const SizedBox(width: 6),
          Expanded(child: _Framed(b, label: 'After', accent: true)),
        ],
      ),
      _CompareMode.slider => LayoutBuilder(
        builder: (context, box) {
          void move(Offset at) =>
              setState(() => _split = (at.dx / box.maxWidth).clamp(0.0, 1.0));
          return GestureDetector(
            key: const Key('compare-slider'),
            onHorizontalDragUpdate: (d) => move(d.localPosition),
            onTapDown: (d) => move(d.localPosition),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  PhotoImage(b),
                  ClipRect(clipper: _LeftPart(_split), child: PhotoImage(a)),
                  Positioned(
                    left: box.maxWidth * _split - 1,
                    top: 0,
                    bottom: 0,
                    width: 2,
                    child: const ColoredBox(color: Colors.white),
                  ),
                  Positioned(
                    left: box.maxWidth * _split - 20,
                    top: box.maxHeight / 2 - 20,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(blurRadius: 8, color: Color(0x66000000)),
                        ],
                      ),
                      child: const Icon(
                        Icons.compare_arrows,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 10,
                    left: 10,
                    child: PhotoTag('Before'),
                  ),
                  const Positioned(
                    top: 10,
                    right: 10,
                    child: PhotoTag('After', accent: true),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      _CompareMode.fade => ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            PhotoImage(a),
            Opacity(opacity: _split, child: PhotoImage(b)),
            Positioned(
              top: 10,
              left: 10,
              child: PhotoTag(
                _split < 0.5 ? 'Before' : 'After',
                accent: _split >= 0.5,
              ),
            ),
          ],
        ),
      ),
    };

    return Scaffold(
      appBar: AppBar(title: Text(photosApart(a.takenAt, b.takenAt))),
      body: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<_CompareMode>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                    value: _CompareMode.sideBySide,
                    icon: Icon(Icons.view_column_outlined),
                    label: Text('Side by side'),
                  ),
                  ButtonSegment(
                    value: _CompareMode.slider,
                    icon: Icon(Icons.swap_horiz),
                    label: Text('Slider'),
                  ),
                  ButtonSegment(
                    value: _CompareMode.fade,
                    icon: Icon(Icons.gradient),
                    label: Text('Fade'),
                  ),
                ],
                selected: {_mode},
                onSelectionChanged: (s) => setState(() {
                  _mode = s.first;
                  _split = 0.5;
                }),
              ),
              const SizedBox(height: 12),
              Expanded(child: stage()),
              if (_mode == _CompareMode.fade)
                Slider(
                  value: _split,
                  onChanged: (v) => setState(() => _split = v),
                ),
              const SizedBox(height: 12),
              if (change != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    'Weight: ${formatMass(wa!, units)} → '
                    '${formatMass(wb!, units)} ($change)',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
              Row(
                children: [
                  Expanded(
                    child: _PhotoChooser(
                      key: const Key('compare-before'),
                      label: 'Before',
                      photo: a,
                      onTap: () => _choose(all, a, (id) {
                        if (swap) {
                          _afterId = id;
                        } else {
                          _beforeId = id;
                        }
                      }),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _PhotoChooser(
                      key: const Key('compare-after'),
                      label: 'After',
                      photo: b,
                      onTap: () => _choose(all, b, (id) {
                        if (swap) {
                          _beforeId = id;
                        } else {
                          _afterId = id;
                        }
                      }),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// A grid of every photo; the one tapped takes [current]'s place.
  Future<void> _choose(
    List<ProgressPhotoRow> all,
    ProgressPhotoRow current,
    void Function(int id) set,
  ) async {
    final picked = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        maxChildSize: 0.9,
        builder: (context, scroll) => GridView.count(
          controller: scroll,
          crossAxisCount: 3,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6,
          childAspectRatio: 3 / 4,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          children: [
            for (final p in all.reversed)
              GestureDetector(
                onTap: () => Navigator.pop(context, p.id),
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: p.id == current.id
                          ? Theme.of(context).accent
                          : Colors.transparent,
                      width: 2.5,
                    ),
                  ),
                  child: _GalleryTile(
                    p,
                    onTap: () => Navigator.pop(context, p.id),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
    if (picked != null && mounted) setState(() => set(picked));
  }
}

/// A photo with its label over it, for side by side.
class _Framed extends StatelessWidget {
  const _Framed(this.photo, {required this.label, this.accent = false});

  final ProgressPhotoRow photo;
  final String label;
  final bool accent;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(14),
    child: Stack(
      fit: StackFit.expand,
      children: [
        PhotoImage(photo),
        Positioned(top: 10, left: 10, child: PhotoTag(label, accent: accent)),
      ],
    ),
  );
}

/// The photo on one side of the comparison: its date and pose; tap to pick
/// another.
class _PhotoChooser extends StatelessWidget {
  const _PhotoChooser({
    super.key,
    required this.label,
    required this.photo,
    required this.onTap,
  });

  final String label;
  final ProgressPhotoRow photo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pose = PhotoPose.of(photo.pose);
    return Material(
      color: theme.colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 36,
                  height: 48,
                  child: PhotoImage(photo, thumbnailWidth: 36),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.muted,
                      ),
                    ),
                    Text(
                      DateFormat('d MMM yyyy').format(photo.takenAt),
                      style: theme.textTheme.labelLarge,
                    ),
                    if (pose != null)
                      Text(pose.label, style: theme.textTheme.labelSmall),
                  ],
                ),
              ),
              Icon(Icons.unfold_more, size: 18, color: theme.muted),
            ],
          ),
        ),
      ),
    );
  }
}

/// The part of the box left of [fraction] of its width.
class _LeftPart extends CustomClipper<Rect> {
  const _LeftPart(this.fraction);

  final double fraction;

  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, size.width * fraction, size.height);

  @override
  bool shouldReclip(_LeftPart old) => old.fraction != fraction;
}
