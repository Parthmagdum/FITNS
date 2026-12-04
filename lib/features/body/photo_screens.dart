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
                onPressed: () => addProgressPhoto(context, ref),
                icon: const Icon(Icons.add_a_photo_outlined),
                label: const Text('Add photo'),
              ),
        body: CustomScrollView(
          slivers: [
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
                  crossAxisCount: 3,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                  childAspectRatio: 3 / 4,
                  children: [
                    for (final p in photos)
                      _GalleryTile(
                        p,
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
  });

  final ProgressPhotoRow photo;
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
