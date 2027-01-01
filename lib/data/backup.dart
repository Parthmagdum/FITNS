import 'dart:convert';

import 'package:drift/drift.dart';

import '../core/branding/app_info.dart';
import 'database.dart';

/// A problem with a backup file, worded for the person holding it.
class BackupException implements Exception {
  const BackupException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// A backup file that parsed and checked out, not yet restored — so the user
/// can see what's in it before it replaces anything.
class BackupPreview {
  const BackupPreview._(this._data, this.exportedAt);

  final Map<String, Object?> _data;
  final DateTime exportedAt;

  int _count(String table) => (_data[table]! as List).length;

  int get workouts => _count('workouts');
  int get routines => _count('routines');
  int get bodyEntries => _count('bodyEntries');
  int get stepDays => _count('dailySteps');

  /// Zero for a backup from before food tracking.
  int get foodLogs => (_data['foodLogs'] as List?)?.length ?? 0;
}

/// Everything in FITNS as one JSON file, and back.
///
/// Restoring replaces all data — no merging — keeping every row's id, so
/// workouts still point at their exercises and sets at their workouts.
/// The step-counter watermark is left out on purpose: it belongs to the
/// phone's own counter, and a restore usually happens on a different phone.
class BackupService {
  BackupService(this._db);

  final AppDatabase _db;

  /// Bump when an older FITNS would misread a backup — it then refuses it
  /// instead of silently dropping what it doesn't know. Older formats must
  /// stay readable.
  ///
  /// 2 (0.0.3): adds waterLogs, foods, foodLogs and the food & water
  /// settings.
  /// 3 (0.0.4): adds hourlySteps.
  /// 4 (0.0.6): adds places, programs and programDays, and the training
  /// settings.
  /// 5 (0.0.7): adds each workout exercise's time, and the goal & plan
  /// settings.
  /// 6 (0.0.8): adds sleepLogs, cycleStarts, reps in reserve on sets, and
  /// the reminder and cycle settings.
  /// 7 (0.1.2): adds the exact weights owned at each place.
  /// 8 (0.1.11): adds bikeRides.
  /// 9 (0.1.22): adds activities.
  /// 10 (1.2.0): adds trips.
  /// 11 (1.3.0): adds fasts, repeatFoods and supersets.
  /// 12 (1.3.0-beta.2): adds foodUnits; fibre, sugar and sodium on foods,
  /// logs and repeating foods; heart rate on workouts and rides; the
  /// energy unit. Playlists stay on the phone, like the songs.
  static const formatVersion = 12;

  static String fileName(DateTime now) =>
      'fitns-backup-${now.year}-${_two(now.month)}-${_two(now.day)}.json';

  static String _two(int n) => n.toString().padLeft(2, '0');

  Future<String> export({DateTime? now}) async {
    final db = _db;
    Future<List<Map<String, Object?>>> all<T extends DataClass>(
      TableInfo<Table, T> table,
    ) async => [for (final row in await db.select(table).get()) row.toJson()];

    final data = <String, Object?>{
      'app': AppInfo.name,
      'formatVersion': formatVersion,
      'appVersion': AppInfo.version,
      'schemaVersion': db.schemaVersion,
      'exportedAt': (now ?? DateTime.now()).toUtc().toIso8601String(),
      // Imported songs are links to files on this phone: useless anywhere
      // else, so a restore keeps the phone's own.
      'settings': (await db.getSettings()).toJson()..remove('musicTracks'),
      'exercises': await all(db.exercises),
      'routines': await all(db.routines),
      'routineExercises': await all(db.routineExercises),
      'workouts': await all(db.workouts),
      'workoutExercises': await all(db.workoutExercises),
      'workoutSets': await all(db.workoutSets),
      'bodyEntries': await all(db.bodyEntries),
      'dailySteps': await all(db.dailySteps),
      'hourlySteps': await all(db.hourlySteps),
      'waterLogs': await all(db.waterLogs),
      'foods': await all(db.foods),
      'foodLogs': await all(db.foodLogs),
      'places': await all(db.places),
      'programs': await all(db.programs),
      'programDays': await all(db.programDays),
      'sleepLogs': await all(db.sleepLogs),
      'cycleStarts': await all(db.cycleStarts),
      'bikeRides': await all(db.bikeRides),
      'activities': await all(db.activities),
      'trips': await all(db.trips),
      'fasts': await all(db.fasts),
      'repeatFoods': await all(db.repeatFoods),
      'foodUnits': await all(db.foodUnits),
    };
    return const JsonEncoder.withIndent(' ').convert(data);
  }

  /// In every format since 1.
  static const _tables = [
    'exercises',
    'routines',
    'routineExercises',
    'workouts',
    'workoutExercises',
    'workoutSets',
    'bodyEntries',
    'dailySteps',
  ];

  /// Added in format 2 or later; an older backup simply has none.
  static const _laterTables = [
    'waterLogs',
    'foods',
    'foodLogs',
    'hourlySteps',
    'places',
    'programs',
    'programDays',
    'sleepLogs',
    'cycleStarts',
    'bikeRides',
    'activities',
    'trips',
    'fasts',
    'repeatFoods',
    'foodUnits',
  ];

  /// Checks [text] is a FITNS backup this version can read.
  BackupPreview parse(String text) {
    final Object? decoded;
    try {
      decoded = jsonDecode(text);
    } on FormatException {
      throw const BackupException("This file isn't a FITNS backup.");
    }
    if (decoded is! Map<String, Object?> || decoded['app'] != AppInfo.name) {
      throw const BackupException("This file isn't a FITNS backup.");
    }
    final Map<String, Object?> data = decoded;
    final version = data['formatVersion'];
    if (version is! int) {
      throw const BackupException("This file isn't a FITNS backup.");
    }
    if (version > formatVersion) {
      throw const BackupException(
        'This backup was made by a newer FITNS. Update the app, then restore '
        'it.',
      );
    }
    final exportedAt = DateTime.tryParse('${data['exportedAt']}');
    if (data['settings'] is! Map ||
        exportedAt == null ||
        _tables.any((t) => data[t] is! List) ||
        _laterTables.any((t) => data[t] != null && data[t] is! List)) {
      throw const BackupException('This backup is incomplete or damaged.');
    }
    return BackupPreview._(data, exportedAt.toLocal());
  }

  /// Replaces everything with [backup], in one transaction: if any row is
  /// bad, nothing changes.
  Future<void> restore(BackupPreview backup) async {
    final db = _db;
    final data = backup._data;
    // A row from before a column was added gets that column's default, as
    // an app update would have given it.
    List<Map<String, Object?>> rows(String name, TableInfo table) {
      final added = {
        for (final c in table.$columns)
          if (c.defaultValue case Constant(:final value?))
            _jsonName(c.name): value,
      };
      return [
        for (final row in (data[name] ?? const []) as List)
          {...added, ...row as Map<String, Object?>},
      ];
    }

    try {
      await db.transaction(() async {
        // Settings an older backup doesn't know about keep this phone's
        // values, rather than failing the restore.
        final mine = (await db.getSettings()).toJson();
        final theirs = data['settings']! as Map<String, Object?>;
        final settings = {
          ...mine,
          ...theirs,
          // What goes through CONECTR is agreed to on each phone, so a
          // backup never switches it on.
          for (final key in const [
            'conectrAi',
            'conectrBackup',
            'conectrTrips',
            // This phone's own: its Bluetooth strap, and nights still being
            // pieced together.
            'heartRateDevice',
            'heartRateName',
            'sleepPending',
          ])
            key: mine[key],
          // Suggestions answered on either phone stay answered.
          'aiAnswers': _merged(theirs['aiAnswers'], mine['aiAnswers']),
        };
        // Children before parents, for the foreign keys.
        for (final table in <TableInfo>[
          db.foodUnits,
          db.repeatFoods,
          db.fasts,
          db.foodLogs,
          db.foods,
          db.waterLogs,
          db.workoutSets,
          db.workoutExercises,
          db.workouts,
          db.programDays,
          db.programs,
          db.routineExercises,
          db.routines,
          db.places,
          db.sleepLogs,
          db.cycleStarts,
          db.bikeRides,
          db.activities,
          db.trips,
          // Photos aren't in backups — their files stay on the old phone —
          // so rows pointing at them go too.
          db.progressPhotos,
          db.bodyEntries,
          db.dailySteps,
          db.hourlySteps,
          db.stepWatermarks,
          db.exercises,
          db.settings,
        ]) {
          await db.delete(table).go();
        }
        // Parents before children.
        await db.into(db.settings).insert(SettingRow.fromJson(settings));
        await db.batch((b) {
          b.insertAll(
            db.exercises,
            rows('exercises', db.exercises).map(ExerciseRow.fromJson),
          );
          b.insertAll(
            db.routines,
            rows('routines', db.routines).map(RoutineRow.fromJson),
          );
          b.insertAll(
            db.routineExercises,
            rows(
              'routineExercises',
              db.routineExercises,
            ).map(RoutineExerciseRow.fromJson),
          );
          b.insertAll(
            db.programs,
            rows('programs', db.programs).map(ProgramRow.fromJson),
          );
          b.insertAll(
            db.programDays,
            rows('programDays', db.programDays).map(ProgramDayRow.fromJson),
          );
          b.insertAll(
            db.places,
            rows('places', db.places).map(PlaceRow.fromJson),
          );
          b.insertAll(
            db.sleepLogs,
            rows('sleepLogs', db.sleepLogs).map(SleepLogRow.fromJson),
          );
          b.insertAll(
            db.cycleStarts,
            rows('cycleStarts', db.cycleStarts).map(CycleStartRow.fromJson),
          );
          b.insertAll(
            db.workouts,
            rows('workouts', db.workouts).map(WorkoutRow.fromJson),
          );
          b.insertAll(
            db.workoutExercises,
            rows(
              'workoutExercises',
              db.workoutExercises,
            ).map(WorkoutExerciseRow.fromJson),
          );
          b.insertAll(
            db.workoutSets,
            rows('workoutSets', db.workoutSets).map(WorkoutSetRow.fromJson),
          );
          b.insertAll(
            db.bodyEntries,
            rows('bodyEntries', db.bodyEntries).map(BodyEntryRow.fromJson),
          );
          b.insertAll(
            db.dailySteps,
            rows('dailySteps', db.dailySteps).map(DailyStepRow.fromJson),
          );
          b.insertAll(
            db.hourlySteps,
            rows('hourlySteps', db.hourlySteps).map(HourlyStepRow.fromJson),
          );
          b.insertAll(
            db.waterLogs,
            rows('waterLogs', db.waterLogs).map(WaterLogRow.fromJson),
          );
          b.insertAll(db.foods, rows('foods', db.foods).map(FoodRow.fromJson));
          b.insertAll(
            db.foodLogs,
            rows('foodLogs', db.foodLogs).map(FoodLogRow.fromJson),
          );
          b.insertAll(
            db.bikeRides,
            rows('bikeRides', db.bikeRides).map(BikeRideRow.fromJson),
          );
          b.insertAll(
            db.activities,
            rows('activities', db.activities).map(ActivityRow.fromJson),
          );
          b.insertAll(db.trips, rows('trips', db.trips).map(TripRow.fromJson));
          b.insertAll(db.fasts, rows('fasts', db.fasts).map(FastRow.fromJson));
          b.insertAll(
            db.repeatFoods,
            rows('repeatFoods', db.repeatFoods).map(RepeatFoodRow.fromJson),
          );
          b.insertAll(
            db.foodUnits,
            rows('foodUnits', db.foodUnits).map(FoodUnitRow.fromJson),
          );
        });
        // A backup from an older FITNS lacks any built-ins added since.
        await db.seedExerciseLibrary();
        // …and places, which came in 0.0.6.
        if (data['places'] == null) await db.seedPlaces();
      });
    } on BackupException {
      rethrow;
    } catch (_) {
      throw const BackupException(
        'This backup is damaged — nothing was changed.',
      );
    }
  }
}

/// What a column is called in a backup: `timed_seconds` is `timedSeconds`.
String _jsonName(String column) =>
    column.replaceAllMapped(RegExp('_([a-z])'), (m) => m[1]!.toUpperCase());

/// Two JSON maps as one; [b] wins, and anything unreadable counts as empty.
String _merged(Object? a, Object? b) {
  Map<String, Object?> read(Object? v) {
    try {
      final json = v is String ? jsonDecode(v) : null;
      return json is Map<String, Object?> ? json : const {};
    } on FormatException {
      return const {};
    }
  }

  return jsonEncode({...read(a), ...read(b)});
}
