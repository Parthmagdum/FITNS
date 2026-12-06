import 'package:flutter/services.dart';

/// A song the user imported: a link to the file, and a name to show.
typedef Song = ({String uri, String title});

/// A song's own tags and cover, when it has them.
typedef SongDetails = ({
  String? title,
  String? artist,
  String? album,
  Uint8List? art,
});

/// Where the playing song is.
typedef SongPosition = ({Duration position, Duration duration, bool playing});

/// The Dart end of `MusicPlayer.kt`: plays imported songs with Android's
/// own player, and opens streaming apps. Channel name must match
/// `MainActivity.kt`. Off Android every call is a quiet no-op.
class MusicBridge {
  const MusicBridge();

  static const _channel = MethodChannel('fitns/music');

  /// Calls [onEvent] with what Android reports: `completed` (the song
  /// ended), `failed` (it couldn't play), `paused` and `resumed` (a call or
  /// another app's sound took over for a while).
  void listen(void Function(String event) onEvent) =>
      _channel.setMethodCallHandler((call) async => onEvent(call.method));

  Future<T?> _call<T>(String method, [Map<String, Object?>? args]) async {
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
    return [
      for (final p in picked.whereType<Map<Object?, Object?>>())
        if (p['uri'] case final String uri)
          (uri: uri, title: '${p['title'] ?? 'Song'}'),
    ];
  }

  Future<bool> play(String uri) async =>
      await _call<bool>('play', {'uri': uri}) ?? false;
  Future<void> pause() => _call<void>('pause');
  Future<void> resume() => _call<void>('resume');
  Future<void> stop() => _call<void>('stop');
  Future<void> setVolume(double value) =>
      _call<void>('volume', {'value': value});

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
