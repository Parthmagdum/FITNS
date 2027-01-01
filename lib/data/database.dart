import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../core/dates.dart';
import '../core/plan/plan.dart';
import '../core/plan/training.dart';
import '../core/steps/step_math.dart';
import '../core/training/supersets.dart';
import '../core/training/swaps.dart';
import '../core/units.dart';
import 'food_library.dart';
import 'food_micros.dart';
import 'seed_exercises.dart';
import 'seed_routines.dart';
import 'tables.dart';

export 'tables.dart';

part 'database.g.dart';

/// Puts back what a delete took (see the `...Undoable` deletes).
typedef UndoDelete = Future<void> Function();

// ─── Read models ────────────────────────────────────────────────────────────

typedef RoutineItem = ({RoutineExerciseRow item, ExerciseRow exercise});

class RoutineDetail {
  const RoutineDetail(this.routine, this.items);

  final RoutineRow routine;
  final List<RoutineItem> items;
}

/// One exercise line of a routine as the editor hands it over to be saved.
typedef RoutineItemInput = ({
  int exerciseId,
  int targetSets,
  int? targetReps,
  int? restSeconds,
});

class WorkoutEntry {
  const WorkoutEntry({
    required this.item,
    required this.exercise,
    required this.sets,
  });

  final WorkoutExerciseRow item;
  final ExerciseRow exercise;
  final List<WorkoutSetRow> sets;
}

class WorkoutDetail {
  const WorkoutDetail(this.workout, this.entries);

  final WorkoutRow workout;
  final List<WorkoutEntry> entries;

  Iterable<WorkoutSetRow> get doneSets =>
      entries.expand((e) => e.sets).where((s) => s.done);

  int get volumeGrams => doneSets.fold(0, (sum, s) => sum + setVolumeGrams(s));
}

/// Time spent on one exercise of a workout, its running stretch included.
Duration exerciseTime(WorkoutExerciseRow item, {DateTime? now}) {
  final since = item.timerSince;
  final running = since == null
      ? Duration.zero
      : (now ?? DateTime.now()).difference(since);
  return Duration(seconds: item.timedSeconds) +
      (running.isNegative ? Duration.zero : running);
}

/// One day of a program, with its routine (null on a rest day).
typedef ProgramDayEntry = ({ProgramDayRow day, RoutineRow? routine});

class ProgramDetail {
  const ProgramDetail(this.program, this.days);

  final ProgramRow program;
  final List<ProgramDayEntry> days;
}

typedef WorkoutSummary = ({
  WorkoutRow workout,
  int exerciseCount,
  int setCount,
  int volumeGrams,
});

/// Load × reps. Zero for a bodyweight or timed set — volume is a lifting
/// number, and pretending otherwise would make a plank outweigh a squat.
int setVolumeGrams(WorkoutSetRow s) => (s.weightGrams ?? 0) * (s.reps ?? 0);

// ─── Database ───────────────────────────────────────────────────────────────

@DriftDatabase(
  tables: [
    Settings,
    Exercises,
    Routines,
    RoutineExercises,
    Workouts,
    WorkoutExercises,
    WorkoutSets,
    BodyEntries,
    StepWatermarks,
    DailySteps,
    HourlySteps,
    WaterLogs,
    Foods,
    FoodLogs,
    Places,
    Programs,
    ProgramDays,
    SleepLogs,
    CycleStarts,
    ProgressPhotos,
    BikeRides,
    Activities,
    Moments,
    Trips,
    Fasts,
    RepeatFoods,
    FoodUnits,
    Playlists,
    PlaylistSongs,
  ],
)
class AppDatabase extends _$AppDatabase {
  // `fitns` is the SQLite filename — a persistence key, not branding. Renaming
  // it later would point the app at a fresh, empty database.
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'fitns'));

  @override
  int get schemaVersion => 28;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await seedPlaces();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.addColumn(settings, settings.allDaySteps);
      if (from < 3) await m.addColumn(exercises, exercises.icon);
      if (from < 4) {
        for (final column in [
          settings.waterGoalMl,
          settings.waterPresetsMl,
          settings.calorieGoal,
          settings.proteinGoalG,
          settings.carbsGoalG,
          settings.fatGoalG,
          settings.birthYear,
          settings.sex,
          settings.activityLevel,
        ]) {
          await m.addColumn(settings, column);
        }
        await m.createTable(waterLogs);
        await m.createTable(foods);
        await m.createTable(foodLogs);
        await m.createIndex(foodLogsDay);
      }
      if (from < 5) await m.createTable(hourlySteps);
      if (from < 6) {
        for (final index in _v6Indexes) {
          await m.createIndex(index);
        }
      }
      if (from < 7) {
        await m.addColumn(exercises, exercises.highImpact);
        await m.addColumn(settings, settings.activePlaceId);
        await m.addColumn(settings, settings.lowImpactOnly);
        await m.createTable(places);
        await m.createTable(programs);
        await m.createTable(programDays);
        await m.createIndex(programDaysProgram);
        await m.addColumn(workouts, workouts.programDayId);
        await m.addColumn(workouts, workouts.inSetup);
        await m.addColumn(workoutExercises, workoutExercises.swappedFromId);
        await seedPlaces();
      }
      if (from < 8) {
        await m.addColumn(workoutExercises, workoutExercises.timedSeconds);
        await m.addColumn(workoutExercises, workoutExercises.timerSince);
        for (final column in <GeneratedColumn>[
          settings.weightGoal,
          settings.targetWeightGrams,
          settings.weeklyChangeGrams,
          settings.goalStartWeightGrams,
          settings.goalSetAt,
          settings.trainingDaysPerWeek,
          settings.dietType,
        ]) {
          await m.addColumn(settings, column);
        }
      }
      if (from < 9) {
        await m.addColumn(workoutSets, workoutSets.rir);
        await m.addColumn(settings, settings.lastCheckInAt);
        for (final column in <GeneratedColumn>[
          settings.workoutReminderMinute,
          settings.workoutReminderDays,
          settings.waterReminders,
          settings.weighInReminderMinute,
          settings.weighInReminderWeekday,
        ]) {
          await m.addColumn(settings, column);
        }
        await m.createTable(sleepLogs);
        await m.createTable(cycleStarts);
        await m.createTable(progressPhotos);
        // Created whole (barcode included) by the v4 step on older files.
        if (from >= 4) await m.addColumn(foods, foods.barcode);
        await m.addColumn(settings, settings.cycleTracking);
        await m.addColumn(settings, settings.healthConnect);
        await m.createIndex(sleepLogsWoke);
      }
      // Created whole (weights included) by the v7 step on older files.
      if (from < 10 && from >= 7) await m.addColumn(places, places.weights);
      if (from < 12) await m.addColumn(settings, settings.musicTracks);
      if (from < 13) {
        await m.addColumn(settings, settings.waterInNotificationBar);
      }
      if (from < 14) await m.createTable(bikeRides);
      if (from < 15) await m.addColumn(settings, settings.tipsSeen);
      if (from < 16) {
        await m.addColumn(settings, settings.swipeHintDone);
        await m.addColumn(settings, settings.holdHintDone);
      }
      if (from < 17) await m.createTable(activities);
      if (from < 18) await m.addColumn(settings, settings.navStyle);
      if (from < 19) {
        for (final column in <GeneratedColumn>[
          settings.tabBarStyle,
          settings.tabLabels,
          settings.navExtraInset,
          settings.holdShortcuts,
          settings.holdTabs,
          settings.glassBackdrop,
        ]) {
          await m.addColumn(settings, column);
        }
      }
      if (from < 20) {
        await m.addColumn(settings, settings.restRing);
        await m.addColumn(settings, settings.accentColor);
      }
      // Files before v9 got the photos table whole, pose included.
      if (from < 21 && from >= 9) {
        await m.addColumn(progressPhotos, progressPhotos.pose);
      }
      if (from < 22) await m.addColumn(settings, settings.mealReminders);
      if (from < 23) await m.addColumn(settings, settings.autoSleep);
      if (from < 24) {
        await m.addColumn(settings, settings.fontFamily);
        await m.addColumn(settings, settings.dreamBodyPath);
        // Files before v9 got the sleep table whole, auto included.
        if (from >= 9) await m.addColumn(sleepLogs, sleepLogs.auto);
      }
      if (from < 25) {
        if (from >= 14) await m.addColumn(bikeRides, bikeRides.route);
        await m.createTable(moments);
      }
      if (from < 26) {
        for (final column in <GeneratedColumn>[
          settings.conectrAi,
          settings.aiAnswers,
          settings.conectrBackup,
          settings.conectrTrips,
        ]) {
          await m.addColumn(settings, column);
        }
        // Files before v14 got the rides table whole, auto included.
        if (from >= 14) await m.addColumn(bikeRides, bikeRides.auto);
        await m.createTable(trips);
      }
      if (from < 27) {
        await m.addColumn(workoutExercises, workoutExercises.supersetGroup);
        await m.addColumn(routineExercises, routineExercises.supersetGroup);
        for (final column in <GeneratedColumn>[
          settings.fastStartedAt,
          settings.fastHours,
          settings.voiceCues,
        ]) {
          await m.addColumn(settings, column);
        }
        await m.createTable(fasts);
        await m.createTable(repeatFoods);
        // A table's indexes don't come with it.
        await m.createIndex(fastsTime);
      }
      if (from < 28) {
        for (final column in <GeneratedColumn>[
          settings.sleepPending,
          settings.energyUnit,
          settings.photoReminderMinute,
          settings.heartRateDevice,
          settings.heartRateName,
          settings.musicSound,
        ]) {
          await m.addColumn(settings, column);
        }
        // Tables made whole by an earlier step on older files already have
        // these.
        if (from >= 4) {
          await m.addColumn(foods, foods.fiberTenths);
          await m.addColumn(foods, foods.sugarTenths);
          await m.addColumn(foods, foods.sodiumMg);
          await m.addColumn(foodLogs, foodLogs.fiberTenths);
          await m.addColumn(foodLogs, foodLogs.sugarTenths);
          await m.addColumn(foodLogs, foodLogs.sodiumMg);
        }
        if (from >= 27) {
          await m.addColumn(repeatFoods, repeatFoods.fiberTenths);
          await m.addColumn(repeatFoods, repeatFoods.sugarTenths);
          await m.addColumn(repeatFoods, repeatFoods.sodiumMg);
        }
        await m.addColumn(workouts, workouts.avgHeartRate);
        await m.addColumn(workouts, workouts.maxHeartRate);
        if (from >= 14) {
          await m.addColumn(bikeRides, bikeRides.avgHeartRate);
          await m.addColumn(bikeRides, bikeRides.maxHeartRate);
        }
        await m.createTable(foodUnits);
        await m.createTable(playlists);
        await m.createTable(playlistSongs);
        await m.createIndex(foodUnitsFood);
        await m.createIndex(playlistSongsList);
      }
      if (from < 11) {
        for (final column in <GeneratedColumn>[
          settings.waterIntervalMinutes,
          settings.waterStartMinute,
          settings.waterEndMinute,
          settings.bedtimeReminderMinute,
          settings.exerciseAnimations,
          settings.setupDone,
        ]) {
          await m.addColumn(settings, column);
        }
        // Someone updating has used FITNS already: no setup guide — even
        // if they never got as far as a settings row.
        await customStatement('UPDATE settings SET setup_done = 1');
        await into(settings).insert(
          const SettingsCompanion(id: Value(1), setupDone: Value(true)),
          mode: InsertMode.insertOrIgnore,
        );
      }
      if (from < 26) {
        // Rides, activities and moments came to phones that updated without
        // their indexes. Last, when every table is there: whatever a new
        // install has and this one doesn't.
        final there = await customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'index'",
        ).map((r) => r.read<String>('name')).get();
        for (final index in allSchemaEntities.whereType<Index>()) {
          if (!there.contains(index.entityName)) await m.createIndex(index);
        }
      }
    },
    beforeOpen: (details) async {
      // SQLite leaves foreign keys off unless asked, and the cascades in
      // tables.dart (a workout taking its sets with it) depend on them.
      await customStatement('PRAGMA foreign_keys = ON');
      // On every open, not just create: an app update that adds built-in
      // exercises then needs no migration. Insert-or-ignore by key, so it
      // costs a few milliseconds and never duplicates.
      await seedExerciseLibrary();
      // Ready-made routines once only: a new install, or the update that
      // brings them (schema 8). After that they're the user's to delete.
      await seedStarterRoutines(after: details.versionBefore ?? 0);
      // Fibre, sugar and sodium came with schema 28: fill them in for the
      // built-in foods already saved and eaten.
      if (details.hadUpgrade && (details.versionBefore ?? 28) < 28) {
        await fillLibraryMicros();
      }
    },
  );

  /// Gives saved foods and food logs that came from the built-in list
  /// (same name, same calories for the amount) their fibre, sugar and
  /// sodium. Ones the user changed are left alone.
  Future<void> fillLibraryMicros() => transaction(() async {
    final library = {for (final f in foodLibrary) f.name: f};
    for (final f in await (select(
      foods,
    )..where((f) => f.fiberTenths.isNull())).get()) {
      final lib = library[f.name];
      final m = foodMicros[f.name];
      if (lib == null || m == null || (lib.kcal - f.kcal).abs() > 2) continue;
      await (update(foods)..where((x) => x.id.equals(f.id))).write(
        FoodsCompanion(
          fiberTenths: Value((m.fiber * 10).round()),
          sugarTenths: Value((m.sugar * 10).round()),
          sodiumMg: Value(m.sodiumMg),
        ),
      );
    }
    for (final l in await (select(
      foodLogs,
    )..where((l) => l.fiberTenths.isNull())).get()) {
      final lib = library[l.name];
      final m = foodMicros[l.name];
      if (lib == null || m == null) continue;
      final servings = (l.servingsHundredths ?? 100) / 100;
      if ((lib.kcal * servings - l.kcal).abs() > 2 + lib.kcal * 0.02) continue;
      await (update(foodLogs)..where((x) => x.id.equals(l.id))).write(
        FoodLogsCompanion(
          fiberTenths: Value((m.fiber * 10 * servings).round()),
          sugarTenths: Value((m.sugar * 10 * servings).round()),
          sodiumMg: Value((m.sodiumMg * servings).round()),
        ),
      );
    }
  });

  /// Adds the [starterRoutines] that came with a schema newer than [after]
  /// — all of them on a new install — unless a routine of that name exists.
  Future<void> seedStarterRoutines({int after = 0}) async {
    final ids = {
      for (final e in await (select(
        exercises,
      )..where((e) => e.seedKey.isNotNull())).get())
        e.seedKey!: e.id,
    };
    final names = {
      for (final r in await select(routines).get()) r.name.toLowerCase(),
    };
    for (final (:since, routine: r) in starterRoutines) {
      if (since <= after || names.contains(r.name.toLowerCase())) continue;
      await saveRoutine(
        name: r.name,
        items: [
          for (final i in r.items)
            if (ids[i.key] case final id?)
              (
                exerciseId: id,
                targetSets: i.sets,
                targetReps: i.reps,
                restSeconds: i.rest,
              ),
        ],
      );
    }
  }

  /// A starting set of places on a new install, the upgrade that brings
  /// them, or a restore of a backup from before them — the user renames, edits or deletes them freely after.
  Future<void> seedPlaces() => batch((b) {
    b.insertAll(places, [
      PlacesCompanion.insert(
        name: 'Gym',
        equipment: Value(
          encodeEquipment(Equipment.values.where((e) => e != Equipment.other)),
        ),
        sort: const Value(0),
      ),
      PlacesCompanion.insert(
        name: 'Home',
        equipment: Value(
          encodeEquipment(const [Equipment.dumbbell, Equipment.band]),
        ),
        sort: const Value(1),
      ),
      PlacesCompanion.insert(
        name: 'Park or hotel',
        equipment: const Value(''),
        sort: const Value(2),
      ),
    ]);
  });

  /// Added in schema v6 — see the note in tables.dart.
  List<Index> get _v6Indexes => [
    routineExercisesRoutine,
    workoutsEndedStarted,
    workoutExercisesWorkout,
    workoutExercisesExercise,
    workoutSetsItem,
    waterLogsTime,
    foodLogsFood,
  ];

  // ── Settings ───────────────────────────────────────────────────────────────

  SimpleSelectStatement<$SettingsTable, SettingRow> _settingsRow() =>
      select(settings)..where((s) => s.id.equals(1));

  /// The settings row, created with defaults the first time it's asked for.
  /// Reads before it writes: an insert notifies every settings watcher, even
  /// one that ends up ignored.
  Future<SettingRow> getSettings() async {
    final row = await _settingsRow().getSingleOrNull();
    if (row != null) return row;
    await into(settings).insert(
      const SettingsCompanion(id: Value(1)),
      mode: InsertMode.insertOrIgnore,
    );
    return _settingsRow().getSingle();
  }

  Stream<SettingRow> watchSettings() async* {
    await getSettings();
    yield* _settingsRow().watchSingle();
  }

  Future<void> updateSettings(SettingsCompanion changes) async {
    await getSettings();
    await (update(settings)..where((s) => s.id.equals(1))).write(changes);
  }

  /// Erases everything the user has logged and every setting, in one
  /// transaction, and puts back what a new install starts with: the built-in
  /// exercises, the starter routines and places. Returns the progress
  /// photos' file paths, for the caller to delete — the files live outside
  /// the database.
  ///
  /// The step-counter watermark stays: it records where the phone's own
  /// counter was, and without it the next reading would count every step
  /// since the phone booted as today's.
  Future<List<String>> deleteAllData() => transaction(() async {
    final photos = [
      for (final p in await select(progressPhotos).get()) p.path,
      for (final m in await select(moments).get()) m.path,
    ];
    // Children before parents, for the foreign keys.
    for (final table in <TableInfo>[
      moments,
      playlistSongs,
      playlists,
      foodUnits,
      repeatFoods,
      fasts,
      trips,
      bikeRides,
      activities,
      foodLogs,
      foods,
      waterLogs,
      workoutSets,
      workoutExercises,
      workouts,
      programDays,
      programs,
      routineExercises,
      routines,
      places,
      sleepLogs,
      cycleStarts,
      progressPhotos,
      bodyEntries,
      dailySteps,
      hourlySteps,
      exercises,
      settings,
    ]) {
      await delete(table).go();
    }
    await getSettings();
    await seedExerciseLibrary();
    await seedStarterRoutines();
    await seedPlaces();
    return photos;
  });

  // ── Exercises ──────────────────────────────────────────────────────────────

  /// Inserts every built-in exercise whose key isn't already present. Safe to
  /// run again on any upgrade that adds to [seedExercises].
  ///
  /// Also brings every built-in's [Exercises.highImpact] in line with
  /// [highImpactSeedKeys].
  Future<void> seedExerciseLibrary() => batch((b) {
    b.insertAll(exercises, [
      for (final e in seedExercises)
        ExercisesCompanion.insert(
          name: e.name,
          muscle: e.muscle,
          equipment: e.equipment,
          kind: e.kind,
          seedKey: Value(e.key),
          highImpact: Value(highImpactSeedKeys.contains(e.key)),
        ),
    ], mode: InsertMode.insertOrIgnore);
    b.update(
      exercises,
      const ExercisesCompanion(highImpact: Value(true)),
      where: (e) =>
          e.seedKey.isIn(highImpactSeedKeys) & e.highImpact.equals(false),
    );
    b.update(
      exercises,
      const ExercisesCompanion(highImpact: Value(false)),
      where: (e) =>
          e.seedKey.isNotNull() &
          e.seedKey.isNotIn(highImpactSeedKeys) &
          e.highImpact.equals(true),
    );
  });

  /// Archived ones too — what a swapped exercise's original is looked up in.
  Stream<List<ExerciseRow>> watchAllExercises() => select(exercises).watch();

  Stream<List<ExerciseRow>> watchExercises() =>
      (select(exercises)
            ..where((e) => e.isArchived.equals(false))
            ..orderBy([(e) => OrderingTerm.asc(e.name.lower())]))
          .watch();

  Future<int> addCustomExercise({
    required String name,
    required MuscleGroup muscle,
    required Equipment equipment,
    required ExerciseKind kind,
    ExerciseIcon? icon,
    bool highImpact = false,
  }) => into(exercises).insert(
    ExercisesCompanion.insert(
      name: name.trim(),
      muscle: muscle,
      equipment: equipment,
      kind: kind,
      icon: Value(icon),
      isCustom: const Value(true),
      highImpact: Value(highImpact),
    ),
  );

  /// Deletes an exercise nothing refers to. One that any workout or routine
  /// uses is archived instead, so history never loses a name. Returns whether
  /// it was archived.
  Future<bool> removeExercise(int id) => transaction(() async {
    final inWorkout =
        await (select(workoutExercises)
              ..where(
                (w) => w.exerciseId.equals(id) | w.swappedFromId.equals(id),
              )
              ..limit(1))
            .get();
    final inRoutine =
        await (select(routineExercises)
              ..where((r) => r.exerciseId.equals(id))
              ..limit(1))
            .get();
    if (inWorkout.isNotEmpty || inRoutine.isNotEmpty) {
      await (update(exercises)..where((e) => e.id.equals(id))).write(
        const ExercisesCompanion(isArchived: Value(true)),
      );
      return true;
    }
    await (delete(exercises)..where((e) => e.id.equals(id))).go();
    return false;
  });

  // ── Routines ───────────────────────────────────────────────────────────────

  Stream<List<RoutineDetail>> watchRoutines() {
    final query =
        select(routines).join([
          leftOuterJoin(
            routineExercises,
            routineExercises.routineId.equalsExp(routines.id),
          ),
          leftOuterJoin(
            exercises,
            exercises.id.equalsExp(routineExercises.exerciseId),
          ),
        ])..orderBy([
          OrderingTerm.asc(routines.sort),
          OrderingTerm.asc(routines.id),
          OrderingTerm.asc(routineExercises.sort),
        ]);
    return query.watch().map((rows) {
      // Map literals keep insertion order, so the query's ordering survives.
      final byId = <int, RoutineDetail>{};
      for (final row in rows) {
        final routine = row.readTable(routines);
        final detail = byId.putIfAbsent(
          routine.id,
          () => RoutineDetail(routine, []),
        );
        final item = row.readTableOrNull(routineExercises);
        final exercise = row.readTableOrNull(exercises);
        if (item != null && exercise != null) {
          detail.items.add((item: item, exercise: exercise));
        }
      }
      return byId.values.toList();
    });
  }

  Future<RoutineDetail?> routineDetail(int id) async {
    final routine = await (select(
      routines,
    )..where((r) => r.id.equals(id))).getSingleOrNull();
    if (routine == null) return null;
    final rows =
        await (select(routineExercises).join([
                innerJoin(
                  exercises,
                  exercises.id.equalsExp(routineExercises.exerciseId),
                ),
              ])
              ..where(routineExercises.routineId.equals(id))
              ..orderBy([OrderingTerm.asc(routineExercises.sort)]))
            .get();
    return RoutineDetail(routine, [
      for (final row in rows)
        (
          item: row.readTable(routineExercises),
          exercise: row.readTable(exercises),
        ),
    ]);
  }

  /// Creates a routine ([id] null) or replaces an existing one's name and
  /// exercise list. Returns the routine's id.
  Future<int> saveRoutine({
    int? id,
    required String name,
    required List<RoutineItemInput> items,
    // Each item's superset group, in the same order; missing ones are on
    // their own (see lib/core/training/supersets.dart).
    List<int?> supersets = const [],
  }) => transaction(() async {
    final int routineId;
    if (id == null) {
      routineId = await into(routines).insert(
        RoutinesCompanion.insert(
          name: name.trim(),
          sort: Value(await _nextRoutineSort()),
        ),
      );
    } else {
      routineId = id;
      await (update(routines)..where((r) => r.id.equals(id))).write(
        RoutinesCompanion(name: Value(name.trim())),
      );
      await (delete(
        routineExercises,
      )..where((r) => r.routineId.equals(id))).go();
    }
    await batch((b) {
      b.insertAll(routineExercises, [
        for (final (i, item) in items.indexed)
          RoutineExercisesCompanion.insert(
            routineId: routineId,
            exerciseId: item.exerciseId,
            sort: i,
            targetSets: Value(item.targetSets),
            targetReps: Value(item.targetReps),
            restSeconds: Value(item.restSeconds),
            supersetGroup: Value(i < supersets.length ? supersets[i] : null),
          ),
      ]);
    });
    return routineId;
  });

  Future<int> _nextRoutineSort() async {
    final max = routines.sort.max();
    final value = await (selectOnly(
      routines,
    )..addColumns([max])).map((r) => r.read(max)).getSingle();
    return (value ?? -1) + 1;
  }

  /// Joins exercise [itemId] of a workout to the one after it as a superset
  /// ([linked]), or splits them. The groups of the whole workout are worked
  /// out again from who's joined to whom, so they stay tidy.
  Future<void> setSupersetWithNext(int itemId, {required bool linked}) =>
      transaction(() async {
        final item = await _item(itemId);
        if (item == null) return;
        final items =
            await (select(workoutExercises)
                  ..where((w) => w.workoutId.equals(item.workoutId))
                  ..orderBy([
                    (w) => OrderingTerm.asc(w.sort),
                    (w) => OrderingTerm.asc(w.id),
                  ]))
                .get();
        final index = items.indexWhere((w) => w.id == itemId);
        if (index < 0 || index + 1 >= items.length) return;
        final links = supersetLinks([for (final w in items) w.supersetGroup]);
        links[index] = linked;
        final groups = supersetGroups(links, items.length);
        for (final (i, w) in items.indexed) {
          // Numbered by the first exercise's id: unique in the workout.
          final group = groups[i] == null ? null : items[groups[i]!].id;
          if (group == w.supersetGroup) continue;
          await (update(workoutExercises)..where((x) => x.id.equals(w.id)))
              .write(WorkoutExercisesCompanion(supersetGroup: Value(group)));
        }
      });

  /// Workouts started from it keep their history; only the link is cleared.
  Future<void> deleteRoutine(int id) =>
      (delete(routines)..where((r) => r.id.equals(id))).go();

  // ── Workouts ───────────────────────────────────────────────────────────────

  SimpleSelectStatement<$WorkoutsTable, WorkoutRow> _activeWorkout() =>
      select(workouts)
        ..where((w) => w.endedAt.isNull())
        ..orderBy([(w) => OrderingTerm.desc(w.startedAt)])
        ..limit(1);

  Future<WorkoutRow?> activeWorkout() => _activeWorkout().getSingleOrNull();

  Stream<WorkoutRow?> watchActiveWorkout() =>
      _activeWorkout().watchSingleOrNull();

  /// Starts a workout, from a routine or empty. If one is already in progress
  /// that one's id comes back instead — there is only ever one.
  ///
  /// It opens in setup ([Workouts.inSetup]): the clock waits until
  /// [beginWorkout], so adding and arranging exercises takes no time off it.
  ///
  /// A routine's exercises are fitted to [conditions] (by default, the place
  /// and low-impact setting in [Settings]): any that can't be done there is
  /// swapped for the best stand-in that trains the same muscle, remembering
  /// the original. One with no stand-in at all is kept as it is.
  ///
  /// [template] starts one from exercises that aren't a saved routine — a
  /// ready-made workout from the Workouts tab.
  Future<int> startWorkout({
    int? routineId,
    int? programDayId,
    DateTime? now,
    TrainingConditions? conditions,
    ({String name, List<RoutineItemInput> items})? template,
  }) => transaction(() async {
    final active = await activeWorkout();
    if (active != null) return active.id;

    final start = now ?? DateTime.now();
    final routine = routineId == null ? null : await routineDetail(routineId);
    final entries =
        routine?.items ??
        (template == null
            ? const <RoutineItem>[]
            : await _items(template.items));
    final fit = conditions ?? await trainingConditions();
    final library = fit.isUnrestricted
        ? const <ExerciseRow>[]
        : await (select(
            exercises,
          )..where((e) => e.isArchived.equals(false))).get();
    final workoutId = await into(workouts).insert(
      WorkoutsCompanion.insert(
        routineId: Value(routine?.routine.id),
        name: routine?.routine.name ?? template?.name ?? workoutNameFor(start),
        startedAt: start,
        programDayId: Value(programDayId),
        inSetup: const Value(true),
      ),
    );
    for (final (i, entry) in entries.indexed) {
      final original = entry.exercise;
      final chosen = swapFor(original, library, fit) ?? original;
      final itemId = await into(workoutExercises).insert(
        WorkoutExercisesCompanion.insert(
          workoutId: workoutId,
          exerciseId: chosen.id,
          sort: i,
          targetReps: Value(entry.item.targetReps),
          restSeconds: Value(entry.item.restSeconds),
          swappedFromId: Value(chosen.id == original.id ? null : original.id),
          supersetGroup: Value(entry.item.supersetGroup),
        ),
      );
      await _insertEmptySets(itemId, entry.item.targetSets.clamp(1, 20));
    }
    return workoutId;
  });

  /// [inputs] as routine lines that belong to no routine, for a workout
  /// started from a template.
  Future<List<RoutineItem>> _items(List<RoutineItemInput> inputs) async {
    final byId = {
      for (final e in await (select(
        exercises,
      )..where((e) => e.id.isIn([for (final i in inputs) i.exerciseId]))).get())
        e.id: e,
    };
    return [
      for (final (i, input) in inputs.indexed)
        if (byId[input.exerciseId] case final exercise?)
          (
            item: RoutineExerciseRow(
              id: -1 - i,
              routineId: 0,
              exerciseId: exercise.id,
              sort: i,
              targetSets: input.targetSets,
              targetReps: input.targetReps,
              restSeconds: input.restSeconds,
            ),
            exercise: exercise,
          ),
    ];
  }

  /// When each muscle group was last trained: the start of the latest
  /// finished workout with an exercise for it.
  Stream<Map<MuscleGroup, DateTime>> watchLastTrained() {
    final query = select(workoutExercises).join([
      innerJoin(workouts, workouts.id.equalsExp(workoutExercises.workoutId)),
      innerJoin(exercises, exercises.id.equalsExp(workoutExercises.exerciseId)),
    ])..where(workouts.endedAt.isNotNull());
    return query.watch().map((rows) {
      final last = <MuscleGroup, DateTime>{};
      for (final row in rows) {
        final muscle = row.readTable(exercises).muscle;
        final at = row.readTable(workouts).startedAt;
        if (last[muscle] case final seen? when !at.isAfter(seen)) continue;
        last[muscle] = at;
      }
      return last;
    });
  }

  /// Replaces the exercise of a workout line with [exerciseId], keeping its
  /// sets but clearing what they held — numbers for one exercise mean nothing
  /// for another. Refused (false) once any set is ticked off: those belong to
  /// the exercise that was done. Swapping back to the original clears the
  /// "instead of" link.
  Future<bool> swapWorkoutExercise(int itemId, int exerciseId) => transaction(
    () async {
      final item = await (select(
        workoutExercises,
      )..where((w) => w.id.equals(itemId))).getSingleOrNull();
      if (item == null) return false;
      final sets = await _setsOf(itemId);
      if (sets.any((s) => s.done)) return false;
      final original = item.swappedFromId ?? item.exerciseId;
      await (update(workoutExercises)..where((w) => w.id.equals(itemId))).write(
        WorkoutExercisesCompanion(
          exerciseId: Value(exerciseId),
          swappedFromId: Value(exerciseId == original ? null : original),
        ),
      );
      await (update(
        workoutSets,
      )..where((s) => s.workoutExerciseId.equals(itemId))).write(
        const WorkoutSetsCompanion(
          reps: Value(null),
          weightGrams: Value(null),
          durationSeconds: Value(null),
        ),
      );
      return true;
    },
  );

  /// Ends setup and starts the clock: [Workouts.startedAt] becomes [now].
  /// Does nothing to a workout already started.
  /// The first exercise's timer starts with it.
  Future<void> beginWorkout(
    int workoutId, {
    DateTime? now,
  }) => transaction(() async {
    final at = now ?? DateTime.now();
    final changed =
        await (update(
          workouts,
        )..where((w) => w.id.equals(workoutId) & w.inSetup.equals(true))).write(
          WorkoutsCompanion(startedAt: Value(at), inSetup: const Value(false)),
        );
    if (changed == 0) return;
    final first =
        await (select(workoutExercises)
              ..where((w) => w.workoutId.equals(workoutId))
              ..orderBy([
                (w) => OrderingTerm.asc(w.sort),
                (w) => OrderingTerm.asc(w.id),
              ])
              ..limit(1))
            .getSingleOrNull();
    if (first != null) await startExerciseTimer(first.id, now: at);
  });

  // ── Exercise timers ────────────────────────────────────────────────────────
  //
  // Each exercise of a workout times itself, so the user sees where the
  // session's time went. One runs at a time: starting one stops the rest.
  // Ticking off an exercise's last set stops it and starts the next one from
  // zero; ticking a set of another exercise moves the timer there.

  Future<WorkoutExerciseRow?> _item(int itemId) => (select(
    workoutExercises,
  )..where((w) => w.id.equals(itemId))).getSingleOrNull();

  /// Banks [item]'s running stretch up to [at] and stops it.
  Future<void> _stopTimer(WorkoutExerciseRow item, DateTime at) async {
    final since = item.timerSince;
    if (since == null) return;
    final ran = at.difference(since).inSeconds;
    await (update(workoutExercises)..where((w) => w.id.equals(item.id))).write(
      WorkoutExercisesCompanion(
        timedSeconds: Value(item.timedSeconds + (ran > 0 ? ran : 0)),
        timerSince: const Value(null),
      ),
    );
  }

  Future<List<WorkoutExerciseRow>> _runningTimers(int workoutId) =>
      (select(workoutExercises)..where(
            (w) => w.workoutId.equals(workoutId) & w.timerSince.isNotNull(),
          ))
          .get();

  /// Starts timing [itemId] from [now], stopping any other exercise of its
  /// workout at the same moment. Nothing changes if it is already running;
  /// one waiting for a rest to end starts now.
  Future<void> startExerciseTimer(int itemId, {DateTime? now}) =>
      transaction(() async {
        final at = now ?? DateTime.now();
        final item = await _item(itemId);
        if (item == null) return;
        if (item.timerSince case final since? when since.isAfter(at)) {
          await (update(workoutExercises)..where((w) => w.id.equals(itemId)))
              .write(WorkoutExercisesCompanion(timerSince: Value(at)));
          return;
        }
        if (item.timerSince != null) return;
        for (final other in await _runningTimers(item.workoutId)) {
          await _stopTimer(other, at);
        }
        await (update(workoutExercises)..where((w) => w.id.equals(itemId)))
            .write(WorkoutExercisesCompanion(timerSince: Value(at)));
      });

  /// Pauses [itemId]'s timer, keeping its time so far.
  Future<void> stopExerciseTimer(int itemId, {DateTime? now}) =>
      transaction(() async {
        final item = await _item(itemId);
        if (item != null) await _stopTimer(item, now ?? DateTime.now());
      });

  /// Moves the timers on after a set of [itemId] was ticked off at [now].
  ///
  /// If another exercise was running, the user has moved on: it stops at its
  /// own last ticked set (or when it started, if none) and this one picks up
  /// from that moment — the time since belongs to this exercise. Once every
  /// set of this one is done it stops, and the next unfinished exercise
  /// starts from zero once the [rest] after it is over — resting isn't
  /// time spent on the next exercise. See [movePendingExerciseTimers].
  Future<void> exerciseSetDone(
    int itemId, {
    DateTime? now,
    Duration rest = Duration.zero,
  }) => transaction(() async {
    final at = now ?? DateTime.now();
    var item = await _item(itemId);
    if (item == null) return;
    // Waiting for a rest that the user cut short by getting on with it.
    if (item.timerSince case final since? when since.isAfter(at)) {
      await (update(workoutExercises)..where((w) => w.id.equals(itemId))).write(
        WorkoutExercisesCompanion(timerSince: Value(at)),
      );
      item = (await _item(itemId))!;
    }
    if (item.timerSince == null) {
      var handOver = at;
      for (final other in await _runningTimers(item.workoutId)) {
        final lastTick = (await _setsOf(other.id))
            .where((s) => s.done && s.completedAt != null)
            .map((s) => s.completedAt!)
            .fold<DateTime>(
              other.timerSince!,
              (a, b) => b.isAfter(a) && !b.isAfter(at) ? b : a,
            );
        await _stopTimer(other, lastTick);
        if (lastTick.isBefore(handOver)) handOver = lastTick;
      }
      await (update(workoutExercises)..where((w) => w.id.equals(itemId))).write(
        WorkoutExercisesCompanion(timerSince: Value(handOver)),
      );
      item = (await _item(itemId))!;
    }
    final sets = await _setsOf(itemId);
    if (sets.isEmpty || sets.any((s) => !s.done)) return;
    await _stopTimer(item, at);
    final others =
        await (select(workoutExercises)
              ..where(
                (w) =>
                    w.workoutId.equals(item!.workoutId) &
                    w.id.equals(itemId).not() &
                    w.timerSince.isNull(),
              )
              ..orderBy([
                (w) => OrderingTerm.asc(w.sort),
                (w) => OrderingTerm.asc(w.id),
              ]))
            .get();
    // The next one down the list with work left, else any above it.
    final after = others.where((w) => w.sort > item!.sort);
    final before = others.where((w) => w.sort <= item!.sort);
    for (final candidate in [...after, ...before]) {
      final left = await _setsOf(candidate.id);
      if (left.isEmpty || left.any((s) => !s.done)) {
        await (update(
          workoutExercises,
        )..where((w) => w.id.equals(candidate.id))).write(
          WorkoutExercisesCompanion(
            timerSince: Value(at.add(rest.isNegative ? Duration.zero : rest)),
          ),
        );
        return;
      }
    }
  });

  /// Exercise timers waiting for a rest to end start at [to] instead — the
  /// rest was skipped or made longer or shorter. Never earlier than [now].
  Future<void> movePendingExerciseTimers(DateTime to, {DateTime? now}) {
    final at = now ?? DateTime.now();
    return (update(
      workoutExercises,
    )..where((w) => w.timerSince.isBiggerThanValue(at))).write(
      WorkoutExercisesCompanion(timerSince: Value(to.isAfter(at) ? to : at)),
    );
  }

  /// Appends exercises to a workout, each with as many empty sets as it had
  /// last time (or one, the first time).
  Future<void> addExercisesToWorkout(int workoutId, List<int> exerciseIds) =>
      transaction(() async {
        final max = workoutExercises.sort.max();
        var sort =
            ((await (selectOnly(workoutExercises)
                      ..addColumns([max])
                      ..where(workoutExercises.workoutId.equals(workoutId)))
                    .map((r) => r.read(max))
                    .getSingle()) ??
                -1) +
            1;
        for (final exerciseId in exerciseIds) {
          final previous = await previousSets(
            exerciseId,
            beforeWorkoutId: workoutId,
          );
          final itemId = await into(workoutExercises).insert(
            WorkoutExercisesCompanion.insert(
              workoutId: workoutId,
              exerciseId: exerciseId,
              sort: sort++,
            ),
          );
          await _insertEmptySets(itemId, previous.length.clamp(1, 10));
        }
      });

  /// Puts [exerciseIds] at the start of a workout — a warm-up — one set
  /// each, moving the rest down.
  Future<void> prependExercisesToWorkout(
    int workoutId,
    List<int> exerciseIds,
  ) => transaction(() async {
    await customUpdate(
      'UPDATE workout_exercises SET sort = sort + ? WHERE workout_id = ?',
      variables: [
        Variable.withInt(exerciseIds.length),
        Variable.withInt(workoutId),
      ],
      updates: {workoutExercises},
    );
    for (final (i, exerciseId) in exerciseIds.indexed) {
      final itemId = await into(workoutExercises).insert(
        WorkoutExercisesCompanion.insert(
          workoutId: workoutId,
          exerciseId: exerciseId,
          sort: i,
          restSeconds: const Value(0),
        ),
      );
      await _insertEmptySets(itemId, 1);
    }
  });

  /// Cuts a workout down: each item in [keep] keeps that many sets — the
  /// first ones, done or not — and an item kept at 0 is removed.
  Future<void> trimWorkout(Map<int, int> keep) => transaction(() async {
    for (final MapEntry(key: itemId, value: count) in keep.entries) {
      if (count <= 0) {
        await removeWorkoutExercise(itemId);
        continue;
      }
      final sets = await _setsOf(itemId);
      final extra = [for (final s in sets.skip(count)) s.id];
      if (extra.isNotEmpty) {
        await (delete(workoutSets)..where((s) => s.id.isIn(extra))).go();
      }
    }
  });

  Future<void> _insertEmptySets(int itemId, int count) => batch((b) {
    b.insertAll(workoutSets, [
      for (var i = 0; i < count; i++)
        WorkoutSetsCompanion.insert(workoutExerciseId: itemId, sort: i),
    ]);
  });

  Future<int> addSet(int workoutExerciseId) async {
    final max = workoutSets.sort.max();
    final last =
        await (selectOnly(workoutSets)
              ..addColumns([max])
              ..where(workoutSets.workoutExerciseId.equals(workoutExerciseId)))
            .map((r) => r.read(max))
            .getSingle();
    return into(workoutSets).insert(
      WorkoutSetsCompanion.insert(
        workoutExerciseId: workoutExerciseId,
        sort: (last ?? -1) + 1,
      ),
    );
  }

  /// Logs a set the motion sensors counted: fills the first unticked set of
  /// [itemId] (or a new one if all are done) and ticks it. A weight the user
  /// hasn't typed comes from the same hints the set row shows — last
  /// session's set at this position, else the set above. Returns the set's id.
  Future<int> completeNextSet(
    int itemId, {
    int? reps,
    int? durationSeconds,
    DateTime? now,
    Duration rest = Duration.zero,
  }) => transaction(() async {
    final item = await (select(
      workoutExercises,
    )..where((w) => w.id.equals(itemId))).getSingle();
    var sets = await _setsOf(itemId);
    var index = sets.indexWhere((s) => !s.done);
    if (index < 0) {
      await addSet(itemId);
      sets = await _setsOf(itemId);
      index = sets.length - 1;
    }
    final target = sets[index];
    final previous = await previousSets(
      item.exerciseId,
      beforeWorkoutId: item.workoutId,
    );
    final weight =
        target.weightGrams ??
        (index < previous.length ? previous[index].weightGrams : null) ??
        (index > 0 ? sets[index - 1].weightGrams : null);
    await updateSet(
      target.id,
      WorkoutSetsCompanion(
        reps: reps == null ? const Value.absent() : Value(reps),
        durationSeconds: durationSeconds == null
            ? const Value.absent()
            : Value(durationSeconds),
        weightGrams: Value(weight),
        done: const Value(true),
        completedAt: Value(now ?? DateTime.now()),
      ),
    );
    await exerciseSetDone(itemId, now: now, rest: rest);
    return target.id;
  });

  Future<WorkoutRow> _workout(int id) =>
      (select(workouts)..where((w) => w.id.equals(id))).getSingle();

  Future<List<WorkoutSetRow>> _setsOf(int itemId) =>
      (select(workoutSets)
            ..where((s) => s.workoutExerciseId.equals(itemId))
            ..orderBy([(s) => OrderingTerm.asc(s.sort)]))
          .get();

  Future<void> updateSet(int setId, WorkoutSetsCompanion changes) =>
      (update(workoutSets)..where((s) => s.id.equals(setId))).write(changes);

  /// Ticking a set off also moves the exercise timers on — see
  /// [exerciseSetDone].
  Future<void> setDone(int setId, {required bool done, DateTime? now}) =>
      transaction(() async {
        final at = now ?? DateTime.now();
        await updateSet(
          setId,
          WorkoutSetsCompanion(
            done: Value(done),
            completedAt: Value(done ? at : null),
          ),
        );
        if (!done) return;
        final set = await (select(
          workoutSets,
        )..where((s) => s.id.equals(setId))).getSingleOrNull();
        if (set != null) await exerciseSetDone(set.workoutExerciseId, now: at);
      });

  Future<void> deleteSet(int setId) =>
      (delete(workoutSets)..where((s) => s.id.equals(setId))).go();

  /// Sets [grams] (and [reps], if given) on every not-yet-done set of
  /// [itemId] — taking a suggested weight in one tap.
  Future<void> applyWeightToOpenSets(int itemId, int grams, {int? reps}) =>
      (update(workoutSets)..where(
            (s) => s.workoutExerciseId.equals(itemId) & s.done.equals(false),
          ))
          .write(
            WorkoutSetsCompanion(
              weightGrams: Value(grams),
              reps: reps == null ? const Value.absent() : Value(reps),
            ),
          );

  /// Puts back a set exactly as it was — an undo of [deleteSet].
  // ── Deletes with Undo ─────────────────────────────────────────────────────
  //
  // Each deletes, having first kept everything the delete takes with it —
  // rows that cascade, links set to null — and returns how to put it all
  // back, ids and links included.

  /// A workout with its exercises and sets.
  Future<UndoDelete> deleteWorkoutUndoable(int id) async {
    final workout = await (select(
      workouts,
    )..where((w) => w.id.equals(id))).getSingleOrNull();
    if (workout == null) return () async {};
    final items = await (select(
      workoutExercises,
    )..where((w) => w.workoutId.equals(id))).get();
    final sets = items.isEmpty
        ? const <WorkoutSetRow>[]
        : await (select(workoutSets)..where(
                (s) => s.workoutExerciseId.isIn([for (final i in items) i.id]),
              ))
              .get();
    await deleteWorkout(id);
    return () => transaction(() async {
      await into(workouts).insert(workout, mode: InsertMode.insertOrIgnore);
      await batch((b) {
        b.insertAll(workoutExercises, items, mode: InsertMode.insertOrIgnore);
        b.insertAll(workoutSets, sets, mode: InsertMode.insertOrIgnore);
      });
    });
  }

  /// A routine with its exercises; workouts and program days started from
  /// it are linked to it again.
  Future<UndoDelete> deleteRoutineUndoable(int id) async {
    final routine = await (select(
      routines,
    )..where((r) => r.id.equals(id))).getSingleOrNull();
    if (routine == null) return () async {};
    final items = await (select(
      routineExercises,
    )..where((r) => r.routineId.equals(id))).get();
    final usedBy = await (select(
      workouts,
    )..where((w) => w.routineId.equals(id))).map((w) => w.id).get();
    final days = await (select(
      programDays,
    )..where((d) => d.routineId.equals(id))).map((d) => d.id).get();
    await deleteRoutine(id);
    return () => transaction(() async {
      await into(routines).insert(routine, mode: InsertMode.insertOrIgnore);
      await batch(
        (b) => b.insertAll(
          routineExercises,
          items,
          mode: InsertMode.insertOrIgnore,
        ),
      );
      if (usedBy.isNotEmpty) {
        await (update(workouts)..where((w) => w.id.isIn(usedBy))).write(
          WorkoutsCompanion(routineId: Value(id)),
        );
      }
      if (days.isNotEmpty) {
        await (update(programDays)..where((d) => d.id.isIn(days))).write(
          ProgramDaysCompanion(routineId: Value(id)),
        );
      }
    });
  }

  /// A program with its days; its workouts count towards it again.
  Future<UndoDelete> deleteProgramUndoable(int id) async {
    final program = await (select(
      programs,
    )..where((p) => p.id.equals(id))).getSingleOrNull();
    if (program == null) return () async {};
    final days = await (select(
      programDays,
    )..where((d) => d.programId.equals(id))).get();
    final dayIds = [for (final d in days) d.id];
    final done = dayIds.isEmpty
        ? const <WorkoutRow>[]
        : await (select(
            workouts,
          )..where((w) => w.programDayId.isIn(dayIds))).get();
    await deleteProgram(id);
    return () => transaction(() async {
      await into(programs).insert(program, mode: InsertMode.insertOrIgnore);
      await batch(
        (b) => b.insertAll(programDays, days, mode: InsertMode.insertOrIgnore),
      );
      for (final w in done) {
        await (update(workouts)..where((x) => x.id.equals(w.id))).write(
          WorkoutsCompanion(programDayId: Value(w.programDayId)),
        );
      }
    });
  }

  /// A saved food; what was logged from it points to it again.
  Future<UndoDelete> deleteFoodUndoable(int id) async {
    final food = await foodById(id);
    if (food == null) return () async {};
    final logged = await (select(
      foodLogs,
    )..where((l) => l.foodId.equals(id))).map((l) => l.id).get();
    await deleteFood(id);
    return () => transaction(() async {
      await into(foods).insert(food, mode: InsertMode.insertOrIgnore);
      if (logged.isNotEmpty) {
        await (update(foodLogs)..where((l) => l.id.isIn(logged))).write(
          FoodLogsCompanion(foodId: Value(id)),
        );
      }
    });
  }

  /// A place; picked again if it was the one in use.
  Future<UndoDelete> deletePlaceUndoable(int id) async {
    final place = await (select(
      places,
    )..where((p) => p.id.equals(id))).getSingleOrNull();
    if (place == null) return () async {};
    final active = (await getSettings()).activePlaceId == id;
    await deletePlace(id);
    return () => transaction(() async {
      await into(places).insert(place, mode: InsertMode.insertOrIgnore);
      if (active) {
        await updateSettings(SettingsCompanion(activePlaceId: Value(id)));
      }
    });
  }

  /// Every measurement taken at [at].
  Future<UndoDelete> deleteBodyLogUndoable(DateTime at) async {
    final rows = await (select(
      bodyEntries,
    )..where((e) => e.measuredAt.equals(at))).get();
    await deleteBodyLog(at);
    return () => batch(
      (b) => b.insertAll(bodyEntries, rows, mode: InsertMode.insertOrIgnore),
    );
  }

  /// A night's sleep.
  Future<UndoDelete> deleteSleepUndoable(SleepLogRow night) async {
    await deleteSleep(night.id);
    return () => into(sleepLogs).insert(night, mode: InsertMode.insertOrIgnore);
  }

  /// A period start.
  Future<UndoDelete> deleteCycleStartUndoable(String day) async {
    await deleteCycleStart(day);
    return () => into(cycleStarts).insert(
      CycleStartsCompanion.insert(day: day),
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// Progress photos — their rows only: the files stay until the Undo has
  /// passed (see deletePhotos).
  Future<UndoDelete> deleteProgressPhotosUndoable(
    List<ProgressPhotoRow> photos,
  ) async {
    for (final p in photos) {
      await deleteProgressPhoto(p.id);
    }
    return () => batch(
      (b) =>
          b.insertAll(progressPhotos, photos, mode: InsertMode.insertOrIgnore),
    );
  }

  Future<void> restoreSet(WorkoutSetRow set) =>
      into(workoutSets).insert(set, mode: InsertMode.insertOrIgnore);

  Future<void> removeWorkoutExercise(int itemId) =>
      (delete(workoutExercises)..where((w) => w.id.equals(itemId))).go();

  /// Puts back an exercise and its sets, ids and all — an undo of
  /// [removeWorkoutExercise]. Does nothing if the workout itself is gone.
  Future<void> restoreWorkoutEntry(WorkoutEntry entry) => transaction(() async {
    final workout = await (select(
      workouts,
    )..where((w) => w.id.equals(entry.item.workoutId))).getSingleOrNull();
    if (workout == null) return;
    await into(
      workoutExercises,
    ).insert(entry.item, mode: InsertMode.insertOrIgnore);
    await batch(
      (b) =>
          b.insertAll(workoutSets, entry.sets, mode: InsertMode.insertOrIgnore),
    );
  });

  Future<void> renameWorkout(int id, String name) =>
      (update(workouts)..where((w) => w.id.equals(id))).write(
        WorkoutsCompanion(name: Value(name.trim())),
      );

  /// Ends a workout. Sets never ticked off are dropped — they were a plan,
  /// not history — and so is any exercise left with nothing logged.
  Future<void> finishWorkout(int workoutId, {DateTime? now}) =>
      transaction(() async {
        for (final running in await _runningTimers(workoutId)) {
          await _stopTimer(running, now ?? DateTime.now());
        }
        final itemIds = selectOnly(workoutExercises)
          ..addColumns([workoutExercises.id])
          ..where(workoutExercises.workoutId.equals(workoutId));
        await (delete(workoutSets)..where(
              (s) =>
                  s.done.equals(false) & s.workoutExerciseId.isInQuery(itemIds),
            ))
            .go();
        await _dropEmptyExercises(workoutId);
        await (update(workouts)..where((w) => w.id.equals(workoutId))).write(
          WorkoutsCompanion(
            endedAt: Value(now ?? DateTime.now()),
            inSetup: const Value(false),
          ),
        );
      });

  /// Closes an edit of a finished workout. There are no ticks in history:
  /// a set with a value is a set that was done, an empty one is dropped, and
  /// so is any exercise left with no sets.
  Future<void> saveEditedWorkout(int workoutId) => transaction(() async {
    final workout = await _workout(workoutId);
    final itemIds = selectOnly(workoutExercises)
      ..addColumns([workoutExercises.id])
      ..where(workoutExercises.workoutId.equals(workoutId));
    await (delete(workoutSets)..where(
          (s) =>
              s.workoutExerciseId.isInQuery(itemIds) &
              s.reps.isNull() &
              s.durationSeconds.isNull(),
        ))
        .go();
    await (update(workoutSets)..where(
          (s) => s.workoutExerciseId.isInQuery(itemIds) & s.done.equals(false),
        ))
        .write(
          WorkoutSetsCompanion(
            done: const Value(true),
            completedAt: Value(workout.endedAt),
          ),
        );
    await _dropEmptyExercises(workoutId);
  });

  /// Moves a workout to start at [start], keeping its length.
  Future<void> moveWorkout(int workoutId, DateTime start) =>
      transaction(() async {
        final workout = await _workout(workoutId);
        final ended = workout.endedAt;
        await (update(workouts)..where((w) => w.id.equals(workoutId))).write(
          WorkoutsCompanion(
            startedAt: Value(start),
            endedAt: Value(
              ended == null
                  ? null
                  : start.add(ended.difference(workout.startedAt)),
            ),
          ),
        );
      });

  Future<void> _dropEmptyExercises(int workoutId) =>
      (delete(workoutExercises)..where(
            (w) =>
                w.workoutId.equals(workoutId) &
                notExistsQuery(
                  select(workoutSets)
                    ..where((s) => s.workoutExerciseId.equalsExp(w.id)),
                ),
          ))
          .go();

  /// Discards an in-progress workout, or deletes one from history. Its
  /// exercises and sets go with it.
  Future<void> deleteWorkout(int id) =>
      (delete(workouts)..where((w) => w.id.equals(id))).go();

  Stream<WorkoutDetail?> watchWorkoutDetail(int id) {
    final query =
        select(workouts).join([
            leftOuterJoin(
              workoutExercises,
              workoutExercises.workoutId.equalsExp(workouts.id),
            ),
            leftOuterJoin(
              exercises,
              exercises.id.equalsExp(workoutExercises.exerciseId),
            ),
            leftOuterJoin(
              workoutSets,
              workoutSets.workoutExerciseId.equalsExp(workoutExercises.id),
            ),
          ])
          ..where(workouts.id.equals(id))
          ..orderBy([
            OrderingTerm.asc(workoutExercises.sort),
            OrderingTerm.asc(workoutExercises.id),
            OrderingTerm.asc(workoutSets.sort),
            OrderingTerm.asc(workoutSets.id),
          ]);
    return query.watch().map((rows) {
      if (rows.isEmpty) return null;
      final entries = <int, WorkoutEntry>{};
      for (final row in rows) {
        final item = row.readTableOrNull(workoutExercises);
        final exercise = row.readTableOrNull(exercises);
        if (item == null || exercise == null) continue;
        final entry = entries.putIfAbsent(
          item.id,
          () => WorkoutEntry(item: item, exercise: exercise, sets: []),
        );
        final set = row.readTableOrNull(workoutSets);
        if (set != null) entry.sets.add(set);
      }
      return WorkoutDetail(
        rows.first.readTable(workouts),
        entries.values.toList(),
      );
    });
  }

  /// Finished workouts, newest first, each with its totals.
  Stream<List<WorkoutSummary>> watchWorkoutHistory({int? limit}) {
    final exerciseCount = workoutExercises.id.count(distinct: true);
    final setCount = workoutSets.id.count();
    final volume = (workoutSets.weightGrams * workoutSets.reps).sum();
    final query =
        select(workouts).join([
            leftOuterJoin(
              workoutExercises,
              workoutExercises.workoutId.equalsExp(workouts.id),
            ),
            leftOuterJoin(
              workoutSets,
              workoutSets.workoutExerciseId.equalsExp(workoutExercises.id) &
                  workoutSets.done.equals(true),
            ),
          ])
          ..where(workouts.endedAt.isNotNull())
          ..groupBy([workouts.id])
          ..orderBy([OrderingTerm.desc(workouts.startedAt)])
          ..addColumns([exerciseCount, setCount, volume]);
    if (limit != null) query.limit(limit);
    return query.watch().map(
      (rows) => [
        for (final row in rows)
          (
            workout: row.readTable(workouts),
            exerciseCount: row.read(exerciseCount) ?? 0,
            setCount: row.read(setCount) ?? 0,
            volumeGrams: row.read(volume) ?? 0,
          ),
      ],
    );
  }

  /// The ticked-off sets from the last finished workout that included
  /// [exerciseId] — what the "Previous" column shows. An in-progress workout
  /// never counts: it has no end yet. With [beforeWorkoutId], only workouts
  /// that came before that one — so a workout being edited never shows
  /// itself, or a later one, as "previous". Start times are stored to the
  /// second, so equal starts fall back to the order they were created in.
  Future<List<WorkoutSetRow>> previousSets(
    int exerciseId, {
    int? beforeWorkoutId,
  }) async {
    final anchor = beforeWorkoutId == null
        ? null
        : await (select(
            workouts,
          )..where((w) => w.id.equals(beforeWorkoutId))).getSingleOrNull();
    final latest =
        await (select(workoutExercises).join([
                innerJoin(
                  workouts,
                  workouts.id.equalsExp(workoutExercises.workoutId),
                ),
              ])
              ..where(
                workoutExercises.exerciseId.equals(exerciseId) &
                    workouts.endedAt.isNotNull() &
                    (anchor == null
                        ? const Constant(true)
                        : workouts.startedAt.isSmallerThanValue(
                                anchor.startedAt,
                              ) |
                              (workouts.startedAt.equals(anchor.startedAt) &
                                  workouts.id.isSmallerThanValue(anchor.id))),
              )
              ..orderBy([
                OrderingTerm.desc(workouts.startedAt),
                OrderingTerm.desc(workoutExercises.id),
              ])
              ..limit(1))
            .getSingleOrNull();
    if (latest == null) return const [];
    final itemId = latest.readTable(workoutExercises).id;
    return (select(workoutSets)
          ..where(
            (s) => s.workoutExerciseId.equals(itemId) & s.done.equals(true),
          )
          ..orderBy([(s) => OrderingTerm.asc(s.sort)]))
        .get();
  }

  /// Every done, loaded-or-counted set of [exerciseIds] from finished
  /// workouts before [workoutId] — what that workout's records are measured
  /// against. Same "before" as [previousSets]: earlier start, or the same
  /// start and a lower id.
  Future<Map<int, List<WorkoutSetRow>>> setsBefore(
    List<int> exerciseIds, {
    required int workoutId,
  }) async {
    if (exerciseIds.isEmpty) return const {};
    final anchor = await (select(
      workouts,
    )..where((w) => w.id.equals(workoutId))).getSingleOrNull();
    if (anchor == null) return const {};
    final rows =
        await (select(workoutSets).join([
              innerJoin(
                workoutExercises,
                workoutExercises.id.equalsExp(workoutSets.workoutExerciseId),
              ),
              innerJoin(
                workouts,
                workouts.id.equalsExp(workoutExercises.workoutId),
              ),
            ])..where(
              workoutExercises.exerciseId.isIn(exerciseIds) &
                  workoutSets.done.equals(true) &
                  workouts.endedAt.isNotNull() &
                  (workouts.startedAt.isSmallerThanValue(anchor.startedAt) |
                      (workouts.startedAt.equals(anchor.startedAt) &
                          workouts.id.isSmallerThanValue(anchor.id))),
            ))
            .get();
    final byExercise = <int, List<WorkoutSetRow>>{};
    for (final row in rows) {
      byExercise
          .putIfAbsent(row.readTable(workoutExercises).exerciseId, () => [])
          .add(row.readTable(workoutSets));
    }
    return byExercise;
  }

  // ── Places & training conditions ───────────────────────────────────────────

  Stream<List<PlaceRow>> watchPlaces() =>
      (select(places)..orderBy([
            (p) => OrderingTerm.asc(p.sort),
            (p) => OrderingTerm.asc(p.id),
          ]))
          .watch();

  /// Creates a place ([id] null) or updates one. Returns its id.
  Future<int> savePlace({
    int? id,
    required String name,
    required Set<Equipment> equipment,
    OwnedWeights weights = const {},
  }) async {
    // Weights only count for equipment the place has.
    final kept = encodeWeights({
      for (final MapEntry(:key, :value) in weights.entries)
        if (equipment.contains(key)) key: value,
    });
    if (id == null) {
      final max = places.sort.max();
      final last = await (selectOnly(
        places,
      )..addColumns([max])).map((r) => r.read(max)).getSingle();
      return into(places).insert(
        PlacesCompanion.insert(
          name: name.trim(),
          equipment: Value(encodeEquipment(equipment)),
          weights: Value(kept),
          sort: Value((last ?? -1) + 1),
        ),
      );
    }
    await (update(places)..where((p) => p.id.equals(id))).write(
      PlacesCompanion(
        name: Value(name.trim()),
        equipment: Value(encodeEquipment(equipment)),
        weights: Value(kept),
      ),
    );
    return id;
  }

  /// Training there again falls back to "anywhere".
  Future<void> deletePlace(int id) => transaction(() async {
    await (delete(places)..where((p) => p.id.equals(id))).go();
    final s = await getSettings();
    if (s.activePlaceId == id) {
      await updateSettings(const SettingsCompanion(activePlaceId: Value(null)));
    }
  });

  /// What today's workouts must fit, from [Settings]: the active place's
  /// equipment (anything, if none is set or it was deleted) and low impact.
  Future<TrainingConditions> trainingConditions() async {
    final s = await getSettings();
    final place = s.activePlaceId == null
        ? null
        : await (select(
            places,
          )..where((p) => p.id.equals(s.activePlaceId!))).getSingleOrNull();
    return TrainingConditions(
      place: place?.name,
      equipment: place == null ? null : parseEquipment(place.equipment),
      weights: parseWeights(place?.weights),
      strength: place?.weights == null ? const {} : await bestLifts(),
      lowImpactOnly: s.lowImpactOnly,
    );
  }

  /// Every finished, loaded set: what strength is measured from.
  Selectable<ExerciseSet> _liftedSets() =>
      (select(workoutSets).join([
            innerJoin(
              workoutExercises,
              workoutExercises.id.equalsExp(workoutSets.workoutExerciseId),
            ),
            innerJoin(
              workouts,
              workouts.id.equalsExp(workoutExercises.workoutId),
            ),
          ])..where(
            workoutSets.done.equals(true) &
                workouts.endedAt.isNotNull() &
                workoutSets.weightGrams.isBiggerThanValue(0) &
                workoutSets.reps.isBiggerThanValue(0),
          ))
          .map(
            (r) => (
              exerciseId: r.readTable(workoutExercises).exerciseId,
              weightGrams: r.readTable(workoutSets).weightGrams!,
              reps: r.readTable(workoutSets).reps!,
            ),
          );

  /// Exercise id → the user's best estimated one-rep max on it, in grams.
  Future<Map<int, int>> bestLifts() async =>
      bestOneRepMaxes(await _liftedSets().get());

  Stream<Map<int, int>> watchBestLifts() =>
      _liftedSets().watch().map(bestOneRepMaxes);

  // ── Goal & plan ────────────────────────────────────────────────────────────

  /// Saves the user's goal and puts [plan]'s numbers in place as the daily
  /// calorie, macro, water and step goals — everything the other tabs track
  /// against. Progress counts from [currentWeightGrams] today.
  Future<void> saveGoal({
    required WeightGoal goal,
    required int? targetWeightGrams,
    required int weeklyChangeGrams,
    required int currentWeightGrams,
    required int trainingDays,
    required DietType diet,
    required Plan plan,
    DateTime? now,
  }) => updateSettings(
    SettingsCompanion(
      weightGoal: Value(goal),
      targetWeightGrams: Value(
        goal == WeightGoal.maintain ? null : targetWeightGrams,
      ),
      weeklyChangeGrams: Value(
        goal == WeightGoal.maintain ? null : weeklyChangeGrams,
      ),
      goalStartWeightGrams: Value(currentWeightGrams),
      goalSetAt: Value(now ?? DateTime.now()),
      trainingDaysPerWeek: Value(trainingDays),
      dietType: Value(diet),
      calorieGoal: Value(plan.dailyKcal),
      proteinGoalG: Value(plan.proteinG),
      carbsGoalG: Value(plan.carbsG),
      fatGoalG: Value(plan.fatG),
      waterGoalMl: Value(plan.waterMl),
      dailyStepGoal: Value(plan.steps),
    ),
  );

  /// Creates [program]'s routines and the program itself. A routine or
  /// program of the same name — from setting this up before — is reused and
  /// brought up to date rather than duplicated. Returns the program's id.
  Future<int> setUpSuggestedProgram(SuggestedProgram program) => transaction(
    () async {
      final keys = {
        for (final e in await (select(
          exercises,
        )..where((e) => e.seedKey.isNotNull())).get())
          e.seedKey!: e.id,
      };
      final existing = {
        for (final r in await select(routines).get()) r.name: r.id,
      };
      final routineIds = <String, int>{};
      for (final r in program.routines) {
        routineIds[r.name] = await saveRoutine(
          id: existing[r.name],
          name: r.name,
          items: [
            for (final i in r.items)
              if (keys[i.key] case final id?)
                (
                  exerciseId: id,
                  targetSets: i.sets,
                  targetReps: i.reps,
                  restSeconds: i.rest,
                ),
          ],
        );
      }
      final sameName = await (select(
        programs,
      )..where((p) => p.name.equals(program.name))).getSingleOrNull();
      return saveProgram(
        id: sameName?.id,
        name: program.name,
        routineIds: [
          for (final day in program.week) day == null ? null : routineIds[day],
        ],
      );
    },
  );

  // ── Programs ───────────────────────────────────────────────────────────────

  Stream<List<ProgramDetail>> watchPrograms() {
    final query =
        select(programs).join([
          leftOuterJoin(
            programDays,
            programDays.programId.equalsExp(programs.id),
          ),
          leftOuterJoin(routines, routines.id.equalsExp(programDays.routineId)),
        ])..orderBy([
          OrderingTerm.asc(programs.sort),
          OrderingTerm.asc(programs.id),
          OrderingTerm.asc(programDays.sort),
        ]);
    return query.watch().map((rows) {
      final byId = <int, ProgramDetail>{};
      for (final row in rows) {
        final program = row.readTable(programs);
        final detail = byId.putIfAbsent(
          program.id,
          () => ProgramDetail(program, []),
        );
        final day = row.readTableOrNull(programDays);
        if (day != null) {
          detail.days.add((day: day, routine: row.readTableOrNull(routines)));
        }
      }
      return byId.values.toList();
    });
  }

  Future<ProgramDetail?> programDetail(int id) async =>
      (await watchPrograms().first)
          .where((p) => p.program.id == id)
          .firstOrNull;

  /// Creates a program ([id] null) or replaces an existing one's name and
  /// days — one per entry of [routineIds], null for a rest day. Days keep
  /// their ids by position, so editing a program keeps its place in the
  /// cycle. Returns the program's id.
  Future<int> saveProgram({
    int? id,
    required String name,
    required List<int?> routineIds,
  }) => transaction(() async {
    final int programId;
    var existing = const <ProgramDayRow>[];
    if (id == null) {
      final max = programs.sort.max();
      final last = await (selectOnly(
        programs,
      )..addColumns([max])).map((r) => r.read(max)).getSingle();
      programId = await into(programs).insert(
        ProgramsCompanion.insert(
          name: name.trim(),
          sort: Value((last ?? -1) + 1),
        ),
      );
    } else {
      programId = id;
      await (update(programs)..where((p) => p.id.equals(id))).write(
        ProgramsCompanion(name: Value(name.trim())),
      );
      existing =
          await (select(programDays)
                ..where((d) => d.programId.equals(id))
                ..orderBy([(d) => OrderingTerm.asc(d.sort)]))
              .get();
    }
    for (final (i, routineId) in routineIds.indexed) {
      if (i < existing.length) {
        await (update(
          programDays,
        )..where((d) => d.id.equals(existing[i].id))).write(
          ProgramDaysCompanion(sort: Value(i), routineId: Value(routineId)),
        );
      } else {
        await into(programDays).insert(
          ProgramDaysCompanion.insert(
            programId: programId,
            sort: i,
            routineId: Value(routineId),
          ),
        );
      }
    }
    if (existing.length > routineIds.length) {
      await (delete(programDays)..where(
            (d) => d.id.isIn([
              for (final day in existing.skip(routineIds.length)) day.id,
            ]),
          ))
          .go();
    }
    return programId;
  });

  /// Workouts done with it stay in history.
  Future<void> deleteProgram(int id) =>
      (delete(programs)..where((p) => p.id.equals(id))).go();

  /// For each program, the day of its most recent finished workout — where
  /// the cycle picks up from.
  Stream<Map<int, int>> watchLastProgramDays() {
    final query =
        select(workouts).join([
            innerJoin(
              programDays,
              programDays.id.equalsExp(workouts.programDayId),
            ),
          ])
          ..where(workouts.endedAt.isNotNull())
          ..orderBy([
            OrderingTerm.desc(workouts.startedAt),
            OrderingTerm.desc(workouts.id),
          ]);
    return query.watch().map((rows) {
      final last = <int, int>{};
      for (final row in rows) {
        final day = row.readTable(programDays);
        last.putIfAbsent(day.programId, () => day.id);
      }
      return last;
    });
  }

  /// Done sets per muscle in workouts finished from [from] on — how evenly
  /// the body is being trained.
  /// The exercises with the most done sets between [from] and [to], most
  /// first: name and sets.
  Future<List<({String name, int sets})>> topExercises(
    DateTime from,
    DateTime to, {
    int limit = 3,
  }) async {
    final count = workoutSets.id.count();
    final query =
        selectOnly(workoutSets).join([
            innerJoin(
              workoutExercises,
              workoutExercises.id.equalsExp(workoutSets.workoutExerciseId),
            ),
            innerJoin(
              exercises,
              exercises.id.equalsExp(workoutExercises.exerciseId),
            ),
            innerJoin(
              workouts,
              workouts.id.equalsExp(workoutExercises.workoutId),
            ),
          ])
          ..addColumns([exercises.name, count])
          ..where(
            workoutSets.done.equals(true) &
                workouts.startedAt.isBiggerOrEqualValue(from) &
                workouts.startedAt.isSmallerThanValue(to),
          )
          ..groupBy([exercises.id])
          ..orderBy([OrderingTerm.desc(count)])
          ..limit(limit);
    return [
      for (final r in await query.get())
        (name: r.read(exercises.name)!, sets: r.read(count) ?? 0),
    ];
  }

  Stream<Map<MuscleGroup, int>> watchSetsPerMuscle(DateTime from) {
    final count = workoutSets.id.count();
    final query =
        selectOnly(workoutSets).join([
            innerJoin(
              workoutExercises,
              workoutExercises.id.equalsExp(workoutSets.workoutExerciseId),
            ),
            innerJoin(
              exercises,
              exercises.id.equalsExp(workoutExercises.exerciseId),
            ),
            innerJoin(
              workouts,
              workouts.id.equalsExp(workoutExercises.workoutId),
            ),
          ])
          ..addColumns([exercises.muscle, count])
          ..where(
            workoutSets.done.equals(true) &
                workouts.endedAt.isNotNull() &
                workouts.startedAt.isBiggerOrEqualValue(from),
          )
          ..groupBy([exercises.muscle]);
    return query.watch().map(
      (rows) => {
        for (final r in rows)
          ?MuscleGroup.values.asNameMap()[r.read(exercises.muscle)]:
              r.read(count) ?? 0,
      },
    );
  }

  // ── Body ───────────────────────────────────────────────────────────────────

  /// One log: every metric in [values] shares the moment [at].
  Future<void> addBodyEntries(DateTime at, Map<BodyMetric, int> values) =>
      batch((b) {
        b.insertAll(bodyEntries, [
          for (final MapEntry(:key, :value) in values.entries)
            BodyEntriesCompanion.insert(
              measuredAt: at,
              metric: key,
              value: value,
            ),
        ]);
      });

  /// Newest first.
  Stream<List<BodyEntryRow>> watchBodyEntries() =>
      (select(bodyEntries)..orderBy([
            (e) => OrderingTerm.desc(e.measuredAt),
            (e) => OrderingTerm.asc(e.id),
          ]))
          .watch();

  /// Deletes a whole log — every metric recorded at [at].
  Future<void> deleteBodyLog(DateTime at) =>
      (delete(bodyEntries)..where((e) => e.measuredAt.equals(at))).go();

  // ── Sleep ──────────────────────────────────────────────────────────────────

  Future<int> addSleep({
    required DateTime sleptAt,
    required DateTime wokeAt,
    int? quality,
    bool auto = false,
  }) => into(sleepLogs).insert(
    SleepLogsCompanion.insert(
      sleptAt: sleptAt,
      wokeAt: wokeAt,
      quality: Value(quality),
      auto: Value(auto),
    ),
  );

  /// Moves a night's wake-up to [wokeAt] — it carried on.
  Future<void> updateSleepWoke(int id, DateTime wokeAt) =>
      (update(sleepLogs)..where((s) => s.id.equals(id))).write(
        SleepLogsCompanion(wokeAt: Value(wokeAt)),
      );

  /// Moves a night's both ends — a night booked by itself that grew.
  Future<void> updateSleepTimes(
    int id, {
    required DateTime sleptAt,
    required DateTime wokeAt,
  }) => (update(sleepLogs)..where((s) => s.id.equals(id))).write(
    SleepLogsCompanion(sleptAt: Value(sleptAt), wokeAt: Value(wokeAt)),
  );

  Future<void> deleteSleep(int id) =>
      (delete(sleepLogs)..where((s) => s.id.equals(id))).go();

  /// Nights that ended from the start of [from]'s day on, newest first.
  Stream<List<SleepLogRow>> watchSleepSince(DateTime from) =>
      (select(sleepLogs)
            ..where((s) => s.wokeAt.isBiggerOrEqualValue(startOfDay(from)))
            ..orderBy([(s) => OrderingTerm.desc(s.wokeAt)]))
          .watch();

  // ── Progress photos ────────────────────────────────────────────────────────

  Future<int> addProgressPhoto(String path, {DateTime? at, String? pose}) =>
      into(progressPhotos).insert(
        ProgressPhotosCompanion.insert(
          takenAt: at ?? DateTime.now(),
          path: path,
          pose: Value(pose),
        ),
      );

  /// A new date or pose for a photo; [pose] null leaves it as it is,
  /// [clearPose] takes it away.
  Future<void> updateProgressPhoto(
    int id, {
    DateTime? takenAt,
    String? pose,
    bool clearPose = false,
  }) => (update(progressPhotos)..where((p) => p.id.equals(id))).write(
    ProgressPhotosCompanion(
      takenAt: takenAt == null ? const Value.absent() : Value(takenAt),
      pose: clearPose
          ? const Value(null)
          : pose == null
          ? const Value.absent()
          : Value(pose),
    ),
  );

  Future<void> deleteProgressPhoto(int id) =>
      (delete(progressPhotos)..where((p) => p.id.equals(id))).go();

  /// Oldest first.
  Stream<List<ProgressPhotoRow>> watchProgressPhotos() => (select(
    progressPhotos,
  )..orderBy([(p) => OrderingTerm.asc(p.takenAt)])).watch();

  // ── Cycle ──────────────────────────────────────────────────────────────────

  Future<void> addCycleStart(DateTime day) => into(cycleStarts).insert(
    CycleStartsCompanion.insert(day: dayKey(day)),
    mode: InsertMode.insertOrIgnore,
  );

  Future<void> deleteCycleStart(String day) =>
      (delete(cycleStarts)..where((c) => c.day.equals(day))).go();

  /// Every period start, oldest first.
  Stream<List<DateTime>> watchCycleStarts() =>
      (select(cycleStarts)..orderBy([(c) => OrderingTerm.asc(c.day)]))
          .watch()
          .map((rows) => [for (final r in rows) DateTime.parse(r.day)]);

  // ── Water ──────────────────────────────────────────────────────────────────

  /// Water drunk each day, by `dayKey`.
  Stream<Map<String, int>> watchWaterByDay() =>
      select(waterLogs).watch().map((rows) {
        final byDay = <String, int>{};
        for (final w in rows) {
          final k = dayKey(w.loggedAt);
          byDay[k] = (byDay[k] ?? 0) + w.ml;
        }
        return byDay;
      });

  Future<int> addWater(int ml, {DateTime? at}) => into(
    waterLogs,
  ).insert(WaterLogsCompanion.insert(loggedAt: at ?? DateTime.now(), ml: ml));

  Future<void> deleteWaterLog(int id) =>
      (delete(waterLogs)..where((w) => w.id.equals(id))).go();

  /// Drinks logged from the start of [from]'s day onwards, oldest first.
  Stream<List<WaterLogRow>> watchWaterSince(DateTime from) =>
      (select(waterLogs)
            ..where((w) => w.loggedAt.isBiggerOrEqualValue(startOfDay(from)))
            ..orderBy([(w) => OrderingTerm.asc(w.loggedAt)]))
          .watch();

  // ── Activities logged by hand ─────────────────────────────────────────────

  Future<int> addActivity(ActivitiesCompanion activity) =>
      into(activities).insert(activity);

  Future<void> deleteActivity(int id) =>
      (delete(activities)..where((a) => a.id.equals(id))).go();

  /// Activities started from [from] on, newest first.
  Stream<List<ActivityRow>> watchActivitiesSince(DateTime from) =>
      (select(activities)
            ..where((a) => a.startedAt.isBiggerOrEqualValue(from))
            ..orderBy([(a) => OrderingTerm.desc(a.startedAt)]))
          .watch();

  /// Activities started on [day], oldest first.
  Stream<List<ActivityRow>> watchActivitiesOn(DateTime day) =>
      (select(activities)
            ..where(
              (a) =>
                  a.startedAt.isBiggerOrEqualValue(startOfDay(day)) &
                  a.startedAt.isSmallerThanValue(
                    startOfDay(day).add(const Duration(days: 1)),
                  ),
            )
            ..orderBy([(a) => OrderingTerm.asc(a.startedAt)]))
          .watch();

  // ── Moments ────────────────────────────────────────────────────────────────

  Future<int> addMoment(MomentsCompanion moment) =>
      into(moments).insert(moment);

  /// Every moment, newest first.
  Stream<List<MomentRow>> watchMoments() =>
      (select(moments)..orderBy([(m) => OrderingTerm.desc(m.takenAt)])).watch();

  /// The moment's row only: its file stays until the Undo has passed (see
  /// deleteMoment in features/moments).
  Future<UndoDelete> deleteMomentUndoable(MomentRow moment) async {
    await (delete(moments)..where((m) => m.id.equals(moment.id))).go();
    return () => into(moments).insert(moment, mode: InsertMode.insertOrIgnore);
  }

  // ── Cycling ────────────────────────────────────────────────────────────────

  Future<int> addBikeRide(BikeRidesCompanion ride) =>
      into(bikeRides).insert(ride);

  Future<void> deleteBikeRide(int id) =>
      (delete(bikeRides)..where((r) => r.id.equals(id))).go();

  /// Rides started from the start of [from]'s day onwards, newest first.
  Stream<List<BikeRideRow>> watchBikeRidesSince(DateTime from) =>
      (select(bikeRides)
            ..where((r) => r.startedAt.isBiggerOrEqualValue(startOfDay(from)))
            ..orderBy([(r) => OrderingTerm.desc(r.startedAt)]))
          .watch();

  // ── Food ───────────────────────────────────────────────────────────────────

  /// Saved foods, the most recently eaten first, then never-eaten ones by
  /// name — so the usual breakfast is at the top in the morning.
  Stream<List<FoodRow>> watchFoods() {
    final lastEaten = foodLogs.loggedAt.max();
    final query =
        select(
            foods,
          ).join([leftOuterJoin(foodLogs, foodLogs.foodId.equalsExp(foods.id))])
          ..groupBy([foods.id])
          ..addColumns([lastEaten])
          ..orderBy([
            OrderingTerm(
              expression: lastEaten,
              mode: OrderingMode.desc,
              nulls: NullsOrder.last,
            ),
            OrderingTerm.asc(foods.name.lower()),
          ]);
    return query.watch().map(
      (rows) => [for (final row in rows) row.readTable(foods)],
    );
  }

  /// Creates a saved food ([id] null) or updates one. Logs already made from
  /// it keep the numbers they were logged with.
  Future<int> saveFood({
    int? id,
    required String name,
    required String servingLabel,
    required int kcal,
    required int proteinTenths,
    required int carbsTenths,
    required int fatTenths,
    Value<int?> fiberTenths = const Value.absent(),
    Value<int?> sugarTenths = const Value.absent(),
    Value<int?> sodiumMg = const Value.absent(),
  }) async {
    final row = FoodsCompanion(
      name: Value(name.trim()),
      servingLabel: Value(servingLabel.trim()),
      kcal: Value(kcal),
      proteinTenths: Value(proteinTenths),
      carbsTenths: Value(carbsTenths),
      fatTenths: Value(fatTenths),
      fiberTenths: fiberTenths,
      sugarTenths: sugarTenths,
      sodiumMg: sodiumMg,
    );
    if (id == null) return into(foods).insert(row);
    await (update(foods)..where((f) => f.id.equals(id))).write(row);
    return id;
  }

  /// The saved food scanned with [code] before, if any.
  Future<FoodRow?> foodByBarcode(String code) =>
      (select(foods)
            ..where((f) => f.barcode.equals(code))
            ..limit(1))
          .getSingleOrNull();

  Future<void> setFoodBarcode(int id, String code) => transaction(() async {
    // One food per barcode: a rescan that's saved as a new food moves it.
    await (update(foods)..where((f) => f.barcode.equals(code))).write(
      const FoodsCompanion(barcode: Value(null)),
    );
    await (update(foods)..where((f) => f.id.equals(id))).write(
      FoodsCompanion(barcode: Value(code)),
    );
  });

  Future<FoodRow?> foodById(int id) =>
      (select(foods)..where((f) => f.id.equals(id))).getSingleOrNull();

  /// Logs made from it keep their copy; only the saved food goes.
  Future<void> deleteFood(int id) =>
      (delete(foods)..where((f) => f.id.equals(id))).go();

  Future<int> logFood(
    FoodRow food, {
    required int servingsHundredths,
    required DateTime day,
    required Meal meal,
    DateTime? at,
  }) {
    int scale(int perServing) =>
        (perServing * servingsHundredths / 100).round();
    int? maybe(int? perServing) =>
        perServing == null ? null : scale(perServing);
    return into(foodLogs).insert(
      FoodLogsCompanion.insert(
        day: dayKey(day),
        meal: meal,
        loggedAt: at ?? DateTime.now(),
        foodId: Value(food.id),
        name: food.name,
        servingLabel: Value(food.servingLabel),
        servingsHundredths: Value(servingsHundredths),
        kcal: scale(food.kcal),
        proteinTenths: Value(scale(food.proteinTenths)),
        carbsTenths: Value(scale(food.carbsTenths)),
        fatTenths: Value(scale(food.fatTenths)),
        fiberTenths: Value(maybe(food.fiberTenths)),
        sugarTenths: Value(maybe(food.sugarTenths)),
        sodiumMg: Value(maybe(food.sodiumMg)),
      ),
    );
  }

  /// Food logged from the start of [from]'s day onwards, oldest first — to
  /// find the meals eaten again and again.
  Future<List<FoodLogRow>> foodLogsSince(DateTime from) =>
      (select(foodLogs)
            ..where(
              (l) =>
                  l.day.isBiggerOrEqualValue(dayKey(from)) &
                  // Food planned for later days isn't eaten yet.
                  l.day.isSmallerOrEqualValue(dayKey(DateTime.now())),
            )
            ..orderBy([(l) => OrderingTerm.asc(l.loggedAt)]))
          .get();

  /// Logs [items] again — the same foods and amounts — in [meal] on [day].
  Future<void> relogFoods(
    List<FoodLogRow> items, {
    required DateTime day,
    required Meal meal,
    DateTime? at,
  }) => transaction(() async {
    for (final l in items) {
      await into(foodLogs).insert(
        FoodLogsCompanion.insert(
          day: dayKey(day),
          meal: meal,
          loggedAt: at ?? DateTime.now(),
          foodId: Value(l.foodId),
          name: l.name,
          servingLabel: Value(l.servingLabel),
          servingsHundredths: Value(l.servingsHundredths),
          kcal: l.kcal,
          proteinTenths: Value(l.proteinTenths),
          carbsTenths: Value(l.carbsTenths),
          fatTenths: Value(l.fatTenths),
          fiberTenths: Value(l.fiberTenths),
          sugarTenths: Value(l.sugarTenths),
          sodiumMg: Value(l.sodiumMg),
        ),
      );
    }
  });

  /// Calories (and macros, if known) without a saved food.
  Future<int> quickAddFood({
    required DateTime day,
    required Meal meal,
    required int kcal,
    String? name,
    int proteinTenths = 0,
    int carbsTenths = 0,
    int fatTenths = 0,
    DateTime? at,
  }) => into(foodLogs).insert(
    FoodLogsCompanion.insert(
      day: dayKey(day),
      meal: meal,
      loggedAt: at ?? DateTime.now(),
      name: (name == null || name.trim().isEmpty) ? 'Quick add' : name.trim(),
      kcal: kcal,
      proteinTenths: Value(proteinTenths),
      carbsTenths: Value(carbsTenths),
      fatTenths: Value(fatTenths),
    ),
  );

  /// Changes how much was eaten, scaling the log's own numbers — so it works
  /// even after the saved food was edited or deleted — and/or its meal.
  Future<void> updateFoodLog(
    FoodLogRow log, {
    int? servingsHundredths,
    Meal? meal,
  }) {
    final from = log.servingsHundredths;
    final to = servingsHundredths;
    final rescale = from != null && from > 0 && to != null && to != from;
    int scale(int total) => (total * to! / from!).round();
    Value<int?> maybe(int? total) =>
        !rescale || total == null ? const Value.absent() : Value(scale(total));
    return (update(foodLogs)..where((f) => f.id.equals(log.id))).write(
      FoodLogsCompanion(
        meal: meal == null ? const Value.absent() : Value(meal),
        servingsHundredths: rescale ? Value(to) : const Value.absent(),
        kcal: rescale ? Value(scale(log.kcal)) : const Value.absent(),
        proteinTenths: rescale
            ? Value(scale(log.proteinTenths))
            : const Value.absent(),
        carbsTenths: rescale
            ? Value(scale(log.carbsTenths))
            : const Value.absent(),
        fatTenths: rescale ? Value(scale(log.fatTenths)) : const Value.absent(),
        fiberTenths: maybe(log.fiberTenths),
        sugarTenths: maybe(log.sugarTenths),
        sodiumMg: maybe(log.sodiumMg),
      ),
    );
  }

  Future<void> deleteFoodLog(int id) =>
      (delete(foodLogs)..where((f) => f.id.equals(id))).go();

  /// Logs everything eaten at [meal] on [from] again on [to] — "same
  /// breakfast as yesterday". Copies keep their numbers; returns how many.
  Future<int> copyMeal({
    required DateTime from,
    required DateTime to,
    required Meal meal,
    DateTime? at,
  }) => transaction(() async {
    final source =
        await (select(foodLogs)
              ..where(
                (f) => f.day.equals(dayKey(from)) & f.meal.equalsValue(meal),
              )
              ..orderBy([(f) => OrderingTerm.asc(f.loggedAt)]))
            .get();
    final when = at ?? momentOn(to);
    await batch(
      (b) => b.insertAll(foodLogs, [
        for (final log in source)
          log
              .toCompanion(false)
              .copyWith(
                id: const Value.absent(),
                day: Value(dayKey(to)),
                loggedAt: Value(when),
              ),
      ]),
    );
    return source.length;
  });

  /// Puts back a deleted log as it was — an undo of [deleteFoodLog]. A saved
  /// food deleted in between is unlinked rather than failing the undo.
  Future<void> restoreFoodLog(FoodLogRow log) async {
    final food = log.foodId == null ? null : await foodById(log.foodId!);
    await into(foodLogs).insert(
      food == null ? log.copyWith(foodId: const Value(null)) : log,
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// Calories and protein (tenths of a gram) per day logged, by `dayKey`,
  /// from [from] up to (not including) [until].
  Stream<Map<String, ({int kcal, int proteinTenths})>> watchDailyNutrition(
    DateTime from,
    DateTime until,
  ) {
    final kcal = foodLogs.kcal.sum();
    final protein = foodLogs.proteinTenths.sum();
    final query = selectOnly(foodLogs)
      ..addColumns([foodLogs.day, kcal, protein])
      ..where(
        foodLogs.day.isBiggerOrEqualValue(dayKey(from)) &
            foodLogs.day.isSmallerThanValue(dayKey(until)),
      )
      ..groupBy([foodLogs.day]);
    return query.watch().map(
      (rows) => {
        for (final r in rows)
          r.read(foodLogs.day)!: (
            kcal: r.read(kcal) ?? 0,
            proteinTenths: r.read(protein) ?? 0,
          ),
      },
    );
  }

  /// Everything eaten on [day], in the order it was logged.
  /// Food logged on the days [from] to [to], both included.
  Stream<List<FoodLogRow>> watchFoodLogsBetween(DateTime from, DateTime to) =>
      (select(foodLogs)..where(
            (f) =>
                f.day.isBiggerOrEqualValue(dayKey(from)) &
                f.day.isSmallerOrEqualValue(dayKey(to)),
          ))
          .watch();

  Stream<List<FoodLogRow>> watchFoodLogs(DateTime day) =>
      (select(foodLogs)
            ..where((f) => f.day.equals(dayKey(day)))
            ..orderBy([
              (f) => OrderingTerm.asc(f.loggedAt),
              (f) => OrderingTerm.asc(f.id),
            ]))
          .watch();

  // ── Food units ─────────────────────────────────────────────────────────────

  /// [foodId]'s own measures ("1 katori" = 1.5 servings), smallest first.
  Stream<List<FoodUnitRow>> watchFoodUnits(int foodId) =>
      (select(foodUnits)
            ..where((u) => u.foodId.equals(foodId))
            ..orderBy([(u) => OrderingTerm.asc(u.servingsHundredths)]))
          .watch();

  Future<int> addFoodUnit(
    int foodId, {
    required String label,
    required int servingsHundredths,
  }) => into(foodUnits).insert(
    FoodUnitsCompanion.insert(
      foodId: foodId,
      label: label.trim(),
      servingsHundredths: servingsHundredths,
    ),
  );

  /// Returns how to put it back.
  Future<Future<void> Function()> deleteFoodUnit(int id) async {
    final row = await (select(
      foodUnits,
    )..where((u) => u.id.equals(id))).getSingle();
    await (delete(foodUnits)..where((u) => u.id.equals(id))).go();
    return () => into(foodUnits).insert(row, mode: InsertMode.insertOrIgnore);
  }

  // ── Playlists ──────────────────────────────────────────────────────────────

  Stream<List<PlaylistRow>> watchPlaylists() =>
      (select(playlists)..orderBy([(p) => OrderingTerm.asc(p.name)])).watch();

  Future<int> createPlaylist(String name) =>
      into(playlists).insert(PlaylistsCompanion.insert(name: name.trim()));

  Future<void> renamePlaylist(int id, String name) =>
      (update(playlists)..where((p) => p.id.equals(id))).write(
        PlaylistsCompanion(name: Value(name.trim())),
      );

  /// Deletes the playlist (its songs go with it); returns how to undo.
  Future<Future<void> Function()> deletePlaylist(int id) async {
    final list = await (select(
      playlists,
    )..where((p) => p.id.equals(id))).getSingle();
    final songs = await (select(
      playlistSongs,
    )..where((s) => s.playlistId.equals(id))).get();
    await (delete(playlists)..where((p) => p.id.equals(id))).go();
    return () => transaction(() async {
      await into(playlists).insert(list, mode: InsertMode.insertOrIgnore);
      for (final s in songs) {
        await into(playlistSongs).insert(s, mode: InsertMode.insertOrIgnore);
      }
    });
  }

  Stream<List<PlaylistSongRow>> watchPlaylistSongs(int id) =>
      (select(playlistSongs)
            ..where((s) => s.playlistId.equals(id))
            ..orderBy([(s) => OrderingTerm.asc(s.sort)]))
          .watch();

  /// How many songs each playlist has, by id.
  Stream<Map<int, int>> watchPlaylistCounts() {
    final count = playlistSongs.id.count();
    final q = selectOnly(playlistSongs)
      ..addColumns([playlistSongs.playlistId, count])
      ..groupBy([playlistSongs.playlistId]);
    return q.watch().map(
      (rows) => {
        for (final r in rows)
          r.read(playlistSongs.playlistId)!: r.read(count) ?? 0,
      },
    );
  }

  /// Adds [songs] at the end of playlist [id], skipping ones already in it.
  /// Returns how many went in.
  Future<int> addToPlaylist(
    int id,
    List<({String uri, String title, String? artist})> songs,
  ) => transaction(() async {
    final have = await (select(
      playlistSongs,
    )..where((s) => s.playlistId.equals(id))).get();
    final known = {for (final s in have) s.uri};
    var sort = have.fold<int>(0, (m, s) => s.sort >= m ? s.sort + 1 : m);
    var added = 0;
    for (final song in songs) {
      if (!known.add(song.uri)) continue;
      await into(playlistSongs).insert(
        PlaylistSongsCompanion.insert(
          playlistId: id,
          uri: song.uri,
          title: song.title,
          artist: Value(song.artist),
          sort: sort++,
        ),
      );
      added++;
    }
    return added;
  });

  Future<void> removeFromPlaylist(int rowId) =>
      (delete(playlistSongs)..where((s) => s.id.equals(rowId))).go();

  Future<void> restorePlaylistSong(PlaylistSongRow row) =>
      into(playlistSongs).insert(row, mode: InsertMode.insertOrIgnore);

  /// Puts playlist [id]'s songs in the order of [rowIds].
  Future<void> reorderPlaylist(int id, List<int> rowIds) =>
      transaction(() async {
        for (final (i, rowId) in rowIds.indexed) {
          await (update(playlistSongs)
                ..where((s) => s.id.equals(rowId) & s.playlistId.equals(id)))
              .write(PlaylistSongsCompanion(sort: Value(i)));
        }
      });

  // ── Repeating food ─────────────────────────────────────────────────────────

  /// Makes [log] go in by itself on [weekdays] (bit 0 Monday … bit 6
  /// Sunday), from the next such day on — [log] is already this one's.
  Future<int> repeatFoodLog(FoodLogRow log, {required int weekdays}) =>
      into(repeatFoods).insert(
        RepeatFoodsCompanion.insert(
          name: log.name,
          meal: log.meal,
          weekdays: Value(weekdays),
          foodId: Value(log.foodId),
          servingLabel: Value(log.servingLabel),
          servingsHundredths: Value(log.servingsHundredths),
          kcal: log.kcal,
          proteinTenths: Value(log.proteinTenths),
          carbsTenths: Value(log.carbsTenths),
          fatTenths: Value(log.fatTenths),
          fiberTenths: Value(log.fiberTenths),
          sugarTenths: Value(log.sugarTenths),
          sodiumMg: Value(log.sodiumMg),
          lastDay: Value(log.day),
        ),
      );

  Stream<List<RepeatFoodRow>> watchRepeatFoods() =>
      (select(repeatFoods)..orderBy([
            (r) => OrderingTerm.asc(r.meal),
            (r) => OrderingTerm.asc(r.id),
          ]))
          .watch();

  Future<void> setRepeatWeekdays(int id, int weekdays) =>
      (update(repeatFoods)..where((r) => r.id.equals(id))).write(
        RepeatFoodsCompanion(weekdays: Value(weekdays)),
      );

  Future<void> deleteRepeatFood(int id) =>
      (delete(repeatFoods)..where((r) => r.id.equals(id))).go();

  /// An undo of [deleteRepeatFood].
  Future<void> restoreRepeatFood(RepeatFoodRow row) async {
    final food = row.foodId == null ? null : await foodById(row.foodId!);
    await into(repeatFoods).insert(
      food == null ? row.copyWith(foodId: const Value(null)) : row,
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// Logs each repeating food due on [day] that hasn't gone in yet, and
  /// returns how many did. Once a day each: deleting one that went in today
  /// doesn't bring it back.
  Future<int> applyRepeatFoods(DateTime day, {DateTime? now}) =>
      transaction(() async {
        final key = dayKey(day);
        final bit = 1 << (day.weekday - 1);
        var added = 0;
        for (final r in await select(repeatFoods).get()) {
          if (r.weekdays & bit == 0) continue;
          if (r.lastDay != null && r.lastDay!.compareTo(key) >= 0) continue;
          await into(foodLogs).insert(
            FoodLogsCompanion.insert(
              day: key,
              meal: r.meal,
              loggedAt: now ?? DateTime.now(),
              foodId: Value(r.foodId),
              name: r.name,
              servingLabel: Value(r.servingLabel),
              servingsHundredths: Value(r.servingsHundredths),
              kcal: r.kcal,
              proteinTenths: Value(r.proteinTenths),
              carbsTenths: Value(r.carbsTenths),
              fatTenths: Value(r.fatTenths),
              fiberTenths: Value(r.fiberTenths),
              sugarTenths: Value(r.sugarTenths),
              sodiumMg: Value(r.sodiumMg),
            ),
          );
          await (update(repeatFoods)..where((x) => x.id.equals(r.id))).write(
            RepeatFoodsCompanion(lastDay: Value(key)),
          );
          added++;
        }
        return added;
      });

  // ── Fasting ────────────────────────────────────────────────────────────────

  /// Starts a fast of [hours] at [at] (now by default).
  Future<void> startFast({required int hours, DateTime? at}) => updateSettings(
    SettingsCompanion(
      fastStartedAt: Value(at ?? DateTime.now()),
      fastHours: Value(hours),
    ),
  );

  /// Moves the start of the fast running now — "I stopped eating at 8".
  Future<void> moveFastStart(DateTime at) =>
      updateSettings(SettingsCompanion(fastStartedAt: Value(at)));

  /// Ends the fast running now and keeps it, unless it lasted under a
  /// minute (started by mistake). Returns the kept fast's id.
  Future<int?> endFast({DateTime? at}) => transaction(() async {
    final settings = await getSettings();
    final start = settings.fastStartedAt;
    if (start == null) return null;
    await updateSettings(const SettingsCompanion(fastStartedAt: Value(null)));
    final end = at ?? DateTime.now();
    if (end.difference(start) < const Duration(minutes: 1)) return null;
    return into(fasts).insert(
      FastsCompanion.insert(
        startedAt: start,
        endedAt: end,
        goalHours: settings.fastHours,
      ),
    );
  });

  /// Takes back [endFast]: the fast runs again from its start.
  Future<void> resumeFast(FastRow fast) => transaction(() async {
    await deleteFast(fast.id);
    await updateSettings(
      SettingsCompanion(
        fastStartedAt: Value(fast.startedAt),
        fastHours: Value(fast.goalHours),
      ),
    );
  });

  Stream<List<FastRow>> watchFasts() =>
      (select(fasts)..orderBy([(f) => OrderingTerm.desc(f.startedAt)])).watch();

  Future<void> deleteFast(int id) =>
      (delete(fasts)..where((f) => f.id.equals(id))).go();

  Future<void> restoreFast(FastRow fast) =>
      into(fasts).insert(fast, mode: InsertMode.insertOrIgnore);

  // ── Steps ──────────────────────────────────────────────────────────────────

  /// Books one reading of the step counter. [bootTime] is when the phone
  /// last booted — if that is after the previous reading, the counter has
  /// restarted from zero in between.
  ///
  /// Steps walked while nothing was reading are booked to the day of the
  /// reading that finally notices them; the counter can't say when they
  /// happened. The background service keeps that gap to a few minutes.
  ///
  /// A reading no newer than the last one booked is ignored. Readings arrive
  /// from two places — live while the app is open, and the background
  /// service's log replayed on the next launch — so an old logged reading can
  /// turn up after a newer live one. Booking it would look like the counter
  /// went down, i.e. a reboot, and count the whole total again. Skipping it
  /// loses nothing: the counter is cumulative, so the next reading carries it.
  Future<void> recordStepCounter({
    required int counter,
    required DateTime bootTime,
    DateTime? now,
  }) => transaction(() async {
    final at = now ?? DateTime.now();
    final mark = await select(stepWatermarks).getSingleOrNull();
    if (mark != null && !at.isAfter(mark.readAt)) return;
    final delta = stepDelta(
      previous: mark?.counter,
      current: counter,
      rebootedSince: mark != null && bootTime.isAfter(mark.readAt),
    );
    if (delta > 0) {
      await into(dailySteps).insert(
        DailyStepsCompanion.insert(day: dayKey(at), steps: Value(delta)),
        onConflict: DoUpdate(
          (old) =>
              DailyStepsCompanion.custom(steps: old.steps + Constant(delta)),
        ),
      );
      await into(hourlySteps).insert(
        HourlyStepsCompanion.insert(
          day: dayKey(at),
          hour: at.hour,
          steps: Value(delta),
        ),
        onConflict: DoUpdate(
          (old) =>
              HourlyStepsCompanion.custom(steps: old.steps + Constant(delta)),
        ),
      );
    }
    // `id` must be explicit: an INTEGER PRIMARY KEY is SQLite's rowid, so
    // leaving it out allocates a fresh row instead of using the default 1.
    await into(stepWatermarks).insertOnConflictUpdate(
      StepWatermarksCompanion.insert(
        id: const Value(1),
        counter: counter,
        readAt: at,
      ),
    );
  });

  // ── Walks, runs and rides that log themselves ───────────────────────────

  /// The latest weigh-in and the height, for calories and stride. Null for
  /// what isn't known.
  Future<({int? weightGrams, int? heightMm})> bodySize() async {
    final weight =
        await (select(bodyEntries)
              ..where((e) => e.metric.equalsValue(BodyMetric.weight))
              ..orderBy([(e) => OrderingTerm.desc(e.measuredAt)])
              ..limit(1))
            .getSingleOrNull();
    return (
      weightGrams: weight?.value,
      heightMm: (await getSettings()).heightMm,
    );
  }

  /// The workouts, rides and activities already logged between [from] and
  /// [to]. Two that only meet at the edge, like a walk to the bike and the
  /// ride after it, don't count.
  Future<List<DataClass>> loggedBetween(DateTime from, DateTime to) async {
    const slack = Duration(minutes: 1);
    final start = from.add(slack), end = to.subtract(slack);
    bool overlaps(DateTime a, DateTime b) =>
        a.isBefore(end) && b.isAfter(start);
    final since = from.subtract(const Duration(hours: 12));
    return [
      for (final w in await (select(
        workouts,
      )..where((w) => w.startedAt.isBetweenValues(since, to))).get())
        // One never finished counts for an hour, not for ever.
        if (overlaps(
          w.startedAt,
          w.endedAt ?? w.startedAt.add(const Duration(hours: 1)),
        ))
          w,
      for (final r in await (select(
        bikeRides,
      )..where((r) => r.startedAt.isBetweenValues(since, to))).get())
        if (overlaps(r.startedAt, r.endedAt)) r,
      for (final a in await (select(
        activities,
      )..where((a) => a.startedAt.isBetweenValues(since, to))).get())
        if (overlaps(
          a.startedAt,
          a.startedAt.add(Duration(minutes: a.minutes)),
        ))
          a,
    ];
  }

  // ── Trips from ExoMaps ──────────────────────────────────────────────────

  Stream<List<TripRow>> watchTrips() =>
      (select(trips)..orderBy([(t) => OrderingTerm.desc(t.startedAt)])).watch();

  Stream<TripRow?> watchTrip(String id) =>
      (select(trips)..where((t) => t.id.equals(id))).watchSingleOrNull();

  /// Saves [rows], replacing ones already here. Returns the new ones.
  Future<List<TripRow>> saveTrips(List<TripRow> rows) => transaction(() async {
    final known = {
      for (final id in await (selectOnly(
        trips,
      )..addColumns([trips.id])).map((r) => r.read(trips.id)!).get())
        id,
    };
    await batch((b) => b.insertAllOnConflictUpdate(trips, rows));
    return [
      for (final r in rows)
        if (!known.contains(r.id)) r,
    ];
  });

  /// Forgets where the user went: the trips, and the routes they gave to
  /// rides. The rides themselves stay. (One found by FITNS has no GPS of its
  /// own, so any route on it came from ExoMaps.)
  Future<void> deleteTrips() => transaction(() async {
    await delete(trips).go();
    await (update(bikeRides)..where((r) => r.auto.equals(true))).write(
      const BikeRidesCompanion(route: Value(null)),
    );
  });

  Future<int> countTrips() async {
    final n = countAll();
    return (await (selectOnly(
      trips,
    )..addColumns([n])).map((r) => r.read(n)).getSingle())!;
  }

  /// Health Connect's daily step totals, by `dayKey`: each day becomes the
  /// larger of the two counts, so importing never lowers one. Returns how
  /// many days went up.
  Future<int> importDailySteps(Map<String, int> byDay) => transaction(() async {
    var raised = 0;
    for (final MapEntry(key: day, value: steps) in byDay.entries) {
      if (steps <= 0) continue;
      final current = await (select(
        dailySteps,
      )..where((d) => d.day.equals(day))).getSingleOrNull();
      if (current != null && current.steps >= steps) continue;
      await into(dailySteps).insertOnConflictUpdate(
        DailyStepsCompanion.insert(day: day, steps: Value(steps)),
      );
      raised++;
    }
    return raised;
  });

  /// Weigh-ins from elsewhere; one within a minute of an existing weigh-in
  /// is the same one and skipped. Returns how many were added.
  Future<int> importWeighIns(List<({DateTime at, int grams})> weighIns) =>
      transaction(() async {
        var added = 0;
        for (final w in weighIns) {
          final near =
              await (select(bodyEntries)
                    ..where(
                      (e) =>
                          e.metric.equalsValue(BodyMetric.weight) &
                          e.measuredAt.isBetweenValues(
                            w.at.subtract(const Duration(minutes: 1)),
                            w.at.add(const Duration(minutes: 1)),
                          ),
                    )
                    ..limit(1))
                  .getSingleOrNull();
          if (near != null) continue;
          await addBodyEntries(w.at, {BodyMetric.weight: w.grams});
          added++;
        }
        return added;
      });

  Stream<int> watchStepsOn(DateTime day) =>
      (select(dailySteps)..where((d) => d.day.equals(dayKey(day))))
          .watchSingleOrNull()
          .map((row) => row?.steps ?? 0);

  /// Days with steps from [from] onwards, oldest first. Days with none have
  /// no row.
  Stream<List<DailyStepRow>> watchStepsSince(DateTime from) =>
      (select(dailySteps)
            ..where((d) => d.day.isBiggerOrEqualValue(dayKey(from)))
            ..orderBy([(d) => OrderingTerm.asc(d.day)]))
          .watch();

  /// [day]'s steps per hour, as 24 counts from midnight. All zero for a day
  /// from before hourly counts were kept.
  Stream<List<int>> watchHourlySteps(DateTime day) =>
      (select(
        hourlySteps,
      )..where((h) => h.day.equals(dayKey(day)))).watch().map((rows) {
        final hours = List.filled(24, 0);
        for (final r in rows) {
          if (r.hour >= 0 && r.hour < 24) hours[r.hour] += r.steps;
        }
        return hours;
      });

  /// Steps per hour for each day from [from] up to (not including) [until],
  /// by `dayKey` — the "usual day" the Steps page projects from.
  Future<Map<String, List<int>>> hourlyStepsBetween(
    DateTime from,
    DateTime until,
  ) async {
    final rows =
        await (select(hourlySteps)..where(
              (h) =>
                  h.day.isBiggerOrEqualValue(dayKey(from)) &
                  h.day.isSmallerThanValue(dayKey(until)),
            ))
            .get();
    final byDay = <String, List<int>>{};
    for (final r in rows) {
      if (r.hour < 0 || r.hour > 23) continue;
      byDay.putIfAbsent(r.day, () => List.filled(24, 0))[r.hour] += r.steps;
    }
    return byDay;
  }

  /// Every day with steps, oldest first — one small row per day, so the
  /// Steps page reads it whole for streaks and records.
  Stream<List<DailyStepRow>> watchAllDailySteps() =>
      (select(dailySteps)..orderBy([(d) => OrderingTerm.asc(d.day)])).watch();
}
