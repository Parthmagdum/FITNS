import 'dart:convert';
import 'dart:isolate';

import 'package:drift/drift.dart' show Value;

import '../../data/backup.dart';
import '../../data/database.dart';
import 'conectr.dart';
import 'fitns_ai.dart';
import 'trips.dart';

/// A trips file longer than this is read away from the screen's own thread.
const _longFile = 200 * 1000;

Future<List<TripRow>> _readTrips(String file) async => file.length < _longFile
    ? parseTrips(file)
    : await Isolate.run(() => parseTrips(file));

/// FITNS's side of CONECTR: each part does nothing until its switch in
/// Settings → CONECTR is on.
class ConectrSync {
  ConectrSync(this.db, this.conectr);

  final AppDatabase db;
  final Conectr conectr;

  /// What was last handed over, so nothing goes twice for no change.
  String? _sentSnapshot;
  String? _savedBackup;

  /// The trips file read last, by its size and hash, and how many trips
  /// FITNS had after it.
  (int, int, int)? _tripsRead;

  /// Hands over a fresh summary and asks for new suggestions. Returns the
  /// ones still waiting for an answer.
  Future<List<AiSuggestion>> ai({DateTime? now}) async {
    if (!(await db.getSettings()).conectrAi) return const [];
    final at = now ?? DateTime.now();
    final text = await buildFitnsSnapshot(db, now: at);
    final same = _withoutTime(text, 'updatedAt');
    if (same != _sentSnapshot && text.length <= maxSnapshotLength) {
      if (await conectr.sendSnapshot(text)) _sentSnapshot = same;
    }
    await conectr.syncAi();
    return suggestions();
  }

  /// What waits in CONECTR now. One answered while CONECTR was away gets
  /// its answer again, and isn't shown twice.
  Future<List<AiSuggestion>> suggestions() async {
    final settings = await db.getSettings();
    if (!settings.conectrAi) return const [];
    final answers = _answers(settings);
    final waiting = <AiSuggestion>[];
    for (final s in parseSuggestions(await conectr.requests())) {
      final said = answers[s.id];
      if (said == null) {
        waiting.add(s);
      } else {
        await conectr.answer(s.id, said);
      }
    }
    return waiting;
  }

  /// Logs [change] and remembers [s] was answered, together: a suggestion
  /// is never logged twice. Null if it had been answered already.
  Future<Future<void> Function()?> accept(
    AiSuggestion s,
    AiChange change, {
    required int Function(ActivityKind kind, int minutes) estimateKcal,
    DateTime? now,
  }) async {
    final undo = await db.transaction(() async {
      if (!await _remember(s.id, 'applied')) return null;
      return applyChange(
        db,
        change,
        now: now ?? DateTime.now(),
        estimateKcal: estimateKcal,
      );
    });
    if (undo != null) await conectr.answer(s.id, 'applied');
    return undo;
  }

  Future<void> reject(AiSuggestion s) => _refuse(s, 'rejected');

  /// Tells the AI app why it couldn't be done, so it can do better.
  Future<void> fail(AiSuggestion s, String reason) =>
      _refuse(s, 'failed', result: jsonEncode({'error': reason}));

  Future<void> _refuse(AiSuggestion s, String status, {String? result}) async {
    if (await _remember(s.id, status)) {
      await conectr.answer(s.id, status, result: result);
    }
  }

  Map<String, String> _answers(SettingRow settings) {
    try {
      final json = jsonDecode(settings.aiAnswers);
      return {
        if (json is Map)
          for (final MapEntry(:key, :value) in json.entries) '$key': '$value',
      };
    } on FormatException {
      return {};
    }
  }

  Future<bool> _remember(String id, String status) async {
    final answers = _answers(await db.getSettings());
    if (answers.containsKey(id)) return false;
    answers[id] = status;
    final latest = answers.entries.skip(
      answers.length > 100 ? answers.length - 100 : 0,
    );
    await db.updateSettings(
      SettingsCompanion(aiAnswers: Value(jsonEncode(Map.fromEntries(latest)))),
    );
    return true;
  }

  /// Stops sharing: CONECTR deletes its copies, on the phone and online.
  /// False if it couldn't be told.
  Future<bool> stopAi() {
    _sentSnapshot = null;
    return conectr.sendSnapshot(null);
  }

  /// Brings new walks and rides over from ExoMaps, and returns them. The
  /// file always holds all of them, so the same one isn't read again —
  /// unless trips went missing here since.
  Future<List<TripRow>> trips() async {
    if (!(await db.getSettings()).conectrTrips) return const [];
    final file = await conectr.trips();
    if (file == null) return const [];
    final size = file.length, hash = file.hashCode;
    if ((size, hash, await db.countTrips()) == _tripsRead) return const [];
    final fresh = await db.saveTrips(await _readTrips(file));
    _tripsRead = (size, hash, await db.countTrips());
    return fresh;
  }

  /// Writes today's backup where CONECTR finds it, if anything changed.
  /// Null when there was nothing to do.
  Future<bool?> backup(BackupService service, {DateTime? now}) async {
    if (!(await db.getSettings()).conectrBackup) return null;
    final at = now ?? DateTime.now();
    final json = await service.export(now: at);
    final same = conectrBackupName(at) + _withoutTime(json, 'exportedAt');
    if (same == _savedBackup) return null;
    final ok = await conectr.writeBackup(conectrBackupName(at), json);
    if (ok) _savedBackup = same;
    return ok;
  }

  Future<PendingBackup?> pendingBackup() async =>
      (await db.getSettings()).conectrBackup ? conectr.pendingBackup() : null;

  static String _withoutTime(String json, String key) =>
      json.replaceFirst(RegExp('"$key":("[^"]*"|\\d+),?'), '');
}
