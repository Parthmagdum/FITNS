import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart' show TickerBuilder, showUndo;
import 'music_controller.dart';
import 'music_screen.dart' show addToPlaylist;
import 'music_sheet.dart';

/// The song playing, the whole screen: its cover big, lit in the cover's
/// colour; the bar to drag; the controls; and the queue, sound, sleep
/// timer and speed a tap away. Swipe the cover for the next song, pull
/// down to close.
class NowPlayingScreen extends ConsumerStatefulWidget {
  const NowPlayingScreen({super.key});

  @override
  ConsumerState<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends ConsumerState<NowPlayingScreen> {
  Color? _glow;
  Uint8List? _glowFor;

  Future<void> _light(Uint8List? art) async {
    if (art == _glowFor) return;
    _glowFor = art;
    final c = art == null ? null : await coverColor(art);
    if (mounted && art == _glowFor) setState(() => _glow = c);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final music = ref.watch(musicProvider);
    final player = ref.read(musicProvider.notifier);
    final song = music.current;
    final art =
        music.currentDetails?.art ??
        (song == null ? null : ref.watch(songArtProvider(song)).valueOrNull);
    unawaited(_light(art));
    final glow = _glow ?? theme.accent;
    final dark = theme.brightness == Brightness.dark;
    final hasSongs = music.songs.isNotEmpty;
    final size = MediaQuery.sizeOf(context);
    final cover = (size.width - 56).clamp(160.0, size.height * 0.42);

    return Scaffold(
      key: const Key('now-playing'),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              glow.withValues(alpha: dark ? 0.55 : 0.35),
              glow.withValues(alpha: dark ? 0.12 : 0.06),
              theme.scaffoldBackgroundColor,
            ],
            stops: const [0, 0.55, 1],
          ),
        ),
        child: SafeArea(
          child: GestureDetector(
            onVerticalDragEnd: (d) {
              if ((d.primaryVelocity ?? 0) > 400) Navigator.maybePop(context);
            },
            child: Column(
              children: [
                // Top bar.
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Close',
                        onPressed: () => Navigator.maybePop(context),
                        icon: const Icon(Icons.keyboard_arrow_down, size: 32),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              'NOW PLAYING',
                              style: theme.textTheme.labelSmall?.copyWith(
                                letterSpacing: 1.6,
                                color: theme.muted,
                              ),
                            ),
                            if (music.index != null)
                              Text(
                                '${music.index! + 1} of ${music.songs.length}',
                                style: theme.textTheme.labelMedium,
                              ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'Library',
                        onPressed: () => openMusic(context),
                        icon: const Icon(Icons.library_music_outlined),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // The cover: swipe for the next or last song.
                GestureDetector(
                  onHorizontalDragEnd: (d) {
                    final v = d.primaryVelocity ?? 0;
                    if (v < -300) {
                      HapticFeedback.selectionClick();
                      player.next();
                    } else if (v > 300) {
                      HapticFeedback.selectionClick();
                      player.previous();
                    }
                  },
                  child: AnimatedScale(
                    scale: music.playing ? 1 : 0.9,
                    duration: const Duration(milliseconds: 420),
                    curve: Curves.easeOutBack,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 320),
                      transitionBuilder: (child, a) => FadeTransition(
                        opacity: a,
                        child: ScaleTransition(
                          scale: Tween(begin: 0.94, end: 1.0).animate(a),
                          child: child,
                        ),
                      ),
                      child: Container(
                        key: ValueKey(song?.uri),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(cover * 0.06),
                          boxShadow: [
                            BoxShadow(
                              color: glow.withValues(alpha: 0.45),
                              blurRadius: 48,
                              offset: const Offset(0, 18),
                            ),
                          ],
                        ),
                        child: SongArt(
                          song: song,
                          bytes: art,
                          size: cover,
                          radius: cover * 0.06,
                          playing: music.playing,
                          shadow: false,
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                // Title, artist, add to playlist.
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              music.currentTitle ??
                                  (hasSongs
                                      ? 'Ready when you are'
                                      : 'No songs'),
                              key: const Key('music-title'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              [
                                music.currentArtist,
                                music.currentDetails?.album ?? song?.album,
                              ].whereType<String>().join(' · '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: theme.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (song != null)
                        IconButton(
                          tooltip: 'Add to playlist',
                          onPressed: () => addToPlaylist(context, ref, [song]),
                          icon: const Icon(Icons.playlist_add),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                if (song != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: SongProgress(color: glow),
                  ),
                // Controls.
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        tooltip: music.shuffle ? 'Shuffle on' : 'Shuffle off',
                        color: music.shuffle ? glow : theme.muted,
                        onPressed: hasSongs ? player.toggleShuffle : null,
                        icon: const Icon(Icons.shuffle),
                      ),
                      IconButton(
                        tooltip: 'Previous',
                        iconSize: 42,
                        onPressed: hasSongs ? player.previous : null,
                        icon: const Icon(Icons.skip_previous_rounded),
                      ),
                      Material(
                        color: hasSongs ? glow : theme.track,
                        shape: const CircleBorder(),
                        elevation: hasSongs ? 6 : 0,
                        shadowColor: glow.withValues(alpha: 0.6),
                        child: IconButton(
                          tooltip: music.playing ? 'Pause' : 'Play',
                          iconSize: 46,
                          color: Colors.white,
                          padding: const EdgeInsets.all(16),
                          onPressed: hasSongs
                              ? () {
                                  HapticFeedback.lightImpact();
                                  player.toggle();
                                }
                              : null,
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
                        iconSize: 42,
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
                            : glow,
                        onPressed: hasSongs ? player.cycleRepeat : null,
                        icon: Icon(
                          music.repeat == SongRepeat.one
                              ? Icons.repeat_one
                              : Icons.repeat,
                        ),
                      ),
                    ],
                  ),
                ),
                // Volume.
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Icon(Icons.volume_down, color: theme.muted, size: 20),
                      Expanded(
                        child: SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 3,
                            activeTrackColor: glow,
                            thumbColor: glow,
                            inactiveTrackColor: glow.withValues(alpha: 0.2),
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 6,
                            ),
                          ),
                          child: Slider(
                            key: const Key('music-volume'),
                            value: music.volume,
                            onChanged: hasSongs ? player.setVolume : null,
                            onChangeEnd: hasSongs
                                ? (_) => player.saveVolume()
                                : null,
                          ),
                        ),
                      ),
                      Icon(Icons.volume_up, color: theme.muted, size: 20),
                    ],
                  ),
                ),
                // Queue, sound, sleep, speed.
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: _Tool(
                          key: const Key('np-queue'),
                          icon: Icons.queue_music,
                          label: 'Queue',
                          onTap: () => showQueue(context),
                        ),
                      ),
                      Expanded(
                        child: _Tool(
                          key: const Key('np-sound'),
                          icon: Icons.equalizer,
                          label: 'Sound',
                          on: music.sound.on,
                          color: glow,
                          onTap: () => showSound(context),
                        ),
                      ),
                      Expanded(
                        child: TickerBuilder(
                          builder: (context, _) => _Tool(
                            key: const Key('np-sleep'),
                            icon: Icons.bedtime_outlined,
                            label: _sleepLabel(music),
                            on: music.sleepAt != null || music.sleepAtEnd,
                            color: glow,
                            onTap: () => showSleepTimer(context),
                          ),
                        ),
                      ),
                      Expanded(
                        child: _Tool(
                          key: const Key('np-speed'),
                          icon: Icons.speed,
                          label: music.speed == 1
                              ? 'Speed'
                              : '${_speed(music.speed)}×',
                          on: music.speed != 1 || music.skipSilence,
                          color: glow,
                          onTap: () => showSpeed(context),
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
    );
  }
}

String _speed(double s) => s
    .toStringAsFixed(2)
    .replaceAll(RegExp(r'0+$'), '')
    .replaceAll(RegExp(r'\.$'), '');

String _sleepLabel(MusicState m) {
  if (m.sleepAtEnd) return 'Song end';
  final at = m.sleepAt;
  if (at == null) return 'Sleep';
  final left = at.difference(DateTime.now());
  if (left.isNegative) return 'Sleep';
  return '${left.inMinutes + 1} min';
}

class _Tool extends StatelessWidget {
  const _Tool({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.on = false,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool on;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = on ? (color ?? theme.accent) : theme.colorScheme.onSurface;
    final text = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: theme.textTheme.labelMedium?.copyWith(
        color: c,
        fontWeight: on ? FontWeight.w700 : null,
      ),
    );
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: c),
            const SizedBox(height: 4),
            text,
          ],
        ),
      ),
    );
  }
}

// ── The queue ─────────────────────────────────────────────────────────────

Future<void> showQueue(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (_) => DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.75,
    minChildSize: 0.4,
    maxChildSize: 0.95,
    builder: (context, controller) => _QueueSheet(controller: controller),
  ),
);

class _QueueSheet extends ConsumerWidget {
  const _QueueSheet({required this.controller});

  final ScrollController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final music = ref.watch(musicProvider);
    final player = ref.read(musicProvider.notifier);

    Future<void> remove(int i) async {
      final messenger = ScaffoldMessenger.of(context);
      final title = music.songs[i].title;
      final undo = await player.remove(i);
      showUndo(messenger, 'Removed $title', undo);
    }

    return Material(
      type: MaterialType.transparency,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 8, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Queue · ${music.songs.length}',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  tooltip: 'Add song files',
                  onPressed: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    final n = await player.importSongs();
                    if (n > 0) {
                      messenger.showSnackBar(
                        SnackBar(
                          content: Text(
                            'Added $n ${n == 1 ? 'song' : 'songs'}',
                          ),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.add),
                ),
                IconButton(
                  tooltip: 'Save as a playlist',
                  onPressed: music.songs.isEmpty
                      ? null
                      : () => addToPlaylist(context, ref, music.songs),
                  icon: const Icon(Icons.playlist_add),
                ),
                IconButton(
                  tooltip: 'Clear the queue',
                  onPressed: music.songs.isEmpty
                      ? null
                      : () {
                          player.clear();
                          Navigator.pop(context);
                        },
                  icon: const Icon(Icons.clear_all),
                ),
              ],
            ),
          ),
          if (music.songs.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Nothing queued. Play a song from the library, or add files.',
                style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
              ),
            )
          else
            Expanded(
              child: ReorderableListView.builder(
                scrollController: controller,
                buildDefaultDragHandles: false,
                itemCount: music.songs.length,
                // onReorderItem replaces it on newer Flutter; [move] adjusts
                // the index itself, so this works on both.
                // ignore: deprecated_member_use
                onReorder: (from, to) {
                  HapticFeedback.selectionClick();
                  player.move(from, to);
                },
                itemBuilder: (context, i) {
                  final song = music.songs[i];
                  final on = i == music.index;
                  return Dismissible(
                    key: ValueKey('q-${song.uri}'),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 24),
                      color: theme.colorScheme.errorContainer,
                      child: const Icon(Icons.delete_outline),
                    ),
                    onDismissed: (_) => remove(i),
                    child: ListTile(
                      tileColor: on
                          ? theme.accent.withValues(alpha: 0.08)
                          : null,
                      leading: SongArt(
                        song: song,
                        size: 42,
                        radius: 8,
                        shadow: false,
                        playing: on && music.playing,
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
                      subtitle: on
                          ? Text(music.playing ? 'Playing' : 'Paused')
                          : (song.artist == null ? null : Text(song.artist!)),
                      onTap: () => player.playAt(i),
                      trailing: ReorderableDragStartListener(
                        index: i,
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Icon(Icons.drag_handle, color: theme.muted),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

// ── Sound ─────────────────────────────────────────────────────────────────

Future<void> showSound(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  showDragHandle: true,
  useSafeArea: true,
  builder: (_) => const _SoundSheet(),
);

class _SoundSheet extends ConsumerStatefulWidget {
  const _SoundSheet();

  @override
  ConsumerState<_SoundSheet> createState() => _SoundSheetState();
}

class _SoundSheetState extends ConsumerState<_SoundSheet> {
  late MusicSound _sound = ref.read(musicProvider).sound;

  void _set(MusicSound s, {bool save = true}) {
    setState(() => _sound = s);
    if (save) ref.read(musicProvider.notifier).setSound(s);
  }

  static String _hz(int hz) => hz >= 1000
      ? '${(hz / 1000).toStringAsFixed(hz % 1000 == 0 ? 0 : 1)}k'
      : '$hz';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final options = ref.watch(soundOptionsProvider).valueOrNull;
    final small = theme.textTheme.bodySmall?.copyWith(color: theme.muted);
    final bands = options?.bandsHz ?? const [];
    final levels = [
      for (var i = 0; i < bands.length; i++)
        i < _sound.bands.length ? _sound.bands[i] : 0,
    ];
    final custom = _sound.preset < 0;
    return Material(
      type: MaterialType.transparency,
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: [
          SwitchListTile(
            key: const Key('sound-on'),
            contentPadding: EdgeInsets.zero,
            title: Text('Sound', style: theme.textTheme.titleLarge),
            subtitle: const Text('Equalizer, bass and loudness for FITNS'),
            value: _sound.on,
            onChanged: (v) => _set(_sound.copyWith(on: v)),
          ),
          if (options != null && !options.available)
            Text(
              'This phone has no equalizer for apps; bass and loudness may '
              'still work.',
              style: small,
            ),
          AnimatedOpacity(
            opacity: _sound.on ? 1 : 0.4,
            duration: const Duration(milliseconds: 200),
            child: IgnorePointer(
              ignoring: !_sound.on,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (options?.presets.isNotEmpty ?? false) ...[
                    const SizedBox(height: 8),
                    Text('Presets', style: theme.textTheme.titleSmall),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        ChoiceChip(
                          label: const Text('Your own'),
                          selected: custom,
                          onSelected: (_) => _set(_sound.copyWith(preset: -1)),
                        ),
                        for (final (i, p) in options!.presets.indexed)
                          ChoiceChip(
                            label: Text(p),
                            selected: _sound.preset == i,
                            onSelected: (_) => _set(_sound.copyWith(preset: i)),
                          ),
                      ],
                    ),
                  ],
                  if (bands.isNotEmpty && custom) ...[
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 180,
                      child: Row(
                        children: [
                          for (final (i, hz) in bands.indexed)
                            Expanded(
                              child: Column(
                                children: [
                                  Text(
                                    '${(levels[i] / 100).round()}',
                                    style: small,
                                  ),
                                  Expanded(
                                    child: RotatedBox(
                                      quarterTurns: 3,
                                      child: Slider(
                                        min: options!.min.toDouble(),
                                        max: options.max.toDouble(),
                                        value: levels[i]
                                            .clamp(options.min, options.max)
                                            .toDouble(),
                                        onChanged: (v) {
                                          final next = [...levels];
                                          next[i] = v.round();
                                          _set(
                                            _sound.copyWith(bands: next),
                                            save: false,
                                          );
                                        },
                                        onChangeEnd: (_) => _set(_sound),
                                      ),
                                    ),
                                  ),
                                  Text(_hz(hz), style: small),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => _set(_sound.copyWith(bands: const [])),
                        child: const Text('Flat'),
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Text('Bass', style: theme.textTheme.titleSmall),
                  Slider(
                    key: const Key('sound-bass'),
                    max: 1000,
                    divisions: 20,
                    value: _sound.bass.clamp(0, 1000).toDouble(),
                    onChanged: (v) =>
                        _set(_sound.copyWith(bass: v.round()), save: false),
                    onChangeEnd: (_) => _set(_sound),
                  ),
                  Text('Loudness', style: theme.textTheme.titleSmall),
                  Text('Lifts quiet songs, for a noisy gym.', style: small),
                  Slider(
                    key: const Key('sound-loud'),
                    max: 1500,
                    divisions: 15,
                    value: _sound.loudness.clamp(0, 1500).toDouble(),
                    onChanged: (v) =>
                        _set(_sound.copyWith(loudness: v.round()), save: false),
                    onChangeEnd: (_) => _set(_sound),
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

// ── Sleep timer ───────────────────────────────────────────────────────────

Future<void> showSleepTimer(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  useRootNavigator: true,
  showDragHandle: true,
  builder: (sheet) => Consumer(
    builder: (context, ref, _) {
      final music = ref.watch(musicProvider);
      final player = ref.read(musicProvider.notifier);
      final on = music.sleepAt != null || music.sleepAtEnd;
      void pick({Duration? after, bool end = false}) {
        player.setSleepTimer(after: after, endOfSong: end);
        Navigator.pop(sheet);
      }

      return SafeArea(
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(
                  'Sleep timer',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                subtitle: Text(
                  on
                      ? 'Pauses ${music.sleepAtEnd ? 'when this song ends' : 'in ${_sleepLabel(music)}'}'
                      : 'Pause the music by itself: for stretching, or '
                            'falling asleep',
                ),
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final m in [5, 15, 30, 45, 60, 90])
                    ActionChip(
                      key: Key('sleep-$m'),
                      label: Text('$m min'),
                      onPressed: () => pick(after: Duration(minutes: m)),
                    ),
                  ActionChip(
                    key: const Key('sleep-end'),
                    label: const Text('End of this song'),
                    onPressed: () => pick(end: true),
                  ),
                ],
              ),
              if (on)
                TextButton(
                  key: const Key('sleep-off'),
                  onPressed: () => pick(),
                  child: const Text('Turn off'),
                ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      );
    },
  ),
);

// ── Speed ─────────────────────────────────────────────────────────────────

Future<void> showSpeed(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  useRootNavigator: true,
  showDragHandle: true,
  builder: (sheet) => Consumer(
    builder: (context, ref, _) {
      final music = ref.watch(musicProvider);
      final player = ref.read(musicProvider.notifier);
      final theme = Theme.of(context);
      return SafeArea(
        child: Material(
          type: MaterialType.transparency,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Speed · ${_speed(music.speed)}×',
                  style: theme.textTheme.titleLarge,
                ),
                Text(
                  'Faster songs for a quicker cadence; the pitch stays.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.muted,
                  ),
                ),
                Slider(
                  key: const Key('speed-slider'),
                  min: 0.5,
                  max: 2,
                  divisions: 30,
                  value: music.speed,
                  label: '${_speed(music.speed)}×',
                  onChanged: player.setSpeed,
                ),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final s in [0.75, 1.0, 1.1, 1.25, 1.5])
                      ChoiceChip(
                        label: Text('${_speed(s)}×'),
                        selected: (music.speed - s).abs() < 0.01,
                        onSelected: (_) => player.setSpeed(s),
                      ),
                  ],
                ),
                SwitchListTile(
                  key: const Key('skip-silence'),
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Skip silence'),
                  subtitle: const Text('No quiet gaps between beats'),
                  value: music.skipSilence,
                  onChanged: (_) => player.toggleSkipSilence(),
                ),
              ],
            ),
          ),
        ),
      );
    },
  ),
);
