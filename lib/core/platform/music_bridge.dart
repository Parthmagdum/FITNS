import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// A song: a link to the file on this phone, a name to show, and what the
/// phone's library knows about it.
@immutable
class Song {
  const Song({
    required this.uri,
    required this.title,
    this.artist,
    this.album,
    this.albumId,
    this.durationMs,
    this.added,
    this.folder,
    this.track,
  });

  final String uri;
  final String title;
  final String? artist;
  final String? album;

  /// The phone library's album, for its cover; null for imported files.
  final int? albumId;
  final int? durationMs;

  /// When it came onto the phone.
  final DateTime? added;
  final String? folder;
  final int? track;

  Duration? get duration =>
      durationMs == null ? null : Duration(milliseconds: durationMs!);

  /// "Artist · Album", or whichever is known.
  String get subtitle =>
      [?artist, ?album].where((s) => s.trim().isNotEmpty).join(' · ');

  Song copyWith({String? title, String? artist, String? album}) => Song(
    uri: uri,
    title: title ?? this.title,
    artist: artist ?? this.artist,
    album: album ?? this.album,
    albumId: albumId,
    durationMs: durationMs,
    added: added,
    folder: folder,
    track: track,
  );

  Map<String, Object?> toJson() => {
    'uri': uri,
    'title': title,
    if (artist != null) 'artist': artist,
    if (album != null) 'album': album,
    if (albumId != null) 'albumId': albumId,
    if (durationMs != null) 'durationMs': durationMs,
  };

  /// Null for anything without a link.
  static Song? fromJson(Object? json) {
    if (json is! Map) return null;
    final uri = json['uri'];
    if (uri is! String || uri.isEmpty) return null;
    String? text(Object? v) => v is String && v.trim().isNotEmpty ? v : null;
    int? number(Object? v) => v is num ? v.toInt() : null;
    final added = number(json['added']);
    return Song(
      uri: uri,
      title: text(json['title']) ?? 'Song',
      artist: text(json['artist']),
      album: text(json['album']),
      albumId: number(json['albumId']),
      durationMs: number(json['durationMs']),
      added: added == null ? null : DateTime.fromMillisecondsSinceEpoch(added),
      folder: text(json['folder']),
      track: number(json['track']),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is Song && other.uri == uri && other.title == title;

  @override
  int get hashCode => Object.hash(uri, title);
}

/// A song's own tags and cover, when it has them.
typedef SongDetails = ({
  String? title,
  String? artist,
  String? album,
  Uint8List? art,
});

/// Where the playing song is.
typedef SongPosition = ({Duration position, Duration duration, bool playing});

/// What the player says it's doing.
typedef PlayerReport = ({
  int? index,
  bool playing,
  bool shuffle,
  String repeat,
  int count,
  String? error,
});

/// The equalizer this phone has: preset names, bands (Hz) and their range
/// in millibels.
typedef SoundOptions = ({
  bool available,
  List<String> presets,
  List<int> bandsHz,
  List<int> levels,
  int min,
  int max,
});

/// The Dart end of `MusicEngine.kt` (Media3's player, holding the queue in
/// a media session), `MusicLibrary.kt` (the songs on this phone) and
/// `MusicPlayer.kt` (tags, and streaming apps). Channel name must match
/// `MainActivity.kt`. Off Android every call is a quiet no-op.
class MusicBridge {
  const MusicBridge();

  static const _channel = MethodChannel('fitns/music');

  /// Calls [onReport] each time the player changes: a song starts, it
  /// pauses (a call, the notification, headphones out), and so on.
  void listen(void Function(PlayerReport report) onReport) =>
      _channel.setMethodCallHandler((call) async {
        if (call.method == 'state' && call.arguments is Map) {
          onReport(readReport(call.arguments as Map));
        }
      });

  static PlayerReport readReport(Map<Object?, Object?> m) => (
    index: (m['index'] as num?)?.toInt(),
    playing: m['playing'] == true || m['wantsToPlay'] == true,
    shuffle: m['shuffle'] == true,
    repeat: m['repeat'] is String ? m['repeat']! as String : 'all',
    count: (m['count'] as num?)?.toInt() ?? 0,
    error: m['error'] as String?,
  );

  Future<T?> _call<T>(String method, [Object? args]) async {
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Opens the phone's file picker for audio; the songs chosen, if any.
  Future<List<Song>> pick() async {
    final picked = await _call<List<Object?>>('pick') ?? const [];
    return [for (final p in picked) ?Song.fromJson(p)];
  }

  // ── The player ─────────────────────────────────────────────────────────

  Future<void> setQueue(
    List<Song> songs, {
    int index = 0,
    Duration position = Duration.zero,
    bool play = false,
  }) => _call<Object?>('setQueue', {
    'songs': [for (final s in songs) s.toJson()],
    'index': index,
    'positionMs': position.inMilliseconds,
    'play': play,
  });

  Future<void> play() => _call<void>('play');
  Future<void> pause() => _call<void>('pause');
  Future<void> next() => _call<void>('next');
  Future<void> previous() => _call<void>('previous');

  /// Song [index] of the queue, from [at]; and plays.
  Future<void> seekTo(int index, {Duration at = Duration.zero}) =>
      _call<void>('seekTo', {'index': index, 'ms': at.inMilliseconds});
  Future<void> stop() => _call<void>('stop');
  Future<void> setVolume(double value) =>
      _call<void>('volume', {'value': value});
  Future<void> setShuffle(bool on) => _call<void>('shuffle', {'on': on});

  /// "off", "all" or "one".
  Future<void> setRepeat(String mode) => _call<void>('repeat', {'mode': mode});
  Future<void> setSpeed(double speed) => _call<void>('speed', {'value': speed});
  Future<void> setSkipSilence(bool on) =>
      _call<void>('skipSilence', {'on': on});

  /// Pause when the song playing now ends.
  Future<void> pauseAtEnd(bool on) => _call<void>('pauseAtEnd', {'on': on});
  Future<void> insert(int at, List<Song> songs) => _call<void>('insert', {
    'at': at,
    'songs': [for (final s in songs) s.toJson()],
  });
  Future<void> removeAt(int index) => _call<void>('removeAt', {'index': index});
  Future<void> move(int from, int to) =>
      _call<void>('move', {'from': from, 'to': to});

  Future<PlayerReport?> report() async {
    final m = await _call<Map<Object?, Object?>>('state');
    return m == null ? null : readReport(m);
  }

  /// Where the song is and how long it is; zero before it's loaded.
  Future<SongPosition> position() async {
    final m = await _call<Map<Object?, Object?>>('position');
    Duration ms(Object? v) => Duration(milliseconds: (v as num?)?.toInt() ?? 0);
    return (
      position: ms(m?['position']),
      duration: ms(m?['duration']),
      playing: m?['playing'] == true,
    );
  }

  Future<void> seek(Duration to) =>
      _call<void>('seek', {'ms': to.inMilliseconds});

  // ── Sound ──────────────────────────────────────────────────────────────

  Future<SoundOptions> soundOptions() async {
    final m = await _call<Map<Object?, Object?>>('soundOptions');
    if (m == null || m['available'] != true) {
      return (
        available: false,
        presets: const <String>[],
        bandsHz: const <int>[],
        levels: const <int>[],
        min: -1500,
        max: 1500,
      );
    }
    final bands = (m['bands'] as List?)?.whereType<Map>().toList() ?? [];
    return (
      available: true,
      presets: [...?(m['presets'] as List?)?.whereType<String>()],
      bandsHz: [for (final b in bands) (b['hz'] as num?)?.toInt() ?? 0],
      levels: [for (final b in bands) (b['level'] as num?)?.toInt() ?? 0],
      min: (m['min'] as num?)?.toInt() ?? -1500,
      max: (m['max'] as num?)?.toInt() ?? 1500,
    );
  }

  Future<void> applySound(Map<String, Object?> sound) =>
      _call<void>('sound', sound);

  // ── The phone's songs ─────────────────────────────────────────────────

  Future<bool> libraryAllowed() async =>
      await _call<bool>('libraryAllowed') ?? false;

  /// Asks for the audio permission; whether it's allowed now.
  Future<bool> requestLibrary() async =>
      await _call<bool>('requestLibrary') ?? false;

  Future<List<Song>> library() async {
    final rows = await _call<List<Object?>>('library') ?? const [];
    return [for (final r in rows) ?Song.fromJson(r)];
  }

  /// An album's cover, about [size] px; null when it has none.
  Future<Uint8List?> albumArt(int albumId, {int size = 200}) =>
      _call<Uint8List>('albumArt', {'albumId': albumId, 'size': size});

  /// The tags and cover inside the file at [uri].
  Future<SongDetails> details(String uri) async {
    final m = await _call<Map<Object?, Object?>>('details', {'uri': uri});
    String? text(Object? v) => v is String && v.trim().isNotEmpty ? v : null;
    return (
      title: text(m?['title']),
      artist: text(m?['artist']),
      album: text(m?['album']),
      art: m?['art'] is Uint8List ? m!['art']! as Uint8List : null,
    );
  }

  // ── Other apps ─────────────────────────────────────────────────────────

  /// Presses a headset button for the music app playing — Spotify, YouTube
  /// Music, any: `playPause`, `next` or `previous`.
  Future<bool> mediaKey(String key) async =>
      await _call<bool>('mediaKey', {'key': key}) ?? false;

  /// Which of [packages] are installed.
  Future<Set<String>> installed(List<String> packages) async => {
    ...?(await _call<List<Object?>>('installed', {
      'packages': packages,
    }))?.whereType<String>(),
  };

  /// Opens [package], or the phone's music app when null. False if it
  /// couldn't.
  Future<bool> open(String? package) async =>
      await _call<bool>('open', {'package': package}) ?? false;
}
