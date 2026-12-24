import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/platform/music_bridge.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart' show showUndo;
import 'music_controller.dart';

/// A streaming app FITNS can open: it doesn't play their music itself.
typedef MusicApp = ({String package, String name, Color color});

/// Must match the `<queries>` packages in AndroidManifest.xml.
const musicApps = <MusicApp>[
  (package: 'com.spotify.music', name: 'Spotify', color: Color(0xFF1DB954)),
  (
    package: 'com.google.android.apps.youtube.music',
    name: 'YouTube Music',
    color: Color(0xFFFF0000),
  ),
  (
    package: 'com.jio.media.jiobeats',
    name: 'JioSaavn',
    color: Color(0xFF2BC5B4),
  ),
  (package: 'com.gaana', name: 'Gaana', color: Color(0xFFE72C30)),
  (package: 'com.bsbportal.music', name: 'Wynk', color: Color(0xFFE41F2D)),
  (
    package: 'com.apple.android.music',
    name: 'Apple Music',
    color: Color(0xFFFA2D48),
  ),
  (package: 'com.amazon.mp3', name: 'Amazon Music', color: Color(0xFF25D1DA)),
  (
    package: 'com.soundcloud.android',
    name: 'SoundCloud',
    color: Color(0xFFFF5500),
  ),
  (package: 'deezer.android.app', name: 'Deezer', color: Color(0xFFA238FF)),
];

/// The streaming apps installed on this phone.
final installedMusicAppsProvider = FutureProvider<List<MusicApp>>((ref) async {
  final installed = await ref.watch(musicBridgeProvider).installed([
    for (final a in musicApps) a.package,
  ]);
  return [
    for (final a in musicApps)
      if (installed.contains(a.package)) a,
  ];
});

/// The music button for a workout or Today: a filled note while playing.
class MusicButton extends ConsumerWidget {
  const MusicButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playing = ref.watch(musicProvider.select((m) => m.playing));
    return IconButton(
      tooltip: 'Music',
      color: playing ? Theme.of(context).accent : null,
      onPressed: () => showMusicSheet(context),
      icon: Icon(playing ? Icons.music_note : Icons.music_note_outlined),
    );
  }
}

Future<void> showMusicSheet(BuildContext context) => showModalBottomSheet<void>(
  useRootNavigator: true,
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (_) => DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.7,
    minChildSize: 0.4,
    maxChildSize: 0.95,
    builder: (context, controller) => _MusicSheet(controller: controller),
  ),
);

class _MusicSheet extends ConsumerWidget {
  const _MusicSheet({required this.controller});

  final ScrollController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final music = ref.watch(musicProvider);
    final player = ref.read(musicProvider.notifier);
    final bridge = ref.read(musicBridgeProvider);
    final apps = ref.watch(installedMusicAppsProvider).valueOrNull ?? const [];
    final current = music.current;
    final details = music.currentDetails;
    final hasSongs = music.songs.isNotEmpty;

    Future<void> import() async {
      final messenger = ScaffoldMessenger.of(context);
      final added = await player.importSongs();
      if (added > 0) {
        messenger.showSnackBar(
          SnackBar(
            content: Text('Added $added ${added == 1 ? 'song' : 'songs'}'),
          ),
        );
      }
    }

    Future<void> remove(int i) async {
      final messenger = ScaffoldMessenger.of(context);
      final title = music.songs[i].title;
      final undo = await player.remove(i);
      showUndo(messenger, 'Removed $title', undo);
    }

    return ListView(
      controller: controller,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      children: [
        Text('Music', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 16),
        // Now playing: the cover big, the song's own title and artist.
        Row(
          children: [
            SongCover(details: details, playing: music.playing, size: 96),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    music.currentTitle ??
                        (hasSongs ? 'Ready when you are' : 'No songs yet'),
                    key: const Key('music-title'),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    current != null
                        ? [details?.artist, details?.album]
                              .whereType<String>()
                              .join(' · ')
                              .ifEmpty(
                                'Song ${music.index! + 1} of ${music.songs.length}',
                              )
                        : hasSongs
                        ? 'Your songs · ${music.songs.length}'
                        : 'Add songs from this phone, or steer a music app',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.muted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (current != null) const SongProgress(),
        // Controls.
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              tooltip: music.shuffle ? 'Shuffle on' : 'Shuffle off',
              color: music.shuffle ? theme.accent : theme.muted,
              onPressed: hasSongs ? player.toggleShuffle : null,
              icon: const Icon(Icons.shuffle),
            ),
            IconButton(
              tooltip: 'Previous',
              iconSize: 34,
              onPressed: hasSongs ? player.previous : null,
              icon: const Icon(Icons.skip_previous_rounded),
            ),
            Material(
              color: hasSongs ? theme.accent : theme.track,
              shape: const CircleBorder(),
              elevation: hasSongs ? 4 : 0,
              shadowColor: theme.accent.withValues(alpha: 0.5),
              child: IconButton(
                tooltip: music.playing ? 'Pause' : 'Play',
                iconSize: 40,
                color: theme.onAccent,
                padding: const EdgeInsets.all(14),
                onPressed: hasSongs ? player.toggle : null,
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  transitionBuilder: (child, a) =>
                      ScaleTransition(scale: a, child: child),
                  child: Icon(
                    music.playing
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    key: ValueKey(music.playing),
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Next',
              iconSize: 34,
              onPressed: hasSongs ? player.next : null,
              icon: const Icon(Icons.skip_next_rounded),
            ),
            IconButton(
              tooltip: switch (music.repeat) {
                SongRepeat.off => 'Repeat off',
                SongRepeat.all => 'Repeat all',
                SongRepeat.one => 'Repeat one',
              },
              color: music.repeat == SongRepeat.off
                  ? theme.muted
                  : theme.accent,
              onPressed: hasSongs ? player.cycleRepeat : null,
              icon: Icon(
                music.repeat == SongRepeat.one
                    ? Icons.repeat_one
                    : Icons.repeat,
              ),
            ),
          ],
        ),
        Row(
          children: [
            Icon(Icons.volume_down, color: theme.muted),
            Expanded(
              child: Slider(
                value: music.volume,
                onChanged: hasSongs ? player.setVolume : null,
                onChangeEnd: hasSongs ? (_) => player.saveVolume() : null,
              ),
            ),
            Icon(Icons.volume_up, color: theme.muted),
          ],
        ),
        const SizedBox(height: 8),
        // Your songs.
        Row(
          children: [
            Expanded(
              child: Text('Your songs', style: theme.textTheme.titleMedium),
            ),
            TextButton.icon(
              onPressed: import,
              icon: const Icon(Icons.add),
              label: const Text('Add songs'),
            ),
          ],
        ),
        if (!hasSongs)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'Pick music files saved on this phone. They play right here '
              'in FITNS, offline, and stay in this list.',
              style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
            ),
          )
        else ...[
          Text(
            'Hold ≡ and drag to change the order.',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
          ),
          ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            itemCount: music.songs.length,
            // onReorderItem replaces it on newer Flutter; [move] adjusts the
            // index itself, so this works on both.
            // ignore: deprecated_member_use
            onReorder: (from, to) {
              HapticFeedback.selectionClick();
              player.move(from, to);
            },
            itemBuilder: (context, i) {
              final song = music.songs[i];
              final on = i == music.index;
              return ListTile(
                key: ValueKey(song.uri),
                contentPadding: EdgeInsets.zero,
                leading: ReorderableDragStartListener(
                  index: i,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(Icons.drag_handle, color: theme.muted),
                  ),
                ),
                title: Text(
                  on ? (music.currentTitle ?? song.title) : song.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: on
                      ? TextStyle(
                          color: theme.accent,
                          fontWeight: FontWeight.w700,
                        )
                      : null,
                ),
                subtitle: on && music.playing ? const Text('Playing') : null,
                onTap: () => player.playAt(i),
                trailing: IconButton(
                  tooltip: 'Remove ${song.title}',
                  onPressed: () => remove(i),
                  icon: Icon(Icons.close, color: theme.muted),
                ),
              );
            },
          ),
        ],
        const SizedBox(height: 20),
        // Whatever another app is playing.
        Text('Music in another app', style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          'Playing Spotify, YouTube Music or any app? Skip and pause it from '
          'here, without leaving your workout.',
          style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton.filledTonal(
              key: const Key('other-previous'),
              tooltip: 'Previous in the other app',
              iconSize: 28,
              onPressed: () => bridge.mediaKey('previous'),
              icon: const Icon(Icons.skip_previous_rounded),
            ),
            const SizedBox(width: 16),
            IconButton.filledTonal(
              key: const Key('other-play'),
              tooltip: 'Play or pause the other app',
              iconSize: 34,
              onPressed: () {
                HapticFeedback.selectionClick();
                bridge.mediaKey('playPause');
              },
              icon: const Icon(Icons.play_arrow_rounded),
            ),
            const SizedBox(width: 16),
            IconButton.filledTonal(
              key: const Key('other-next'),
              tooltip: 'Next in the other app',
              iconSize: 28,
              onPressed: () => bridge.mediaKey('next'),
              icon: const Icon(Icons.skip_next_rounded),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Open an app', style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          'Start your playlist there, then come back to your workout.',
          style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final app in apps)
              ActionChip(
                avatar: CircleAvatar(backgroundColor: app.color, radius: 8),
                label: Text(app.name),
                onPressed: () => bridge.open(app.package),
              ),
            ActionChip(
              avatar: const Icon(Icons.library_music_outlined, size: 18),
              label: const Text('Your music app'),
              onPressed: () => bridge.open(null),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Songs keep playing while you use other apps, and stop when you '
          'close FITNS.',
          style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
        ),
      ],
    );
  }
}

extension on String {
  String ifEmpty(String other) => isEmpty ? other : this;
}

/// The song's cover from its file, or a note on the accent when it has none.
class SongCover extends StatelessWidget {
  const SongCover({
    super.key,
    required this.details,
    required this.playing,
    required this.size,
  });

  final SongDetails? details;
  final bool playing;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final art = details?.art;
    final radius = BorderRadius.circular(size * 0.22);
    return AnimatedScale(
      scale: playing ? 1 : 0.94,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutBack,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: art == null ? theme.accentGradient : null,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: theme.accent.withValues(alpha: playing ? 0.35 : 0.15),
              blurRadius: size * 0.2,
              offset: Offset(0, size * 0.08),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: art != null
              ? Image.memory(art, fit: BoxFit.cover, gaplessPlayback: true)
              : Icon(
                  playing ? Icons.graphic_eq : Icons.music_note,
                  color: Colors.white,
                  size: size * 0.45,
                ),
        ),
      ),
    );
  }
}

/// Where the song is: a bar to drag, with the time gone and the time left.
/// Asks Android twice a second while it shows; rebuilds only on a change.
class SongProgress extends ConsumerStatefulWidget {
  const SongProgress({super.key, this.compact = false});

  /// Just a thin line, for the mini player.
  final bool compact;

  @override
  ConsumerState<SongProgress> createState() => _SongProgressState();
}

class _SongProgressState extends ConsumerState<SongProgress> {
  Timer? _timer;
  SongPosition? _at;

  /// Where a drag has the thumb, until it's let go.
  double? _dragging;

  @override
  void initState() {
    super.initState();
    _poll();
    _timer = Timer.periodic(const Duration(milliseconds: 500), (_) => _poll());
  }

  Future<void> _poll() async {
    final at = await ref.read(musicBridgeProvider).position();
    if (!mounted || at == _at) return;
    setState(() => _at = at);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  static String _time(Duration d) {
    final s = d.inSeconds;
    return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final at = _at;
    final total = at?.duration ?? Duration.zero;
    if (total <= Duration.zero) {
      return SizedBox(height: widget.compact ? 2 : 8);
    }
    final fraction = (at!.position.inMilliseconds / total.inMilliseconds).clamp(
      0.0,
      1.0,
    );
    if (widget.compact) {
      return LinearProgressIndicator(
        value: fraction,
        minHeight: 2,
        color: theme.accent,
        backgroundColor: theme.track,
      );
    }
    final shown = _dragging ?? fraction;
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
          ),
          child: Slider(
            key: const Key('music-seek'),
            value: shown,
            onChanged: (v) => setState(() => _dragging = v),
            onChangeEnd: (v) async {
              await ref.read(musicProvider.notifier).seek(total * v);
              if (mounted) setState(() => _dragging = null);
              await _poll();
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              Text(
                _time(total * shown),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.muted,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              const Spacer(),
              Text(
                '-${_time(total - total * shown)}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.muted,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The song playing, slim, above a workout's bottom edge: cover, title,
/// play/pause and next. Tap for the whole music sheet. Nothing when no
/// song is loaded.
class MusicMiniBar extends ConsumerWidget {
  const MusicMiniBar({super.key, this.safeBottom = true});

  /// Clear of the system bar: false when something sits below it.
  final bool safeBottom;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final music = ref.watch(musicProvider);
    if (music.current == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final player = ref.read(musicProvider.notifier);
    return Material(
      key: const Key('music-mini'),
      color: theme.colorScheme.surfaceContainerHigh,
      child: SafeArea(
        top: false,
        bottom: safeBottom,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SongProgress(compact: true),
            InkWell(
              onTap: () => showMusicSheet(context),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                child: Row(
                  children: [
                    SongCover(
                      details: music.currentDetails,
                      playing: music.playing,
                      size: 40,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            music.currentTitle ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (music.currentDetails?.artist case final artist?)
                            Text(
                              artist,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.muted,
                              ),
                            ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: music.playing ? 'Pause' : 'Play',
                      onPressed: player.toggle,
                      icon: Icon(
                        music.playing
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Next',
                      onPressed: player.next,
                      icon: const Icon(Icons.skip_next_rounded),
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
