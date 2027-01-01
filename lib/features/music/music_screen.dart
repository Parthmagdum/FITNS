import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart'
    show EmptyHint, confirm, promptText, showUndo;
import '../../data/database.dart';
import '../../data/providers.dart';
import 'music_controller.dart';
import 'music_sheet.dart';

/// How the songs list is sorted.
enum SongSort { title, added, artist }

/// A group of songs: an album, an artist, a folder.
typedef SongGroup = ({String name, String? detail, List<Song> songs});

List<SongGroup> _groups(
  List<Song> songs,
  String? Function(Song) key, {
  String? Function(List<Song>)? detail,
  String unknown = 'Unknown',
}) {
  final by = <String, List<Song>>{};
  for (final s in songs) {
    (by[key(s)?.trim().isNotEmpty == true ? key(s)!.trim() : unknown] ??= [])
        .add(s);
  }
  final names = by.keys.toList()
    ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  return [
    for (final n in names)
      (name: n, detail: detail?.call(by[n]!), songs: by[n]!),
  ];
}

/// Albums, in track order.
List<SongGroup> albumsOf(List<Song> songs) => [
  for (final g in _groups(
    songs,
    (s) => s.album,
    detail: (list) => list.map((s) => s.artist).whereType<String>().firstOrNull,
  ))
    (
      name: g.name,
      detail: g.detail,
      songs: [...g.songs]
        ..sort((a, b) => (a.track ?? 0).compareTo(b.track ?? 0)),
    ),
];

List<SongGroup> artistsOf(List<Song> songs) =>
    _groups(songs, (s) => s.artist, unknown: 'Unknown artist');

List<SongGroup> foldersOf(List<Song> songs) =>
    _groups(songs, (s) => s.folder, unknown: 'Other');

/// [rows] as songs, with what the phone's library knows about each.
List<Song> playlistAsSongs(List<PlaylistSongRow> rows, List<Song> library) {
  final known = {for (final s in library) s.uri: s};
  return [
    for (final r in rows)
      known[r.uri] ?? Song(uri: r.uri, title: r.title, artist: r.artist),
  ];
}

/// FITNS's music: the songs on this phone by song, album, artist and
/// folder, your playlists, and the streaming apps; what's playing sits at
/// the bottom.
class MusicScreen extends ConsumerWidget {
  const MusicScreen({super.key});

  static const tabs = [
    'Songs',
    'Albums',
    'Artists',
    'Folders',
    'Playlists',
    'Apps',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final library = ref.watch(musicLibraryProvider).valueOrNull ?? const [];
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        key: const Key('music-screen'),
        appBar: AppBar(
          title: const Text('Music'),
          actions: [
            IconButton(
              tooltip: 'Search songs',
              onPressed: () => showSearch(
                context: context,
                delegate: _SongSearch(library, ref),
              ),
              icon: const Icon(Icons.search),
            ),
            IconButton(
              tooltip: 'Add song files',
              onPressed: () => _import(context, ref),
              icon: const Icon(Icons.add),
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [for (final t in tabs) Tab(text: t)],
          ),
        ),
        bottomNavigationBar: const MusicMiniBar(),
        body: const TabBarView(
          children: [
            _SongsTab(),
            _AlbumsTab(),
            _ArtistsTab(),
            _FoldersTab(),
            _PlaylistsTab(),
            _AppsTab(),
          ],
        ),
      ),
    );
  }
}

Future<void> _import(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  final added = await ref.read(musicProvider.notifier).importSongs();
  if (added > 0) {
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'Added $added ${added == 1 ? 'song' : 'songs'} to the queue',
        ),
      ),
    );
  }
}

/// Asks to read the phone's songs; refreshes the library once it may.
Future<void> askForLibrary(WidgetRef ref) async {
  await ref.read(musicBridgeProvider).requestLibrary();
  ref.invalidate(musicLibraryAllowedProvider);
}

/// Waits for the library: a spinner, the ask for permission, or [builder]
/// with the songs.
class _Library extends ConsumerWidget {
  const _Library({required this.builder, this.icon = Icons.library_music});

  final Widget Function(BuildContext context, List<Song> songs) builder;
  final IconData icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allowed = ref.watch(musicLibraryAllowedProvider);
    final songs = ref.watch(musicLibraryProvider);
    if (allowed.valueOrNull == false) {
      return ListView(
        padding: const EdgeInsets.all(24),
        children: [
          EmptyHint(
            icon: icon,
            message:
                'Let FITNS see the music on this phone and play it offline, '
                'in the background, with the lock screen controls.',
            action: FilledButton.icon(
              key: const Key('music-allow'),
              onPressed: () => askForLibrary(ref),
              icon: const Icon(Icons.lock_open),
              label: const Text('Allow music'),
            ),
          ),
          Center(
            child: TextButton.icon(
              onPressed: () => _import(context, ref),
              icon: const Icon(Icons.audio_file_outlined),
              label: const Text('Or pick song files'),
            ),
          ),
        ],
      );
    }
    final list = songs.valueOrNull;
    if (list == null) return const Center(child: CircularProgressIndicator());
    if (list.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(24),
        children: [
          EmptyHint(
            icon: icon,
            message: 'No songs on this phone yet. Pick song files instead?',
            action: FilledButton.tonalIcon(
              onPressed: () => _import(context, ref),
              icon: const Icon(Icons.audio_file_outlined),
              label: const Text('Pick song files'),
            ),
          ),
        ],
      );
    }
    return RefreshIndicator(
      onRefresh: () async => ref.invalidate(musicLibraryProvider),
      child: builder(context, list),
    );
  }
}

// ── Songs ─────────────────────────────────────────────────────────────────

class _SongsTab extends ConsumerStatefulWidget {
  const _SongsTab();

  @override
  ConsumerState<_SongsTab> createState() => _SongsTabState();
}

class _SongsTabState extends ConsumerState<_SongsTab>
    with AutomaticKeepAliveClientMixin {
  var _sort = SongSort.title;

  @override
  bool get wantKeepAlive => true;

  List<Song> _sorted(List<Song> songs) => [...songs]
    ..sort(
      (a, b) => switch (_sort) {
        SongSort.title => a.title.toLowerCase().compareTo(
          b.title.toLowerCase(),
        ),
        SongSort.added => (b.added ?? DateTime(0)).compareTo(
          a.added ?? DateTime(0),
        ),
        SongSort.artist => (a.artist ?? '~').toLowerCase().compareTo(
          (b.artist ?? '~').toLowerCase(),
        ),
      },
    );

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    return _Library(
      builder: (context, library) {
        final songs = _sorted(library);
        final player = ref.read(musicProvider.notifier);
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 24),
          itemCount: songs.length + 1,
          itemBuilder: (context, i) {
            if (i == 0) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
                child: Row(
                  children: [
                    FilledButton.icon(
                      key: const Key('music-shuffle-all'),
                      onPressed: () => player.playList(songs, shuffle: true),
                      icon: const Icon(Icons.shuffle),
                      label: const Text('Shuffle all'),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${songs.length} songs',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.muted,
                        ),
                      ),
                    ),
                    PopupMenuButton<SongSort>(
                      tooltip: 'Sort',
                      initialValue: _sort,
                      onSelected: (s) => setState(() => _sort = s),
                      icon: const Icon(Icons.sort),
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: SongSort.title,
                          child: Text('A to Z'),
                        ),
                        PopupMenuItem(
                          value: SongSort.added,
                          child: Text('Newest first'),
                        ),
                        PopupMenuItem(
                          value: SongSort.artist,
                          child: Text('By artist'),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }
            return SongTile(
              song: songs[i - 1],
              onTap: () => player.playList(songs, start: i - 1),
            );
          },
        );
      },
    );
  }
}

/// A song in a list: its cover, title and artist, highlighted while it
/// plays; ⋮ for play next, add to the queue or a playlist.
class SongTile extends ConsumerWidget {
  const SongTile({
    super.key,
    required this.song,
    required this.onTap,
    this.extra = const [],
    this.leading,
  });

  final Song song;
  final VoidCallback onTap;

  /// More menu entries: label and what it does.
  final List<(String, IconData, VoidCallback)> extra;

  /// In place of the cover (a drag handle, a track number).
  final Widget? leading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final current = ref.watch(musicProvider.select((m) => m.current?.uri));
    final playing = ref.watch(musicProvider.select((m) => m.playing));
    final on = current == song.uri;
    final detail = [
      if (song.artist != null) song.artist!,
      if (song.duration case final d?) songTime(d),
    ].join(' · ');
    return ListTile(
      key: ValueKey('song-${song.uri}'),
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      leading:
          leading ??
          Stack(
            alignment: Alignment.center,
            children: [
              SongArt(song: song, size: 46, shadow: false, radius: 8),
              if (on)
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    playing ? Icons.graphic_eq : Icons.pause,
                    color: Colors.white,
                  ),
                ),
            ],
          ),
      title: Text(
        song.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: on
            ? TextStyle(color: theme.accent, fontWeight: FontWeight.w700)
            : null,
      ),
      subtitle: detail.isEmpty
          ? null
          : Text(detail, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: IconButton(
        tooltip: 'More for ${song.title}',
        onPressed: () => showSongMenu(context, ref, song, extra: extra),
        icon: Icon(Icons.more_vert, color: theme.muted),
      ),
    );
  }
}

Future<void> showSongMenu(
  BuildContext context,
  WidgetRef ref,
  Song song, {
  List<(String, IconData, VoidCallback)> extra = const [],
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final player = ref.read(musicProvider.notifier);
  await showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: SongArt(song: song, size: 48, shadow: false),
              title: Text(song.title, maxLines: 2),
              subtitle: song.subtitle.isEmpty ? null : Text(song.subtitle),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.playlist_play),
              title: const Text('Play next'),
              onTap: () async {
                Navigator.pop(sheet);
                await player.playNext(song);
                messenger.showSnackBar(
                  SnackBar(content: Text('${song.title} plays next')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.queue_music),
              title: const Text('Add to queue'),
              onTap: () async {
                Navigator.pop(sheet);
                final n = await player.addToQueue([song]);
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(
                      n == 0 ? 'Already in the queue' : 'Added to the queue',
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.playlist_add),
              title: const Text('Add to playlist'),
              onTap: () {
                Navigator.pop(sheet);
                addToPlaylist(context, ref, [song]);
              },
            ),
            for (final (label, icon, action) in extra)
              ListTile(
                leading: Icon(icon),
                title: Text(label),
                onTap: () {
                  Navigator.pop(sheet);
                  action();
                },
              ),
          ],
        ),
      ),
    ),
  );
}

/// Picks a playlist (or makes one) and adds [songs] to it.
Future<void> addToPlaylist(
  BuildContext context,
  WidgetRef ref,
  List<Song> songs,
) async {
  if (songs.isEmpty) return;
  final messenger = ScaffoldMessenger.of(context);
  final db = ref.read(dbProvider);
  final lists = await db.watchPlaylists().first;
  if (!context.mounted) return;
  final picked = await showModalBottomSheet<int>(
    context: context,
    useRootNavigator: true,
    showDragHandle: true,
    builder: (sheet) => SafeArea(
      child: Material(
        type: MaterialType.transparency,
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(
                'Add to playlist',
                style: Theme.of(sheet).textTheme.titleLarge,
              ),
            ),
            ListTile(
              key: const Key('playlist-new'),
              leading: const Icon(Icons.add),
              title: const Text('New playlist'),
              onTap: () => Navigator.pop(sheet, -1),
            ),
            for (final l in lists)
              ListTile(
                leading: const Icon(Icons.queue_music),
                title: Text(l.name),
                onTap: () => Navigator.pop(sheet, l.id),
              ),
          ],
        ),
      ),
    ),
  );
  if (picked == null || !context.mounted) return;
  var id = picked;
  var name = lists.where((l) => l.id == picked).firstOrNull?.name;
  if (picked == -1) {
    name = await promptText(
      context,
      title: 'New playlist',
      hint: 'Leg day, Long run…',
      maxLength: 60,
      action: 'Create',
    );
    if (name == null || name.trim().isEmpty) return;
    id = await db.createPlaylist(name);
  }
  final added = await db.addToPlaylist(id, [
    for (final s in songs) (uri: s.uri, title: s.title, artist: s.artist),
  ]);
  messenger.showSnackBar(
    SnackBar(
      content: Text(
        added == 0
            ? 'Already in ${name ?? 'the playlist'}'
            : 'Added ${added == 1 ? 'a song' : '$added songs'} to ${name ?? 'the playlist'}',
      ),
    ),
  );
}

// ── Albums, artists, folders ──────────────────────────────────────────────

class _AlbumsTab extends ConsumerWidget {
  const _AlbumsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) => _Library(
    icon: Icons.album,
    builder: (context, library) {
      final albums = albumsOf(library);
      final theme = Theme.of(context);
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.78,
        ),
        itemCount: albums.length,
        itemBuilder: (context, i) {
          final a = albums[i];
          return InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => openSongList(context, a, cover: a.songs.first),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LayoutBuilder(
                  builder: (_, c) =>
                      SongArt(song: a.songs.first, size: c.maxWidth),
                ),
                const SizedBox(height: 8),
                Text(
                  a.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  a.detail ?? '${a.songs.length} songs',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

class _ArtistsTab extends ConsumerWidget {
  const _ArtistsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) => _Library(
    icon: Icons.person,
    builder: (context, library) {
      final artists = artistsOf(library);
      final theme = Theme.of(context);
      return ListView.builder(
        itemCount: artists.length,
        itemBuilder: (context, i) {
          final a = artists[i];
          final albums = albumsOf(a.songs).length;
          return ListTile(
            leading: CircleAvatar(
              radius: 24,
              backgroundColor: theme.accent.withValues(alpha: 0.15),
              child: Text(
                a.name.characters.first.toUpperCase(),
                style: TextStyle(
                  color: theme.accent,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ),
            title: Text(a.name),
            subtitle: Text(
              '${a.songs.length} ${a.songs.length == 1 ? 'song' : 'songs'}'
              ' · $albums ${albums == 1 ? 'album' : 'albums'}',
            ),
            onTap: () => openSongList(context, a, cover: a.songs.first),
          );
        },
      );
    },
  );
}

class _FoldersTab extends ConsumerWidget {
  const _FoldersTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) => _Library(
    icon: Icons.folder,
    builder: (context, library) {
      final folders = foldersOf(library);
      return ListView.builder(
        itemCount: folders.length,
        itemBuilder: (context, i) {
          final f = folders[i];
          return ListTile(
            leading: const Icon(Icons.folder_outlined, size: 32),
            title: Text(f.name),
            subtitle: Text('${f.songs.length} songs'),
            onTap: () => openSongList(context, f),
          );
        },
      );
    },
  );
}

Future<void> openSongList(
  BuildContext context,
  SongGroup group, {
  Song? cover,
}) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (_) => SongListScreen(group: group, cover: cover),
  ),
);

/// An album, artist or folder: a big cover, play and shuffle, the songs.
class SongListScreen extends ConsumerWidget {
  const SongListScreen({super.key, required this.group, this.cover});

  final SongGroup group;
  final Song? cover;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final songs = group.songs;
    final player = ref.read(musicProvider.notifier);
    final total = songs.fold<int>(0, (t, s) => t + (s.durationMs ?? 0));
    return Scaffold(
      bottomNavigationBar: const MusicMiniBar(),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(pinned: true, title: Text(group.name)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Row(
                children: [
                  SongArt(song: cover, size: 128),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        if (group.detail != null)
                          Text(
                            group.detail!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.muted,
                            ),
                          ),
                        const SizedBox(height: 4),
                        Text(
                          '${songs.length} songs'
                          '${total > 0 ? ' · ${Duration(milliseconds: total).inMinutes} min' : ''}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _PlayRow(
              onPlay: () => player.playList(songs, shuffle: false),
              onShuffle: () => player.playList(songs, shuffle: true),
              onSave: () => addToPlaylist(context, ref, songs),
            ),
          ),
          SliverList.builder(
            itemCount: songs.length,
            itemBuilder: (context, i) => SongTile(
              song: songs[i],
              onTap: () => player.playList(songs, start: i),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class _PlayRow extends StatelessWidget {
  const _PlayRow({required this.onPlay, required this.onShuffle, this.onSave});

  final VoidCallback onPlay;
  final VoidCallback onShuffle;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
    child: Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            key: const Key('list-play'),
            onPressed: onPlay,
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Play'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton.tonalIcon(
            key: const Key('list-shuffle'),
            onPressed: onShuffle,
            icon: const Icon(Icons.shuffle),
            label: const Text('Shuffle'),
          ),
        ),
        if (onSave != null)
          IconButton(
            tooltip: 'Add all to a playlist',
            onPressed: onSave,
            icon: const Icon(Icons.playlist_add),
          ),
      ],
    ),
  );
}

// ── Playlists ─────────────────────────────────────────────────────────────

Future<void> newPlaylist(BuildContext context, WidgetRef ref) async {
  final name = await promptText(
    context,
    title: 'New playlist',
    hint: 'Leg day, Long run…',
    maxLength: 60,
    action: 'Create',
  );
  if (name == null || name.trim().isEmpty) return;
  await ref.read(dbProvider).createPlaylist(name);
}

class _PlaylistsTab extends ConsumerWidget {
  const _PlaylistsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final lists = ref.watch(playlistsProvider).valueOrNull ?? const [];
    final counts = ref.watch(playlistCountsProvider).valueOrNull ?? const {};
    final queue = ref.watch(musicProvider.select((m) => m.songs));
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        ListTile(
          key: const Key('playlists-new'),
          leading: CircleAvatar(
            radius: 24,
            backgroundColor: theme.accent,
            foregroundColor: theme.onAccent,
            child: const Icon(Icons.add),
          ),
          title: const Text('New playlist'),
          onTap: () => newPlaylist(context, ref),
        ),
        if (queue.isNotEmpty)
          ListTile(
            leading: const CircleAvatar(
              radius: 24,
              child: Icon(Icons.queue_music),
            ),
            title: const Text('Save the queue as a playlist'),
            subtitle: Text('${queue.length} songs'),
            onTap: () => addToPlaylist(context, ref, queue),
          ),
        if (lists.isEmpty)
          Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'Make a playlist for each kind of session: warm up, heavy '
              'sets, a long ride. Add songs with ⋮ on any song.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
            ),
          ),
        for (final l in lists)
          ListTile(
            key: ValueKey('playlist-${l.id}'),
            leading: CircleAvatar(
              radius: 24,
              backgroundColor: theme.accent.withValues(alpha: 0.15),
              child: Icon(Icons.queue_music, color: theme.accent),
            ),
            title: Text(l.name),
            subtitle: Text('${counts[l.id] ?? 0} songs'),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => PlaylistScreen(playlistId: l.id),
              ),
            ),
          ),
      ],
    );
  }
}

/// One playlist: play it, reorder it, take songs out, rename, delete.
class PlaylistScreen extends ConsumerWidget {
  const PlaylistScreen({super.key, required this.playlistId});

  final int playlistId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final db = ref.read(dbProvider);
    final list = ref
        .watch(playlistsProvider)
        .valueOrNull
        ?.where((l) => l.id == playlistId)
        .firstOrNull;
    final rows =
        ref.watch(playlistSongsProvider(playlistId)).valueOrNull ?? const [];
    final library = ref.watch(musicLibraryProvider).valueOrNull ?? const [];
    final songs = playlistAsSongs(rows, library);
    final player = ref.read(musicProvider.notifier);

    Future<void> remove(PlaylistSongRow row) async {
      final messenger = ScaffoldMessenger.of(context);
      await db.removeFromPlaylist(row.id);
      showUndo(
        messenger,
        'Removed ${row.title}',
        () => db.restorePlaylistSong(row),
      );
    }

    return Scaffold(
      bottomNavigationBar: const MusicMiniBar(),
      appBar: AppBar(
        title: Text(list?.name ?? 'Playlist'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (v) async {
              final messenger = ScaffoldMessenger.of(context);
              final navigator = Navigator.of(context);
              if (v == 'rename') {
                final name = await promptText(
                  context,
                  title: 'Rename playlist',
                  initial: list?.name ?? '',
                  maxLength: 60,
                );
                if (name != null && name.trim().isNotEmpty) {
                  await db.renamePlaylist(playlistId, name);
                }
              } else if (v == 'delete') {
                final yes = await confirm(
                  context,
                  title: 'Delete ${list?.name ?? 'playlist'}?',
                  message: 'The songs stay on your phone.',
                  action: 'Delete',
                  destructive: true,
                );
                if (!yes) return;
                final undo = await db.deletePlaylist(playlistId);
                navigator.pop();
                showUndo(
                  messenger,
                  'Deleted ${list?.name ?? 'playlist'}',
                  undo,
                );
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'rename', child: Text('Rename')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
      body: songs.isEmpty
          ? ListView(
              children: const [
                EmptyHint(
                  icon: Icons.queue_music,
                  message:
                      'No songs yet. On any song, tap ⋮ then Add to playlist.',
                ),
              ],
            )
          : Column(
              children: [
                const SizedBox(height: 8),
                _PlayRow(
                  onPlay: () => player.playList(songs, shuffle: false),
                  onShuffle: () => player.playList(songs, shuffle: true),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    'Hold ≡ and drag to change the order. Swipe a song away '
                    'to take it out.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.muted,
                    ),
                  ),
                ),
                Expanded(
                  child: ReorderableListView.builder(
                    buildDefaultDragHandles: false,
                    itemCount: rows.length,
                    // ignore: deprecated_member_use
                    onReorder: (from, to) {
                      HapticFeedback.selectionClick();
                      final ids = [for (final r in rows) r.id];
                      if (to > from) to--;
                      ids.insert(to, ids.removeAt(from));
                      db.reorderPlaylist(playlistId, ids);
                    },
                    itemBuilder: (context, i) => Dismissible(
                      key: ValueKey('pl-${rows[i].id}'),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 24),
                        color: theme.colorScheme.errorContainer,
                        child: const Icon(Icons.delete_outline),
                      ),
                      onDismissed: (_) => remove(rows[i]),
                      child: SongTile(
                        song: songs[i],
                        leading: ReorderableDragStartListener(
                          index: i,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Icon(Icons.drag_handle, color: theme.muted),
                          ),
                        ),
                        onTap: () => player.playList(songs, start: i),
                        extra: [
                          (
                            'Remove from playlist',
                            Icons.remove_circle_outline,
                            () => remove(rows[i]),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

// ── Other apps ────────────────────────────────────────────────────────────

class _AppsTab extends ConsumerWidget {
  const _AppsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final bridge = ref.read(musicBridgeProvider);
    final apps = ref.watch(installedMusicAppsProvider).valueOrNull ?? const [];
    final small = theme.textTheme.bodySmall?.copyWith(color: theme.muted);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Music in another app', style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          'Playing Spotify, YouTube Music or any app? Skip and pause it from '
          'here, without leaving your workout.',
          style: small,
        ),
        const SizedBox(height: 12),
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
        const SizedBox(height: 24),
        Text('Open an app', style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(
          'Start your playlist there, then come back to your workout.',
          style: small,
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
      ],
    );
  }
}

// ── Search ────────────────────────────────────────────────────────────────

class _SongSearch extends SearchDelegate<void> {
  _SongSearch(this.library, this.ref)
    : super(searchFieldLabel: 'Songs, artists, albums');

  final List<Song> library;
  final WidgetRef ref;

  @override
  List<Widget> buildActions(BuildContext context) => [
    if (query.isNotEmpty)
      IconButton(
        tooltip: 'Clear',
        onPressed: () => query = '',
        icon: const Icon(Icons.clear),
      ),
  ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
    tooltip: 'Back',
    onPressed: () => close(context, null),
    icon: const BackButtonIcon(),
  );

  @override
  Widget buildResults(BuildContext context) => _results(context);

  @override
  Widget buildSuggestions(BuildContext context) => _results(context);

  Widget _results(BuildContext context) {
    final q = query.trim().toLowerCase();
    final queue = ref.read(musicProvider).songs;
    final pool = {
      for (final s in [...library, ...queue]) s.uri: s,
    }.values.toList();
    final found = q.isEmpty
        ? const <Song>[]
        : [
            for (final s in pool)
              if ('${s.title} ${s.artist ?? ''} ${s.album ?? ''}'
                  .toLowerCase()
                  .contains(q))
                s,
          ];
    if (q.isNotEmpty && found.isEmpty) {
      return const EmptyHint(icon: Icons.search_off, message: 'Nothing found');
    }
    return ListView.builder(
      itemCount: found.length,
      itemBuilder: (context, i) => SongTile(
        song: found[i],
        onTap: () {
          ref.read(musicProvider.notifier).playList(found, start: i);
          close(context, null);
        },
      ),
    );
  }
}
