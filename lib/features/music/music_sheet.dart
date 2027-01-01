import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/platform/music_bridge.dart';
import '../../core/theme/app_theme.dart';
import 'music_controller.dart';
import 'music_screen.dart';
import 'now_playing.dart';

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

/// The music library, over everything (a workout too).
Future<void> openMusic(BuildContext context) => Navigator.of(
  context,
  rootNavigator: true,
).push(MaterialPageRoute<void>(builder: (_) => const MusicScreen()));

/// The song playing, full screen; slides up from the bottom.
Future<void> openNowPlaying(BuildContext context) =>
    Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 380),
        reverseTransitionDuration: const Duration(milliseconds: 280),
        pageBuilder: (_, _, _) => const NowPlayingScreen(),
        transitionsBuilder: (_, a, _, child) => SlideTransition(
          position: Tween(begin: const Offset(0, 1), end: Offset.zero).animate(
            CurvedAnimation(
              parent: a,
              curve: Curves.easeOutCubic,
              reverseCurve: Curves.easeInCubic,
            ),
          ),
          child: child,
        ),
      ),
    );

/// Older name: the music button used to open a sheet.
Future<void> showMusicSheet(BuildContext context) => openMusic(context);

/// The music button for a workout or Today: a filled note while playing.
/// Opens what's playing if anything is, else the library.
class MusicButton extends ConsumerWidget {
  const MusicButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playing = ref.watch(musicProvider.select((m) => m.playing));
    return IconButton(
      tooltip: 'Music',
      color: playing ? Theme.of(context).accent : null,
      onPressed: () => openMusic(context),
      icon: Icon(playing ? Icons.music_note : Icons.music_note_outlined),
    );
  }
}

// ── Covers ────────────────────────────────────────────────────────────────

/// A song's cover: the album's from the phone's library, else the one inside
/// the file, else a note on the accent.
final songArtProvider = FutureProvider.family<Uint8List?, Song>((
  ref,
  song,
) async {
  if (song.albumId case final id?) {
    final art = await ref.watch(albumArtProvider(id).future);
    if (art != null) return art;
  }
  final details = ref.read(musicProvider).details[song.uri];
  return details?.art;
});

final _colors = <int, Color?>{};

/// The cover's main colour, a little brighter: for the now playing screen's
/// light. Null when it can't tell.
Future<Color?> coverColor(Uint8List bytes) async {
  final key = Object.hashAll(bytes.take(64)) ^ bytes.length;
  if (_colors.containsKey(key)) return _colors[key];
  Color? found;
  try {
    final codec = await ui.instantiateImageCodec(
      bytes,
      targetWidth: 10,
      targetHeight: 10,
    );
    final frame = await codec.getNextFrame();
    final data = await frame.image.toByteData();
    frame.image.dispose();
    if (data != null) {
      // The most colourful pixels count most: grey edges don't win.
      var r = 0.0, g = 0.0, b = 0.0, weight = 0.0;
      for (var i = 0; i + 3 < data.lengthInBytes; i += 4) {
        final c = Color.fromARGB(
          255,
          data.getUint8(i),
          data.getUint8(i + 1),
          data.getUint8(i + 2),
        );
        final hsl = HSLColor.fromColor(c);
        final w = 0.15 + hsl.saturation * (1 - (hsl.lightness - 0.5).abs() * 2);
        r += c.r * w;
        g += c.g * w;
        b += c.b * w;
        weight += w;
      }
      if (weight > 0) {
        final avg = Color.from(
          alpha: 1,
          red: r / weight,
          green: g / weight,
          blue: b / weight,
        );
        final hsl = HSLColor.fromColor(avg);
        found = hsl
            .withSaturation((hsl.saturation * 1.3).clamp(0, 0.85))
            .withLightness(hsl.lightness.clamp(0.32, 0.55))
            .toColor();
      }
    }
  } on Exception {
    found = null;
  }
  return _colors[key] = found;
}

/// A song's cover, rounded, with a soft shadow; [bytes] when given (the now
/// playing screen's big one), else looked up.
class SongArt extends ConsumerWidget {
  const SongArt({
    super.key,
    required this.song,
    required this.size,
    this.bytes,
    this.playing = false,
    this.radius,
    this.shadow = true,
  });

  final Song? song;
  final double size;
  final Uint8List? bytes;
  final bool playing;
  final double? radius;
  final bool shadow;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final art =
        bytes ??
        (song == null ? null : ref.watch(songArtProvider(song!)).valueOrNull);
    final r = BorderRadius.circular(radius ?? size * 0.16);
    final px = (size * MediaQuery.devicePixelRatioOf(context)).round();
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: art == null ? theme.accentGradient : null,
        borderRadius: r,
        boxShadow: shadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: size * 0.12,
                  offset: Offset(0, size * 0.05),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: r,
        child: art != null
            ? Image.memory(
                art,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                cacheWidth: px,
              )
            : Icon(
                playing ? Icons.graphic_eq : Icons.music_note,
                color: Colors.white,
                size: size * 0.45,
              ),
      ),
    );
  }
}

/// The song's cover from its file, or a note on the accent when it has none.
/// (The workout's older look; [SongArt] knows the library's covers too.)
class SongCover extends StatelessWidget {
  const SongCover({
    super.key,
    required this.details,
    required this.playing,
    required this.size,
    this.song,
  });

  final SongDetails? details;
  final bool playing;
  final double size;
  final Song? song;

  @override
  Widget build(BuildContext context) => AnimatedScale(
    scale: playing ? 1 : 0.94,
    duration: const Duration(milliseconds: 260),
    curve: Curves.easeOutBack,
    child: SongArt(
      song: song,
      size: size,
      bytes: details?.art,
      playing: playing,
    ),
  );
}

String songTime(Duration d) {
  final s = d.inSeconds;
  final h = s ~/ 3600;
  final m = (s % 3600) ~/ 60;
  final sec = (s % 60).toString().padLeft(2, '0');
  return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:$sec' : '$m:$sec';
}

// ── Where the song is ─────────────────────────────────────────────────────

/// Where the song is: a bar to drag, with the time gone and the time left.
/// Asks Android twice a second while it shows; rebuilds only on a change.
class SongProgress extends ConsumerStatefulWidget {
  const SongProgress({super.key, this.compact = false, this.color});

  /// Just a thin line, for the mini player.
  final bool compact;

  /// The bar's colour: the cover's, on the now playing screen.
  final Color? color;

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = widget.color ?? theme.accent;
    final at = _at;
    final total = at?.duration ?? Duration.zero;
    if (total <= Duration.zero) {
      return SizedBox(height: widget.compact ? 2 : 40);
    }
    final fraction = (at!.position.inMilliseconds / total.inMilliseconds).clamp(
      0.0,
      1.0,
    );
    if (widget.compact) {
      return LinearProgressIndicator(
        value: fraction,
        minHeight: 2,
        color: color,
        backgroundColor: theme.track,
      );
    }
    final shown = _dragging ?? fraction;
    final label = theme.textTheme.labelSmall?.copyWith(
      color: theme.muted,
      fontFeatures: const [ui.FontFeature.tabularFigures()],
    );
    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: _dragging == null ? 4 : 7,
            activeTrackColor: color,
            thumbColor: color,
            inactiveTrackColor: color.withValues(alpha: 0.2),
            thumbShape: RoundSliderThumbShape(
              enabledThumbRadius: _dragging == null ? 6 : 9,
            ),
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
              Text(songTime(total * shown), style: label),
              const Spacer(),
              Text('-${songTime(total - total * shown)}', style: label),
            ],
          ),
        ),
      ],
    );
  }
}

// ── The mini player ───────────────────────────────────────────────────────

/// The song playing, slim: cover, title, play/pause and next, with the
/// song's progress along its top. Tap for the full player; swipe up too.
/// Nothing when no song is loaded.
class MusicMiniBar extends ConsumerWidget {
  const MusicMiniBar({super.key, this.safeBottom = true});

  /// Clear of the system bar: false when something sits below it.
  final bool safeBottom;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final music = ref.watch(musicProvider);
    final song = music.current;
    if (song == null) return const SizedBox.shrink();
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
            GestureDetector(
              onVerticalDragEnd: (d) {
                if ((d.primaryVelocity ?? 0) < -200) openNowPlaying(context);
              },
              child: InkWell(
                onTap: () => openNowPlaying(context),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
                  child: Row(
                    children: [
                      SongCover(
                        song: song,
                        details: music.currentDetails,
                        playing: music.playing,
                        size: 42,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          child: Column(
                            key: ValueKey(song.uri),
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
                              if (music.currentArtist case final artist?)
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
                      ),
                      IconButton(
                        tooltip: 'Previous',
                        onPressed: player.previous,
                        icon: const Icon(Icons.skip_previous_rounded),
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
            ),
          ],
        ),
      ),
    );
  }
}
