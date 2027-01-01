import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../../core/photos/photo_plan.dart';
import 'photo_studio.dart';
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

/// Every progress photo, newest first, by month — filtered by pose. Hold a
/// photo (or tap Select) to pick several: delete them together, or compare
/// two.
class PhotoGalleryScreen extends ConsumerStatefulWidget {
  const PhotoGalleryScreen({super.key});

  @override
  ConsumerState<PhotoGalleryScreen> createState() => _PhotoGalleryState();
}

class _PhotoGalleryState extends ConsumerState<PhotoGalleryScreen> {
  PhotoPose? _pose;

  /// Photos across: 2 big, 3, or 5 small to scan a year.
  var _columns = 3;

  /// Picked photos, in the order picked. Null: not selecting.
  List<int>? _selected;

  void _toggle(int id) => setState(() {
    final s = _selected ??= [];
    if (!s.remove(id)) s.add(id);
  });

  Future<void> _deleteSelected(List<ProgressPhotoRow> all) async {
    final ids = _selected ?? const <int>[];
    if (ids.isEmpty) return;
    final photos = [
      for (final p in all)
        if (ids.contains(p.id)) p,
    ];
    final gone = await deletePhotos(context, ref, photos);
    if (gone && mounted) setState(() => _selected = null);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final all = ref.watch(progressPhotosProvider).valueOrNull ?? const [];
    final selected = _selected;
    // Photos deleted elsewhere drop out of the selection.
    selected?.removeWhere((id) => !all.any((p) => p.id == id));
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
    ProgressPhotoRow? byId(int id) => all.where((p) => p.id == id).firstOrNull;

    return PopScope(
      canPop: selected == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _selected = null);
      },
      child: Scaffold(
        appBar: selected == null
            ? AppBar(
                title: const Text('Progress photos'),
                actions: [
                  if (all.isNotEmpty)
                    IconButton(
                      key: const Key('photos-density'),
                      tooltip: 'Photo size',
                      icon: Icon(
                        _columns == 2
                            ? Icons.view_agenda_outlined
                            : _columns == 3
                            ? Icons.grid_view
                            : Icons.apps,
                      ),
                      onPressed: () => setState(
                        () => _columns = switch (_columns) {
                          2 => 3,
                          3 => 5,
                          _ => 2,
                        },
                      ),
                    ),
                  if (all.isNotEmpty)
                    TextButton(
                      key: const Key('photos-select'),
                      onPressed: () => setState(() => _selected = []),
                      child: const Text('Select'),
                    ),
                ],
              )
            : AppBar(
                leading: IconButton(
                  tooltip: 'Done',
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() => _selected = null),
                ),
                title: Text(
                  selected.isEmpty
                      ? 'Select photos'
                      : '${selected.length} selected',
                ),
                actions: [
                  IconButton(
                    tooltip: 'Select all',
                    icon: const Icon(Icons.select_all),
                    onPressed: () => setState(
                      () => _selected = [for (final p in shown) p.id],
                    ),
                  ),
                  IconButton(
                    key: const Key('photos-compare-selected'),
                    tooltip: 'Compare the two',
                    icon: const Icon(Icons.compare_outlined),
                    onPressed: selected.length != 2
                        ? null
                        : () {
                            final a = byId(selected[0]);
                            final b = byId(selected[1]);
                            if (a == null || b == null) return;
                            setState(() => _selected = null);
                            openPhotoCompare(context, a, b);
                          },
                  ),
                  IconButton(
                    key: const Key('photos-delete-selected'),
                    tooltip: 'Delete',
                    icon: const Icon(Icons.delete_outline),
                    onPressed: selected.isEmpty
                        ? null
                        : () => _deleteSelected(all),
                  ),
                ],
              ),
        floatingActionButton: selected != null
            ? null
            : FloatingActionButton.extended(
                key: const Key('gallery-add'),
                onPressed: () => startPhotoSession(context, ref),
                icon: const Icon(Icons.add_a_photo_outlined),
                label: const Text("Today's photos"),
              ),
        body: CustomScrollView(
          slivers: [
            if (selected == null && all.length > 1)
              SliverToBoxAdapter(child: _JourneyHeader(all)),
            SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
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
            if (selected != null)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                  child: Text(
                    'Tap photos to pick them. Pick two to compare.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.muted,
                    ),
                  ),
                ),
              ),
            if (shown.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.photo_library_outlined,
                          size: 48,
                          color: theme.muted,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _pose == null
                              ? 'No photos yet. Add your first one.'
                              : 'No ${_pose!.label.toLowerCase()} photos yet.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            for (final MapEntry(key: month, value: photos)
                in months.entries) ...[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                  child: Text(
                    '$month · ${photos.length}',
                    style: theme.textTheme.titleSmall,
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverGrid.count(
                  crossAxisCount: _columns,
                  mainAxisSpacing: _columns > 3 ? 3 : 6,
                  crossAxisSpacing: _columns > 3 ? 3 : 6,
                  childAspectRatio: 3 / 4,
                  children: [
                    for (final p in photos)
                      _GalleryTile(
                        p,
                        small: _columns > 3,
                        selected: selected?.contains(p.id),
                        onTap: () => selected != null
                            ? _toggle(p.id)
                            : Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => PhotoViewerScreen(
                                    photoId: p.id,
                                    pose: _pose,
                                  ),
                                ),
                              ),
                        onLongPress: () => _toggle(p.id),
                      ),
                  ],
                ),
              ),
            ],
            SliverToBoxAdapter(
              child: SizedBox(
                height: 96 + MediaQuery.paddingOf(context).bottom,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A photo in the grid: its date and pose over it; with [selected] not
/// null, a tick circle for picking.
class _GalleryTile extends StatelessWidget {
  const _GalleryTile(
    this.photo, {
    required this.onTap,
    this.onLongPress,
    this.selected,
    this.small = false,
  });

  final ProgressPhotoRow photo;

  /// Five across: no words over it.
  final bool small;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final bool? selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final pose = PhotoPose.of(photo.pose);
    final on = selected ?? false;
    return GestureDetector(
      key: Key('photo-${photo.id}'),
      onTap: onTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.all(on ? 5 : 0),
        decoration: BoxDecoration(
          color: on ? theme.accent.withValues(alpha: 0.25) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Hero(
                tag: 'photo-${photo.id}',
                child: PhotoImage(photo, thumbnailWidth: small ? 80 : 180),
              ),
              if (!small) ...[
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          DateFormat('d MMM').format(photo.takenAt),
                          maxLines: 1,
                          overflow: TextOverflow.fade,
                          softWrap: false,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      if (pose != null)
                        Flexible(
                          child: Text(
                            pose.label,
                            maxLines: 1,
                            overflow: TextOverflow.fade,
                            softWrap: false,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
              if (selected != null)
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: on ? theme.accent : const Color(0x55000000),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: on
                        ? const Icon(Icons.check, size: 15, color: Colors.white)
                        : null,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The top of the gallery: the newest photo large and faded, how long and
/// how many, the weight change, and what to do next.
class _JourneyHeader extends ConsumerWidget {
  const _JourneyHeader(this.photos);

  /// Oldest first; at least two.
  final List<ProgressPhotoRow> photos;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final weights = ref.watch(weightHistoryProvider);
    final today = ref.watch(todayProvider);
    final first = photos.first;
    final last = photos.last;
    final change = weightChange(
      weightNear(weights, first.takenAt),
      weightNear(weights, last.takenAt),
      units,
    );
    final streak = photoStreak(photos, today);
    Widget stat(String value, String label) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.fade,
            softWrap: false,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 220),
          child: Stack(
            children: [
              Positioned.fill(child: PhotoImage(last, thumbnailWidth: 400)),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.15),
                        Colors.black.withValues(alpha: 0.82),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dayNumber(first.takenAt, today),
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'of your journey · since '
                      '${DateFormat('d MMM yyyy').format(first.takenAt)}',
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 36),
                    Row(
                      children: [
                        stat('${photos.length}', 'photos'),
                        stat(change ?? '—', 'weight'),
                        stat('$streak', 'day streak'),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.tonalIcon(
                            key: const Key('gallery-video'),
                            onPressed: () => openTransformationVideo(context),
                            icon: const Icon(Icons.movie_creation_outlined),
                            label: const Text('Video'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: FilledButton.tonalIcon(
                            key: const Key('gallery-compare'),
                            onPressed: () {
                              final pair = heroPair(photos);
                              if (pair != null) {
                                openPhotoCompare(
                                  context,
                                  pair.before,
                                  pair.after,
                                );
                              }
                            },
                            icon: const Icon(Icons.compare_outlined),
                            label: const Text('Compare'),
                          ),
                        ),
                      ],
                    ),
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

/// One photo at a time, full screen: pinch or double-tap to zoom, drag to
/// look around, swipe (when not zoomed) or tap a thumbnail for another.
/// Below: the date, pose and weight that day, and buttons for what can be
/// done with it.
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

  /// Zoomed in, or two fingers down: the pages hold still so the pinch and
  /// the drag belong to the photo.
  var _zoomed = false;
  var _fingers = 0;

  @override
  void dispose() {
    _pages?.dispose();
    super.dispose();
  }

  void _go(int index) {
    final pages = _pages;
    if (pages == null || !pages.hasClients) return;
    pages.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(progressPhotosProvider).valueOrNull ?? const [];
    final photos = [
      for (final p in all.reversed)
        if (widget.pose == null || p.pose == widget.pose!.name) p,
    ];
    if (photos.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
      );
    }
    var index = photos.indexWhere((p) => p.id == _id);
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
    final canCompare = first != null && first.id != photo.id;
    const muted = TextStyle(color: Colors.white70, fontSize: 13);

    Widget action(Key key, IconData icon, String label, VoidCallback? onTap) =>
        Expanded(
          child: InkWell(
            key: key,
            borderRadius: BorderRadius.circular(12),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    color: onTap == null ? Colors.white24 : Colors.white,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: TextStyle(
                      color: onTap == null ? Colors.white24 : Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormat('d MMMM yyyy').format(photo.takenAt),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              [
                pose?.label ?? 'No pose',
                if (weight != null) formatMass(weight, units),
                '${index + 1} of ${photos.length}',
              ].join(' · '),
              style: muted,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Listener(
              onPointerDown: (_) => setState(() => _fingers++),
              onPointerUp: (_) =>
                  setState(() => _fingers = _fingers > 0 ? _fingers - 1 : 0),
              onPointerCancel: (_) =>
                  setState(() => _fingers = _fingers > 0 ? _fingers - 1 : 0),
              child: PageView.builder(
                controller: pages,
                physics: _zoomed || _fingers > 1
                    ? const NeverScrollableScrollPhysics()
                    : const PageScrollPhysics(),
                itemCount: photos.length,
                onPageChanged: (i) => setState(() {
                  _id = photos[i].id;
                  _zoomed = false;
                }),
                itemBuilder: (context, i) => _ZoomablePhoto(
                  key: ValueKey(photos[i].id),
                  photo: photos[i],
                  onZoomed: (z) {
                    if (z != _zoomed) setState(() => _zoomed = z);
                  },
                ),
              ),
            ),
          ),
          if (photos.length > 1)
            SizedBox(
              height: 64,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                itemCount: photos.length,
                separatorBuilder: (_, _) => const SizedBox(width: 6),
                itemBuilder: (context, i) => GestureDetector(
                  onTap: () => _go(i),
                  child: Container(
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(
                        color: i == index
                            ? Theme.of(context).accent
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: PhotoImage(photos[i], thumbnailWidth: 40),
                    ),
                  ),
                ),
              ),
            ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
              child: Row(
                children: [
                  action(
                    const Key('viewer-compare'),
                    Icons.compare_outlined,
                    'Compare',
                    canCompare
                        ? () => openPhotoCompare(context, first, photo)
                        : null,
                  ),
                  action(
                    const Key('viewer-date'),
                    Icons.event_outlined,
                    'Date',
                    () => editPhotoDate(context, ref, photo),
                  ),
                  action(
                    const Key('viewer-pose'),
                    Icons.accessibility_new,
                    'Pose',
                    () => editPhotoPose(context, ref, photo),
                  ),
                  action(
                    const Key('viewer-delete'),
                    Icons.delete_outline,
                    'Delete',
                    () async {
                      final gone = await deletePhotos(context, ref, [photo]);
                      if (!gone || !mounted) return;
                      if (photos.length == 1) {
                        if (context.mounted) Navigator.pop(context);
                      } else {
                        final next = photos[index == 0 ? 1 : index - 1];
                        setState(() => _id = next.id);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A photo that zooms: pinch, or double-tap to zoom in at that spot (and
/// again to zoom out). Tells [onZoomed] whether it is zoomed in.
class _ZoomablePhoto extends StatefulWidget {
  const _ZoomablePhoto({
    super.key,
    required this.photo,
    required this.onZoomed,
  });

  final ProgressPhotoRow photo;
  final ValueChanged<bool> onZoomed;

  @override
  State<_ZoomablePhoto> createState() => _ZoomablePhotoState();
}

class _ZoomablePhotoState extends State<_ZoomablePhoto>
    with SingleTickerProviderStateMixin {
  final _transform = TransformationController();
  late final AnimationController _animation;
  Matrix4Tween? _tween;
  Offset _tapAt = Offset.zero;

  @override
  void initState() {
    super.initState();
    _animation = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    )..addListener(() => _transform.value = _tween!.evaluate(_animation));
    _transform.addListener(_report);
  }

  void _report() =>
      widget.onZoomed(_transform.value.getMaxScaleOnAxis() > 1.01);

  @override
  void dispose() {
    _animation.dispose();
    _transform.dispose();
    super.dispose();
  }

  void _toggleZoom() {
    final zoomed = _transform.value.getMaxScaleOnAxis() > 1.01;
    const scale = 2.5;
    final Matrix4 end;
    if (zoomed) {
      end = Matrix4.identity();
    } else {
      // Zoom in around the tapped spot.
      final dx = -_tapAt.dx * (scale - 1);
      final dy = -_tapAt.dy * (scale - 1);
      end = Matrix4.fromList([
        scale, 0, 0, 0, //
        0, scale, 0, 0,
        0, 0, 1, 0,
        dx, dy, 0, 1,
      ]);
    }
    _tween = Matrix4Tween(begin: _transform.value, end: end);
    _animation.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    onDoubleTapDown: (d) => _tapAt = d.localPosition,
    onDoubleTap: _toggleZoom,
    child: InteractiveViewer(
      transformationController: _transform,
      minScale: 1,
      maxScale: 6,
      child: SizedBox.expand(
        child: PhotoImage(widget.photo, fit: BoxFit.contain),
      ),
    ),
  );
}

enum _CompareMode { sideBySide, slider, fade, timeline }

/// Two photos against each other: side by side, a slider across them, one
/// faded over the other, or every photo of the pose on a timeline to scrub
/// through. "Line up" lets each be pinched and dragged until the bodies
/// match; the comparison can be saved and shared as one picture.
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

class _PhotoCompareState extends ConsumerState<PhotoCompareScreen>
    with SingleTickerProviderStateMixin {
  late int _beforeId = widget.beforeId;
  late int _afterId = widget.afterId;
  var _mode = _CompareMode.sideBySide;
  var _split = 0.5;

  /// Pinch and drag each photo to line them up.
  var _lineUp = false;
  final _moved = <int, Matrix4>{};

  /// Where the timeline is, 0–1, and whether it plays by itself.
  var _at = 1.0;
  late final AnimationController _player = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..addListener(() => setState(() => _at = _player.value));

  final _picture = GlobalKey();
  var _saving = false;

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Widget _photo(ProgressPhotoRow p) {
    final m = _moved[p.id];
    final image = PhotoImage(p);
    final shown = m == null ? image : Transform(transform: m, child: image);
    if (!_lineUp) return ClipRect(child: shown);
    return _Adjust(
      key: Key('adjust-${p.id}'),
      matrix: m ?? Matrix4.identity(),
      onChanged: (next) => setState(() => _moved[p.id] = next),
      child: ClipRect(child: shown),
    );
  }

  Future<void> _save(String caption) async {
    final boundary =
        _picture.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return;
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      if (data == null) return;
      final studio = ref.read(photoStudioProvider);
      final link = await studio.saveImage(data.buffer.asUint8List());
      if (link == null) {
        messenger.showSnackBar(
          const SnackBar(content: Text("Couldn't save the picture.")),
        );
        return;
      }
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: const Text('Saved to Pictures › FITNS'),
            action: SnackBarAction(
              label: 'Share',
              onPressed: () => studio.share(link, 'image/png'),
            ),
          ),
        );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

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
    final reel = videoPhotos(all, pose: b.pose, onePerDay: false);
    final caption = [
      '${DateFormat('d MMM yyyy').format(a.takenAt)} → '
          '${DateFormat('d MMM yyyy').format(b.takenAt)}',
      photosApart(a.takenAt, b.takenAt),
      ?change,
    ].join(' · ');

    Widget tagged(ProgressPhotoRow p, String label, {bool accent = false}) =>
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _photo(p),
              Positioned(
                top: 10,
                left: 10,
                child: IgnorePointer(child: PhotoTag(label, accent: accent)),
              ),
              Positioned(
                left: 10,
                bottom: 10,
                child: IgnorePointer(
                  child: PhotoTag(
                    dayNumber(
                      reel.firstOrNull?.takenAt ?? a.takenAt,
                      p.takenAt,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );

    Widget stage() => switch (_mode) {
      _CompareMode.sideBySide => Row(
        children: [
          Expanded(child: tagged(a, 'Before')),
          const SizedBox(width: 6),
          Expanded(child: tagged(b, 'After', accent: true)),
        ],
      ),
      _CompareMode.slider => LayoutBuilder(
        builder: (context, box) {
          void move(Offset at) =>
              setState(() => _split = (at.dx / box.maxWidth).clamp(0.0, 1.0));
          return GestureDetector(
            key: const Key('compare-slider'),
            onHorizontalDragUpdate: _lineUp
                ? null
                : (d) => move(d.localPosition),
            onTapDown: _lineUp ? null : (d) => move(d.localPosition),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _photo(b),
                  ClipRect(clipper: _LeftPart(_split), child: _photo(a)),
                  Positioned(
                    left: box.maxWidth * _split - 1,
                    top: 0,
                    bottom: 0,
                    width: 2,
                    child: const IgnorePointer(
                      child: ColoredBox(color: Colors.white),
                    ),
                  ),
                  Positioned(
                    left: box.maxWidth * _split - 20,
                    top: box.maxHeight / 2 - 20,
                    child: IgnorePointer(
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
            _photo(a),
            Opacity(opacity: _split, child: _photo(b)),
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
      _CompareMode.timeline => () {
        final i = (_at * (reel.length - 1)).round().clamp(0, reel.length - 1);
        final p = reel[i];
        final w = weightNear(weights, p.takenAt);
        return ClipRRect(
          key: const Key('compare-timeline'),
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            fit: StackFit.expand,
            children: [
              PhotoImage(p),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0, 0.25, 0.75, 1],
                    colors: [
                      Color(0x99000000),
                      Colors.transparent,
                      Colors.transparent,
                      Color(0x99000000),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 14,
                left: 16,
                child: Text(
                  dayNumber(reel.first.takenAt, p.takenAt),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Positioned(
                left: 16,
                bottom: 14,
                child: Text(
                  [
                    DateFormat('d MMM yyyy').format(p.takenAt),
                    if (w != null) formatMass(w, units),
                  ].join(' · '),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      }(),
    };

    return Scaffold(
      appBar: AppBar(
        title: Text(photosApart(a.takenAt, b.takenAt)),
        actions: [
          if (_mode != _CompareMode.timeline)
            IconButton(
              key: const Key('compare-line-up'),
              tooltip: _lineUp ? 'Done lining up' : 'Line up the photos',
              isSelected: _lineUp,
              icon: const Icon(Icons.open_with),
              selectedIcon: const Icon(Icons.check),
              onPressed: () => setState(() => _lineUp = !_lineUp),
            ),
          IconButton(
            key: const Key('compare-save'),
            tooltip: 'Save and share as a picture',
            icon: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.ios_share),
            onPressed: _saving ? null : () => _save(caption),
          ),
        ],
      ),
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
                    label: Text('Side'),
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
                  ButtonSegment(
                    value: _CompareMode.timeline,
                    icon: Icon(Icons.timeline),
                    label: Text('Timeline'),
                  ),
                ],
                selected: {_mode},
                onSelectionChanged: (s) => setState(() {
                  _mode = s.first;
                  _split = 0.5;
                  _at = 1;
                  _player.stop();
                  if (_mode == _CompareMode.timeline) _lineUp = false;
                }),
              ),
              if (_lineUp)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Pinch and drag each photo until head and feet '
                          'match.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.muted,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () => setState(_moved.clear),
                        child: const Text('Reset'),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 12),
              Expanded(
                child: RepaintBoundary(
                  key: _picture,
                  child: ColoredBox(
                    color: theme.colorScheme.surface,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: stage()),
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _mode == _CompareMode.timeline
                                      ? '${reel.length} photos · '
                                            '${spanLabel(reel.first.takenAt, reel.last.takenAt)}'
                                      : caption,
                                  style: theme.textTheme.labelMedium,
                                ),
                              ),
                              Text(
                                'FITNS',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: theme.accent,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_mode == _CompareMode.fade)
                Slider(
                  value: _split,
                  onChanged: (v) => setState(() => _split = v),
                ),
              if (_mode == _CompareMode.timeline)
                Row(
                  children: [
                    IconButton.filledTonal(
                      key: const Key('timeline-play'),
                      tooltip: _player.isAnimating ? 'Pause' : 'Play',
                      icon: Icon(
                        _player.isAnimating
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
                      onPressed: () => setState(() {
                        if (_player.isAnimating) {
                          _player.stop();
                        } else {
                          _player.duration = Duration(
                            milliseconds: 450 * reel.length.clamp(4, 120),
                          );
                          _player.forward(from: _at >= 1 ? 0 : _at);
                        }
                      }),
                    ),
                    Expanded(
                      child: Slider(
                        value: _at,
                        divisions: reel.length > 1 ? reel.length - 1 : null,
                        onChanged: (v) => setState(() {
                          _player.stop();
                          _at = v;
                        }),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 12),
              if (change != null && _mode != _CompareMode.timeline)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    'Weight: ${formatMass(wa!, units)} → '
                    '${formatMass(wb!, units)} ($change)',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
              if (_mode != _CompareMode.timeline)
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
      useRootNavigator: true,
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

/// A photo that pinches and drags, to line it up with another.
class _Adjust extends StatefulWidget {
  const _Adjust({
    super.key,
    required this.matrix,
    required this.onChanged,
    required this.child,
  });

  final Matrix4 matrix;
  final ValueChanged<Matrix4> onChanged;
  final Widget child;

  @override
  State<_Adjust> createState() => _AdjustState();
}

class _AdjustState extends State<_Adjust> {
  late Matrix4 _start;
  late Offset _focus;

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onScaleStart: (d) {
      _start = widget.matrix.clone();
      _focus = d.localFocalPoint;
    },
    onScaleUpdate: (d) {
      final move = d.localFocalPoint - _focus;
      final s = d.scale.clamp(0.5, 3.0);
      final m = Matrix4.identity()
        ..translateByDouble(_focus.dx + move.dx, _focus.dy + move.dy, 0, 1)
        ..scaleByDouble(s, s, 1, 1)
        ..translateByDouble(-_focus.dx, -_focus.dy, 0, 1);
      widget.onChanged(m..multiply(_start));
    },
    child: DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).accent, width: 2),
      ),
      child: widget.child,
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
