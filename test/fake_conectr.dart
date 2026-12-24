import 'dart:convert';

import 'package:fitns/core/conectr/conectr.dart';

/// CONECTR as a test sets it up, remembering everything FITNS told it.
class FakeConectr extends Conectr {
  FakeConectr();

  /// False: closed or not installed, so nothing FITNS says gets through.
  bool here = true;

  /// Every summary handed over; null stops sharing.
  final snapshots = <String?>[];
  final answers = <({String id, String status, String? result})>[];

  /// The backups written, by file name.
  final backups = <String, String>{};
  final confirmed = <String>[];

  /// ExoMaps' trips, as the file CONECTR passes on.
  String? tripsFile;
  PendingBackup? pending;

  /// The suggestion whose Accept was tapped on CONECTR's notification.
  String? accepted;

  final _waiting = <Map<String, Object?>>[];
  void Function()? _changed;

  /// An AI app suggests something.
  void suggest(
    String id,
    String action,
    Map<String, Object?> payload, {
    String summary = 'Something to log',
    DateTime? at,
  }) {
    _waiting.add({
      'id': id,
      'action': action,
      'payload': payload,
      'summary': summary,
      'clientName': 'Claude',
      'createdAt': ?at?.toUtc().toIso8601String(),
    });
    _changed?.call();
  }

  @override
  void listen(void Function() onChanged) => _changed = onChanged;

  @override
  Future<ConectrStatus> status() async =>
      here ? ConectrStatus.ok : ConectrStatus.notInstalled;

  @override
  Future<void> open() async {}

  @override
  Future<bool> sendSnapshot(String? json) async {
    if (here) snapshots.add(json);
    return here;
  }

  @override
  Future<String?> requests() async =>
      here ? jsonEncode({'signedIn': true, 'requests': _waiting}) : null;

  @override
  Future<void> syncAi() async {}

  @override
  Future<bool> answer(String id, String status, {String? result}) async {
    if (!here) return false;
    answers.add((id: id, status: status, result: result));
    _waiting.removeWhere((r) => r['id'] == id);
    return true;
  }

  @override
  Future<String?> takeAccepted() async {
    final id = accepted;
    accepted = null;
    return id;
  }

  @override
  Future<String?> trips() async => here ? tripsFile : null;

  @override
  Future<bool> writeBackup(String name, String json) async {
    if (here) backups[name] = json;
    return here;
  }

  @override
  Future<PendingBackup?> pendingBackup() async => here ? pending : null;

  @override
  Future<void> confirmImport(String sha) async => confirmed.add(sha);
}

/// A trips file with one ride and one walk, by the river and through town.
String someTrips({required DateTime day}) {
  Map<String, Object?> trip(
    String id,
    String mode,
    DateTime start,
    List<double> kmh,
    double topKmh,
  ) {
    // North in steps of about 111 m.
    final track = <List<num>>[];
    var second = 0;
    for (final (i, v) in kmh.indexed) {
      track.add([18.5 + i * 0.001, 73.8, v, second]);
      second += (111.32 / (v / 3.6)).round();
    }
    return {
      'id': id,
      'mode': mode,
      'start': start.millisecondsSinceEpoch,
      'end': start.add(Duration(seconds: second)).millisecondsSinceEpoch,
      'distance_m': (kmh.length - 1) * 111.32,
      'moving_s': second,
      'top_kmh': topKmh,
      'track': track,
      'places': [
        {'name': 'River road', 'lat': 18.503, 'lon': 73.8},
      ],
    };
  }

  return jsonEncode({
    'format': 'exomaps-trips',
    'version': 2,
    'trips': [
      trip('ride', 'Cycle', DateTime(day.year, day.month, day.day, 7), [
        for (var i = 0; i < 40; i++) i < 12 ? 12 : 24,
      ], 31),
      trip('walk', 'Walk', DateTime(day.year, day.month, day.day - 1, 18), [
        for (var i = 0; i < 20; i++) 5,
      ], 6),
    ],
  });
}
