import 'dart:math';

import 'package:drift/native.dart';
import 'package:fitns/core/platform/music_bridge.dart';
import 'package:fitns/core/theme/app_theme.dart';
import 'package:fitns/data/backup.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/data/providers.dart';
import 'package:fitns/features/music/music_controller.dart';
import 'package:fitns/features/music/music_screen.dart';
import 'package:fitns/features/music/music_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Android's media player, played by hand: keeps the queue it's told, and
/// reports back like `MusicEngine.kt` does.
class FakeMusic extends MusicBridge {
  final calls = <String>[];
  void Function(PlayerReport)? _report;
  var picks = <Song>[];
  var librarySongs = <Song>[];
  var allowed = true;
  var installedApps = <String>{};
  var queue = <Song>[];
  int? index;
  var playing = false;
  var shuffle = false;
  var repeat = 'all';

  PlayerReport get now => (
    index: index,
    playing: playing,
    shuffle: shuffle,
    repeat: repeat,
    count: queue.length,
    error: null,
  );

  /// The player moved on (a song ended, the notification's buttons…).
  void emit({int? index, bool? playing}) {
    if (index != null) this.index = index;
    if (playing != null) this.playing = playing;
    _report?.call(now);
  }

  @override
  void listen(void Function(PlayerReport) onReport) => _report = onReport;
  @override
  Future<List<Song>> pick() async => picks;
  @override
  Future<bool> libraryAllowed() async => allowed;
  @override
  Future<bool> requestLibrary() async {
    calls.add('ask');
    return allowed = true;
  }

  @override
  Future<List<Song>> library() async => librarySongs;
  @override
  Future<Uint8List?> albumArt(int albumId, {int size = 200}) async => null;
  @override
  Future<PlayerReport?> report() async => queue.isEmpty ? null : now;
  @override
  Future<void> setQueue(
    List<Song> songs, {
    int index = 0,
    Duration position = Duration.zero,
    bool play = false,
  }) async {
    queue = [...songs];
    this.index = index;
    playing = play;
    calls.add('queue ${songs.length} @$index${play ? ' play' : ''}');
  }

  @override
  Future<void> play() async {
    playing = true;
    calls.add('play');
  }

  @override
  Future<void> pause() async {
    playing = false;
    calls.add('pause');
  }

  @override
  Future<void> next() async => calls.add('next');
  @override
  Future<void> previous() async => calls.add('previous');
  @override
  Future<void> seekTo(int index, {Duration at = Duration.zero}) async {
    this.index = index;
    playing = true;
    calls.add('seekTo $index');
  }

  @override
  Future<void> stop() async => calls.add('stop');
  @override
  Future<void> setVolume(double value) async => calls.add('volume $value');
  @override
  Future<void> setShuffle(bool on) async {
    shuffle = on;
    calls.add('shuffle $on');
  }

  @override
  Future<void> setRepeat(String mode) async {
    repeat = mode;
    calls.add('repeat $mode');
  }

  @override
  Future<void> setSpeed(double speed) async => calls.add('speed $speed');
  @override
  Future<void> setSkipSilence(bool on) async => calls.add('skipSilence $on');
  @override
  Future<void> pauseAtEnd(bool on) async => calls.add('pauseAtEnd $on');
  @override
  Future<void> insert(int at, List<Song> songs) async {
    queue.insertAll(at, songs);
    calls.add('insert $at ${songs.map((s) => s.title).join(',')}');
  }

  @override
  Future<void> removeAt(int index) async {
    queue.removeAt(index);
    calls.add('removeAt $index');
  }

  @override
  Future<void> move(int from, int to) async {
    queue.insert(to, queue.removeAt(from));
    calls.add('move $from $to');
  }

  @override
  Future<void> applySound(Map<String, Object?> sound) async =>
      calls.add('sound ${sound['on']}');
  @override
  Future<SoundOptions> soundOptions() async => (
    available: true,
    presets: const ['Normal', 'Rock'],
    bandsHz: const [60, 230, 910, 3600, 14000],
    levels: const [0, 0, 0, 0, 0],
    min: -1500,
    max: 1500,
  );
  @override
  Future<Set<String>> installed(List<String> packages) async =>
      installedApps.intersection(packages.toSet());
  @override
  Future<bool> open(String? package) async {
    calls.add('open $package');
    return true;
  }

  var at = (position: Duration.zero, duration: Duration.zero, playing: false);
  SongDetails tags = (title: null, artist: null, album: null, art: null);
  @override
  Future<SongPosition> position() async => at;
  @override
  Future<void> seek(Duration to) async => calls.add('seek ${to.inSeconds}');
  @override
  Future<SongDetails> details(String uri) async => tags;
  @override
  Future<bool> mediaKey(String key) async {
    calls.add('key $key');
    return true;
  }
}

Song song(String n, {String? artist, String? album, String? folder}) => Song(
  uri: 'content://music/$n',
  title: n,
  artist: artist,
  album: album,
  folder: folder,
);

void main() {
  late AppDatabase db;
  late FakeMusic android;
  late MusicController music;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    android = FakeMusic();
    music = MusicController(db, android, random: Random(1));
    await pumpEventQueue();
  });
  tearDown(() async {
    music.dispose();
    await db.close();
  });

  Future<void> withSongs(List<String> names) async {
    android.picks = [for (final n in names) song(n)];
    await music.importSongs();
  }

  List<String> titles() => [for (final s in music.state.songs) s.title];

  test('imported songs join the queue, without duplicates', () async {
    await withSongs(['a', 'b']);
    android.picks = [song('b'), song('c')];
    expect(await music.importSongs(), 1);
    expect(titles(), ['a', 'b', 'c']);
    expect(android.queue.map((s) => s.title), ['a', 'b', 'c']);
    // A fresh start reads them back and hands them to the player.
    final fresh = FakeMusic();
    final again = MusicController(db, fresh);
    addTearDown(again.dispose);
    await pumpEventQueue();
    expect(again.state.songs, hasLength(3));
    expect(fresh.queue, hasLength(3));
  });

  test('a list plays from the song tapped, as the new queue', () async {
    final list = [song('a'), song('b'), song('c')];
    await music.playList(list, start: 1);
    expect(android.calls.first, 'queue 3 @1 play');
    expect(music.state.current!.title, 'b');
    expect(music.state.playing, isTrue);
  });

  test('play, pause, carry on', () async {
    await withSongs(['a', 'b']);
    await music.toggle();
    expect(music.state.current!.title, 'a');
    expect(music.state.playing, isTrue);
    await music.toggle();
    expect(music.state.playing, isFalse);
    await music.toggle();
    expect(android.calls.sublist(android.calls.length - 3), [
      'seekTo 0',
      'pause',
      'play',
    ]);
  });

  test('the player says what it is doing: the next song, a pause', () async {
    await music.playList([song('a'), song('b')]);
    android.emit(index: 1);
    expect(music.state.current!.title, 'b');
    // A call, or headphones out.
    android.emit(playing: false);
    expect(music.state.playing, isFalse);
    android.emit(playing: true);
    expect(music.state.playing, isTrue);
  });

  test('next, previous, shuffle and repeat go to the player', () async {
    await withSongs(['a', 'b']);
    await music.next();
    await music.previous();
    await music.toggleShuffle();
    await music.cycleRepeat(); // all → one
    expect(music.state.repeat, SongRepeat.one);
    await music.cycleRepeat(); // one → off
    expect(
      android.calls,
      containsAllInOrder([
        'next',
        'previous',
        'shuffle true',
        'repeat one',
        'repeat off',
      ]),
    );
  });

  test('shuffle all starts anywhere and turns shuffle on', () async {
    await music.playList([song('a'), song('b'), song('c')], shuffle: true);
    expect(music.state.shuffle, isTrue);
    expect(android.shuffle, isTrue);
    expect(music.state.playing, isTrue);
  });

  test('play next puts a song straight after the one playing', () async {
    await music.playList([song('a'), song('b'), song('c')]);
    await music.playNext(song('x'));
    expect(titles(), ['a', 'x', 'b', 'c']);
    expect(android.queue.map((s) => s.title), ['a', 'x', 'b', 'c']);
    // One already queued moves there.
    await music.playNext(song('c'));
    expect(titles(), ['a', 'c', 'x', 'b']);
    expect(android.queue.map((s) => s.title), ['a', 'c', 'x', 'b']);
    expect(music.state.current!.title, 'a');
  });

  test('settings are kept; old bare lists still load', () async {
    await withSongs(['a', 'b']);
    await music.toggleShuffle();
    await music.cycleRepeat(); // all → one
    await music.setVolume(0.4);
    await music.saveVolume();
    await music.setSpeed(1.25);
    await music.toggleSkipSilence();
    final again = MusicController(db, FakeMusic());
    addTearDown(again.dispose);
    await pumpEventQueue();
    expect(again.state.songs, hasLength(2));
    expect(again.state.shuffle, isTrue);
    expect(again.state.repeat, SongRepeat.one);
    expect(again.state.volume, closeTo(0.4, 0.001));
    expect(again.state.speed, 1.25);
    expect(again.state.skipSilence, isTrue);
    final old = decodeMusic('[{"uri": "x", "title": "X"}]');
    expect(old.songs, [const Song(uri: 'x', title: 'X')]);
    expect(old.repeat, SongRepeat.all);
  });

  test('a player still going when FITNS opens is kept as it is', () async {
    await music.playList([song('a'), song('b')]);
    android.calls.clear();
    final again = MusicController(db, android..index = 1);
    addTearDown(again.dispose);
    await pumpEventQueue();
    expect(again.state.current!.title, 'b');
    expect(android.calls.where((c) => c.startsWith('queue')), isEmpty);
  });

  test('songs reorder; the one playing stays playing', () async {
    await withSongs(['a', 'b', 'c']);
    await music.playAt(0);
    await music.move(0, 3); // a to the end
    expect(titles(), ['b', 'c', 'a']);
    expect(android.queue.map((s) => s.title), ['b', 'c', 'a']);
    expect(music.state.current!.title, 'a');
    expect(music.state.index, 2);
  });

  test('a removed song comes back with undo, in its place', () async {
    await withSongs(['a', 'b', 'c']);
    await music.playAt(2);
    final undo = await music.remove(1);
    expect(music.state.current!.title, 'c');
    expect(android.queue, hasLength(2));
    await undo();
    expect(titles(), ['a', 'b', 'c']);
    expect(android.queue.map((s) => s.title), ['a', 'b', 'c']);
    expect(music.state.current!.title, 'c');
  });

  test("a song's own tags are read when it plays", () async {
    android.tags = (
      title: 'Real Title',
      artist: 'Band',
      album: null,
      art: null,
    );
    await withSongs(['file_01']);
    await music.playAt(0);
    await pumpEventQueue();
    expect(music.state.currentTitle, 'Real Title');
    expect(music.state.currentArtist, 'Band');
  });

  test('the sleep timer pauses; end of song asks the player', () async {
    await music.playList([song('a')]);
    await music.setSleepTimer(after: const Duration(milliseconds: 10));
    expect(music.state.sleepAt, isNotNull);
    await Future<void>.delayed(const Duration(milliseconds: 30));
    expect(music.state.playing, isFalse);
    expect(music.state.sleepAt, isNull);
    expect(android.calls.last, 'pause');
    await music.setSleepTimer(endOfSong: true);
    expect(android.calls.last, 'pauseAtEnd true');
    expect(music.state.sleepAtEnd, isTrue);
    await music.setSleepTimer();
    expect(android.calls.last, 'pauseAtEnd false');
  });

  test('the sound is kept and given to the player at start', () async {
    await music.setSound(const MusicSound(on: true, bass: 500));
    expect(android.calls.last, 'sound true');
    final fresh = FakeMusic();
    final again = MusicController(db, fresh);
    addTearDown(again.dispose);
    await pumpEventQueue();
    expect(again.state.sound.bass, 500);
    expect(fresh.calls, contains('sound true'));
  });

  test('the library groups into albums, artists and folders', () {
    final songs = [
      song('x', artist: 'B', album: 'Two', folder: 'Gym'),
      song('y', artist: 'A', album: 'One', folder: 'Gym'),
      song('z', artist: 'A', album: null, folder: null),
    ];
    expect(albumsOf(songs).map((g) => g.name), ['One', 'Two', 'Unknown']);
    expect(artistsOf(songs).map((g) => (g.name, g.songs.length)), [
      ('A', 2),
      ('B', 1),
    ]);
    expect(foldersOf(songs).map((g) => g.name), ['Gym', 'Other']);
  });

  test('playlists: songs in order, no duplicates, undo', () async {
    final id = await db.createPlaylist('Leg day');
    final added = await db.addToPlaylist(id, [
      (uri: 'u1', title: 'One', artist: null),
      (uri: 'u2', title: 'Two', artist: 'B'),
      (uri: 'u1', title: 'One', artist: null),
    ]);
    expect(added, 2);
    var rows = await db.watchPlaylistSongs(id).first;
    await db.reorderPlaylist(id, [rows[1].id, rows[0].id]);
    rows = await db.watchPlaylistSongs(id).first;
    expect(rows.map((r) => r.title), ['Two', 'One']);
    // Library info fills in what the playlist doesn't store.
    final library = [
      const Song(uri: 'u2', title: 'Two', albumId: 7, artist: 'B'),
    ];
    expect(playlistAsSongs(rows, library).first.albumId, 7);
    expect(await db.watchPlaylistCounts().first, {id: 2});
    final undo = await db.deletePlaylist(id);
    expect(await db.watchPlaylists().first, isEmpty);
    await undo();
    expect(await db.watchPlaylistSongs(id).first, hasLength(2));
  });

  test('songs are links to this phone: left out of backups', () async {
    await withSongs(['a']);
    final json = await BackupService(db).export();
    expect(json, isNot(contains('content://music/a')));
    // And a restore keeps the phone's own list.
    await BackupService(db).restore(BackupService(db).parse(json));
    expect(decodeSongs((await db.getSettings()).musicTracks), hasLength(1));
  });

  test('stored songs survive junk', () {
    expect(decodeSongs('not json'), isEmpty);
    expect(decodeSongs('[{"title": "no uri"}, {"uri": "x"}]'), [
      const Song(uri: 'x', title: 'Song'),
    ]);
    expect(decodeSongs(encodeMusic(MusicState(songs: [song('a')]))), [
      song('a'),
    ]);
  });

  Future<(FakeMusic, AppDatabase)> pumpMusic(
    WidgetTester tester,
    FakeMusic fake,
  ) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final widgetDb = AppDatabase(NativeDatabase.memory());
    addTearDown(widgetDb.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dbProvider.overrideWithValue(widgetDb),
          musicBridgeProvider.overrideWithValue(fake),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(56),
              child: Row(children: [MusicButton()]),
            ),
          ),
        ),
      ),
    );
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.tap(find.byTooltip('Music'));
    await tester.pumpAndSettle();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pumpAndSettle();
    return (fake, widgetDb);
  }

  testWidgets('the library plays, and opens the full player', (tester) async {
    final fake = FakeMusic()
      ..librarySongs = [
        song('Warm up', artist: 'DJ', album: 'Gym'),
        song('Sprint', artist: 'DJ', album: 'Gym'),
      ];
    await pumpMusic(tester, fake);
    expect(find.byKey(const Key('music-screen')), findsOneWidget);
    expect(find.text('Warm up'), findsOneWidget);

    // A to Z: Sprint first.
    await tester.tap(find.text('Warm up'));
    await tester.pumpAndSettle();
    expect(fake.calls, contains('queue 2 @1 play'));
    expect(find.byKey(const Key('music-mini')), findsOneWidget);

    // The mini player opens the full one.
    await tester.tap(find.byKey(const Key('music-mini')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('now-playing')), findsOneWidget);
    // Android says where the song is: a bar to drag, with the times.
    fake.at = (
      position: const Duration(seconds: 30),
      duration: const Duration(minutes: 3),
      playing: true,
    );
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    expect(find.byKey(const Key('music-seek')), findsOneWidget);
    expect(find.text('0:30'), findsOneWidget);
    expect(find.text('-2:30'), findsOneWidget);

    await tester.tap(find.byTooltip('Pause'));
    await tester.pump();
    expect(fake.calls.last, 'pause');

    // The queue.
    await tester.tap(find.byKey(const Key('np-queue')));
    await tester.pumpAndSettle();
    expect(find.text('Queue · 2'), findsOneWidget);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    // Speed.
    await tester.tap(find.byKey(const Key('np-speed')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1.25×'));
    await tester.pumpAndSettle();
    expect(fake.calls, contains('speed 1.25'));
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    // Sleep timer.
    await tester.tap(find.byKey(const Key('np-sleep')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sleep-end')));
    await tester.pumpAndSettle();
    expect(fake.calls, contains('pauseAtEnd true'));
    expect(find.text('Song end'), findsOneWidget);

    // Sound.
    await tester.tap(find.byKey(const Key('np-sound')));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sound-on')));
    await tester.pumpAndSettle();
    expect(fake.calls, contains('sound true'));
    expect(find.text('Rock'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a song goes into a new playlist', (tester) async {
    final fake = FakeMusic()..librarySongs = [song('Sprint', artist: 'DJ')];
    final (_, widgetDb) = await pumpMusic(tester, fake);
    await tester.tap(find.byTooltip('More for Sprint'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add to playlist'));
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('playlist-new')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Leg day');
    await tester.tap(find.text('Create'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Added a song to Leg day'), findsOneWidget);
    final lists = await tester.runAsync(() => widgetDb.watchPlaylists().first);
    expect(lists!.single.name, 'Leg day');
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('without permission it asks, and steers other apps', (
    tester,
  ) async {
    final fake = FakeMusic()
      ..allowed = false
      ..installedApps = {'com.spotify.music'};
    await pumpMusic(tester, fake);
    await tester.tap(find.byKey(const Key('music-allow')));
    await tester.pump();
    expect(fake.calls, contains('ask'));

    await tester.drag(find.byType(TabBar), const Offset(-600, 0));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apps'));
    await tester.pumpAndSettle();
    expect(find.text('Spotify'), findsOneWidget);
    expect(find.text('YouTube Music'), findsNothing);
    await tester.tap(find.text('Spotify'));
    await tester.pumpAndSettle();
    expect(fake.calls.last, 'open com.spotify.music');
    await tester.tap(find.byKey(const Key('other-next')));
    expect(fake.calls.last, 'key next');
    await tester.tap(find.byKey(const Key('other-play')));
    expect(fake.calls.last, 'key playPause');
    HapticFeedback.vibrate();
    await tester.pumpWidget(const SizedBox());
  });
}
