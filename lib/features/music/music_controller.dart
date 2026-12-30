import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/foundation.dart' show Uint8List, immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/platform/music_bridge.dart';
import '../../data/database.dart';
import '../../data/providers.dart';

export '../../core/platform/music_bridge.dart' show Song;

enum SongRepeat { off, all, one }

/// The sound: Android's equalizer (a preset, or the user's own bands),
/// bass boost and loudness. Off: as recorded.
@immutable
class MusicSound {
  const MusicSound({
    this.on = false,
    this.preset = -1,
    this.bands = const [],
    this.bass = 0,
    this.loudness = 0,
  });

  final bool on;

  /// One of the phone's presets, or -1 for [bands].
  final int preset;

  /// Millibels per band.
  final List<int> bands;

  /// 0–1000.
  final int bass;

  /// Extra gain in millibels, 0–1500: louder quiet songs.
  final int loudness;

  MusicSound copyWith({
    bool? on,
    int? preset,
    List<int>? bands,
    int? bass,
    int? loudness,
  }) => MusicSound(
    on: on ?? this.on,
    preset: preset ?? this.preset,
    bands: bands ?? this.bands,
    bass: bass ?? this.bass,
    loudness: loudness ?? this.loudness,
  );

  Map<String, Object?> toJson() => {
    'on': on,
    'preset': preset,
    'bands': bands,
    'bass': bass,
    'loudness': loudness,
  };

  static MusicSound decode(String? raw) {
    if (raw == null || raw.isEmpty) return const MusicSound();
    try {
      final m = jsonDecode(raw);
      if (m is! Map) return const MusicSound();
      return MusicSound(
        on: m['on'] == true,
        preset: (m['preset'] as num?)?.toInt() ?? -1,
        bands: [
          ...?(m['bands'] as List?)?.whereType<num>().map((n) => n.toInt()),
        ],
        bass: (m['bass'] as num?)?.toInt() ?? 0,
        loudness: (m['loudness'] as num?)?.toInt() ?? 0,
      );
    } on FormatException {
      return const MusicSound();
    }
  }
}

@immutable
class MusicState {
  const MusicState({
    this.songs = const [],
    this.index,
    this.playing = false,
    this.shuffle = false,
    this.repeat = SongRepeat.all,
    this.volume = 1,
    this.speed = 1,
    this.skipSilence = false,
    this.details = const {},
    this.sleepAt,
    this.sleepAtEnd = false,
    this.sound = const MusicSound(),
  });

  /// The queue, in the order it plays when not shuffled.
  final List<Song> songs;

  /// The song loaded, playing or paused; null before any.
  final int? index;
  final bool playing;
  final bool shuffle;
  final SongRepeat repeat;

  /// 0 to 1, FITNS's own — the phone's volume still applies on top.
  final double volume;
  final double speed;

  /// Quiet gaps in songs skipped — a steady beat for a run.
  final bool skipSilence;

  /// Tags and covers read so far, by song link.
  final Map<String, SongDetails> details;

  /// The sleep timer: pause at this time, or when this song ends.
  final DateTime? sleepAt;
  final bool sleepAtEnd;

  final MusicSound sound;

  Song? get current =>
      index == null || index! >= songs.length ? null : songs[index!];

  SongDetails? get currentDetails =>
      current == null ? null : details[current!.uri];

  /// The current song's own title if it has one, else its name.
  String? get currentTitle => currentDetails?.title ?? current?.title;

  String? get currentArtist => currentDetails?.artist ?? current?.artist;

  MusicState copyWith({
    List<Song>? songs,
    int? Function()? index,
    bool? playing,
    bool? shuffle,
    SongRepeat? repeat,
    double? volume,
    double? speed,
    bool? skipSilence,
    Map<String, SongDetails>? details,
    DateTime? Function()? sleepAt,
    bool? sleepAtEnd,
    MusicSound? sound,
  }) => MusicState(
    songs: songs ?? this.songs,
    index: index == null ? this.index : index(),
    playing: playing ?? this.playing,
    shuffle: shuffle ?? this.shuffle,
    repeat: repeat ?? this.repeat,
    volume: volume ?? this.volume,
    speed: speed ?? this.speed,
    skipSilence: skipSilence ?? this.skipSilence,
    details: details ?? this.details,
    sleepAt: sleepAt == null ? this.sleepAt : sleepAt(),
    sleepAtEnd: sleepAtEnd ?? this.sleepAtEnd,
    sound: sound ?? this.sound,
  );
}

/// What's stored: the queue, where it was, and how it plays.
typedef MusicPrefs = ({
  List<Song> songs,
  int? index,
  bool shuffle,
  SongRepeat repeat,
  double volume,
  double speed,
  bool skipSilence,
});

MusicPrefs _bare(List<Song> songs) => (
  songs: songs,
  index: null,
  shuffle: false,
  repeat: SongRepeat.all,
  volume: 1.0,
  speed: 1.0,
  skipSilence: false,
);

/// [Settings.musicTracks] → the queue and how it plays. Older versions
/// stored a bare list of songs; anything unreadable is dropped.
MusicPrefs decodeMusic(String? raw) {
  const none = (
    songs: <Song>[],
    index: null,
    shuffle: false,
    repeat: SongRepeat.all,
    volume: 1.0,
    speed: 1.0,
    skipSilence: false,
  );
  if (raw == null || raw.isEmpty) return none;
  try {
    final data = jsonDecode(raw);
    final list = data is Map ? data['songs'] : data;
    final songs = [
      if (list is List)
        for (final s in list) ?Song.fromJson(s),
    ];
    if (data is! Map) return _bare(songs);
    final index = (data['index'] as num?)?.toInt();
    return (
      songs: songs,
      index: index != null && index >= 0 && index < songs.length ? index : null,
      shuffle: data['shuffle'] == true,
      repeat: SongRepeat.values.asNameMap()[data['repeat']] ?? SongRepeat.all,
      volume: ((data['volume'] as num?)?.toDouble() ?? 1).clamp(0.0, 1.0),
      speed: ((data['speed'] as num?)?.toDouble() ?? 1).clamp(0.5, 2.0),
      skipSilence: data['skipSilence'] == true,
    );
  } on FormatException {
    return none;
  }
}

String encodeMusic(MusicState m) => jsonEncode({
  'songs': [for (final s in m.songs) s.toJson()],
  'index': m.index,
  'shuffle': m.shuffle,
  'repeat': m.repeat.name,
  'volume': m.volume,
  'speed': m.speed,
  'skipSilence': m.skipSilence,
});

/// [Settings.musicTracks] → songs.
List<Song> decodeSongs(String? raw) => decodeMusic(raw).songs;

/// FITNS's music: a queue played by Android's media player (in the
/// background, with the notification and lock screen) — songs from the
/// phone's library, playlists or imported files. This keeps a copy of the
/// queue for the screens, tells the player what to do, and hears back.
class MusicController extends StateNotifier<MusicState> {
  MusicController(this._db, this._bridge, {Random? random})
    : _random = random ?? Random(),
      super(const MusicState()) {
    _bridge.listen(_onReport);
    _load();
  }

  final AppDatabase _db;
  final MusicBridge _bridge;
  final Random _random;
  Timer? _sleep;

  Future<void> _load() async {
    final settings = await _db.getSettings();
    final m = decodeMusic(settings.musicTracks);
    final sound = MusicSound.decode(settings.musicSound);
    if (!mounted) return;
    state = state.copyWith(
      songs: m.songs,
      index: () => m.index,
      shuffle: m.shuffle,
      repeat: m.repeat,
      volume: m.volume,
      speed: m.speed,
      skipSilence: m.skipSilence,
      sound: sound,
    );
    // Still playing from before FITNS was closed: keep it as it is.
    final now = await _bridge.report();
    if (now != null && now.count == m.songs.length && now.count > 0) {
      _onReport(now);
    } else if (m.songs.isNotEmpty) {
      await _bridge.setQueue(m.songs, index: m.index ?? 0);
      await _bridge.setShuffle(m.shuffle);
      await _bridge.setRepeat(m.repeat.name);
    }
    if (m.volume != 1) await _bridge.setVolume(m.volume);
    if (m.speed != 1) await _bridge.setSpeed(m.speed);
    if (m.skipSilence) await _bridge.setSkipSilence(true);
    if (sound.on) await _bridge.applySound(sound.toJson());
    final current = state.current;
    if (current != null) unawaited(_readDetails(current));
  }

  Future<void> _save() => _db.updateSettings(
    SettingsCompanion(musicTracks: Value(encodeMusic(state))),
  );

  /// Reads [song]'s tags and cover, once.
  Future<void> _readDetails(Song song) async {
    if (state.details.containsKey(song.uri)) return;
    final d = await _bridge.details(song.uri);
    if (!mounted) return;
    state = state.copyWith(details: {...state.details, song.uri: d});
  }

  void _onReport(PlayerReport r) {
    if (!mounted) return;
    final before = state.index;
    final index = r.index != null && r.index! < state.songs.length
        ? r.index
        : (state.songs.isEmpty ? null : state.index);
    state = state.copyWith(
      index: () => index,
      playing: r.playing,
      shuffle: r.shuffle,
      repeat: SongRepeat.values.asNameMap()[r.repeat] ?? state.repeat,
    );
    // The sleep timer's "end of song" happened: the player paused.
    if (state.sleepAtEnd && before != index && !r.playing) {
      state = state.copyWith(sleepAtEnd: false);
    }
    final current = state.current;
    if (current != null) unawaited(_readDetails(current));
    if (before != index) unawaited(_save());
  }

  // ── Playing ────────────────────────────────────────────────────────────

  /// Plays [songs] from [start] (or a random one with [shuffle]), as the
  /// new queue.
  Future<void> playList(
    List<Song> songs, {
    int start = 0,
    bool? shuffle,
  }) async {
    if (songs.isEmpty) return;
    final on = shuffle ?? state.shuffle;
    final first = shuffle == true
        ? _random.nextInt(songs.length)
        : start.clamp(0, songs.length - 1);
    state = state.copyWith(
      songs: songs,
      index: () => first,
      playing: true,
      shuffle: on,
    );
    await _bridge.setQueue(songs, index: first, play: true);
    await _bridge.setShuffle(on);
    await _save();
    unawaited(_readDetails(songs[first]));
  }

  Future<void> playAt(int i) async {
    if (i < 0 || i >= state.songs.length) return;
    state = state.copyWith(index: () => i, playing: true);
    await _bridge.seekTo(i);
    unawaited(_readDetails(state.songs[i]));
  }

  /// Play or pause; the first song if nothing is loaded yet.
  Future<void> toggle() async {
    if (state.songs.isEmpty) return;
    if (state.current == null) {
      await playAt(state.shuffle ? _random.nextInt(state.songs.length) : 0);
    } else if (state.playing) {
      state = state.copyWith(playing: false);
      await _bridge.pause();
    } else {
      state = state.copyWith(playing: true);
      await _bridge.play();
    }
  }

  Future<void> next() => _bridge.next();

  Future<void> previous() => _bridge.previous();

  Future<void> seek(Duration to) => _bridge.seek(to);

  Future<void> toggleShuffle() async {
    state = state.copyWith(shuffle: !state.shuffle);
    await _bridge.setShuffle(state.shuffle);
    await _save();
  }

  Future<void> cycleRepeat() async {
    state = state.copyWith(
      repeat: SongRepeat.values[(state.repeat.index + 1) % 3],
    );
    await _bridge.setRepeat(state.repeat.name);
    await _save();
  }

  Future<void> setVolume(double v) async {
    state = state.copyWith(volume: v.clamp(0, 1));
    await _bridge.setVolume(state.volume);
  }

  /// The volume, stored once the slider's let go.
  Future<void> saveVolume() => _save();

  Future<void> setSpeed(double speed) async {
    state = state.copyWith(speed: speed.clamp(0.5, 2.0));
    await _bridge.setSpeed(state.speed);
    await _save();
  }

  Future<void> toggleSkipSilence() async {
    state = state.copyWith(skipSilence: !state.skipSilence);
    await _bridge.setSkipSilence(state.skipSilence);
    await _save();
  }

  // ── The queue ──────────────────────────────────────────────────────────

  /// Opens the file picker and adds what's chosen to the queue (no
  /// duplicates).
  Future<int> importSongs() async => addToQueue(await _bridge.pick());

  /// Adds [songs] at the end of the queue, skipping ones in it already.
  Future<int> addToQueue(List<Song> songs) async {
    final known = {for (final s in state.songs) s.uri};
    final added = [
      for (final s in songs)
        if (known.add(s.uri)) s,
    ];
    if (added.isEmpty) return 0;
    final at = state.songs.length;
    state = state.copyWith(songs: [...state.songs, ...added]);
    await _bridge.insert(at, added);
    await _save();
    return added.length;
  }

  /// [song] straight after the one playing (moved there if it's queued).
  Future<void> playNext(Song song) async {
    final existing = state.songs.indexWhere((s) => s.uri == song.uri);
    final current = state.index;
    if (existing >= 0 && existing == current) return;
    if (existing >= 0) {
      final target = current == null
          ? 0
          : (existing < current ? current : current + 1);
      await move(existing, target + (target > existing ? 1 : 0));
      return;
    }
    final at = current == null ? 0 : current + 1;
    final songs = [...state.songs]..insert(at, song);
    state = state.copyWith(songs: songs);
    await _bridge.insert(at, [song]);
    await _save();
  }

  /// Takes song [i] off the queue; returns how to put it back.
  Future<Future<void> Function()> remove(int i) async {
    final song = state.songs[i];
    final songs = [...state.songs]..removeAt(i);
    final current = state.index;
    state = state.copyWith(
      songs: songs,
      index: () => songs.isEmpty
          ? null
          : current == null
          ? null
          : current == i
          ? min(i, songs.length - 1)
          : (current > i ? current - 1 : current),
      playing: songs.isEmpty ? false : state.playing,
    );
    await _bridge.removeAt(i);
    await _save();
    return () async {
      if (state.songs.any((s) => s.uri == song.uri)) return;
      final at = min(i, state.songs.length);
      final back = [...state.songs]..insert(at, song);
      final now = state.index;
      state = state.copyWith(
        songs: back,
        index: () => now == null ? null : (now >= at ? now + 1 : now),
      );
      await _bridge.insert(at, [song]);
      await _save();
    };
  }

  /// Moves song [from] to [to] (as [ReorderableListView] counts, [to]
  /// before removing [from]); the song playing stays the one playing.
  Future<void> move(int from, int to) async {
    if (to > from) to--;
    if (from == to) return;
    final playing = state.current;
    final songs = [...state.songs];
    songs.insert(to, songs.removeAt(from));
    state = state.copyWith(
      songs: songs,
      index: () => playing == null ? null : songs.indexOf(playing),
    );
    await _bridge.move(from, to);
    await _save();
  }

  /// Empties the queue and stops.
  Future<void> clear() async {
    state = state.copyWith(songs: const [], index: () => null, playing: false);
    await _bridge.stop();
    await _save();
  }

  // ── Sleep timer ────────────────────────────────────────────────────────

  /// Pauses after [after], or when this song ends with [endOfSong]; null
  /// and false turn it off.
  Future<void> setSleepTimer({Duration? after, bool endOfSong = false}) async {
    _sleep?.cancel();
    _sleep = null;
    await _bridge.pauseAtEnd(endOfSong);
    final at = after == null ? null : DateTime.now().add(after);
    state = state.copyWith(sleepAt: () => at, sleepAtEnd: endOfSong);
    if (after != null) {
      _sleep = Timer(after, () async {
        if (!mounted) return;
        state = state.copyWith(sleepAt: () => null, playing: false);
        await _bridge.pause();
      });
    }
  }

  // ── Sound ──────────────────────────────────────────────────────────────

  Future<void> setSound(MusicSound sound) async {
    state = state.copyWith(sound: sound);
    await _bridge.applySound(sound.toJson());
    await _db.updateSettings(
      SettingsCompanion(musicSound: Value(jsonEncode(sound.toJson()))),
    );
  }

  @override
  void dispose() {
    _sleep?.cancel();
    super.dispose();
  }
}

final musicBridgeProvider = Provider<MusicBridge>((ref) => const MusicBridge());

final musicProvider = StateNotifierProvider<MusicController, MusicState>(
  (ref) =>
      MusicController(ref.watch(dbProvider), ref.watch(musicBridgeProvider)),
);

/// Whether FITNS may read the songs on this phone. Refresh after asking.
final musicLibraryAllowedProvider = FutureProvider<bool>(
  (ref) => ref.watch(musicBridgeProvider).libraryAllowed(),
);

/// The songs on this phone, A to Z; empty without the permission.
final musicLibraryProvider = FutureProvider<List<Song>>((ref) async {
  if (!await ref.watch(musicLibraryAllowedProvider.future)) return const [];
  return ref.watch(musicBridgeProvider).library();
});

/// An album's cover, read once.
final albumArtProvider = FutureProvider.family<Uint8List?, int>(
  (ref, albumId) => ref.watch(musicBridgeProvider).albumArt(albumId, size: 384),
);

/// The phone's equalizer: presets and bands.
final soundOptionsProvider = FutureProvider<SoundOptions>(
  (ref) => ref.watch(musicBridgeProvider).soundOptions(),
);

final playlistsProvider = StreamProvider<List<PlaylistRow>>(
  (ref) => ref.watch(dbProvider).watchPlaylists(),
);

final playlistCountsProvider = StreamProvider<Map<int, int>>(
  (ref) => ref.watch(dbProvider).watchPlaylistCounts(),
);

final playlistSongsProvider = StreamProvider.family<List<PlaylistSongRow>, int>(
  (ref, id) => ref.watch(dbProvider).watchPlaylistSongs(id),
);
