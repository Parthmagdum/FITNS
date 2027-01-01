// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('light'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<UnitSystem, String> unitSystem =
      GeneratedColumn<String>(
        'unit_system',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(UnitSystem.metric.name),
      ).withConverter<UnitSystem>($SettingsTable.$converterunitSystem);
  static const VerificationMeta _heightMmMeta = const VerificationMeta(
    'heightMm',
  );
  @override
  late final GeneratedColumn<int> heightMm = GeneratedColumn<int>(
    'height_mm',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyStepGoalMeta = const VerificationMeta(
    'dailyStepGoal',
  );
  @override
  late final GeneratedColumn<int> dailyStepGoal = GeneratedColumn<int>(
    'daily_step_goal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(8000),
  );
  static const VerificationMeta _allDayStepsMeta = const VerificationMeta(
    'allDaySteps',
  );
  @override
  late final GeneratedColumn<bool> allDaySteps = GeneratedColumn<bool>(
    'all_day_steps',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("all_day_steps" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _defaultRestSecondsMeta =
      const VerificationMeta('defaultRestSeconds');
  @override
  late final GeneratedColumn<int> defaultRestSeconds = GeneratedColumn<int>(
    'default_rest_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(90),
  );
  static const VerificationMeta _waterGoalMlMeta = const VerificationMeta(
    'waterGoalMl',
  );
  @override
  late final GeneratedColumn<int> waterGoalMl = GeneratedColumn<int>(
    'water_goal_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2000),
  );
  static const VerificationMeta _waterPresetsMlMeta = const VerificationMeta(
    'waterPresetsMl',
  );
  @override
  late final GeneratedColumn<String> waterPresetsMl = GeneratedColumn<String>(
    'water_presets_ml',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('250,500,750'),
  );
  static const VerificationMeta _calorieGoalMeta = const VerificationMeta(
    'calorieGoal',
  );
  @override
  late final GeneratedColumn<int> calorieGoal = GeneratedColumn<int>(
    'calorie_goal',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinGoalGMeta = const VerificationMeta(
    'proteinGoalG',
  );
  @override
  late final GeneratedColumn<int> proteinGoalG = GeneratedColumn<int>(
    'protein_goal_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsGoalGMeta = const VerificationMeta(
    'carbsGoalG',
  );
  @override
  late final GeneratedColumn<int> carbsGoalG = GeneratedColumn<int>(
    'carbs_goal_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatGoalGMeta = const VerificationMeta(
    'fatGoalG',
  );
  @override
  late final GeneratedColumn<int> fatGoalG = GeneratedColumn<int>(
    'fat_goal_g',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _birthYearMeta = const VerificationMeta(
    'birthYear',
  );
  @override
  late final GeneratedColumn<int> birthYear = GeneratedColumn<int>(
    'birth_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Sex?, String> sex =
      GeneratedColumn<String>(
        'sex',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Sex?>($SettingsTable.$convertersexn);
  @override
  late final GeneratedColumnWithTypeConverter<ActivityLevel?, String>
  activityLevel = GeneratedColumn<String>(
    'activity_level',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<ActivityLevel?>($SettingsTable.$converteractivityLeveln);
  static const VerificationMeta _activePlaceIdMeta = const VerificationMeta(
    'activePlaceId',
  );
  @override
  late final GeneratedColumn<int> activePlaceId = GeneratedColumn<int>(
    'active_place_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lowImpactOnlyMeta = const VerificationMeta(
    'lowImpactOnly',
  );
  @override
  late final GeneratedColumn<bool> lowImpactOnly = GeneratedColumn<bool>(
    'low_impact_only',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("low_impact_only" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<WeightGoal?, String> weightGoal =
      GeneratedColumn<String>(
        'weight_goal',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<WeightGoal?>($SettingsTable.$converterweightGoaln);
  static const VerificationMeta _targetWeightGramsMeta = const VerificationMeta(
    'targetWeightGrams',
  );
  @override
  late final GeneratedColumn<int> targetWeightGrams = GeneratedColumn<int>(
    'target_weight_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weeklyChangeGramsMeta = const VerificationMeta(
    'weeklyChangeGrams',
  );
  @override
  late final GeneratedColumn<int> weeklyChangeGrams = GeneratedColumn<int>(
    'weekly_change_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _goalStartWeightGramsMeta =
      const VerificationMeta('goalStartWeightGrams');
  @override
  late final GeneratedColumn<int> goalStartWeightGrams = GeneratedColumn<int>(
    'goal_start_weight_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _goalSetAtMeta = const VerificationMeta(
    'goalSetAt',
  );
  @override
  late final GeneratedColumn<DateTime> goalSetAt = GeneratedColumn<DateTime>(
    'goal_set_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _trainingDaysPerWeekMeta =
      const VerificationMeta('trainingDaysPerWeek');
  @override
  late final GeneratedColumn<int> trainingDaysPerWeek = GeneratedColumn<int>(
    'training_days_per_week',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DietType?, String> dietType =
      GeneratedColumn<String>(
        'diet_type',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DietType?>($SettingsTable.$converterdietTypen);
  static const VerificationMeta _lastCheckInAtMeta = const VerificationMeta(
    'lastCheckInAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastCheckInAt =
      GeneratedColumn<DateTime>(
        'last_check_in_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _workoutReminderMinuteMeta =
      const VerificationMeta('workoutReminderMinute');
  @override
  late final GeneratedColumn<int> workoutReminderMinute = GeneratedColumn<int>(
    'workout_reminder_minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _workoutReminderDaysMeta =
      const VerificationMeta('workoutReminderDays');
  @override
  late final GeneratedColumn<int> workoutReminderDays = GeneratedColumn<int>(
    'workout_reminder_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0x7f),
  );
  static const VerificationMeta _waterRemindersMeta = const VerificationMeta(
    'waterReminders',
  );
  @override
  late final GeneratedColumn<bool> waterReminders = GeneratedColumn<bool>(
    'water_reminders',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("water_reminders" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _waterIntervalMinutesMeta =
      const VerificationMeta('waterIntervalMinutes');
  @override
  late final GeneratedColumn<int> waterIntervalMinutes = GeneratedColumn<int>(
    'water_interval_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(120),
  );
  static const VerificationMeta _waterStartMinuteMeta = const VerificationMeta(
    'waterStartMinute',
  );
  @override
  late final GeneratedColumn<int> waterStartMinute = GeneratedColumn<int>(
    'water_start_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(9 * 60),
  );
  static const VerificationMeta _waterEndMinuteMeta = const VerificationMeta(
    'waterEndMinute',
  );
  @override
  late final GeneratedColumn<int> waterEndMinute = GeneratedColumn<int>(
    'water_end_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(21 * 60),
  );
  static const VerificationMeta _waterInNotificationBarMeta =
      const VerificationMeta('waterInNotificationBar');
  @override
  late final GeneratedColumn<bool> waterInNotificationBar =
      GeneratedColumn<bool>(
        'water_in_notification_bar',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("water_in_notification_bar" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _mealRemindersMeta = const VerificationMeta(
    'mealReminders',
  );
  @override
  late final GeneratedColumn<bool> mealReminders = GeneratedColumn<bool>(
    'meal_reminders',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("meal_reminders" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _autoSleepMeta = const VerificationMeta(
    'autoSleep',
  );
  @override
  late final GeneratedColumn<bool> autoSleep = GeneratedColumn<bool>(
    'auto_sleep',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_sleep" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _fontFamilyMeta = const VerificationMeta(
    'fontFamily',
  );
  @override
  late final GeneratedColumn<String> fontFamily = GeneratedColumn<String>(
    'font_family',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('inter'),
  );
  static const VerificationMeta _dreamBodyPathMeta = const VerificationMeta(
    'dreamBodyPath',
  );
  @override
  late final GeneratedColumn<String> dreamBodyPath = GeneratedColumn<String>(
    'dream_body_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bedtimeReminderMinuteMeta =
      const VerificationMeta('bedtimeReminderMinute');
  @override
  late final GeneratedColumn<int> bedtimeReminderMinute = GeneratedColumn<int>(
    'bedtime_reminder_minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weighInReminderMinuteMeta =
      const VerificationMeta('weighInReminderMinute');
  @override
  late final GeneratedColumn<int> weighInReminderMinute = GeneratedColumn<int>(
    'weigh_in_reminder_minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weighInReminderWeekdayMeta =
      const VerificationMeta('weighInReminderWeekday');
  @override
  late final GeneratedColumn<int> weighInReminderWeekday = GeneratedColumn<int>(
    'weigh_in_reminder_weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _cycleTrackingMeta = const VerificationMeta(
    'cycleTracking',
  );
  @override
  late final GeneratedColumn<bool> cycleTracking = GeneratedColumn<bool>(
    'cycle_tracking',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("cycle_tracking" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _healthConnectMeta = const VerificationMeta(
    'healthConnect',
  );
  @override
  late final GeneratedColumn<bool> healthConnect = GeneratedColumn<bool>(
    'health_connect',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("health_connect" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _exerciseAnimationsMeta =
      const VerificationMeta('exerciseAnimations');
  @override
  late final GeneratedColumn<bool> exerciseAnimations = GeneratedColumn<bool>(
    'exercise_animations',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("exercise_animations" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _setupDoneMeta = const VerificationMeta(
    'setupDone',
  );
  @override
  late final GeneratedColumn<bool> setupDone = GeneratedColumn<bool>(
    'setup_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("setup_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _tipsSeenMeta = const VerificationMeta(
    'tipsSeen',
  );
  @override
  late final GeneratedColumn<bool> tipsSeen = GeneratedColumn<bool>(
    'tips_seen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tips_seen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _swipeHintDoneMeta = const VerificationMeta(
    'swipeHintDone',
  );
  @override
  late final GeneratedColumn<bool> swipeHintDone = GeneratedColumn<bool>(
    'swipe_hint_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("swipe_hint_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _holdHintDoneMeta = const VerificationMeta(
    'holdHintDone',
  );
  @override
  late final GeneratedColumn<bool> holdHintDone = GeneratedColumn<bool>(
    'hold_hint_done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hold_hint_done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _navStyleMeta = const VerificationMeta(
    'navStyle',
  );
  @override
  late final GeneratedColumn<String> navStyle = GeneratedColumn<String>(
    'nav_style',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('bar'),
  );
  static const VerificationMeta _tabBarStyleMeta = const VerificationMeta(
    'tabBarStyle',
  );
  @override
  late final GeneratedColumn<String> tabBarStyle = GeneratedColumn<String>(
    'tab_bar_style',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('floating'),
  );
  static const VerificationMeta _tabLabelsMeta = const VerificationMeta(
    'tabLabels',
  );
  @override
  late final GeneratedColumn<bool> tabLabels = GeneratedColumn<bool>(
    'tab_labels',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("tab_labels" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _navExtraInsetMeta = const VerificationMeta(
    'navExtraInset',
  );
  @override
  late final GeneratedColumn<int> navExtraInset = GeneratedColumn<int>(
    'nav_extra_inset',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _holdShortcutsMeta = const VerificationMeta(
    'holdShortcuts',
  );
  @override
  late final GeneratedColumn<String> holdShortcuts = GeneratedColumn<String>(
    'hold_shortcuts',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _holdTabsMeta = const VerificationMeta(
    'holdTabs',
  );
  @override
  late final GeneratedColumn<bool> holdTabs = GeneratedColumn<bool>(
    'hold_tabs',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hold_tabs" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _glassBackdropMeta = const VerificationMeta(
    'glassBackdrop',
  );
  @override
  late final GeneratedColumn<String> glassBackdrop = GeneratedColumn<String>(
    'glass_backdrop',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('aurora'),
  );
  static const VerificationMeta _restRingMeta = const VerificationMeta(
    'restRing',
  );
  @override
  late final GeneratedColumn<bool> restRing = GeneratedColumn<bool>(
    'rest_ring',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("rest_ring" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _accentColorMeta = const VerificationMeta(
    'accentColor',
  );
  @override
  late final GeneratedColumn<String> accentColor = GeneratedColumn<String>(
    'accent_color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('orange'),
  );
  static const VerificationMeta _fastStartedAtMeta = const VerificationMeta(
    'fastStartedAt',
  );
  @override
  late final GeneratedColumn<DateTime> fastStartedAt =
      GeneratedColumn<DateTime>(
        'fast_started_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _fastHoursMeta = const VerificationMeta(
    'fastHours',
  );
  @override
  late final GeneratedColumn<int> fastHours = GeneratedColumn<int>(
    'fast_hours',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(16),
  );
  static const VerificationMeta _voiceCuesMeta = const VerificationMeta(
    'voiceCues',
  );
  @override
  late final GeneratedColumn<bool> voiceCues = GeneratedColumn<bool>(
    'voice_cues',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("voice_cues" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _sleepPendingMeta = const VerificationMeta(
    'sleepPending',
  );
  @override
  late final GeneratedColumn<String> sleepPending = GeneratedColumn<String>(
    'sleep_pending',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _energyUnitMeta = const VerificationMeta(
    'energyUnit',
  );
  @override
  late final GeneratedColumn<String> energyUnit = GeneratedColumn<String>(
    'energy_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('kcal'),
  );
  static const VerificationMeta _photoReminderMinuteMeta =
      const VerificationMeta('photoReminderMinute');
  @override
  late final GeneratedColumn<int> photoReminderMinute = GeneratedColumn<int>(
    'photo_reminder_minute',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heartRateDeviceMeta = const VerificationMeta(
    'heartRateDevice',
  );
  @override
  late final GeneratedColumn<String> heartRateDevice = GeneratedColumn<String>(
    'heart_rate_device',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heartRateNameMeta = const VerificationMeta(
    'heartRateName',
  );
  @override
  late final GeneratedColumn<String> heartRateName = GeneratedColumn<String>(
    'heart_rate_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _musicSoundMeta = const VerificationMeta(
    'musicSound',
  );
  @override
  late final GeneratedColumn<String> musicSound = GeneratedColumn<String>(
    'music_sound',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _musicTracksMeta = const VerificationMeta(
    'musicTracks',
  );
  @override
  late final GeneratedColumn<String> musicTracks = GeneratedColumn<String>(
    'music_tracks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _conectrAiMeta = const VerificationMeta(
    'conectrAi',
  );
  @override
  late final GeneratedColumn<bool> conectrAi = GeneratedColumn<bool>(
    'conectr_ai',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("conectr_ai" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _aiAnswersMeta = const VerificationMeta(
    'aiAnswers',
  );
  @override
  late final GeneratedColumn<String> aiAnswers = GeneratedColumn<String>(
    'ai_answers',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _conectrBackupMeta = const VerificationMeta(
    'conectrBackup',
  );
  @override
  late final GeneratedColumn<bool> conectrBackup = GeneratedColumn<bool>(
    'conectr_backup',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("conectr_backup" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _conectrTripsMeta = const VerificationMeta(
    'conectrTrips',
  );
  @override
  late final GeneratedColumn<bool> conectrTrips = GeneratedColumn<bool>(
    'conectr_trips',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("conectr_trips" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    themeMode,
    unitSystem,
    heightMm,
    dailyStepGoal,
    allDaySteps,
    defaultRestSeconds,
    waterGoalMl,
    waterPresetsMl,
    calorieGoal,
    proteinGoalG,
    carbsGoalG,
    fatGoalG,
    birthYear,
    sex,
    activityLevel,
    activePlaceId,
    lowImpactOnly,
    weightGoal,
    targetWeightGrams,
    weeklyChangeGrams,
    goalStartWeightGrams,
    goalSetAt,
    trainingDaysPerWeek,
    dietType,
    lastCheckInAt,
    workoutReminderMinute,
    workoutReminderDays,
    waterReminders,
    waterIntervalMinutes,
    waterStartMinute,
    waterEndMinute,
    waterInNotificationBar,
    mealReminders,
    autoSleep,
    fontFamily,
    dreamBodyPath,
    bedtimeReminderMinute,
    weighInReminderMinute,
    weighInReminderWeekday,
    cycleTracking,
    healthConnect,
    exerciseAnimations,
    setupDone,
    tipsSeen,
    swipeHintDone,
    holdHintDone,
    navStyle,
    tabBarStyle,
    tabLabels,
    navExtraInset,
    holdShortcuts,
    holdTabs,
    glassBackdrop,
    restRing,
    accentColor,
    fastStartedAt,
    fastHours,
    voiceCues,
    sleepPending,
    energyUnit,
    photoReminderMinute,
    heartRateDevice,
    heartRateName,
    musicSound,
    musicTracks,
    conectrAi,
    aiAnswers,
    conectrBackup,
    conectrTrips,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('height_mm')) {
      context.handle(
        _heightMmMeta,
        heightMm.isAcceptableOrUnknown(data['height_mm']!, _heightMmMeta),
      );
    }
    if (data.containsKey('daily_step_goal')) {
      context.handle(
        _dailyStepGoalMeta,
        dailyStepGoal.isAcceptableOrUnknown(
          data['daily_step_goal']!,
          _dailyStepGoalMeta,
        ),
      );
    }
    if (data.containsKey('all_day_steps')) {
      context.handle(
        _allDayStepsMeta,
        allDaySteps.isAcceptableOrUnknown(
          data['all_day_steps']!,
          _allDayStepsMeta,
        ),
      );
    }
    if (data.containsKey('default_rest_seconds')) {
      context.handle(
        _defaultRestSecondsMeta,
        defaultRestSeconds.isAcceptableOrUnknown(
          data['default_rest_seconds']!,
          _defaultRestSecondsMeta,
        ),
      );
    }
    if (data.containsKey('water_goal_ml')) {
      context.handle(
        _waterGoalMlMeta,
        waterGoalMl.isAcceptableOrUnknown(
          data['water_goal_ml']!,
          _waterGoalMlMeta,
        ),
      );
    }
    if (data.containsKey('water_presets_ml')) {
      context.handle(
        _waterPresetsMlMeta,
        waterPresetsMl.isAcceptableOrUnknown(
          data['water_presets_ml']!,
          _waterPresetsMlMeta,
        ),
      );
    }
    if (data.containsKey('calorie_goal')) {
      context.handle(
        _calorieGoalMeta,
        calorieGoal.isAcceptableOrUnknown(
          data['calorie_goal']!,
          _calorieGoalMeta,
        ),
      );
    }
    if (data.containsKey('protein_goal_g')) {
      context.handle(
        _proteinGoalGMeta,
        proteinGoalG.isAcceptableOrUnknown(
          data['protein_goal_g']!,
          _proteinGoalGMeta,
        ),
      );
    }
    if (data.containsKey('carbs_goal_g')) {
      context.handle(
        _carbsGoalGMeta,
        carbsGoalG.isAcceptableOrUnknown(
          data['carbs_goal_g']!,
          _carbsGoalGMeta,
        ),
      );
    }
    if (data.containsKey('fat_goal_g')) {
      context.handle(
        _fatGoalGMeta,
        fatGoalG.isAcceptableOrUnknown(data['fat_goal_g']!, _fatGoalGMeta),
      );
    }
    if (data.containsKey('birth_year')) {
      context.handle(
        _birthYearMeta,
        birthYear.isAcceptableOrUnknown(data['birth_year']!, _birthYearMeta),
      );
    }
    if (data.containsKey('active_place_id')) {
      context.handle(
        _activePlaceIdMeta,
        activePlaceId.isAcceptableOrUnknown(
          data['active_place_id']!,
          _activePlaceIdMeta,
        ),
      );
    }
    if (data.containsKey('low_impact_only')) {
      context.handle(
        _lowImpactOnlyMeta,
        lowImpactOnly.isAcceptableOrUnknown(
          data['low_impact_only']!,
          _lowImpactOnlyMeta,
        ),
      );
    }
    if (data.containsKey('target_weight_grams')) {
      context.handle(
        _targetWeightGramsMeta,
        targetWeightGrams.isAcceptableOrUnknown(
          data['target_weight_grams']!,
          _targetWeightGramsMeta,
        ),
      );
    }
    if (data.containsKey('weekly_change_grams')) {
      context.handle(
        _weeklyChangeGramsMeta,
        weeklyChangeGrams.isAcceptableOrUnknown(
          data['weekly_change_grams']!,
          _weeklyChangeGramsMeta,
        ),
      );
    }
    if (data.containsKey('goal_start_weight_grams')) {
      context.handle(
        _goalStartWeightGramsMeta,
        goalStartWeightGrams.isAcceptableOrUnknown(
          data['goal_start_weight_grams']!,
          _goalStartWeightGramsMeta,
        ),
      );
    }
    if (data.containsKey('goal_set_at')) {
      context.handle(
        _goalSetAtMeta,
        goalSetAt.isAcceptableOrUnknown(data['goal_set_at']!, _goalSetAtMeta),
      );
    }
    if (data.containsKey('training_days_per_week')) {
      context.handle(
        _trainingDaysPerWeekMeta,
        trainingDaysPerWeek.isAcceptableOrUnknown(
          data['training_days_per_week']!,
          _trainingDaysPerWeekMeta,
        ),
      );
    }
    if (data.containsKey('last_check_in_at')) {
      context.handle(
        _lastCheckInAtMeta,
        lastCheckInAt.isAcceptableOrUnknown(
          data['last_check_in_at']!,
          _lastCheckInAtMeta,
        ),
      );
    }
    if (data.containsKey('workout_reminder_minute')) {
      context.handle(
        _workoutReminderMinuteMeta,
        workoutReminderMinute.isAcceptableOrUnknown(
          data['workout_reminder_minute']!,
          _workoutReminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('workout_reminder_days')) {
      context.handle(
        _workoutReminderDaysMeta,
        workoutReminderDays.isAcceptableOrUnknown(
          data['workout_reminder_days']!,
          _workoutReminderDaysMeta,
        ),
      );
    }
    if (data.containsKey('water_reminders')) {
      context.handle(
        _waterRemindersMeta,
        waterReminders.isAcceptableOrUnknown(
          data['water_reminders']!,
          _waterRemindersMeta,
        ),
      );
    }
    if (data.containsKey('water_interval_minutes')) {
      context.handle(
        _waterIntervalMinutesMeta,
        waterIntervalMinutes.isAcceptableOrUnknown(
          data['water_interval_minutes']!,
          _waterIntervalMinutesMeta,
        ),
      );
    }
    if (data.containsKey('water_start_minute')) {
      context.handle(
        _waterStartMinuteMeta,
        waterStartMinute.isAcceptableOrUnknown(
          data['water_start_minute']!,
          _waterStartMinuteMeta,
        ),
      );
    }
    if (data.containsKey('water_end_minute')) {
      context.handle(
        _waterEndMinuteMeta,
        waterEndMinute.isAcceptableOrUnknown(
          data['water_end_minute']!,
          _waterEndMinuteMeta,
        ),
      );
    }
    if (data.containsKey('water_in_notification_bar')) {
      context.handle(
        _waterInNotificationBarMeta,
        waterInNotificationBar.isAcceptableOrUnknown(
          data['water_in_notification_bar']!,
          _waterInNotificationBarMeta,
        ),
      );
    }
    if (data.containsKey('meal_reminders')) {
      context.handle(
        _mealRemindersMeta,
        mealReminders.isAcceptableOrUnknown(
          data['meal_reminders']!,
          _mealRemindersMeta,
        ),
      );
    }
    if (data.containsKey('auto_sleep')) {
      context.handle(
        _autoSleepMeta,
        autoSleep.isAcceptableOrUnknown(data['auto_sleep']!, _autoSleepMeta),
      );
    }
    if (data.containsKey('font_family')) {
      context.handle(
        _fontFamilyMeta,
        fontFamily.isAcceptableOrUnknown(data['font_family']!, _fontFamilyMeta),
      );
    }
    if (data.containsKey('dream_body_path')) {
      context.handle(
        _dreamBodyPathMeta,
        dreamBodyPath.isAcceptableOrUnknown(
          data['dream_body_path']!,
          _dreamBodyPathMeta,
        ),
      );
    }
    if (data.containsKey('bedtime_reminder_minute')) {
      context.handle(
        _bedtimeReminderMinuteMeta,
        bedtimeReminderMinute.isAcceptableOrUnknown(
          data['bedtime_reminder_minute']!,
          _bedtimeReminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('weigh_in_reminder_minute')) {
      context.handle(
        _weighInReminderMinuteMeta,
        weighInReminderMinute.isAcceptableOrUnknown(
          data['weigh_in_reminder_minute']!,
          _weighInReminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('weigh_in_reminder_weekday')) {
      context.handle(
        _weighInReminderWeekdayMeta,
        weighInReminderWeekday.isAcceptableOrUnknown(
          data['weigh_in_reminder_weekday']!,
          _weighInReminderWeekdayMeta,
        ),
      );
    }
    if (data.containsKey('cycle_tracking')) {
      context.handle(
        _cycleTrackingMeta,
        cycleTracking.isAcceptableOrUnknown(
          data['cycle_tracking']!,
          _cycleTrackingMeta,
        ),
      );
    }
    if (data.containsKey('health_connect')) {
      context.handle(
        _healthConnectMeta,
        healthConnect.isAcceptableOrUnknown(
          data['health_connect']!,
          _healthConnectMeta,
        ),
      );
    }
    if (data.containsKey('exercise_animations')) {
      context.handle(
        _exerciseAnimationsMeta,
        exerciseAnimations.isAcceptableOrUnknown(
          data['exercise_animations']!,
          _exerciseAnimationsMeta,
        ),
      );
    }
    if (data.containsKey('setup_done')) {
      context.handle(
        _setupDoneMeta,
        setupDone.isAcceptableOrUnknown(data['setup_done']!, _setupDoneMeta),
      );
    }
    if (data.containsKey('tips_seen')) {
      context.handle(
        _tipsSeenMeta,
        tipsSeen.isAcceptableOrUnknown(data['tips_seen']!, _tipsSeenMeta),
      );
    }
    if (data.containsKey('swipe_hint_done')) {
      context.handle(
        _swipeHintDoneMeta,
        swipeHintDone.isAcceptableOrUnknown(
          data['swipe_hint_done']!,
          _swipeHintDoneMeta,
        ),
      );
    }
    if (data.containsKey('hold_hint_done')) {
      context.handle(
        _holdHintDoneMeta,
        holdHintDone.isAcceptableOrUnknown(
          data['hold_hint_done']!,
          _holdHintDoneMeta,
        ),
      );
    }
    if (data.containsKey('nav_style')) {
      context.handle(
        _navStyleMeta,
        navStyle.isAcceptableOrUnknown(data['nav_style']!, _navStyleMeta),
      );
    }
    if (data.containsKey('tab_bar_style')) {
      context.handle(
        _tabBarStyleMeta,
        tabBarStyle.isAcceptableOrUnknown(
          data['tab_bar_style']!,
          _tabBarStyleMeta,
        ),
      );
    }
    if (data.containsKey('tab_labels')) {
      context.handle(
        _tabLabelsMeta,
        tabLabels.isAcceptableOrUnknown(data['tab_labels']!, _tabLabelsMeta),
      );
    }
    if (data.containsKey('nav_extra_inset')) {
      context.handle(
        _navExtraInsetMeta,
        navExtraInset.isAcceptableOrUnknown(
          data['nav_extra_inset']!,
          _navExtraInsetMeta,
        ),
      );
    }
    if (data.containsKey('hold_shortcuts')) {
      context.handle(
        _holdShortcutsMeta,
        holdShortcuts.isAcceptableOrUnknown(
          data['hold_shortcuts']!,
          _holdShortcutsMeta,
        ),
      );
    }
    if (data.containsKey('hold_tabs')) {
      context.handle(
        _holdTabsMeta,
        holdTabs.isAcceptableOrUnknown(data['hold_tabs']!, _holdTabsMeta),
      );
    }
    if (data.containsKey('glass_backdrop')) {
      context.handle(
        _glassBackdropMeta,
        glassBackdrop.isAcceptableOrUnknown(
          data['glass_backdrop']!,
          _glassBackdropMeta,
        ),
      );
    }
    if (data.containsKey('rest_ring')) {
      context.handle(
        _restRingMeta,
        restRing.isAcceptableOrUnknown(data['rest_ring']!, _restRingMeta),
      );
    }
    if (data.containsKey('accent_color')) {
      context.handle(
        _accentColorMeta,
        accentColor.isAcceptableOrUnknown(
          data['accent_color']!,
          _accentColorMeta,
        ),
      );
    }
    if (data.containsKey('fast_started_at')) {
      context.handle(
        _fastStartedAtMeta,
        fastStartedAt.isAcceptableOrUnknown(
          data['fast_started_at']!,
          _fastStartedAtMeta,
        ),
      );
    }
    if (data.containsKey('fast_hours')) {
      context.handle(
        _fastHoursMeta,
        fastHours.isAcceptableOrUnknown(data['fast_hours']!, _fastHoursMeta),
      );
    }
    if (data.containsKey('voice_cues')) {
      context.handle(
        _voiceCuesMeta,
        voiceCues.isAcceptableOrUnknown(data['voice_cues']!, _voiceCuesMeta),
      );
    }
    if (data.containsKey('sleep_pending')) {
      context.handle(
        _sleepPendingMeta,
        sleepPending.isAcceptableOrUnknown(
          data['sleep_pending']!,
          _sleepPendingMeta,
        ),
      );
    }
    if (data.containsKey('energy_unit')) {
      context.handle(
        _energyUnitMeta,
        energyUnit.isAcceptableOrUnknown(data['energy_unit']!, _energyUnitMeta),
      );
    }
    if (data.containsKey('photo_reminder_minute')) {
      context.handle(
        _photoReminderMinuteMeta,
        photoReminderMinute.isAcceptableOrUnknown(
          data['photo_reminder_minute']!,
          _photoReminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('heart_rate_device')) {
      context.handle(
        _heartRateDeviceMeta,
        heartRateDevice.isAcceptableOrUnknown(
          data['heart_rate_device']!,
          _heartRateDeviceMeta,
        ),
      );
    }
    if (data.containsKey('heart_rate_name')) {
      context.handle(
        _heartRateNameMeta,
        heartRateName.isAcceptableOrUnknown(
          data['heart_rate_name']!,
          _heartRateNameMeta,
        ),
      );
    }
    if (data.containsKey('music_sound')) {
      context.handle(
        _musicSoundMeta,
        musicSound.isAcceptableOrUnknown(data['music_sound']!, _musicSoundMeta),
      );
    }
    if (data.containsKey('music_tracks')) {
      context.handle(
        _musicTracksMeta,
        musicTracks.isAcceptableOrUnknown(
          data['music_tracks']!,
          _musicTracksMeta,
        ),
      );
    }
    if (data.containsKey('conectr_ai')) {
      context.handle(
        _conectrAiMeta,
        conectrAi.isAcceptableOrUnknown(data['conectr_ai']!, _conectrAiMeta),
      );
    }
    if (data.containsKey('ai_answers')) {
      context.handle(
        _aiAnswersMeta,
        aiAnswers.isAcceptableOrUnknown(data['ai_answers']!, _aiAnswersMeta),
      );
    }
    if (data.containsKey('conectr_backup')) {
      context.handle(
        _conectrBackupMeta,
        conectrBackup.isAcceptableOrUnknown(
          data['conectr_backup']!,
          _conectrBackupMeta,
        ),
      );
    }
    if (data.containsKey('conectr_trips')) {
      context.handle(
        _conectrTripsMeta,
        conectrTrips.isAcceptableOrUnknown(
          data['conectr_trips']!,
          _conectrTripsMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      unitSystem: $SettingsTable.$converterunitSystem.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}unit_system'],
        )!,
      ),
      heightMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}height_mm'],
      ),
      dailyStepGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_step_goal'],
      )!,
      allDaySteps: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}all_day_steps'],
      )!,
      defaultRestSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}default_rest_seconds'],
      )!,
      waterGoalMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_goal_ml'],
      )!,
      waterPresetsMl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}water_presets_ml'],
      )!,
      calorieGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calorie_goal'],
      ),
      proteinGoalG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}protein_goal_g'],
      ),
      carbsGoalG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carbs_goal_g'],
      ),
      fatGoalG: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fat_goal_g'],
      ),
      birthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}birth_year'],
      ),
      sex: $SettingsTable.$convertersexn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sex'],
        ),
      ),
      activityLevel: $SettingsTable.$converteractivityLeveln.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}activity_level'],
        ),
      ),
      activePlaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_place_id'],
      ),
      lowImpactOnly: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}low_impact_only'],
      )!,
      weightGoal: $SettingsTable.$converterweightGoaln.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}weight_goal'],
        ),
      ),
      targetWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_weight_grams'],
      ),
      weeklyChangeGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekly_change_grams'],
      ),
      goalStartWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_start_weight_grams'],
      ),
      goalSetAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}goal_set_at'],
      ),
      trainingDaysPerWeek: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}training_days_per_week'],
      ),
      dietType: $SettingsTable.$converterdietTypen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}diet_type'],
        ),
      ),
      lastCheckInAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_check_in_at'],
      ),
      workoutReminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}workout_reminder_minute'],
      ),
      workoutReminderDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}workout_reminder_days'],
      )!,
      waterReminders: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}water_reminders'],
      )!,
      waterIntervalMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_interval_minutes'],
      )!,
      waterStartMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_start_minute'],
      )!,
      waterEndMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_end_minute'],
      )!,
      waterInNotificationBar: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}water_in_notification_bar'],
      )!,
      mealReminders: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}meal_reminders'],
      )!,
      autoSleep: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_sleep'],
      )!,
      fontFamily: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}font_family'],
      )!,
      dreamBodyPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dream_body_path'],
      ),
      bedtimeReminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bedtime_reminder_minute'],
      ),
      weighInReminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weigh_in_reminder_minute'],
      ),
      weighInReminderWeekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weigh_in_reminder_weekday'],
      )!,
      cycleTracking: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}cycle_tracking'],
      )!,
      healthConnect: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}health_connect'],
      )!,
      exerciseAnimations: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}exercise_animations'],
      )!,
      setupDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}setup_done'],
      )!,
      tipsSeen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tips_seen'],
      )!,
      swipeHintDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}swipe_hint_done'],
      )!,
      holdHintDone: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hold_hint_done'],
      )!,
      navStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nav_style'],
      )!,
      tabBarStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tab_bar_style'],
      )!,
      tabLabels: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}tab_labels'],
      )!,
      navExtraInset: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}nav_extra_inset'],
      )!,
      holdShortcuts: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hold_shortcuts'],
      ),
      holdTabs: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hold_tabs'],
      )!,
      glassBackdrop: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}glass_backdrop'],
      )!,
      restRing: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}rest_ring'],
      )!,
      accentColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accent_color'],
      )!,
      fastStartedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fast_started_at'],
      ),
      fastHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fast_hours'],
      )!,
      voiceCues: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}voice_cues'],
      )!,
      sleepPending: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sleep_pending'],
      ),
      energyUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}energy_unit'],
      )!,
      photoReminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}photo_reminder_minute'],
      ),
      heartRateDevice: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}heart_rate_device'],
      ),
      heartRateName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}heart_rate_name'],
      ),
      musicSound: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}music_sound'],
      ),
      musicTracks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}music_tracks'],
      ),
      conectrAi: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}conectr_ai'],
      )!,
      aiAnswers: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ai_answers'],
      )!,
      conectrBackup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}conectr_backup'],
      )!,
      conectrTrips: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}conectr_trips'],
      )!,
    );
  }

  @override
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<UnitSystem, String, String> $converterunitSystem =
      const EnumNameConverter<UnitSystem>(UnitSystem.values);
  static JsonTypeConverter2<Sex, String, String> $convertersex =
      const EnumNameConverter<Sex>(Sex.values);
  static JsonTypeConverter2<Sex?, String?, String?> $convertersexn =
      JsonTypeConverter2.asNullable($convertersex);
  static JsonTypeConverter2<ActivityLevel, String, String>
  $converteractivityLevel = const EnumNameConverter<ActivityLevel>(
    ActivityLevel.values,
  );
  static JsonTypeConverter2<ActivityLevel?, String?, String?>
  $converteractivityLeveln = JsonTypeConverter2.asNullable(
    $converteractivityLevel,
  );
  static JsonTypeConverter2<WeightGoal, String, String> $converterweightGoal =
      const EnumNameConverter<WeightGoal>(WeightGoal.values);
  static JsonTypeConverter2<WeightGoal?, String?, String?>
  $converterweightGoaln = JsonTypeConverter2.asNullable($converterweightGoal);
  static JsonTypeConverter2<DietType, String, String> $converterdietType =
      const EnumNameConverter<DietType>(DietType.values);
  static JsonTypeConverter2<DietType?, String?, String?> $converterdietTypen =
      JsonTypeConverter2.asNullable($converterdietType);
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  final int id;

  /// The look and its mode, as `StyleChoice.stored`: `classic:light`,
  /// `noir:system`, `glass:dark`. Older values (`light`, `glass`, `forest`…)
  /// are still read.
  final String themeMode;
  final UnitSystem unitSystem;

  /// Changes so rarely it lives here rather than as a [BodyEntries] series.
  final int? heightMm;
  final int dailyStepGoal;

  /// Count steps with the app closed too, via a foreground service (and its
  /// silent notification). Off → only while FITNS is running. Schema v2.
  final bool allDaySteps;

  /// Rest between sets when an exercise doesn't set its own. 0 = no timer.
  final int defaultRestSeconds;
  final int waterGoalMl;

  /// The quick-add sizes, in ml, comma-separated: `250,500,750`.
  final String waterPresetsMl;

  /// Daily targets. Null = not set; the Food tab then just shows totals.
  final int? calorieGoal;
  final int? proteinGoalG;
  final int? carbsGoalG;
  final int? fatGoalG;

  /// Only for calculating a calorie goal. Year, not date: age to the year is
  /// all the formula needs.
  final int? birthYear;
  final Sex? sex;
  final ActivityLevel? activityLevel;

  /// Where the user is training now — a [Places] id. Null = anywhere: every
  /// exercise counts as available. Not a foreign key, so deleting a place or
  /// restoring a backup without it simply falls back to "anywhere".
  final int? activePlaceId;

  /// Skip jumps and hard landings: high-impact exercises are swapped for
  /// low-impact ones that train the same muscle.
  final bool lowImpactOnly;

  /// Null until the user sets a goal — then the Today and Body tabs stop
  /// asking.
  final WeightGoal? weightGoal;
  final int? targetWeightGrams;

  /// How fast to get there, grams a week. Null when maintaining.
  final int? weeklyChangeGrams;

  /// The weight and day the goal was set — where progress counts from.
  final int? goalStartWeightGrams;
  final DateTime? goalSetAt;
  final int? trainingDaysPerWeek;
  final DietType? dietType;

  /// When the weekly plan check-in was last done or dismissed. Schema v9.
  final DateTime? lastCheckInAt;

  /// Minutes after midnight for the workout reminder; null = off.
  final int? workoutReminderMinute;

  /// Days it fires: bit 0 Monday … bit 6 Sunday.
  final int workoutReminderDays;

  /// Drink reminders, every [waterIntervalMinutes] from [waterStartMinute]
  /// to [waterEndMinute].
  final bool waterReminders;

  /// How often the water reminder repeats, in minutes. Schema v11.
  final int waterIntervalMinutes;

  /// The first and last water reminders of the day, minutes after
  /// midnight. Schema v11.
  final int waterStartMinute;
  final int waterEndMinute;

  /// Today's water stays in the notification bar, with buttons to log a
  /// drink and to edit the reminders. Schema v13.
  final bool waterInNotificationBar;

  /// "Log your breakfast / lunch / dinner" at [mealReminderTimes], each
  /// skipped once that meal is logged. Schema v22.
  final bool mealReminders;

  /// Sleep logged by itself from the phone left dark overnight
  /// (lib/core/sleep/auto_sleep.dart). Schema v23.
  final bool autoSleep;

  /// The typeface everywhere (AppFont's name). Schema v24.
  final String fontFamily;

  /// A photo of the body the user is working towards, in FITNS's own
  /// storage; null shows the drawn one. Schema v24.
  final String? dreamBodyPath;

  /// Minutes after midnight for the bedtime reminder; null = off.
  /// Schema v11.
  final int? bedtimeReminderMinute;

  /// Minutes after midnight for the weekly weigh-in reminder; null = off.
  final int? weighInReminderMinute;

  /// 1 = Monday … 7 = Sunday.
  final int weighInReminderWeekday;

  /// Optional cycle tracking — phase notes on Today, and a check-in that
  /// knows about water retention. Off unless the user turns it on.
  /// Schema v9.
  final bool cycleTracking;

  /// Health Connect connected: steps and weight in, workouts out, on each
  /// open. Schema v9.
  final bool healthConnect;

  /// Exercise guides play their photos or figures by themselves. Off, they
  /// show the start position until tapped. Schema v11.
  final bool exerciseAnimations;

  /// The first-launch setup guide was finished or skipped. Schema v11;
  /// installs from before it count as set up.
  final bool setupDone;

  /// The first-run tips (swipe between tabs, tap and hold the FITNS
  /// button) were played through or skipped. Schema v15.
  final bool tipsSeen;

  /// The in-place hints, each shown until the thing it teaches is done
  /// once (or the hint is closed): swiping between tabs, and holding the
  /// FITNS button. Schema v16.
  final bool swipeHintDone;
  final bool holdHintDone;

  /// How to get around: `bar` (a tab bar along the bottom, the default) or
  /// `button` (the FITNS button in the corner, tap or hold). Schema v18.
  final String navStyle;

  /// The tab bar's look: `floating` (a capsule floating over the page,
  /// glass under Glass — XPENC's) or `classic` (Material's, edge to edge).
  /// Schema v19, like the rest of this group.
  final String tabBarStyle;

  /// Words under the tab bar's icons.
  final bool tabLabels;

  /// Extra room under the tab bar and the FITNS button, in logical pixels,
  /// for phones whose own buttons sit over them.
  final int navExtraInset;

  /// The shortcuts in the FITNS button's hold menu, in order — ids from
  /// `quickActionIds`, comma-separated. `null` = all of them.
  final String? holdShortcuts;

  /// Whether the hold menu also offers the pages (Go to).
  final bool holdTabs;

  /// What Glass sat on: a wallpaper's name. Unused since Glass is
  /// always black, as in XPENC; kept so nobody's pick is lost.
  final String glassBackdrop;

  /// Rest ends with the phone's alarm sound — on the alarm volume, which a
  /// phone on silent still plays — as well as a buzz. Schema v20.
  final bool restRing;

  /// The accent colour, an `AccentColor` name. Schema v20.
  final String accentColor;

  /// When the fast running now began; null when not fasting.
  final DateTime? fastStartedAt;

  /// How long a fast is meant to last: 16 for 16:8, and so on.
  final int fastHours;

  /// Spoken cues: the rest and the next set in a workout, each kilometre on
  /// a ride. Uses the phone's own text-to-speech; no internet.
  final bool voiceCues;

  /// Screen-off stretches from last night not booked yet — too short alone
  /// — as JSON `[[offMillis, onMillis], …]`, kept to join the rest of the
  /// night when it comes in. Schema v28.
  final String? sleepPending;

  /// 'kcal' or 'kj': how food energy and calories burned are shown.
  /// Stored as kcal either way. Schema v28.
  final String energyUnit;

  /// A daily nudge to take the progress photo, in minutes after midnight;
  /// null: off. Schema v28.
  final int? photoReminderMinute;

  /// The Bluetooth heart-rate strap paired in Settings: its address and
  /// name. Schema v28.
  final String? heartRateDevice;
  final String? heartRateName;

  /// The music equalizer, as JSON `{"on": bool, "preset": int, "bands":
  /// [millibels…], "bass": 0–1000}`; null: flat. Schema v28.
  final String? musicSound;

  /// The songs imported for workouts, as JSON: `[{"uri": …, "title": …}]`.
  /// Links to files on this phone, so they're left out of backups.
  /// Schema v12.
  final String? musicTracks;

  /// Hand CONECTR a summary for the user's AI apps, and show what they
  /// suggest. Off until turned on: it leaves the phone through CONECTR.
  /// Schema v26, like the rest of this group.
  final bool conectrAi;

  /// What was said to AI suggestions (id → applied, rejected or failed), as
  /// JSON: one already answered never comes back, even if CONECTR was away
  /// when the answer was given. Only the latest are kept.
  final String aiAnswers;

  /// Keep a backup in Download/BACKUP FITNS for CONECTR to sync.
  final bool conectrBackup;

  /// Bring walks and rides recorded in ExoMaps over, through CONECTR.
  final bool conectrTrips;
  const SettingRow({
    required this.id,
    required this.themeMode,
    required this.unitSystem,
    this.heightMm,
    required this.dailyStepGoal,
    required this.allDaySteps,
    required this.defaultRestSeconds,
    required this.waterGoalMl,
    required this.waterPresetsMl,
    this.calorieGoal,
    this.proteinGoalG,
    this.carbsGoalG,
    this.fatGoalG,
    this.birthYear,
    this.sex,
    this.activityLevel,
    this.activePlaceId,
    required this.lowImpactOnly,
    this.weightGoal,
    this.targetWeightGrams,
    this.weeklyChangeGrams,
    this.goalStartWeightGrams,
    this.goalSetAt,
    this.trainingDaysPerWeek,
    this.dietType,
    this.lastCheckInAt,
    this.workoutReminderMinute,
    required this.workoutReminderDays,
    required this.waterReminders,
    required this.waterIntervalMinutes,
    required this.waterStartMinute,
    required this.waterEndMinute,
    required this.waterInNotificationBar,
    required this.mealReminders,
    required this.autoSleep,
    required this.fontFamily,
    this.dreamBodyPath,
    this.bedtimeReminderMinute,
    this.weighInReminderMinute,
    required this.weighInReminderWeekday,
    required this.cycleTracking,
    required this.healthConnect,
    required this.exerciseAnimations,
    required this.setupDone,
    required this.tipsSeen,
    required this.swipeHintDone,
    required this.holdHintDone,
    required this.navStyle,
    required this.tabBarStyle,
    required this.tabLabels,
    required this.navExtraInset,
    this.holdShortcuts,
    required this.holdTabs,
    required this.glassBackdrop,
    required this.restRing,
    required this.accentColor,
    this.fastStartedAt,
    required this.fastHours,
    required this.voiceCues,
    this.sleepPending,
    required this.energyUnit,
    this.photoReminderMinute,
    this.heartRateDevice,
    this.heartRateName,
    this.musicSound,
    this.musicTracks,
    required this.conectrAi,
    required this.aiAnswers,
    required this.conectrBackup,
    required this.conectrTrips,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['theme_mode'] = Variable<String>(themeMode);
    {
      map['unit_system'] = Variable<String>(
        $SettingsTable.$converterunitSystem.toSql(unitSystem),
      );
    }
    if (!nullToAbsent || heightMm != null) {
      map['height_mm'] = Variable<int>(heightMm);
    }
    map['daily_step_goal'] = Variable<int>(dailyStepGoal);
    map['all_day_steps'] = Variable<bool>(allDaySteps);
    map['default_rest_seconds'] = Variable<int>(defaultRestSeconds);
    map['water_goal_ml'] = Variable<int>(waterGoalMl);
    map['water_presets_ml'] = Variable<String>(waterPresetsMl);
    if (!nullToAbsent || calorieGoal != null) {
      map['calorie_goal'] = Variable<int>(calorieGoal);
    }
    if (!nullToAbsent || proteinGoalG != null) {
      map['protein_goal_g'] = Variable<int>(proteinGoalG);
    }
    if (!nullToAbsent || carbsGoalG != null) {
      map['carbs_goal_g'] = Variable<int>(carbsGoalG);
    }
    if (!nullToAbsent || fatGoalG != null) {
      map['fat_goal_g'] = Variable<int>(fatGoalG);
    }
    if (!nullToAbsent || birthYear != null) {
      map['birth_year'] = Variable<int>(birthYear);
    }
    if (!nullToAbsent || sex != null) {
      map['sex'] = Variable<String>($SettingsTable.$convertersexn.toSql(sex));
    }
    if (!nullToAbsent || activityLevel != null) {
      map['activity_level'] = Variable<String>(
        $SettingsTable.$converteractivityLeveln.toSql(activityLevel),
      );
    }
    if (!nullToAbsent || activePlaceId != null) {
      map['active_place_id'] = Variable<int>(activePlaceId);
    }
    map['low_impact_only'] = Variable<bool>(lowImpactOnly);
    if (!nullToAbsent || weightGoal != null) {
      map['weight_goal'] = Variable<String>(
        $SettingsTable.$converterweightGoaln.toSql(weightGoal),
      );
    }
    if (!nullToAbsent || targetWeightGrams != null) {
      map['target_weight_grams'] = Variable<int>(targetWeightGrams);
    }
    if (!nullToAbsent || weeklyChangeGrams != null) {
      map['weekly_change_grams'] = Variable<int>(weeklyChangeGrams);
    }
    if (!nullToAbsent || goalStartWeightGrams != null) {
      map['goal_start_weight_grams'] = Variable<int>(goalStartWeightGrams);
    }
    if (!nullToAbsent || goalSetAt != null) {
      map['goal_set_at'] = Variable<DateTime>(goalSetAt);
    }
    if (!nullToAbsent || trainingDaysPerWeek != null) {
      map['training_days_per_week'] = Variable<int>(trainingDaysPerWeek);
    }
    if (!nullToAbsent || dietType != null) {
      map['diet_type'] = Variable<String>(
        $SettingsTable.$converterdietTypen.toSql(dietType),
      );
    }
    if (!nullToAbsent || lastCheckInAt != null) {
      map['last_check_in_at'] = Variable<DateTime>(lastCheckInAt);
    }
    if (!nullToAbsent || workoutReminderMinute != null) {
      map['workout_reminder_minute'] = Variable<int>(workoutReminderMinute);
    }
    map['workout_reminder_days'] = Variable<int>(workoutReminderDays);
    map['water_reminders'] = Variable<bool>(waterReminders);
    map['water_interval_minutes'] = Variable<int>(waterIntervalMinutes);
    map['water_start_minute'] = Variable<int>(waterStartMinute);
    map['water_end_minute'] = Variable<int>(waterEndMinute);
    map['water_in_notification_bar'] = Variable<bool>(waterInNotificationBar);
    map['meal_reminders'] = Variable<bool>(mealReminders);
    map['auto_sleep'] = Variable<bool>(autoSleep);
    map['font_family'] = Variable<String>(fontFamily);
    if (!nullToAbsent || dreamBodyPath != null) {
      map['dream_body_path'] = Variable<String>(dreamBodyPath);
    }
    if (!nullToAbsent || bedtimeReminderMinute != null) {
      map['bedtime_reminder_minute'] = Variable<int>(bedtimeReminderMinute);
    }
    if (!nullToAbsent || weighInReminderMinute != null) {
      map['weigh_in_reminder_minute'] = Variable<int>(weighInReminderMinute);
    }
    map['weigh_in_reminder_weekday'] = Variable<int>(weighInReminderWeekday);
    map['cycle_tracking'] = Variable<bool>(cycleTracking);
    map['health_connect'] = Variable<bool>(healthConnect);
    map['exercise_animations'] = Variable<bool>(exerciseAnimations);
    map['setup_done'] = Variable<bool>(setupDone);
    map['tips_seen'] = Variable<bool>(tipsSeen);
    map['swipe_hint_done'] = Variable<bool>(swipeHintDone);
    map['hold_hint_done'] = Variable<bool>(holdHintDone);
    map['nav_style'] = Variable<String>(navStyle);
    map['tab_bar_style'] = Variable<String>(tabBarStyle);
    map['tab_labels'] = Variable<bool>(tabLabels);
    map['nav_extra_inset'] = Variable<int>(navExtraInset);
    if (!nullToAbsent || holdShortcuts != null) {
      map['hold_shortcuts'] = Variable<String>(holdShortcuts);
    }
    map['hold_tabs'] = Variable<bool>(holdTabs);
    map['glass_backdrop'] = Variable<String>(glassBackdrop);
    map['rest_ring'] = Variable<bool>(restRing);
    map['accent_color'] = Variable<String>(accentColor);
    if (!nullToAbsent || fastStartedAt != null) {
      map['fast_started_at'] = Variable<DateTime>(fastStartedAt);
    }
    map['fast_hours'] = Variable<int>(fastHours);
    map['voice_cues'] = Variable<bool>(voiceCues);
    if (!nullToAbsent || sleepPending != null) {
      map['sleep_pending'] = Variable<String>(sleepPending);
    }
    map['energy_unit'] = Variable<String>(energyUnit);
    if (!nullToAbsent || photoReminderMinute != null) {
      map['photo_reminder_minute'] = Variable<int>(photoReminderMinute);
    }
    if (!nullToAbsent || heartRateDevice != null) {
      map['heart_rate_device'] = Variable<String>(heartRateDevice);
    }
    if (!nullToAbsent || heartRateName != null) {
      map['heart_rate_name'] = Variable<String>(heartRateName);
    }
    if (!nullToAbsent || musicSound != null) {
      map['music_sound'] = Variable<String>(musicSound);
    }
    if (!nullToAbsent || musicTracks != null) {
      map['music_tracks'] = Variable<String>(musicTracks);
    }
    map['conectr_ai'] = Variable<bool>(conectrAi);
    map['ai_answers'] = Variable<String>(aiAnswers);
    map['conectr_backup'] = Variable<bool>(conectrBackup);
    map['conectr_trips'] = Variable<bool>(conectrTrips);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(
      id: Value(id),
      themeMode: Value(themeMode),
      unitSystem: Value(unitSystem),
      heightMm: heightMm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightMm),
      dailyStepGoal: Value(dailyStepGoal),
      allDaySteps: Value(allDaySteps),
      defaultRestSeconds: Value(defaultRestSeconds),
      waterGoalMl: Value(waterGoalMl),
      waterPresetsMl: Value(waterPresetsMl),
      calorieGoal: calorieGoal == null && nullToAbsent
          ? const Value.absent()
          : Value(calorieGoal),
      proteinGoalG: proteinGoalG == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinGoalG),
      carbsGoalG: carbsGoalG == null && nullToAbsent
          ? const Value.absent()
          : Value(carbsGoalG),
      fatGoalG: fatGoalG == null && nullToAbsent
          ? const Value.absent()
          : Value(fatGoalG),
      birthYear: birthYear == null && nullToAbsent
          ? const Value.absent()
          : Value(birthYear),
      sex: sex == null && nullToAbsent ? const Value.absent() : Value(sex),
      activityLevel: activityLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(activityLevel),
      activePlaceId: activePlaceId == null && nullToAbsent
          ? const Value.absent()
          : Value(activePlaceId),
      lowImpactOnly: Value(lowImpactOnly),
      weightGoal: weightGoal == null && nullToAbsent
          ? const Value.absent()
          : Value(weightGoal),
      targetWeightGrams: targetWeightGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(targetWeightGrams),
      weeklyChangeGrams: weeklyChangeGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyChangeGrams),
      goalStartWeightGrams: goalStartWeightGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(goalStartWeightGrams),
      goalSetAt: goalSetAt == null && nullToAbsent
          ? const Value.absent()
          : Value(goalSetAt),
      trainingDaysPerWeek: trainingDaysPerWeek == null && nullToAbsent
          ? const Value.absent()
          : Value(trainingDaysPerWeek),
      dietType: dietType == null && nullToAbsent
          ? const Value.absent()
          : Value(dietType),
      lastCheckInAt: lastCheckInAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCheckInAt),
      workoutReminderMinute: workoutReminderMinute == null && nullToAbsent
          ? const Value.absent()
          : Value(workoutReminderMinute),
      workoutReminderDays: Value(workoutReminderDays),
      waterReminders: Value(waterReminders),
      waterIntervalMinutes: Value(waterIntervalMinutes),
      waterStartMinute: Value(waterStartMinute),
      waterEndMinute: Value(waterEndMinute),
      waterInNotificationBar: Value(waterInNotificationBar),
      mealReminders: Value(mealReminders),
      autoSleep: Value(autoSleep),
      fontFamily: Value(fontFamily),
      dreamBodyPath: dreamBodyPath == null && nullToAbsent
          ? const Value.absent()
          : Value(dreamBodyPath),
      bedtimeReminderMinute: bedtimeReminderMinute == null && nullToAbsent
          ? const Value.absent()
          : Value(bedtimeReminderMinute),
      weighInReminderMinute: weighInReminderMinute == null && nullToAbsent
          ? const Value.absent()
          : Value(weighInReminderMinute),
      weighInReminderWeekday: Value(weighInReminderWeekday),
      cycleTracking: Value(cycleTracking),
      healthConnect: Value(healthConnect),
      exerciseAnimations: Value(exerciseAnimations),
      setupDone: Value(setupDone),
      tipsSeen: Value(tipsSeen),
      swipeHintDone: Value(swipeHintDone),
      holdHintDone: Value(holdHintDone),
      navStyle: Value(navStyle),
      tabBarStyle: Value(tabBarStyle),
      tabLabels: Value(tabLabels),
      navExtraInset: Value(navExtraInset),
      holdShortcuts: holdShortcuts == null && nullToAbsent
          ? const Value.absent()
          : Value(holdShortcuts),
      holdTabs: Value(holdTabs),
      glassBackdrop: Value(glassBackdrop),
      restRing: Value(restRing),
      accentColor: Value(accentColor),
      fastStartedAt: fastStartedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(fastStartedAt),
      fastHours: Value(fastHours),
      voiceCues: Value(voiceCues),
      sleepPending: sleepPending == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepPending),
      energyUnit: Value(energyUnit),
      photoReminderMinute: photoReminderMinute == null && nullToAbsent
          ? const Value.absent()
          : Value(photoReminderMinute),
      heartRateDevice: heartRateDevice == null && nullToAbsent
          ? const Value.absent()
          : Value(heartRateDevice),
      heartRateName: heartRateName == null && nullToAbsent
          ? const Value.absent()
          : Value(heartRateName),
      musicSound: musicSound == null && nullToAbsent
          ? const Value.absent()
          : Value(musicSound),
      musicTracks: musicTracks == null && nullToAbsent
          ? const Value.absent()
          : Value(musicTracks),
      conectrAi: Value(conectrAi),
      aiAnswers: Value(aiAnswers),
      conectrBackup: Value(conectrBackup),
      conectrTrips: Value(conectrTrips),
    );
  }

  factory SettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
      id: serializer.fromJson<int>(json['id']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      unitSystem: $SettingsTable.$converterunitSystem.fromJson(
        serializer.fromJson<String>(json['unitSystem']),
      ),
      heightMm: serializer.fromJson<int?>(json['heightMm']),
      dailyStepGoal: serializer.fromJson<int>(json['dailyStepGoal']),
      allDaySteps: serializer.fromJson<bool>(json['allDaySteps']),
      defaultRestSeconds: serializer.fromJson<int>(json['defaultRestSeconds']),
      waterGoalMl: serializer.fromJson<int>(json['waterGoalMl']),
      waterPresetsMl: serializer.fromJson<String>(json['waterPresetsMl']),
      calorieGoal: serializer.fromJson<int?>(json['calorieGoal']),
      proteinGoalG: serializer.fromJson<int?>(json['proteinGoalG']),
      carbsGoalG: serializer.fromJson<int?>(json['carbsGoalG']),
      fatGoalG: serializer.fromJson<int?>(json['fatGoalG']),
      birthYear: serializer.fromJson<int?>(json['birthYear']),
      sex: $SettingsTable.$convertersexn.fromJson(
        serializer.fromJson<String?>(json['sex']),
      ),
      activityLevel: $SettingsTable.$converteractivityLeveln.fromJson(
        serializer.fromJson<String?>(json['activityLevel']),
      ),
      activePlaceId: serializer.fromJson<int?>(json['activePlaceId']),
      lowImpactOnly: serializer.fromJson<bool>(json['lowImpactOnly']),
      weightGoal: $SettingsTable.$converterweightGoaln.fromJson(
        serializer.fromJson<String?>(json['weightGoal']),
      ),
      targetWeightGrams: serializer.fromJson<int?>(json['targetWeightGrams']),
      weeklyChangeGrams: serializer.fromJson<int?>(json['weeklyChangeGrams']),
      goalStartWeightGrams: serializer.fromJson<int?>(
        json['goalStartWeightGrams'],
      ),
      goalSetAt: serializer.fromJson<DateTime?>(json['goalSetAt']),
      trainingDaysPerWeek: serializer.fromJson<int?>(
        json['trainingDaysPerWeek'],
      ),
      dietType: $SettingsTable.$converterdietTypen.fromJson(
        serializer.fromJson<String?>(json['dietType']),
      ),
      lastCheckInAt: serializer.fromJson<DateTime?>(json['lastCheckInAt']),
      workoutReminderMinute: serializer.fromJson<int?>(
        json['workoutReminderMinute'],
      ),
      workoutReminderDays: serializer.fromJson<int>(
        json['workoutReminderDays'],
      ),
      waterReminders: serializer.fromJson<bool>(json['waterReminders']),
      waterIntervalMinutes: serializer.fromJson<int>(
        json['waterIntervalMinutes'],
      ),
      waterStartMinute: serializer.fromJson<int>(json['waterStartMinute']),
      waterEndMinute: serializer.fromJson<int>(json['waterEndMinute']),
      waterInNotificationBar: serializer.fromJson<bool>(
        json['waterInNotificationBar'],
      ),
      mealReminders: serializer.fromJson<bool>(json['mealReminders']),
      autoSleep: serializer.fromJson<bool>(json['autoSleep']),
      fontFamily: serializer.fromJson<String>(json['fontFamily']),
      dreamBodyPath: serializer.fromJson<String?>(json['dreamBodyPath']),
      bedtimeReminderMinute: serializer.fromJson<int?>(
        json['bedtimeReminderMinute'],
      ),
      weighInReminderMinute: serializer.fromJson<int?>(
        json['weighInReminderMinute'],
      ),
      weighInReminderWeekday: serializer.fromJson<int>(
        json['weighInReminderWeekday'],
      ),
      cycleTracking: serializer.fromJson<bool>(json['cycleTracking']),
      healthConnect: serializer.fromJson<bool>(json['healthConnect']),
      exerciseAnimations: serializer.fromJson<bool>(json['exerciseAnimations']),
      setupDone: serializer.fromJson<bool>(json['setupDone']),
      tipsSeen: serializer.fromJson<bool>(json['tipsSeen']),
      swipeHintDone: serializer.fromJson<bool>(json['swipeHintDone']),
      holdHintDone: serializer.fromJson<bool>(json['holdHintDone']),
      navStyle: serializer.fromJson<String>(json['navStyle']),
      tabBarStyle: serializer.fromJson<String>(json['tabBarStyle']),
      tabLabels: serializer.fromJson<bool>(json['tabLabels']),
      navExtraInset: serializer.fromJson<int>(json['navExtraInset']),
      holdShortcuts: serializer.fromJson<String?>(json['holdShortcuts']),
      holdTabs: serializer.fromJson<bool>(json['holdTabs']),
      glassBackdrop: serializer.fromJson<String>(json['glassBackdrop']),
      restRing: serializer.fromJson<bool>(json['restRing']),
      accentColor: serializer.fromJson<String>(json['accentColor']),
      fastStartedAt: serializer.fromJson<DateTime?>(json['fastStartedAt']),
      fastHours: serializer.fromJson<int>(json['fastHours']),
      voiceCues: serializer.fromJson<bool>(json['voiceCues']),
      sleepPending: serializer.fromJson<String?>(json['sleepPending']),
      energyUnit: serializer.fromJson<String>(json['energyUnit']),
      photoReminderMinute: serializer.fromJson<int?>(
        json['photoReminderMinute'],
      ),
      heartRateDevice: serializer.fromJson<String?>(json['heartRateDevice']),
      heartRateName: serializer.fromJson<String?>(json['heartRateName']),
      musicSound: serializer.fromJson<String?>(json['musicSound']),
      musicTracks: serializer.fromJson<String?>(json['musicTracks']),
      conectrAi: serializer.fromJson<bool>(json['conectrAi']),
      aiAnswers: serializer.fromJson<String>(json['aiAnswers']),
      conectrBackup: serializer.fromJson<bool>(json['conectrBackup']),
      conectrTrips: serializer.fromJson<bool>(json['conectrTrips']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'themeMode': serializer.toJson<String>(themeMode),
      'unitSystem': serializer.toJson<String>(
        $SettingsTable.$converterunitSystem.toJson(unitSystem),
      ),
      'heightMm': serializer.toJson<int?>(heightMm),
      'dailyStepGoal': serializer.toJson<int>(dailyStepGoal),
      'allDaySteps': serializer.toJson<bool>(allDaySteps),
      'defaultRestSeconds': serializer.toJson<int>(defaultRestSeconds),
      'waterGoalMl': serializer.toJson<int>(waterGoalMl),
      'waterPresetsMl': serializer.toJson<String>(waterPresetsMl),
      'calorieGoal': serializer.toJson<int?>(calorieGoal),
      'proteinGoalG': serializer.toJson<int?>(proteinGoalG),
      'carbsGoalG': serializer.toJson<int?>(carbsGoalG),
      'fatGoalG': serializer.toJson<int?>(fatGoalG),
      'birthYear': serializer.toJson<int?>(birthYear),
      'sex': serializer.toJson<String?>(
        $SettingsTable.$convertersexn.toJson(sex),
      ),
      'activityLevel': serializer.toJson<String?>(
        $SettingsTable.$converteractivityLeveln.toJson(activityLevel),
      ),
      'activePlaceId': serializer.toJson<int?>(activePlaceId),
      'lowImpactOnly': serializer.toJson<bool>(lowImpactOnly),
      'weightGoal': serializer.toJson<String?>(
        $SettingsTable.$converterweightGoaln.toJson(weightGoal),
      ),
      'targetWeightGrams': serializer.toJson<int?>(targetWeightGrams),
      'weeklyChangeGrams': serializer.toJson<int?>(weeklyChangeGrams),
      'goalStartWeightGrams': serializer.toJson<int?>(goalStartWeightGrams),
      'goalSetAt': serializer.toJson<DateTime?>(goalSetAt),
      'trainingDaysPerWeek': serializer.toJson<int?>(trainingDaysPerWeek),
      'dietType': serializer.toJson<String?>(
        $SettingsTable.$converterdietTypen.toJson(dietType),
      ),
      'lastCheckInAt': serializer.toJson<DateTime?>(lastCheckInAt),
      'workoutReminderMinute': serializer.toJson<int?>(workoutReminderMinute),
      'workoutReminderDays': serializer.toJson<int>(workoutReminderDays),
      'waterReminders': serializer.toJson<bool>(waterReminders),
      'waterIntervalMinutes': serializer.toJson<int>(waterIntervalMinutes),
      'waterStartMinute': serializer.toJson<int>(waterStartMinute),
      'waterEndMinute': serializer.toJson<int>(waterEndMinute),
      'waterInNotificationBar': serializer.toJson<bool>(waterInNotificationBar),
      'mealReminders': serializer.toJson<bool>(mealReminders),
      'autoSleep': serializer.toJson<bool>(autoSleep),
      'fontFamily': serializer.toJson<String>(fontFamily),
      'dreamBodyPath': serializer.toJson<String?>(dreamBodyPath),
      'bedtimeReminderMinute': serializer.toJson<int?>(bedtimeReminderMinute),
      'weighInReminderMinute': serializer.toJson<int?>(weighInReminderMinute),
      'weighInReminderWeekday': serializer.toJson<int>(weighInReminderWeekday),
      'cycleTracking': serializer.toJson<bool>(cycleTracking),
      'healthConnect': serializer.toJson<bool>(healthConnect),
      'exerciseAnimations': serializer.toJson<bool>(exerciseAnimations),
      'setupDone': serializer.toJson<bool>(setupDone),
      'tipsSeen': serializer.toJson<bool>(tipsSeen),
      'swipeHintDone': serializer.toJson<bool>(swipeHintDone),
      'holdHintDone': serializer.toJson<bool>(holdHintDone),
      'navStyle': serializer.toJson<String>(navStyle),
      'tabBarStyle': serializer.toJson<String>(tabBarStyle),
      'tabLabels': serializer.toJson<bool>(tabLabels),
      'navExtraInset': serializer.toJson<int>(navExtraInset),
      'holdShortcuts': serializer.toJson<String?>(holdShortcuts),
      'holdTabs': serializer.toJson<bool>(holdTabs),
      'glassBackdrop': serializer.toJson<String>(glassBackdrop),
      'restRing': serializer.toJson<bool>(restRing),
      'accentColor': serializer.toJson<String>(accentColor),
      'fastStartedAt': serializer.toJson<DateTime?>(fastStartedAt),
      'fastHours': serializer.toJson<int>(fastHours),
      'voiceCues': serializer.toJson<bool>(voiceCues),
      'sleepPending': serializer.toJson<String?>(sleepPending),
      'energyUnit': serializer.toJson<String>(energyUnit),
      'photoReminderMinute': serializer.toJson<int?>(photoReminderMinute),
      'heartRateDevice': serializer.toJson<String?>(heartRateDevice),
      'heartRateName': serializer.toJson<String?>(heartRateName),
      'musicSound': serializer.toJson<String?>(musicSound),
      'musicTracks': serializer.toJson<String?>(musicTracks),
      'conectrAi': serializer.toJson<bool>(conectrAi),
      'aiAnswers': serializer.toJson<String>(aiAnswers),
      'conectrBackup': serializer.toJson<bool>(conectrBackup),
      'conectrTrips': serializer.toJson<bool>(conectrTrips),
    };
  }

  SettingRow copyWith({
    int? id,
    String? themeMode,
    UnitSystem? unitSystem,
    Value<int?> heightMm = const Value.absent(),
    int? dailyStepGoal,
    bool? allDaySteps,
    int? defaultRestSeconds,
    int? waterGoalMl,
    String? waterPresetsMl,
    Value<int?> calorieGoal = const Value.absent(),
    Value<int?> proteinGoalG = const Value.absent(),
    Value<int?> carbsGoalG = const Value.absent(),
    Value<int?> fatGoalG = const Value.absent(),
    Value<int?> birthYear = const Value.absent(),
    Value<Sex?> sex = const Value.absent(),
    Value<ActivityLevel?> activityLevel = const Value.absent(),
    Value<int?> activePlaceId = const Value.absent(),
    bool? lowImpactOnly,
    Value<WeightGoal?> weightGoal = const Value.absent(),
    Value<int?> targetWeightGrams = const Value.absent(),
    Value<int?> weeklyChangeGrams = const Value.absent(),
    Value<int?> goalStartWeightGrams = const Value.absent(),
    Value<DateTime?> goalSetAt = const Value.absent(),
    Value<int?> trainingDaysPerWeek = const Value.absent(),
    Value<DietType?> dietType = const Value.absent(),
    Value<DateTime?> lastCheckInAt = const Value.absent(),
    Value<int?> workoutReminderMinute = const Value.absent(),
    int? workoutReminderDays,
    bool? waterReminders,
    int? waterIntervalMinutes,
    int? waterStartMinute,
    int? waterEndMinute,
    bool? waterInNotificationBar,
    bool? mealReminders,
    bool? autoSleep,
    String? fontFamily,
    Value<String?> dreamBodyPath = const Value.absent(),
    Value<int?> bedtimeReminderMinute = const Value.absent(),
    Value<int?> weighInReminderMinute = const Value.absent(),
    int? weighInReminderWeekday,
    bool? cycleTracking,
    bool? healthConnect,
    bool? exerciseAnimations,
    bool? setupDone,
    bool? tipsSeen,
    bool? swipeHintDone,
    bool? holdHintDone,
    String? navStyle,
    String? tabBarStyle,
    bool? tabLabels,
    int? navExtraInset,
    Value<String?> holdShortcuts = const Value.absent(),
    bool? holdTabs,
    String? glassBackdrop,
    bool? restRing,
    String? accentColor,
    Value<DateTime?> fastStartedAt = const Value.absent(),
    int? fastHours,
    bool? voiceCues,
    Value<String?> sleepPending = const Value.absent(),
    String? energyUnit,
    Value<int?> photoReminderMinute = const Value.absent(),
    Value<String?> heartRateDevice = const Value.absent(),
    Value<String?> heartRateName = const Value.absent(),
    Value<String?> musicSound = const Value.absent(),
    Value<String?> musicTracks = const Value.absent(),
    bool? conectrAi,
    String? aiAnswers,
    bool? conectrBackup,
    bool? conectrTrips,
  }) => SettingRow(
    id: id ?? this.id,
    themeMode: themeMode ?? this.themeMode,
    unitSystem: unitSystem ?? this.unitSystem,
    heightMm: heightMm.present ? heightMm.value : this.heightMm,
    dailyStepGoal: dailyStepGoal ?? this.dailyStepGoal,
    allDaySteps: allDaySteps ?? this.allDaySteps,
    defaultRestSeconds: defaultRestSeconds ?? this.defaultRestSeconds,
    waterGoalMl: waterGoalMl ?? this.waterGoalMl,
    waterPresetsMl: waterPresetsMl ?? this.waterPresetsMl,
    calorieGoal: calorieGoal.present ? calorieGoal.value : this.calorieGoal,
    proteinGoalG: proteinGoalG.present ? proteinGoalG.value : this.proteinGoalG,
    carbsGoalG: carbsGoalG.present ? carbsGoalG.value : this.carbsGoalG,
    fatGoalG: fatGoalG.present ? fatGoalG.value : this.fatGoalG,
    birthYear: birthYear.present ? birthYear.value : this.birthYear,
    sex: sex.present ? sex.value : this.sex,
    activityLevel: activityLevel.present
        ? activityLevel.value
        : this.activityLevel,
    activePlaceId: activePlaceId.present
        ? activePlaceId.value
        : this.activePlaceId,
    lowImpactOnly: lowImpactOnly ?? this.lowImpactOnly,
    weightGoal: weightGoal.present ? weightGoal.value : this.weightGoal,
    targetWeightGrams: targetWeightGrams.present
        ? targetWeightGrams.value
        : this.targetWeightGrams,
    weeklyChangeGrams: weeklyChangeGrams.present
        ? weeklyChangeGrams.value
        : this.weeklyChangeGrams,
    goalStartWeightGrams: goalStartWeightGrams.present
        ? goalStartWeightGrams.value
        : this.goalStartWeightGrams,
    goalSetAt: goalSetAt.present ? goalSetAt.value : this.goalSetAt,
    trainingDaysPerWeek: trainingDaysPerWeek.present
        ? trainingDaysPerWeek.value
        : this.trainingDaysPerWeek,
    dietType: dietType.present ? dietType.value : this.dietType,
    lastCheckInAt: lastCheckInAt.present
        ? lastCheckInAt.value
        : this.lastCheckInAt,
    workoutReminderMinute: workoutReminderMinute.present
        ? workoutReminderMinute.value
        : this.workoutReminderMinute,
    workoutReminderDays: workoutReminderDays ?? this.workoutReminderDays,
    waterReminders: waterReminders ?? this.waterReminders,
    waterIntervalMinutes: waterIntervalMinutes ?? this.waterIntervalMinutes,
    waterStartMinute: waterStartMinute ?? this.waterStartMinute,
    waterEndMinute: waterEndMinute ?? this.waterEndMinute,
    waterInNotificationBar:
        waterInNotificationBar ?? this.waterInNotificationBar,
    mealReminders: mealReminders ?? this.mealReminders,
    autoSleep: autoSleep ?? this.autoSleep,
    fontFamily: fontFamily ?? this.fontFamily,
    dreamBodyPath: dreamBodyPath.present
        ? dreamBodyPath.value
        : this.dreamBodyPath,
    bedtimeReminderMinute: bedtimeReminderMinute.present
        ? bedtimeReminderMinute.value
        : this.bedtimeReminderMinute,
    weighInReminderMinute: weighInReminderMinute.present
        ? weighInReminderMinute.value
        : this.weighInReminderMinute,
    weighInReminderWeekday:
        weighInReminderWeekday ?? this.weighInReminderWeekday,
    cycleTracking: cycleTracking ?? this.cycleTracking,
    healthConnect: healthConnect ?? this.healthConnect,
    exerciseAnimations: exerciseAnimations ?? this.exerciseAnimations,
    setupDone: setupDone ?? this.setupDone,
    tipsSeen: tipsSeen ?? this.tipsSeen,
    swipeHintDone: swipeHintDone ?? this.swipeHintDone,
    holdHintDone: holdHintDone ?? this.holdHintDone,
    navStyle: navStyle ?? this.navStyle,
    tabBarStyle: tabBarStyle ?? this.tabBarStyle,
    tabLabels: tabLabels ?? this.tabLabels,
    navExtraInset: navExtraInset ?? this.navExtraInset,
    holdShortcuts: holdShortcuts.present
        ? holdShortcuts.value
        : this.holdShortcuts,
    holdTabs: holdTabs ?? this.holdTabs,
    glassBackdrop: glassBackdrop ?? this.glassBackdrop,
    restRing: restRing ?? this.restRing,
    accentColor: accentColor ?? this.accentColor,
    fastStartedAt: fastStartedAt.present
        ? fastStartedAt.value
        : this.fastStartedAt,
    fastHours: fastHours ?? this.fastHours,
    voiceCues: voiceCues ?? this.voiceCues,
    sleepPending: sleepPending.present ? sleepPending.value : this.sleepPending,
    energyUnit: energyUnit ?? this.energyUnit,
    photoReminderMinute: photoReminderMinute.present
        ? photoReminderMinute.value
        : this.photoReminderMinute,
    heartRateDevice: heartRateDevice.present
        ? heartRateDevice.value
        : this.heartRateDevice,
    heartRateName: heartRateName.present
        ? heartRateName.value
        : this.heartRateName,
    musicSound: musicSound.present ? musicSound.value : this.musicSound,
    musicTracks: musicTracks.present ? musicTracks.value : this.musicTracks,
    conectrAi: conectrAi ?? this.conectrAi,
    aiAnswers: aiAnswers ?? this.aiAnswers,
    conectrBackup: conectrBackup ?? this.conectrBackup,
    conectrTrips: conectrTrips ?? this.conectrTrips,
  );
  SettingRow copyWithCompanion(SettingsCompanion data) {
    return SettingRow(
      id: data.id.present ? data.id.value : this.id,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      unitSystem: data.unitSystem.present
          ? data.unitSystem.value
          : this.unitSystem,
      heightMm: data.heightMm.present ? data.heightMm.value : this.heightMm,
      dailyStepGoal: data.dailyStepGoal.present
          ? data.dailyStepGoal.value
          : this.dailyStepGoal,
      allDaySteps: data.allDaySteps.present
          ? data.allDaySteps.value
          : this.allDaySteps,
      defaultRestSeconds: data.defaultRestSeconds.present
          ? data.defaultRestSeconds.value
          : this.defaultRestSeconds,
      waterGoalMl: data.waterGoalMl.present
          ? data.waterGoalMl.value
          : this.waterGoalMl,
      waterPresetsMl: data.waterPresetsMl.present
          ? data.waterPresetsMl.value
          : this.waterPresetsMl,
      calorieGoal: data.calorieGoal.present
          ? data.calorieGoal.value
          : this.calorieGoal,
      proteinGoalG: data.proteinGoalG.present
          ? data.proteinGoalG.value
          : this.proteinGoalG,
      carbsGoalG: data.carbsGoalG.present
          ? data.carbsGoalG.value
          : this.carbsGoalG,
      fatGoalG: data.fatGoalG.present ? data.fatGoalG.value : this.fatGoalG,
      birthYear: data.birthYear.present ? data.birthYear.value : this.birthYear,
      sex: data.sex.present ? data.sex.value : this.sex,
      activityLevel: data.activityLevel.present
          ? data.activityLevel.value
          : this.activityLevel,
      activePlaceId: data.activePlaceId.present
          ? data.activePlaceId.value
          : this.activePlaceId,
      lowImpactOnly: data.lowImpactOnly.present
          ? data.lowImpactOnly.value
          : this.lowImpactOnly,
      weightGoal: data.weightGoal.present
          ? data.weightGoal.value
          : this.weightGoal,
      targetWeightGrams: data.targetWeightGrams.present
          ? data.targetWeightGrams.value
          : this.targetWeightGrams,
      weeklyChangeGrams: data.weeklyChangeGrams.present
          ? data.weeklyChangeGrams.value
          : this.weeklyChangeGrams,
      goalStartWeightGrams: data.goalStartWeightGrams.present
          ? data.goalStartWeightGrams.value
          : this.goalStartWeightGrams,
      goalSetAt: data.goalSetAt.present ? data.goalSetAt.value : this.goalSetAt,
      trainingDaysPerWeek: data.trainingDaysPerWeek.present
          ? data.trainingDaysPerWeek.value
          : this.trainingDaysPerWeek,
      dietType: data.dietType.present ? data.dietType.value : this.dietType,
      lastCheckInAt: data.lastCheckInAt.present
          ? data.lastCheckInAt.value
          : this.lastCheckInAt,
      workoutReminderMinute: data.workoutReminderMinute.present
          ? data.workoutReminderMinute.value
          : this.workoutReminderMinute,
      workoutReminderDays: data.workoutReminderDays.present
          ? data.workoutReminderDays.value
          : this.workoutReminderDays,
      waterReminders: data.waterReminders.present
          ? data.waterReminders.value
          : this.waterReminders,
      waterIntervalMinutes: data.waterIntervalMinutes.present
          ? data.waterIntervalMinutes.value
          : this.waterIntervalMinutes,
      waterStartMinute: data.waterStartMinute.present
          ? data.waterStartMinute.value
          : this.waterStartMinute,
      waterEndMinute: data.waterEndMinute.present
          ? data.waterEndMinute.value
          : this.waterEndMinute,
      waterInNotificationBar: data.waterInNotificationBar.present
          ? data.waterInNotificationBar.value
          : this.waterInNotificationBar,
      mealReminders: data.mealReminders.present
          ? data.mealReminders.value
          : this.mealReminders,
      autoSleep: data.autoSleep.present ? data.autoSleep.value : this.autoSleep,
      fontFamily: data.fontFamily.present
          ? data.fontFamily.value
          : this.fontFamily,
      dreamBodyPath: data.dreamBodyPath.present
          ? data.dreamBodyPath.value
          : this.dreamBodyPath,
      bedtimeReminderMinute: data.bedtimeReminderMinute.present
          ? data.bedtimeReminderMinute.value
          : this.bedtimeReminderMinute,
      weighInReminderMinute: data.weighInReminderMinute.present
          ? data.weighInReminderMinute.value
          : this.weighInReminderMinute,
      weighInReminderWeekday: data.weighInReminderWeekday.present
          ? data.weighInReminderWeekday.value
          : this.weighInReminderWeekday,
      cycleTracking: data.cycleTracking.present
          ? data.cycleTracking.value
          : this.cycleTracking,
      healthConnect: data.healthConnect.present
          ? data.healthConnect.value
          : this.healthConnect,
      exerciseAnimations: data.exerciseAnimations.present
          ? data.exerciseAnimations.value
          : this.exerciseAnimations,
      setupDone: data.setupDone.present ? data.setupDone.value : this.setupDone,
      tipsSeen: data.tipsSeen.present ? data.tipsSeen.value : this.tipsSeen,
      swipeHintDone: data.swipeHintDone.present
          ? data.swipeHintDone.value
          : this.swipeHintDone,
      holdHintDone: data.holdHintDone.present
          ? data.holdHintDone.value
          : this.holdHintDone,
      navStyle: data.navStyle.present ? data.navStyle.value : this.navStyle,
      tabBarStyle: data.tabBarStyle.present
          ? data.tabBarStyle.value
          : this.tabBarStyle,
      tabLabels: data.tabLabels.present ? data.tabLabels.value : this.tabLabels,
      navExtraInset: data.navExtraInset.present
          ? data.navExtraInset.value
          : this.navExtraInset,
      holdShortcuts: data.holdShortcuts.present
          ? data.holdShortcuts.value
          : this.holdShortcuts,
      holdTabs: data.holdTabs.present ? data.holdTabs.value : this.holdTabs,
      glassBackdrop: data.glassBackdrop.present
          ? data.glassBackdrop.value
          : this.glassBackdrop,
      restRing: data.restRing.present ? data.restRing.value : this.restRing,
      accentColor: data.accentColor.present
          ? data.accentColor.value
          : this.accentColor,
      fastStartedAt: data.fastStartedAt.present
          ? data.fastStartedAt.value
          : this.fastStartedAt,
      fastHours: data.fastHours.present ? data.fastHours.value : this.fastHours,
      voiceCues: data.voiceCues.present ? data.voiceCues.value : this.voiceCues,
      sleepPending: data.sleepPending.present
          ? data.sleepPending.value
          : this.sleepPending,
      energyUnit: data.energyUnit.present
          ? data.energyUnit.value
          : this.energyUnit,
      photoReminderMinute: data.photoReminderMinute.present
          ? data.photoReminderMinute.value
          : this.photoReminderMinute,
      heartRateDevice: data.heartRateDevice.present
          ? data.heartRateDevice.value
          : this.heartRateDevice,
      heartRateName: data.heartRateName.present
          ? data.heartRateName.value
          : this.heartRateName,
      musicSound: data.musicSound.present
          ? data.musicSound.value
          : this.musicSound,
      musicTracks: data.musicTracks.present
          ? data.musicTracks.value
          : this.musicTracks,
      conectrAi: data.conectrAi.present ? data.conectrAi.value : this.conectrAi,
      aiAnswers: data.aiAnswers.present ? data.aiAnswers.value : this.aiAnswers,
      conectrBackup: data.conectrBackup.present
          ? data.conectrBackup.value
          : this.conectrBackup,
      conectrTrips: data.conectrTrips.present
          ? data.conectrTrips.value
          : this.conectrTrips,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('unitSystem: $unitSystem, ')
          ..write('heightMm: $heightMm, ')
          ..write('dailyStepGoal: $dailyStepGoal, ')
          ..write('allDaySteps: $allDaySteps, ')
          ..write('defaultRestSeconds: $defaultRestSeconds, ')
          ..write('waterGoalMl: $waterGoalMl, ')
          ..write('waterPresetsMl: $waterPresetsMl, ')
          ..write('calorieGoal: $calorieGoal, ')
          ..write('proteinGoalG: $proteinGoalG, ')
          ..write('carbsGoalG: $carbsGoalG, ')
          ..write('fatGoalG: $fatGoalG, ')
          ..write('birthYear: $birthYear, ')
          ..write('sex: $sex, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('activePlaceId: $activePlaceId, ')
          ..write('lowImpactOnly: $lowImpactOnly, ')
          ..write('weightGoal: $weightGoal, ')
          ..write('targetWeightGrams: $targetWeightGrams, ')
          ..write('weeklyChangeGrams: $weeklyChangeGrams, ')
          ..write('goalStartWeightGrams: $goalStartWeightGrams, ')
          ..write('goalSetAt: $goalSetAt, ')
          ..write('trainingDaysPerWeek: $trainingDaysPerWeek, ')
          ..write('dietType: $dietType, ')
          ..write('lastCheckInAt: $lastCheckInAt, ')
          ..write('workoutReminderMinute: $workoutReminderMinute, ')
          ..write('workoutReminderDays: $workoutReminderDays, ')
          ..write('waterReminders: $waterReminders, ')
          ..write('waterIntervalMinutes: $waterIntervalMinutes, ')
          ..write('waterStartMinute: $waterStartMinute, ')
          ..write('waterEndMinute: $waterEndMinute, ')
          ..write('waterInNotificationBar: $waterInNotificationBar, ')
          ..write('mealReminders: $mealReminders, ')
          ..write('autoSleep: $autoSleep, ')
          ..write('fontFamily: $fontFamily, ')
          ..write('dreamBodyPath: $dreamBodyPath, ')
          ..write('bedtimeReminderMinute: $bedtimeReminderMinute, ')
          ..write('weighInReminderMinute: $weighInReminderMinute, ')
          ..write('weighInReminderWeekday: $weighInReminderWeekday, ')
          ..write('cycleTracking: $cycleTracking, ')
          ..write('healthConnect: $healthConnect, ')
          ..write('exerciseAnimations: $exerciseAnimations, ')
          ..write('setupDone: $setupDone, ')
          ..write('tipsSeen: $tipsSeen, ')
          ..write('swipeHintDone: $swipeHintDone, ')
          ..write('holdHintDone: $holdHintDone, ')
          ..write('navStyle: $navStyle, ')
          ..write('tabBarStyle: $tabBarStyle, ')
          ..write('tabLabels: $tabLabels, ')
          ..write('navExtraInset: $navExtraInset, ')
          ..write('holdShortcuts: $holdShortcuts, ')
          ..write('holdTabs: $holdTabs, ')
          ..write('glassBackdrop: $glassBackdrop, ')
          ..write('restRing: $restRing, ')
          ..write('accentColor: $accentColor, ')
          ..write('fastStartedAt: $fastStartedAt, ')
          ..write('fastHours: $fastHours, ')
          ..write('voiceCues: $voiceCues, ')
          ..write('sleepPending: $sleepPending, ')
          ..write('energyUnit: $energyUnit, ')
          ..write('photoReminderMinute: $photoReminderMinute, ')
          ..write('heartRateDevice: $heartRateDevice, ')
          ..write('heartRateName: $heartRateName, ')
          ..write('musicSound: $musicSound, ')
          ..write('musicTracks: $musicTracks, ')
          ..write('conectrAi: $conectrAi, ')
          ..write('aiAnswers: $aiAnswers, ')
          ..write('conectrBackup: $conectrBackup, ')
          ..write('conectrTrips: $conectrTrips')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    themeMode,
    unitSystem,
    heightMm,
    dailyStepGoal,
    allDaySteps,
    defaultRestSeconds,
    waterGoalMl,
    waterPresetsMl,
    calorieGoal,
    proteinGoalG,
    carbsGoalG,
    fatGoalG,
    birthYear,
    sex,
    activityLevel,
    activePlaceId,
    lowImpactOnly,
    weightGoal,
    targetWeightGrams,
    weeklyChangeGrams,
    goalStartWeightGrams,
    goalSetAt,
    trainingDaysPerWeek,
    dietType,
    lastCheckInAt,
    workoutReminderMinute,
    workoutReminderDays,
    waterReminders,
    waterIntervalMinutes,
    waterStartMinute,
    waterEndMinute,
    waterInNotificationBar,
    mealReminders,
    autoSleep,
    fontFamily,
    dreamBodyPath,
    bedtimeReminderMinute,
    weighInReminderMinute,
    weighInReminderWeekday,
    cycleTracking,
    healthConnect,
    exerciseAnimations,
    setupDone,
    tipsSeen,
    swipeHintDone,
    holdHintDone,
    navStyle,
    tabBarStyle,
    tabLabels,
    navExtraInset,
    holdShortcuts,
    holdTabs,
    glassBackdrop,
    restRing,
    accentColor,
    fastStartedAt,
    fastHours,
    voiceCues,
    sleepPending,
    energyUnit,
    photoReminderMinute,
    heartRateDevice,
    heartRateName,
    musicSound,
    musicTracks,
    conectrAi,
    aiAnswers,
    conectrBackup,
    conectrTrips,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettingRow &&
          other.id == this.id &&
          other.themeMode == this.themeMode &&
          other.unitSystem == this.unitSystem &&
          other.heightMm == this.heightMm &&
          other.dailyStepGoal == this.dailyStepGoal &&
          other.allDaySteps == this.allDaySteps &&
          other.defaultRestSeconds == this.defaultRestSeconds &&
          other.waterGoalMl == this.waterGoalMl &&
          other.waterPresetsMl == this.waterPresetsMl &&
          other.calorieGoal == this.calorieGoal &&
          other.proteinGoalG == this.proteinGoalG &&
          other.carbsGoalG == this.carbsGoalG &&
          other.fatGoalG == this.fatGoalG &&
          other.birthYear == this.birthYear &&
          other.sex == this.sex &&
          other.activityLevel == this.activityLevel &&
          other.activePlaceId == this.activePlaceId &&
          other.lowImpactOnly == this.lowImpactOnly &&
          other.weightGoal == this.weightGoal &&
          other.targetWeightGrams == this.targetWeightGrams &&
          other.weeklyChangeGrams == this.weeklyChangeGrams &&
          other.goalStartWeightGrams == this.goalStartWeightGrams &&
          other.goalSetAt == this.goalSetAt &&
          other.trainingDaysPerWeek == this.trainingDaysPerWeek &&
          other.dietType == this.dietType &&
          other.lastCheckInAt == this.lastCheckInAt &&
          other.workoutReminderMinute == this.workoutReminderMinute &&
          other.workoutReminderDays == this.workoutReminderDays &&
          other.waterReminders == this.waterReminders &&
          other.waterIntervalMinutes == this.waterIntervalMinutes &&
          other.waterStartMinute == this.waterStartMinute &&
          other.waterEndMinute == this.waterEndMinute &&
          other.waterInNotificationBar == this.waterInNotificationBar &&
          other.mealReminders == this.mealReminders &&
          other.autoSleep == this.autoSleep &&
          other.fontFamily == this.fontFamily &&
          other.dreamBodyPath == this.dreamBodyPath &&
          other.bedtimeReminderMinute == this.bedtimeReminderMinute &&
          other.weighInReminderMinute == this.weighInReminderMinute &&
          other.weighInReminderWeekday == this.weighInReminderWeekday &&
          other.cycleTracking == this.cycleTracking &&
          other.healthConnect == this.healthConnect &&
          other.exerciseAnimations == this.exerciseAnimations &&
          other.setupDone == this.setupDone &&
          other.tipsSeen == this.tipsSeen &&
          other.swipeHintDone == this.swipeHintDone &&
          other.holdHintDone == this.holdHintDone &&
          other.navStyle == this.navStyle &&
          other.tabBarStyle == this.tabBarStyle &&
          other.tabLabels == this.tabLabels &&
          other.navExtraInset == this.navExtraInset &&
          other.holdShortcuts == this.holdShortcuts &&
          other.holdTabs == this.holdTabs &&
          other.glassBackdrop == this.glassBackdrop &&
          other.restRing == this.restRing &&
          other.accentColor == this.accentColor &&
          other.fastStartedAt == this.fastStartedAt &&
          other.fastHours == this.fastHours &&
          other.voiceCues == this.voiceCues &&
          other.sleepPending == this.sleepPending &&
          other.energyUnit == this.energyUnit &&
          other.photoReminderMinute == this.photoReminderMinute &&
          other.heartRateDevice == this.heartRateDevice &&
          other.heartRateName == this.heartRateName &&
          other.musicSound == this.musicSound &&
          other.musicTracks == this.musicTracks &&
          other.conectrAi == this.conectrAi &&
          other.aiAnswers == this.aiAnswers &&
          other.conectrBackup == this.conectrBackup &&
          other.conectrTrips == this.conectrTrips);
}

class SettingsCompanion extends UpdateCompanion<SettingRow> {
  final Value<int> id;
  final Value<String> themeMode;
  final Value<UnitSystem> unitSystem;
  final Value<int?> heightMm;
  final Value<int> dailyStepGoal;
  final Value<bool> allDaySteps;
  final Value<int> defaultRestSeconds;
  final Value<int> waterGoalMl;
  final Value<String> waterPresetsMl;
  final Value<int?> calorieGoal;
  final Value<int?> proteinGoalG;
  final Value<int?> carbsGoalG;
  final Value<int?> fatGoalG;
  final Value<int?> birthYear;
  final Value<Sex?> sex;
  final Value<ActivityLevel?> activityLevel;
  final Value<int?> activePlaceId;
  final Value<bool> lowImpactOnly;
  final Value<WeightGoal?> weightGoal;
  final Value<int?> targetWeightGrams;
  final Value<int?> weeklyChangeGrams;
  final Value<int?> goalStartWeightGrams;
  final Value<DateTime?> goalSetAt;
  final Value<int?> trainingDaysPerWeek;
  final Value<DietType?> dietType;
  final Value<DateTime?> lastCheckInAt;
  final Value<int?> workoutReminderMinute;
  final Value<int> workoutReminderDays;
  final Value<bool> waterReminders;
  final Value<int> waterIntervalMinutes;
  final Value<int> waterStartMinute;
  final Value<int> waterEndMinute;
  final Value<bool> waterInNotificationBar;
  final Value<bool> mealReminders;
  final Value<bool> autoSleep;
  final Value<String> fontFamily;
  final Value<String?> dreamBodyPath;
  final Value<int?> bedtimeReminderMinute;
  final Value<int?> weighInReminderMinute;
  final Value<int> weighInReminderWeekday;
  final Value<bool> cycleTracking;
  final Value<bool> healthConnect;
  final Value<bool> exerciseAnimations;
  final Value<bool> setupDone;
  final Value<bool> tipsSeen;
  final Value<bool> swipeHintDone;
  final Value<bool> holdHintDone;
  final Value<String> navStyle;
  final Value<String> tabBarStyle;
  final Value<bool> tabLabels;
  final Value<int> navExtraInset;
  final Value<String?> holdShortcuts;
  final Value<bool> holdTabs;
  final Value<String> glassBackdrop;
  final Value<bool> restRing;
  final Value<String> accentColor;
  final Value<DateTime?> fastStartedAt;
  final Value<int> fastHours;
  final Value<bool> voiceCues;
  final Value<String?> sleepPending;
  final Value<String> energyUnit;
  final Value<int?> photoReminderMinute;
  final Value<String?> heartRateDevice;
  final Value<String?> heartRateName;
  final Value<String?> musicSound;
  final Value<String?> musicTracks;
  final Value<bool> conectrAi;
  final Value<String> aiAnswers;
  final Value<bool> conectrBackup;
  final Value<bool> conectrTrips;
  const SettingsCompanion({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.unitSystem = const Value.absent(),
    this.heightMm = const Value.absent(),
    this.dailyStepGoal = const Value.absent(),
    this.allDaySteps = const Value.absent(),
    this.defaultRestSeconds = const Value.absent(),
    this.waterGoalMl = const Value.absent(),
    this.waterPresetsMl = const Value.absent(),
    this.calorieGoal = const Value.absent(),
    this.proteinGoalG = const Value.absent(),
    this.carbsGoalG = const Value.absent(),
    this.fatGoalG = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.sex = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.activePlaceId = const Value.absent(),
    this.lowImpactOnly = const Value.absent(),
    this.weightGoal = const Value.absent(),
    this.targetWeightGrams = const Value.absent(),
    this.weeklyChangeGrams = const Value.absent(),
    this.goalStartWeightGrams = const Value.absent(),
    this.goalSetAt = const Value.absent(),
    this.trainingDaysPerWeek = const Value.absent(),
    this.dietType = const Value.absent(),
    this.lastCheckInAt = const Value.absent(),
    this.workoutReminderMinute = const Value.absent(),
    this.workoutReminderDays = const Value.absent(),
    this.waterReminders = const Value.absent(),
    this.waterIntervalMinutes = const Value.absent(),
    this.waterStartMinute = const Value.absent(),
    this.waterEndMinute = const Value.absent(),
    this.waterInNotificationBar = const Value.absent(),
    this.mealReminders = const Value.absent(),
    this.autoSleep = const Value.absent(),
    this.fontFamily = const Value.absent(),
    this.dreamBodyPath = const Value.absent(),
    this.bedtimeReminderMinute = const Value.absent(),
    this.weighInReminderMinute = const Value.absent(),
    this.weighInReminderWeekday = const Value.absent(),
    this.cycleTracking = const Value.absent(),
    this.healthConnect = const Value.absent(),
    this.exerciseAnimations = const Value.absent(),
    this.setupDone = const Value.absent(),
    this.tipsSeen = const Value.absent(),
    this.swipeHintDone = const Value.absent(),
    this.holdHintDone = const Value.absent(),
    this.navStyle = const Value.absent(),
    this.tabBarStyle = const Value.absent(),
    this.tabLabels = const Value.absent(),
    this.navExtraInset = const Value.absent(),
    this.holdShortcuts = const Value.absent(),
    this.holdTabs = const Value.absent(),
    this.glassBackdrop = const Value.absent(),
    this.restRing = const Value.absent(),
    this.accentColor = const Value.absent(),
    this.fastStartedAt = const Value.absent(),
    this.fastHours = const Value.absent(),
    this.voiceCues = const Value.absent(),
    this.sleepPending = const Value.absent(),
    this.energyUnit = const Value.absent(),
    this.photoReminderMinute = const Value.absent(),
    this.heartRateDevice = const Value.absent(),
    this.heartRateName = const Value.absent(),
    this.musicSound = const Value.absent(),
    this.musicTracks = const Value.absent(),
    this.conectrAi = const Value.absent(),
    this.aiAnswers = const Value.absent(),
    this.conectrBackup = const Value.absent(),
    this.conectrTrips = const Value.absent(),
  });
  SettingsCompanion.insert({
    this.id = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.unitSystem = const Value.absent(),
    this.heightMm = const Value.absent(),
    this.dailyStepGoal = const Value.absent(),
    this.allDaySteps = const Value.absent(),
    this.defaultRestSeconds = const Value.absent(),
    this.waterGoalMl = const Value.absent(),
    this.waterPresetsMl = const Value.absent(),
    this.calorieGoal = const Value.absent(),
    this.proteinGoalG = const Value.absent(),
    this.carbsGoalG = const Value.absent(),
    this.fatGoalG = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.sex = const Value.absent(),
    this.activityLevel = const Value.absent(),
    this.activePlaceId = const Value.absent(),
    this.lowImpactOnly = const Value.absent(),
    this.weightGoal = const Value.absent(),
    this.targetWeightGrams = const Value.absent(),
    this.weeklyChangeGrams = const Value.absent(),
    this.goalStartWeightGrams = const Value.absent(),
    this.goalSetAt = const Value.absent(),
    this.trainingDaysPerWeek = const Value.absent(),
    this.dietType = const Value.absent(),
    this.lastCheckInAt = const Value.absent(),
    this.workoutReminderMinute = const Value.absent(),
    this.workoutReminderDays = const Value.absent(),
    this.waterReminders = const Value.absent(),
    this.waterIntervalMinutes = const Value.absent(),
    this.waterStartMinute = const Value.absent(),
    this.waterEndMinute = const Value.absent(),
    this.waterInNotificationBar = const Value.absent(),
    this.mealReminders = const Value.absent(),
    this.autoSleep = const Value.absent(),
    this.fontFamily = const Value.absent(),
    this.dreamBodyPath = const Value.absent(),
    this.bedtimeReminderMinute = const Value.absent(),
    this.weighInReminderMinute = const Value.absent(),
    this.weighInReminderWeekday = const Value.absent(),
    this.cycleTracking = const Value.absent(),
    this.healthConnect = const Value.absent(),
    this.exerciseAnimations = const Value.absent(),
    this.setupDone = const Value.absent(),
    this.tipsSeen = const Value.absent(),
    this.swipeHintDone = const Value.absent(),
    this.holdHintDone = const Value.absent(),
    this.navStyle = const Value.absent(),
    this.tabBarStyle = const Value.absent(),
    this.tabLabels = const Value.absent(),
    this.navExtraInset = const Value.absent(),
    this.holdShortcuts = const Value.absent(),
    this.holdTabs = const Value.absent(),
    this.glassBackdrop = const Value.absent(),
    this.restRing = const Value.absent(),
    this.accentColor = const Value.absent(),
    this.fastStartedAt = const Value.absent(),
    this.fastHours = const Value.absent(),
    this.voiceCues = const Value.absent(),
    this.sleepPending = const Value.absent(),
    this.energyUnit = const Value.absent(),
    this.photoReminderMinute = const Value.absent(),
    this.heartRateDevice = const Value.absent(),
    this.heartRateName = const Value.absent(),
    this.musicSound = const Value.absent(),
    this.musicTracks = const Value.absent(),
    this.conectrAi = const Value.absent(),
    this.aiAnswers = const Value.absent(),
    this.conectrBackup = const Value.absent(),
    this.conectrTrips = const Value.absent(),
  });
  static Insertable<SettingRow> custom({
    Expression<int>? id,
    Expression<String>? themeMode,
    Expression<String>? unitSystem,
    Expression<int>? heightMm,
    Expression<int>? dailyStepGoal,
    Expression<bool>? allDaySteps,
    Expression<int>? defaultRestSeconds,
    Expression<int>? waterGoalMl,
    Expression<String>? waterPresetsMl,
    Expression<int>? calorieGoal,
    Expression<int>? proteinGoalG,
    Expression<int>? carbsGoalG,
    Expression<int>? fatGoalG,
    Expression<int>? birthYear,
    Expression<String>? sex,
    Expression<String>? activityLevel,
    Expression<int>? activePlaceId,
    Expression<bool>? lowImpactOnly,
    Expression<String>? weightGoal,
    Expression<int>? targetWeightGrams,
    Expression<int>? weeklyChangeGrams,
    Expression<int>? goalStartWeightGrams,
    Expression<DateTime>? goalSetAt,
    Expression<int>? trainingDaysPerWeek,
    Expression<String>? dietType,
    Expression<DateTime>? lastCheckInAt,
    Expression<int>? workoutReminderMinute,
    Expression<int>? workoutReminderDays,
    Expression<bool>? waterReminders,
    Expression<int>? waterIntervalMinutes,
    Expression<int>? waterStartMinute,
    Expression<int>? waterEndMinute,
    Expression<bool>? waterInNotificationBar,
    Expression<bool>? mealReminders,
    Expression<bool>? autoSleep,
    Expression<String>? fontFamily,
    Expression<String>? dreamBodyPath,
    Expression<int>? bedtimeReminderMinute,
    Expression<int>? weighInReminderMinute,
    Expression<int>? weighInReminderWeekday,
    Expression<bool>? cycleTracking,
    Expression<bool>? healthConnect,
    Expression<bool>? exerciseAnimations,
    Expression<bool>? setupDone,
    Expression<bool>? tipsSeen,
    Expression<bool>? swipeHintDone,
    Expression<bool>? holdHintDone,
    Expression<String>? navStyle,
    Expression<String>? tabBarStyle,
    Expression<bool>? tabLabels,
    Expression<int>? navExtraInset,
    Expression<String>? holdShortcuts,
    Expression<bool>? holdTabs,
    Expression<String>? glassBackdrop,
    Expression<bool>? restRing,
    Expression<String>? accentColor,
    Expression<DateTime>? fastStartedAt,
    Expression<int>? fastHours,
    Expression<bool>? voiceCues,
    Expression<String>? sleepPending,
    Expression<String>? energyUnit,
    Expression<int>? photoReminderMinute,
    Expression<String>? heartRateDevice,
    Expression<String>? heartRateName,
    Expression<String>? musicSound,
    Expression<String>? musicTracks,
    Expression<bool>? conectrAi,
    Expression<String>? aiAnswers,
    Expression<bool>? conectrBackup,
    Expression<bool>? conectrTrips,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (themeMode != null) 'theme_mode': themeMode,
      if (unitSystem != null) 'unit_system': unitSystem,
      if (heightMm != null) 'height_mm': heightMm,
      if (dailyStepGoal != null) 'daily_step_goal': dailyStepGoal,
      if (allDaySteps != null) 'all_day_steps': allDaySteps,
      if (defaultRestSeconds != null)
        'default_rest_seconds': defaultRestSeconds,
      if (waterGoalMl != null) 'water_goal_ml': waterGoalMl,
      if (waterPresetsMl != null) 'water_presets_ml': waterPresetsMl,
      if (calorieGoal != null) 'calorie_goal': calorieGoal,
      if (proteinGoalG != null) 'protein_goal_g': proteinGoalG,
      if (carbsGoalG != null) 'carbs_goal_g': carbsGoalG,
      if (fatGoalG != null) 'fat_goal_g': fatGoalG,
      if (birthYear != null) 'birth_year': birthYear,
      if (sex != null) 'sex': sex,
      if (activityLevel != null) 'activity_level': activityLevel,
      if (activePlaceId != null) 'active_place_id': activePlaceId,
      if (lowImpactOnly != null) 'low_impact_only': lowImpactOnly,
      if (weightGoal != null) 'weight_goal': weightGoal,
      if (targetWeightGrams != null) 'target_weight_grams': targetWeightGrams,
      if (weeklyChangeGrams != null) 'weekly_change_grams': weeklyChangeGrams,
      if (goalStartWeightGrams != null)
        'goal_start_weight_grams': goalStartWeightGrams,
      if (goalSetAt != null) 'goal_set_at': goalSetAt,
      if (trainingDaysPerWeek != null)
        'training_days_per_week': trainingDaysPerWeek,
      if (dietType != null) 'diet_type': dietType,
      if (lastCheckInAt != null) 'last_check_in_at': lastCheckInAt,
      if (workoutReminderMinute != null)
        'workout_reminder_minute': workoutReminderMinute,
      if (workoutReminderDays != null)
        'workout_reminder_days': workoutReminderDays,
      if (waterReminders != null) 'water_reminders': waterReminders,
      if (waterIntervalMinutes != null)
        'water_interval_minutes': waterIntervalMinutes,
      if (waterStartMinute != null) 'water_start_minute': waterStartMinute,
      if (waterEndMinute != null) 'water_end_minute': waterEndMinute,
      if (waterInNotificationBar != null)
        'water_in_notification_bar': waterInNotificationBar,
      if (mealReminders != null) 'meal_reminders': mealReminders,
      if (autoSleep != null) 'auto_sleep': autoSleep,
      if (fontFamily != null) 'font_family': fontFamily,
      if (dreamBodyPath != null) 'dream_body_path': dreamBodyPath,
      if (bedtimeReminderMinute != null)
        'bedtime_reminder_minute': bedtimeReminderMinute,
      if (weighInReminderMinute != null)
        'weigh_in_reminder_minute': weighInReminderMinute,
      if (weighInReminderWeekday != null)
        'weigh_in_reminder_weekday': weighInReminderWeekday,
      if (cycleTracking != null) 'cycle_tracking': cycleTracking,
      if (healthConnect != null) 'health_connect': healthConnect,
      if (exerciseAnimations != null) 'exercise_animations': exerciseAnimations,
      if (setupDone != null) 'setup_done': setupDone,
      if (tipsSeen != null) 'tips_seen': tipsSeen,
      if (swipeHintDone != null) 'swipe_hint_done': swipeHintDone,
      if (holdHintDone != null) 'hold_hint_done': holdHintDone,
      if (navStyle != null) 'nav_style': navStyle,
      if (tabBarStyle != null) 'tab_bar_style': tabBarStyle,
      if (tabLabels != null) 'tab_labels': tabLabels,
      if (navExtraInset != null) 'nav_extra_inset': navExtraInset,
      if (holdShortcuts != null) 'hold_shortcuts': holdShortcuts,
      if (holdTabs != null) 'hold_tabs': holdTabs,
      if (glassBackdrop != null) 'glass_backdrop': glassBackdrop,
      if (restRing != null) 'rest_ring': restRing,
      if (accentColor != null) 'accent_color': accentColor,
      if (fastStartedAt != null) 'fast_started_at': fastStartedAt,
      if (fastHours != null) 'fast_hours': fastHours,
      if (voiceCues != null) 'voice_cues': voiceCues,
      if (sleepPending != null) 'sleep_pending': sleepPending,
      if (energyUnit != null) 'energy_unit': energyUnit,
      if (photoReminderMinute != null)
        'photo_reminder_minute': photoReminderMinute,
      if (heartRateDevice != null) 'heart_rate_device': heartRateDevice,
      if (heartRateName != null) 'heart_rate_name': heartRateName,
      if (musicSound != null) 'music_sound': musicSound,
      if (musicTracks != null) 'music_tracks': musicTracks,
      if (conectrAi != null) 'conectr_ai': conectrAi,
      if (aiAnswers != null) 'ai_answers': aiAnswers,
      if (conectrBackup != null) 'conectr_backup': conectrBackup,
      if (conectrTrips != null) 'conectr_trips': conectrTrips,
    });
  }

  SettingsCompanion copyWith({
    Value<int>? id,
    Value<String>? themeMode,
    Value<UnitSystem>? unitSystem,
    Value<int?>? heightMm,
    Value<int>? dailyStepGoal,
    Value<bool>? allDaySteps,
    Value<int>? defaultRestSeconds,
    Value<int>? waterGoalMl,
    Value<String>? waterPresetsMl,
    Value<int?>? calorieGoal,
    Value<int?>? proteinGoalG,
    Value<int?>? carbsGoalG,
    Value<int?>? fatGoalG,
    Value<int?>? birthYear,
    Value<Sex?>? sex,
    Value<ActivityLevel?>? activityLevel,
    Value<int?>? activePlaceId,
    Value<bool>? lowImpactOnly,
    Value<WeightGoal?>? weightGoal,
    Value<int?>? targetWeightGrams,
    Value<int?>? weeklyChangeGrams,
    Value<int?>? goalStartWeightGrams,
    Value<DateTime?>? goalSetAt,
    Value<int?>? trainingDaysPerWeek,
    Value<DietType?>? dietType,
    Value<DateTime?>? lastCheckInAt,
    Value<int?>? workoutReminderMinute,
    Value<int>? workoutReminderDays,
    Value<bool>? waterReminders,
    Value<int>? waterIntervalMinutes,
    Value<int>? waterStartMinute,
    Value<int>? waterEndMinute,
    Value<bool>? waterInNotificationBar,
    Value<bool>? mealReminders,
    Value<bool>? autoSleep,
    Value<String>? fontFamily,
    Value<String?>? dreamBodyPath,
    Value<int?>? bedtimeReminderMinute,
    Value<int?>? weighInReminderMinute,
    Value<int>? weighInReminderWeekday,
    Value<bool>? cycleTracking,
    Value<bool>? healthConnect,
    Value<bool>? exerciseAnimations,
    Value<bool>? setupDone,
    Value<bool>? tipsSeen,
    Value<bool>? swipeHintDone,
    Value<bool>? holdHintDone,
    Value<String>? navStyle,
    Value<String>? tabBarStyle,
    Value<bool>? tabLabels,
    Value<int>? navExtraInset,
    Value<String?>? holdShortcuts,
    Value<bool>? holdTabs,
    Value<String>? glassBackdrop,
    Value<bool>? restRing,
    Value<String>? accentColor,
    Value<DateTime?>? fastStartedAt,
    Value<int>? fastHours,
    Value<bool>? voiceCues,
    Value<String?>? sleepPending,
    Value<String>? energyUnit,
    Value<int?>? photoReminderMinute,
    Value<String?>? heartRateDevice,
    Value<String?>? heartRateName,
    Value<String?>? musicSound,
    Value<String?>? musicTracks,
    Value<bool>? conectrAi,
    Value<String>? aiAnswers,
    Value<bool>? conectrBackup,
    Value<bool>? conectrTrips,
  }) {
    return SettingsCompanion(
      id: id ?? this.id,
      themeMode: themeMode ?? this.themeMode,
      unitSystem: unitSystem ?? this.unitSystem,
      heightMm: heightMm ?? this.heightMm,
      dailyStepGoal: dailyStepGoal ?? this.dailyStepGoal,
      allDaySteps: allDaySteps ?? this.allDaySteps,
      defaultRestSeconds: defaultRestSeconds ?? this.defaultRestSeconds,
      waterGoalMl: waterGoalMl ?? this.waterGoalMl,
      waterPresetsMl: waterPresetsMl ?? this.waterPresetsMl,
      calorieGoal: calorieGoal ?? this.calorieGoal,
      proteinGoalG: proteinGoalG ?? this.proteinGoalG,
      carbsGoalG: carbsGoalG ?? this.carbsGoalG,
      fatGoalG: fatGoalG ?? this.fatGoalG,
      birthYear: birthYear ?? this.birthYear,
      sex: sex ?? this.sex,
      activityLevel: activityLevel ?? this.activityLevel,
      activePlaceId: activePlaceId ?? this.activePlaceId,
      lowImpactOnly: lowImpactOnly ?? this.lowImpactOnly,
      weightGoal: weightGoal ?? this.weightGoal,
      targetWeightGrams: targetWeightGrams ?? this.targetWeightGrams,
      weeklyChangeGrams: weeklyChangeGrams ?? this.weeklyChangeGrams,
      goalStartWeightGrams: goalStartWeightGrams ?? this.goalStartWeightGrams,
      goalSetAt: goalSetAt ?? this.goalSetAt,
      trainingDaysPerWeek: trainingDaysPerWeek ?? this.trainingDaysPerWeek,
      dietType: dietType ?? this.dietType,
      lastCheckInAt: lastCheckInAt ?? this.lastCheckInAt,
      workoutReminderMinute:
          workoutReminderMinute ?? this.workoutReminderMinute,
      workoutReminderDays: workoutReminderDays ?? this.workoutReminderDays,
      waterReminders: waterReminders ?? this.waterReminders,
      waterIntervalMinutes: waterIntervalMinutes ?? this.waterIntervalMinutes,
      waterStartMinute: waterStartMinute ?? this.waterStartMinute,
      waterEndMinute: waterEndMinute ?? this.waterEndMinute,
      waterInNotificationBar:
          waterInNotificationBar ?? this.waterInNotificationBar,
      mealReminders: mealReminders ?? this.mealReminders,
      autoSleep: autoSleep ?? this.autoSleep,
      fontFamily: fontFamily ?? this.fontFamily,
      dreamBodyPath: dreamBodyPath ?? this.dreamBodyPath,
      bedtimeReminderMinute:
          bedtimeReminderMinute ?? this.bedtimeReminderMinute,
      weighInReminderMinute:
          weighInReminderMinute ?? this.weighInReminderMinute,
      weighInReminderWeekday:
          weighInReminderWeekday ?? this.weighInReminderWeekday,
      cycleTracking: cycleTracking ?? this.cycleTracking,
      healthConnect: healthConnect ?? this.healthConnect,
      exerciseAnimations: exerciseAnimations ?? this.exerciseAnimations,
      setupDone: setupDone ?? this.setupDone,
      tipsSeen: tipsSeen ?? this.tipsSeen,
      swipeHintDone: swipeHintDone ?? this.swipeHintDone,
      holdHintDone: holdHintDone ?? this.holdHintDone,
      navStyle: navStyle ?? this.navStyle,
      tabBarStyle: tabBarStyle ?? this.tabBarStyle,
      tabLabels: tabLabels ?? this.tabLabels,
      navExtraInset: navExtraInset ?? this.navExtraInset,
      holdShortcuts: holdShortcuts ?? this.holdShortcuts,
      holdTabs: holdTabs ?? this.holdTabs,
      glassBackdrop: glassBackdrop ?? this.glassBackdrop,
      restRing: restRing ?? this.restRing,
      accentColor: accentColor ?? this.accentColor,
      fastStartedAt: fastStartedAt ?? this.fastStartedAt,
      fastHours: fastHours ?? this.fastHours,
      voiceCues: voiceCues ?? this.voiceCues,
      sleepPending: sleepPending ?? this.sleepPending,
      energyUnit: energyUnit ?? this.energyUnit,
      photoReminderMinute: photoReminderMinute ?? this.photoReminderMinute,
      heartRateDevice: heartRateDevice ?? this.heartRateDevice,
      heartRateName: heartRateName ?? this.heartRateName,
      musicSound: musicSound ?? this.musicSound,
      musicTracks: musicTracks ?? this.musicTracks,
      conectrAi: conectrAi ?? this.conectrAi,
      aiAnswers: aiAnswers ?? this.aiAnswers,
      conectrBackup: conectrBackup ?? this.conectrBackup,
      conectrTrips: conectrTrips ?? this.conectrTrips,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (unitSystem.present) {
      map['unit_system'] = Variable<String>(
        $SettingsTable.$converterunitSystem.toSql(unitSystem.value),
      );
    }
    if (heightMm.present) {
      map['height_mm'] = Variable<int>(heightMm.value);
    }
    if (dailyStepGoal.present) {
      map['daily_step_goal'] = Variable<int>(dailyStepGoal.value);
    }
    if (allDaySteps.present) {
      map['all_day_steps'] = Variable<bool>(allDaySteps.value);
    }
    if (defaultRestSeconds.present) {
      map['default_rest_seconds'] = Variable<int>(defaultRestSeconds.value);
    }
    if (waterGoalMl.present) {
      map['water_goal_ml'] = Variable<int>(waterGoalMl.value);
    }
    if (waterPresetsMl.present) {
      map['water_presets_ml'] = Variable<String>(waterPresetsMl.value);
    }
    if (calorieGoal.present) {
      map['calorie_goal'] = Variable<int>(calorieGoal.value);
    }
    if (proteinGoalG.present) {
      map['protein_goal_g'] = Variable<int>(proteinGoalG.value);
    }
    if (carbsGoalG.present) {
      map['carbs_goal_g'] = Variable<int>(carbsGoalG.value);
    }
    if (fatGoalG.present) {
      map['fat_goal_g'] = Variable<int>(fatGoalG.value);
    }
    if (birthYear.present) {
      map['birth_year'] = Variable<int>(birthYear.value);
    }
    if (sex.present) {
      map['sex'] = Variable<String>(
        $SettingsTable.$convertersexn.toSql(sex.value),
      );
    }
    if (activityLevel.present) {
      map['activity_level'] = Variable<String>(
        $SettingsTable.$converteractivityLeveln.toSql(activityLevel.value),
      );
    }
    if (activePlaceId.present) {
      map['active_place_id'] = Variable<int>(activePlaceId.value);
    }
    if (lowImpactOnly.present) {
      map['low_impact_only'] = Variable<bool>(lowImpactOnly.value);
    }
    if (weightGoal.present) {
      map['weight_goal'] = Variable<String>(
        $SettingsTable.$converterweightGoaln.toSql(weightGoal.value),
      );
    }
    if (targetWeightGrams.present) {
      map['target_weight_grams'] = Variable<int>(targetWeightGrams.value);
    }
    if (weeklyChangeGrams.present) {
      map['weekly_change_grams'] = Variable<int>(weeklyChangeGrams.value);
    }
    if (goalStartWeightGrams.present) {
      map['goal_start_weight_grams'] = Variable<int>(
        goalStartWeightGrams.value,
      );
    }
    if (goalSetAt.present) {
      map['goal_set_at'] = Variable<DateTime>(goalSetAt.value);
    }
    if (trainingDaysPerWeek.present) {
      map['training_days_per_week'] = Variable<int>(trainingDaysPerWeek.value);
    }
    if (dietType.present) {
      map['diet_type'] = Variable<String>(
        $SettingsTable.$converterdietTypen.toSql(dietType.value),
      );
    }
    if (lastCheckInAt.present) {
      map['last_check_in_at'] = Variable<DateTime>(lastCheckInAt.value);
    }
    if (workoutReminderMinute.present) {
      map['workout_reminder_minute'] = Variable<int>(
        workoutReminderMinute.value,
      );
    }
    if (workoutReminderDays.present) {
      map['workout_reminder_days'] = Variable<int>(workoutReminderDays.value);
    }
    if (waterReminders.present) {
      map['water_reminders'] = Variable<bool>(waterReminders.value);
    }
    if (waterIntervalMinutes.present) {
      map['water_interval_minutes'] = Variable<int>(waterIntervalMinutes.value);
    }
    if (waterStartMinute.present) {
      map['water_start_minute'] = Variable<int>(waterStartMinute.value);
    }
    if (waterEndMinute.present) {
      map['water_end_minute'] = Variable<int>(waterEndMinute.value);
    }
    if (waterInNotificationBar.present) {
      map['water_in_notification_bar'] = Variable<bool>(
        waterInNotificationBar.value,
      );
    }
    if (mealReminders.present) {
      map['meal_reminders'] = Variable<bool>(mealReminders.value);
    }
    if (autoSleep.present) {
      map['auto_sleep'] = Variable<bool>(autoSleep.value);
    }
    if (fontFamily.present) {
      map['font_family'] = Variable<String>(fontFamily.value);
    }
    if (dreamBodyPath.present) {
      map['dream_body_path'] = Variable<String>(dreamBodyPath.value);
    }
    if (bedtimeReminderMinute.present) {
      map['bedtime_reminder_minute'] = Variable<int>(
        bedtimeReminderMinute.value,
      );
    }
    if (weighInReminderMinute.present) {
      map['weigh_in_reminder_minute'] = Variable<int>(
        weighInReminderMinute.value,
      );
    }
    if (weighInReminderWeekday.present) {
      map['weigh_in_reminder_weekday'] = Variable<int>(
        weighInReminderWeekday.value,
      );
    }
    if (cycleTracking.present) {
      map['cycle_tracking'] = Variable<bool>(cycleTracking.value);
    }
    if (healthConnect.present) {
      map['health_connect'] = Variable<bool>(healthConnect.value);
    }
    if (exerciseAnimations.present) {
      map['exercise_animations'] = Variable<bool>(exerciseAnimations.value);
    }
    if (setupDone.present) {
      map['setup_done'] = Variable<bool>(setupDone.value);
    }
    if (tipsSeen.present) {
      map['tips_seen'] = Variable<bool>(tipsSeen.value);
    }
    if (swipeHintDone.present) {
      map['swipe_hint_done'] = Variable<bool>(swipeHintDone.value);
    }
    if (holdHintDone.present) {
      map['hold_hint_done'] = Variable<bool>(holdHintDone.value);
    }
    if (navStyle.present) {
      map['nav_style'] = Variable<String>(navStyle.value);
    }
    if (tabBarStyle.present) {
      map['tab_bar_style'] = Variable<String>(tabBarStyle.value);
    }
    if (tabLabels.present) {
      map['tab_labels'] = Variable<bool>(tabLabels.value);
    }
    if (navExtraInset.present) {
      map['nav_extra_inset'] = Variable<int>(navExtraInset.value);
    }
    if (holdShortcuts.present) {
      map['hold_shortcuts'] = Variable<String>(holdShortcuts.value);
    }
    if (holdTabs.present) {
      map['hold_tabs'] = Variable<bool>(holdTabs.value);
    }
    if (glassBackdrop.present) {
      map['glass_backdrop'] = Variable<String>(glassBackdrop.value);
    }
    if (restRing.present) {
      map['rest_ring'] = Variable<bool>(restRing.value);
    }
    if (accentColor.present) {
      map['accent_color'] = Variable<String>(accentColor.value);
    }
    if (fastStartedAt.present) {
      map['fast_started_at'] = Variable<DateTime>(fastStartedAt.value);
    }
    if (fastHours.present) {
      map['fast_hours'] = Variable<int>(fastHours.value);
    }
    if (voiceCues.present) {
      map['voice_cues'] = Variable<bool>(voiceCues.value);
    }
    if (sleepPending.present) {
      map['sleep_pending'] = Variable<String>(sleepPending.value);
    }
    if (energyUnit.present) {
      map['energy_unit'] = Variable<String>(energyUnit.value);
    }
    if (photoReminderMinute.present) {
      map['photo_reminder_minute'] = Variable<int>(photoReminderMinute.value);
    }
    if (heartRateDevice.present) {
      map['heart_rate_device'] = Variable<String>(heartRateDevice.value);
    }
    if (heartRateName.present) {
      map['heart_rate_name'] = Variable<String>(heartRateName.value);
    }
    if (musicSound.present) {
      map['music_sound'] = Variable<String>(musicSound.value);
    }
    if (musicTracks.present) {
      map['music_tracks'] = Variable<String>(musicTracks.value);
    }
    if (conectrAi.present) {
      map['conectr_ai'] = Variable<bool>(conectrAi.value);
    }
    if (aiAnswers.present) {
      map['ai_answers'] = Variable<String>(aiAnswers.value);
    }
    if (conectrBackup.present) {
      map['conectr_backup'] = Variable<bool>(conectrBackup.value);
    }
    if (conectrTrips.present) {
      map['conectr_trips'] = Variable<bool>(conectrTrips.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettingsCompanion(')
          ..write('id: $id, ')
          ..write('themeMode: $themeMode, ')
          ..write('unitSystem: $unitSystem, ')
          ..write('heightMm: $heightMm, ')
          ..write('dailyStepGoal: $dailyStepGoal, ')
          ..write('allDaySteps: $allDaySteps, ')
          ..write('defaultRestSeconds: $defaultRestSeconds, ')
          ..write('waterGoalMl: $waterGoalMl, ')
          ..write('waterPresetsMl: $waterPresetsMl, ')
          ..write('calorieGoal: $calorieGoal, ')
          ..write('proteinGoalG: $proteinGoalG, ')
          ..write('carbsGoalG: $carbsGoalG, ')
          ..write('fatGoalG: $fatGoalG, ')
          ..write('birthYear: $birthYear, ')
          ..write('sex: $sex, ')
          ..write('activityLevel: $activityLevel, ')
          ..write('activePlaceId: $activePlaceId, ')
          ..write('lowImpactOnly: $lowImpactOnly, ')
          ..write('weightGoal: $weightGoal, ')
          ..write('targetWeightGrams: $targetWeightGrams, ')
          ..write('weeklyChangeGrams: $weeklyChangeGrams, ')
          ..write('goalStartWeightGrams: $goalStartWeightGrams, ')
          ..write('goalSetAt: $goalSetAt, ')
          ..write('trainingDaysPerWeek: $trainingDaysPerWeek, ')
          ..write('dietType: $dietType, ')
          ..write('lastCheckInAt: $lastCheckInAt, ')
          ..write('workoutReminderMinute: $workoutReminderMinute, ')
          ..write('workoutReminderDays: $workoutReminderDays, ')
          ..write('waterReminders: $waterReminders, ')
          ..write('waterIntervalMinutes: $waterIntervalMinutes, ')
          ..write('waterStartMinute: $waterStartMinute, ')
          ..write('waterEndMinute: $waterEndMinute, ')
          ..write('waterInNotificationBar: $waterInNotificationBar, ')
          ..write('mealReminders: $mealReminders, ')
          ..write('autoSleep: $autoSleep, ')
          ..write('fontFamily: $fontFamily, ')
          ..write('dreamBodyPath: $dreamBodyPath, ')
          ..write('bedtimeReminderMinute: $bedtimeReminderMinute, ')
          ..write('weighInReminderMinute: $weighInReminderMinute, ')
          ..write('weighInReminderWeekday: $weighInReminderWeekday, ')
          ..write('cycleTracking: $cycleTracking, ')
          ..write('healthConnect: $healthConnect, ')
          ..write('exerciseAnimations: $exerciseAnimations, ')
          ..write('setupDone: $setupDone, ')
          ..write('tipsSeen: $tipsSeen, ')
          ..write('swipeHintDone: $swipeHintDone, ')
          ..write('holdHintDone: $holdHintDone, ')
          ..write('navStyle: $navStyle, ')
          ..write('tabBarStyle: $tabBarStyle, ')
          ..write('tabLabels: $tabLabels, ')
          ..write('navExtraInset: $navExtraInset, ')
          ..write('holdShortcuts: $holdShortcuts, ')
          ..write('holdTabs: $holdTabs, ')
          ..write('glassBackdrop: $glassBackdrop, ')
          ..write('restRing: $restRing, ')
          ..write('accentColor: $accentColor, ')
          ..write('fastStartedAt: $fastStartedAt, ')
          ..write('fastHours: $fastHours, ')
          ..write('voiceCues: $voiceCues, ')
          ..write('sleepPending: $sleepPending, ')
          ..write('energyUnit: $energyUnit, ')
          ..write('photoReminderMinute: $photoReminderMinute, ')
          ..write('heartRateDevice: $heartRateDevice, ')
          ..write('heartRateName: $heartRateName, ')
          ..write('musicSound: $musicSound, ')
          ..write('musicTracks: $musicTracks, ')
          ..write('conectrAi: $conectrAi, ')
          ..write('aiAnswers: $aiAnswers, ')
          ..write('conectrBackup: $conectrBackup, ')
          ..write('conectrTrips: $conectrTrips')
          ..write(')'))
        .toString();
  }
}

class $ExercisesTable extends Exercises
    with TableInfo<$ExercisesTable, ExerciseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<MuscleGroup, String> muscle =
      GeneratedColumn<String>(
        'muscle',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<MuscleGroup>($ExercisesTable.$convertermuscle);
  @override
  late final GeneratedColumnWithTypeConverter<Equipment, String> equipment =
      GeneratedColumn<String>(
        'equipment',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Equipment>($ExercisesTable.$converterequipment);
  @override
  late final GeneratedColumnWithTypeConverter<ExerciseKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ExerciseKind>($ExercisesTable.$converterkind);
  @override
  late final GeneratedColumnWithTypeConverter<ExerciseIcon?, String> icon =
      GeneratedColumn<String>(
        'icon',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<ExerciseIcon?>($ExercisesTable.$convertericonn);
  static const VerificationMeta _seedKeyMeta = const VerificationMeta(
    'seedKey',
  );
  @override
  late final GeneratedColumn<String> seedKey = GeneratedColumn<String>(
    'seed_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _highImpactMeta = const VerificationMeta(
    'highImpact',
  );
  @override
  late final GeneratedColumn<bool> highImpact = GeneratedColumn<bool>(
    'high_impact',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("high_impact" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    muscle,
    equipment,
    kind,
    icon,
    seedKey,
    isCustom,
    highImpact,
    isArchived,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExerciseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('seed_key')) {
      context.handle(
        _seedKeyMeta,
        seedKey.isAcceptableOrUnknown(data['seed_key']!, _seedKeyMeta),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
      );
    }
    if (data.containsKey('high_impact')) {
      context.handle(
        _highImpactMeta,
        highImpact.isAcceptableOrUnknown(data['high_impact']!, _highImpactMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExerciseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      muscle: $ExercisesTable.$convertermuscle.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}muscle'],
        )!,
      ),
      equipment: $ExercisesTable.$converterequipment.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}equipment'],
        )!,
      ),
      kind: $ExercisesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      icon: $ExercisesTable.$convertericonn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}icon'],
        ),
      ),
      seedKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}seed_key'],
      ),
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      highImpact: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}high_impact'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ExercisesTable createAlias(String alias) {
    return $ExercisesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<MuscleGroup, String, String> $convertermuscle =
      const EnumNameConverter<MuscleGroup>(MuscleGroup.values);
  static JsonTypeConverter2<Equipment, String, String> $converterequipment =
      const EnumNameConverter<Equipment>(Equipment.values);
  static JsonTypeConverter2<ExerciseKind, String, String> $converterkind =
      const EnumNameConverter<ExerciseKind>(ExerciseKind.values);
  static JsonTypeConverter2<ExerciseIcon, String, String> $convertericon =
      const EnumNameConverter<ExerciseIcon>(ExerciseIcon.values);
  static JsonTypeConverter2<ExerciseIcon?, String?, String?> $convertericonn =
      JsonTypeConverter2.asNullable($convertericon);
}

class ExerciseRow extends DataClass implements Insertable<ExerciseRow> {
  final int id;
  final String name;
  final MuscleGroup muscle;
  final Equipment equipment;
  final ExerciseKind kind;

  /// The user's pick for a custom exercise. Null → derived (built-ins always
  /// are, so a better icon in an app update reaches existing installs).
  /// Schema v3.
  final ExerciseIcon? icon;

  /// Identifies a built-in exercise across app updates, so re-seeding can add
  /// new ones without duplicating old ones. Null for the user's own.
  final String? seedKey;
  final bool isCustom;

  /// Jumps or hard landings — left out when the user asks for low-impact
  /// only. Built-ins get theirs from `highImpactSeedKeys` on every open, so a
  /// correction in an app update reaches existing installs. Schema v7.
  final bool highImpact;

  /// Hidden from the picker. Used instead of deleting once an exercise is in
  /// any workout, so history never loses a name.
  final bool isArchived;
  final DateTime createdAt;
  const ExerciseRow({
    required this.id,
    required this.name,
    required this.muscle,
    required this.equipment,
    required this.kind,
    this.icon,
    this.seedKey,
    required this.isCustom,
    required this.highImpact,
    required this.isArchived,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['muscle'] = Variable<String>(
        $ExercisesTable.$convertermuscle.toSql(muscle),
      );
    }
    {
      map['equipment'] = Variable<String>(
        $ExercisesTable.$converterequipment.toSql(equipment),
      );
    }
    {
      map['kind'] = Variable<String>(
        $ExercisesTable.$converterkind.toSql(kind),
      );
    }
    if (!nullToAbsent || icon != null) {
      map['icon'] = Variable<String>(
        $ExercisesTable.$convertericonn.toSql(icon),
      );
    }
    if (!nullToAbsent || seedKey != null) {
      map['seed_key'] = Variable<String>(seedKey);
    }
    map['is_custom'] = Variable<bool>(isCustom);
    map['high_impact'] = Variable<bool>(highImpact);
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ExercisesCompanion toCompanion(bool nullToAbsent) {
    return ExercisesCompanion(
      id: Value(id),
      name: Value(name),
      muscle: Value(muscle),
      equipment: Value(equipment),
      kind: Value(kind),
      icon: icon == null && nullToAbsent ? const Value.absent() : Value(icon),
      seedKey: seedKey == null && nullToAbsent
          ? const Value.absent()
          : Value(seedKey),
      isCustom: Value(isCustom),
      highImpact: Value(highImpact),
      isArchived: Value(isArchived),
      createdAt: Value(createdAt),
    );
  }

  factory ExerciseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      muscle: $ExercisesTable.$convertermuscle.fromJson(
        serializer.fromJson<String>(json['muscle']),
      ),
      equipment: $ExercisesTable.$converterequipment.fromJson(
        serializer.fromJson<String>(json['equipment']),
      ),
      kind: $ExercisesTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      icon: $ExercisesTable.$convertericonn.fromJson(
        serializer.fromJson<String?>(json['icon']),
      ),
      seedKey: serializer.fromJson<String?>(json['seedKey']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      highImpact: serializer.fromJson<bool>(json['highImpact']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'muscle': serializer.toJson<String>(
        $ExercisesTable.$convertermuscle.toJson(muscle),
      ),
      'equipment': serializer.toJson<String>(
        $ExercisesTable.$converterequipment.toJson(equipment),
      ),
      'kind': serializer.toJson<String>(
        $ExercisesTable.$converterkind.toJson(kind),
      ),
      'icon': serializer.toJson<String?>(
        $ExercisesTable.$convertericonn.toJson(icon),
      ),
      'seedKey': serializer.toJson<String?>(seedKey),
      'isCustom': serializer.toJson<bool>(isCustom),
      'highImpact': serializer.toJson<bool>(highImpact),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ExerciseRow copyWith({
    int? id,
    String? name,
    MuscleGroup? muscle,
    Equipment? equipment,
    ExerciseKind? kind,
    Value<ExerciseIcon?> icon = const Value.absent(),
    Value<String?> seedKey = const Value.absent(),
    bool? isCustom,
    bool? highImpact,
    bool? isArchived,
    DateTime? createdAt,
  }) => ExerciseRow(
    id: id ?? this.id,
    name: name ?? this.name,
    muscle: muscle ?? this.muscle,
    equipment: equipment ?? this.equipment,
    kind: kind ?? this.kind,
    icon: icon.present ? icon.value : this.icon,
    seedKey: seedKey.present ? seedKey.value : this.seedKey,
    isCustom: isCustom ?? this.isCustom,
    highImpact: highImpact ?? this.highImpact,
    isArchived: isArchived ?? this.isArchived,
    createdAt: createdAt ?? this.createdAt,
  );
  ExerciseRow copyWithCompanion(ExercisesCompanion data) {
    return ExerciseRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      muscle: data.muscle.present ? data.muscle.value : this.muscle,
      equipment: data.equipment.present ? data.equipment.value : this.equipment,
      kind: data.kind.present ? data.kind.value : this.kind,
      icon: data.icon.present ? data.icon.value : this.icon,
      seedKey: data.seedKey.present ? data.seedKey.value : this.seedKey,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      highImpact: data.highImpact.present
          ? data.highImpact.value
          : this.highImpact,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('muscle: $muscle, ')
          ..write('equipment: $equipment, ')
          ..write('kind: $kind, ')
          ..write('icon: $icon, ')
          ..write('seedKey: $seedKey, ')
          ..write('isCustom: $isCustom, ')
          ..write('highImpact: $highImpact, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    muscle,
    equipment,
    kind,
    icon,
    seedKey,
    isCustom,
    highImpact,
    isArchived,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.muscle == this.muscle &&
          other.equipment == this.equipment &&
          other.kind == this.kind &&
          other.icon == this.icon &&
          other.seedKey == this.seedKey &&
          other.isCustom == this.isCustom &&
          other.highImpact == this.highImpact &&
          other.isArchived == this.isArchived &&
          other.createdAt == this.createdAt);
}

class ExercisesCompanion extends UpdateCompanion<ExerciseRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<MuscleGroup> muscle;
  final Value<Equipment> equipment;
  final Value<ExerciseKind> kind;
  final Value<ExerciseIcon?> icon;
  final Value<String?> seedKey;
  final Value<bool> isCustom;
  final Value<bool> highImpact;
  final Value<bool> isArchived;
  final Value<DateTime> createdAt;
  const ExercisesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.muscle = const Value.absent(),
    this.equipment = const Value.absent(),
    this.kind = const Value.absent(),
    this.icon = const Value.absent(),
    this.seedKey = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.highImpact = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ExercisesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required MuscleGroup muscle,
    required Equipment equipment,
    required ExerciseKind kind,
    this.icon = const Value.absent(),
    this.seedKey = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.highImpact = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       muscle = Value(muscle),
       equipment = Value(equipment),
       kind = Value(kind);
  static Insertable<ExerciseRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? muscle,
    Expression<String>? equipment,
    Expression<String>? kind,
    Expression<String>? icon,
    Expression<String>? seedKey,
    Expression<bool>? isCustom,
    Expression<bool>? highImpact,
    Expression<bool>? isArchived,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (muscle != null) 'muscle': muscle,
      if (equipment != null) 'equipment': equipment,
      if (kind != null) 'kind': kind,
      if (icon != null) 'icon': icon,
      if (seedKey != null) 'seed_key': seedKey,
      if (isCustom != null) 'is_custom': isCustom,
      if (highImpact != null) 'high_impact': highImpact,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ExercisesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<MuscleGroup>? muscle,
    Value<Equipment>? equipment,
    Value<ExerciseKind>? kind,
    Value<ExerciseIcon?>? icon,
    Value<String?>? seedKey,
    Value<bool>? isCustom,
    Value<bool>? highImpact,
    Value<bool>? isArchived,
    Value<DateTime>? createdAt,
  }) {
    return ExercisesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      muscle: muscle ?? this.muscle,
      equipment: equipment ?? this.equipment,
      kind: kind ?? this.kind,
      icon: icon ?? this.icon,
      seedKey: seedKey ?? this.seedKey,
      isCustom: isCustom ?? this.isCustom,
      highImpact: highImpact ?? this.highImpact,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (muscle.present) {
      map['muscle'] = Variable<String>(
        $ExercisesTable.$convertermuscle.toSql(muscle.value),
      );
    }
    if (equipment.present) {
      map['equipment'] = Variable<String>(
        $ExercisesTable.$converterequipment.toSql(equipment.value),
      );
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $ExercisesTable.$converterkind.toSql(kind.value),
      );
    }
    if (icon.present) {
      map['icon'] = Variable<String>(
        $ExercisesTable.$convertericonn.toSql(icon.value),
      );
    }
    if (seedKey.present) {
      map['seed_key'] = Variable<String>(seedKey.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (highImpact.present) {
      map['high_impact'] = Variable<bool>(highImpact.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('muscle: $muscle, ')
          ..write('equipment: $equipment, ')
          ..write('kind: $kind, ')
          ..write('icon: $icon, ')
          ..write('seedKey: $seedKey, ')
          ..write('isCustom: $isCustom, ')
          ..write('highImpact: $highImpact, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $RoutinesTable extends Routines
    with TableInfo<$RoutinesTable, RoutineRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortMeta = const VerificationMeta('sort');
  @override
  late final GeneratedColumn<int> sort = GeneratedColumn<int>(
    'sort',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, notes, sort, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routines';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('sort')) {
      context.handle(
        _sortMeta,
        sort.isAcceptableOrUnknown(data['sort']!, _sortMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoutineRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      sort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RoutinesTable createAlias(String alias) {
    return $RoutinesTable(attachedDatabase, alias);
  }
}

class RoutineRow extends DataClass implements Insertable<RoutineRow> {
  final int id;
  final String name;
  final String? notes;
  final int sort;
  final DateTime createdAt;
  const RoutineRow({
    required this.id,
    required this.name,
    this.notes,
    required this.sort,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['sort'] = Variable<int>(sort);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RoutinesCompanion toCompanion(bool nullToAbsent) {
    return RoutinesCompanion(
      id: Value(id),
      name: Value(name),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      sort: Value(sort),
      createdAt: Value(createdAt),
    );
  }

  factory RoutineRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      notes: serializer.fromJson<String?>(json['notes']),
      sort: serializer.fromJson<int>(json['sort']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'notes': serializer.toJson<String?>(notes),
      'sort': serializer.toJson<int>(sort),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RoutineRow copyWith({
    int? id,
    String? name,
    Value<String?> notes = const Value.absent(),
    int? sort,
    DateTime? createdAt,
  }) => RoutineRow(
    id: id ?? this.id,
    name: name ?? this.name,
    notes: notes.present ? notes.value : this.notes,
    sort: sort ?? this.sort,
    createdAt: createdAt ?? this.createdAt,
  );
  RoutineRow copyWithCompanion(RoutinesCompanion data) {
    return RoutineRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      notes: data.notes.present ? data.notes.value : this.notes,
      sort: data.sort.present ? data.sort.value : this.sort,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('sort: $sort, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, notes, sort, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.notes == this.notes &&
          other.sort == this.sort &&
          other.createdAt == this.createdAt);
}

class RoutinesCompanion extends UpdateCompanion<RoutineRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> notes;
  final Value<int> sort;
  final Value<DateTime> createdAt;
  const RoutinesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.notes = const Value.absent(),
    this.sort = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RoutinesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.notes = const Value.absent(),
    this.sort = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<RoutineRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? notes,
    Expression<int>? sort,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (notes != null) 'notes': notes,
      if (sort != null) 'sort': sort,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RoutinesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? notes,
    Value<int>? sort,
    Value<DateTime>? createdAt,
  }) {
    return RoutinesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      notes: notes ?? this.notes,
      sort: sort ?? this.sort,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (sort.present) {
      map['sort'] = Variable<int>(sort.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutinesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('notes: $notes, ')
          ..write('sort: $sort, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $RoutineExercisesTable extends RoutineExercises
    with TableInfo<$RoutineExercisesTable, RoutineExerciseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutineExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  @override
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
    'routine_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routines (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<int> exerciseId = GeneratedColumn<int>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _sortMeta = const VerificationMeta('sort');
  @override
  late final GeneratedColumn<int> sort = GeneratedColumn<int>(
    'sort',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetSetsMeta = const VerificationMeta(
    'targetSets',
  );
  @override
  late final GeneratedColumn<int> targetSets = GeneratedColumn<int>(
    'target_sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _targetRepsMeta = const VerificationMeta(
    'targetReps',
  );
  @override
  late final GeneratedColumn<int> targetReps = GeneratedColumn<int>(
    'target_reps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restSecondsMeta = const VerificationMeta(
    'restSeconds',
  );
  @override
  late final GeneratedColumn<int> restSeconds = GeneratedColumn<int>(
    'rest_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _supersetGroupMeta = const VerificationMeta(
    'supersetGroup',
  );
  @override
  late final GeneratedColumn<int> supersetGroup = GeneratedColumn<int>(
    'superset_group',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    routineId,
    exerciseId,
    sort,
    targetSets,
    targetReps,
    restSeconds,
    supersetGroup,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routine_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<RoutineExerciseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_routineIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('sort')) {
      context.handle(
        _sortMeta,
        sort.isAcceptableOrUnknown(data['sort']!, _sortMeta),
      );
    } else if (isInserting) {
      context.missing(_sortMeta);
    }
    if (data.containsKey('target_sets')) {
      context.handle(
        _targetSetsMeta,
        targetSets.isAcceptableOrUnknown(data['target_sets']!, _targetSetsMeta),
      );
    }
    if (data.containsKey('target_reps')) {
      context.handle(
        _targetRepsMeta,
        targetReps.isAcceptableOrUnknown(data['target_reps']!, _targetRepsMeta),
      );
    }
    if (data.containsKey('rest_seconds')) {
      context.handle(
        _restSecondsMeta,
        restSeconds.isAcceptableOrUnknown(
          data['rest_seconds']!,
          _restSecondsMeta,
        ),
      );
    }
    if (data.containsKey('superset_group')) {
      context.handle(
        _supersetGroupMeta,
        supersetGroup.isAcceptableOrUnknown(
          data['superset_group']!,
          _supersetGroupMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RoutineExerciseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RoutineExerciseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_id'],
      )!,
      sort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort'],
      )!,
      targetSets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_sets'],
      )!,
      targetReps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_reps'],
      ),
      restSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_seconds'],
      ),
      supersetGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}superset_group'],
      ),
    );
  }

  @override
  $RoutineExercisesTable createAlias(String alias) {
    return $RoutineExercisesTable(attachedDatabase, alias);
  }
}

class RoutineExerciseRow extends DataClass
    implements Insertable<RoutineExerciseRow> {
  final int id;
  final int routineId;
  final int exerciseId;
  final int sort;
  final int targetSets;
  final int? targetReps;

  /// Null → [Settings.defaultRestSeconds].
  final int? restSeconds;

  /// Exercises sharing a group are a superset: done one after another, with
  /// the rest only after the last of them. Null: on its own. Schema v27.
  final int? supersetGroup;
  const RoutineExerciseRow({
    required this.id,
    required this.routineId,
    required this.exerciseId,
    required this.sort,
    required this.targetSets,
    this.targetReps,
    this.restSeconds,
    this.supersetGroup,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['routine_id'] = Variable<int>(routineId);
    map['exercise_id'] = Variable<int>(exerciseId);
    map['sort'] = Variable<int>(sort);
    map['target_sets'] = Variable<int>(targetSets);
    if (!nullToAbsent || targetReps != null) {
      map['target_reps'] = Variable<int>(targetReps);
    }
    if (!nullToAbsent || restSeconds != null) {
      map['rest_seconds'] = Variable<int>(restSeconds);
    }
    if (!nullToAbsent || supersetGroup != null) {
      map['superset_group'] = Variable<int>(supersetGroup);
    }
    return map;
  }

  RoutineExercisesCompanion toCompanion(bool nullToAbsent) {
    return RoutineExercisesCompanion(
      id: Value(id),
      routineId: Value(routineId),
      exerciseId: Value(exerciseId),
      sort: Value(sort),
      targetSets: Value(targetSets),
      targetReps: targetReps == null && nullToAbsent
          ? const Value.absent()
          : Value(targetReps),
      restSeconds: restSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(restSeconds),
      supersetGroup: supersetGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(supersetGroup),
    );
  }

  factory RoutineExerciseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RoutineExerciseRow(
      id: serializer.fromJson<int>(json['id']),
      routineId: serializer.fromJson<int>(json['routineId']),
      exerciseId: serializer.fromJson<int>(json['exerciseId']),
      sort: serializer.fromJson<int>(json['sort']),
      targetSets: serializer.fromJson<int>(json['targetSets']),
      targetReps: serializer.fromJson<int?>(json['targetReps']),
      restSeconds: serializer.fromJson<int?>(json['restSeconds']),
      supersetGroup: serializer.fromJson<int?>(json['supersetGroup']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'routineId': serializer.toJson<int>(routineId),
      'exerciseId': serializer.toJson<int>(exerciseId),
      'sort': serializer.toJson<int>(sort),
      'targetSets': serializer.toJson<int>(targetSets),
      'targetReps': serializer.toJson<int?>(targetReps),
      'restSeconds': serializer.toJson<int?>(restSeconds),
      'supersetGroup': serializer.toJson<int?>(supersetGroup),
    };
  }

  RoutineExerciseRow copyWith({
    int? id,
    int? routineId,
    int? exerciseId,
    int? sort,
    int? targetSets,
    Value<int?> targetReps = const Value.absent(),
    Value<int?> restSeconds = const Value.absent(),
    Value<int?> supersetGroup = const Value.absent(),
  }) => RoutineExerciseRow(
    id: id ?? this.id,
    routineId: routineId ?? this.routineId,
    exerciseId: exerciseId ?? this.exerciseId,
    sort: sort ?? this.sort,
    targetSets: targetSets ?? this.targetSets,
    targetReps: targetReps.present ? targetReps.value : this.targetReps,
    restSeconds: restSeconds.present ? restSeconds.value : this.restSeconds,
    supersetGroup: supersetGroup.present
        ? supersetGroup.value
        : this.supersetGroup,
  );
  RoutineExerciseRow copyWithCompanion(RoutineExercisesCompanion data) {
    return RoutineExerciseRow(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      sort: data.sort.present ? data.sort.value : this.sort,
      targetSets: data.targetSets.present
          ? data.targetSets.value
          : this.targetSets,
      targetReps: data.targetReps.present
          ? data.targetReps.value
          : this.targetReps,
      restSeconds: data.restSeconds.present
          ? data.restSeconds.value
          : this.restSeconds,
      supersetGroup: data.supersetGroup.present
          ? data.supersetGroup.value
          : this.supersetGroup,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RoutineExerciseRow(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('sort: $sort, ')
          ..write('targetSets: $targetSets, ')
          ..write('targetReps: $targetReps, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('supersetGroup: $supersetGroup')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    routineId,
    exerciseId,
    sort,
    targetSets,
    targetReps,
    restSeconds,
    supersetGroup,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RoutineExerciseRow &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.exerciseId == this.exerciseId &&
          other.sort == this.sort &&
          other.targetSets == this.targetSets &&
          other.targetReps == this.targetReps &&
          other.restSeconds == this.restSeconds &&
          other.supersetGroup == this.supersetGroup);
}

class RoutineExercisesCompanion extends UpdateCompanion<RoutineExerciseRow> {
  final Value<int> id;
  final Value<int> routineId;
  final Value<int> exerciseId;
  final Value<int> sort;
  final Value<int> targetSets;
  final Value<int?> targetReps;
  final Value<int?> restSeconds;
  final Value<int?> supersetGroup;
  const RoutineExercisesCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.sort = const Value.absent(),
    this.targetSets = const Value.absent(),
    this.targetReps = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.supersetGroup = const Value.absent(),
  });
  RoutineExercisesCompanion.insert({
    this.id = const Value.absent(),
    required int routineId,
    required int exerciseId,
    required int sort,
    this.targetSets = const Value.absent(),
    this.targetReps = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.supersetGroup = const Value.absent(),
  }) : routineId = Value(routineId),
       exerciseId = Value(exerciseId),
       sort = Value(sort);
  static Insertable<RoutineExerciseRow> custom({
    Expression<int>? id,
    Expression<int>? routineId,
    Expression<int>? exerciseId,
    Expression<int>? sort,
    Expression<int>? targetSets,
    Expression<int>? targetReps,
    Expression<int>? restSeconds,
    Expression<int>? supersetGroup,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (sort != null) 'sort': sort,
      if (targetSets != null) 'target_sets': targetSets,
      if (targetReps != null) 'target_reps': targetReps,
      if (restSeconds != null) 'rest_seconds': restSeconds,
      if (supersetGroup != null) 'superset_group': supersetGroup,
    });
  }

  RoutineExercisesCompanion copyWith({
    Value<int>? id,
    Value<int>? routineId,
    Value<int>? exerciseId,
    Value<int>? sort,
    Value<int>? targetSets,
    Value<int?>? targetReps,
    Value<int?>? restSeconds,
    Value<int?>? supersetGroup,
  }) {
    return RoutineExercisesCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      exerciseId: exerciseId ?? this.exerciseId,
      sort: sort ?? this.sort,
      targetSets: targetSets ?? this.targetSets,
      targetReps: targetReps ?? this.targetReps,
      restSeconds: restSeconds ?? this.restSeconds,
      supersetGroup: supersetGroup ?? this.supersetGroup,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<int>(exerciseId.value);
    }
    if (sort.present) {
      map['sort'] = Variable<int>(sort.value);
    }
    if (targetSets.present) {
      map['target_sets'] = Variable<int>(targetSets.value);
    }
    if (targetReps.present) {
      map['target_reps'] = Variable<int>(targetReps.value);
    }
    if (restSeconds.present) {
      map['rest_seconds'] = Variable<int>(restSeconds.value);
    }
    if (supersetGroup.present) {
      map['superset_group'] = Variable<int>(supersetGroup.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutineExercisesCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('sort: $sort, ')
          ..write('targetSets: $targetSets, ')
          ..write('targetReps: $targetReps, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('supersetGroup: $supersetGroup')
          ..write(')'))
        .toString();
  }
}

class $ProgramsTable extends Programs
    with TableInfo<$ProgramsTable, ProgramRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortMeta = const VerificationMeta('sort');
  @override
  late final GeneratedColumn<int> sort = GeneratedColumn<int>(
    'sort',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, sort, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'programs';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgramRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort')) {
      context.handle(
        _sortMeta,
        sort.isAcceptableOrUnknown(data['sort']!, _sortMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgramRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgramRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProgramsTable createAlias(String alias) {
    return $ProgramsTable(attachedDatabase, alias);
  }
}

class ProgramRow extends DataClass implements Insertable<ProgramRow> {
  final int id;
  final String name;
  final int sort;
  final DateTime createdAt;
  const ProgramRow({
    required this.id,
    required this.name,
    required this.sort,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['sort'] = Variable<int>(sort);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProgramsCompanion toCompanion(bool nullToAbsent) {
    return ProgramsCompanion(
      id: Value(id),
      name: Value(name),
      sort: Value(sort),
      createdAt: Value(createdAt),
    );
  }

  factory ProgramRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgramRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      sort: serializer.fromJson<int>(json['sort']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'sort': serializer.toJson<int>(sort),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ProgramRow copyWith({
    int? id,
    String? name,
    int? sort,
    DateTime? createdAt,
  }) => ProgramRow(
    id: id ?? this.id,
    name: name ?? this.name,
    sort: sort ?? this.sort,
    createdAt: createdAt ?? this.createdAt,
  );
  ProgramRow copyWithCompanion(ProgramsCompanion data) {
    return ProgramRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      sort: data.sort.present ? data.sort.value : this.sort,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgramRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sort: $sort, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, sort, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgramRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.sort == this.sort &&
          other.createdAt == this.createdAt);
}

class ProgramsCompanion extends UpdateCompanion<ProgramRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> sort;
  final Value<DateTime> createdAt;
  const ProgramsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.sort = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ProgramsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.sort = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<ProgramRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? sort,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (sort != null) 'sort': sort,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ProgramsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? sort,
    Value<DateTime>? createdAt,
  }) {
    return ProgramsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      sort: sort ?? this.sort,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sort.present) {
      map['sort'] = Variable<int>(sort.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('sort: $sort, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ProgramDaysTable extends ProgramDays
    with TableInfo<$ProgramDaysTable, ProgramDayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgramDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _programIdMeta = const VerificationMeta(
    'programId',
  );
  @override
  late final GeneratedColumn<int> programId = GeneratedColumn<int>(
    'program_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES programs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sortMeta = const VerificationMeta('sort');
  @override
  late final GeneratedColumn<int> sort = GeneratedColumn<int>(
    'sort',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  @override
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
    'routine_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routines (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, programId, sort, routineId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'program_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgramDayRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('program_id')) {
      context.handle(
        _programIdMeta,
        programId.isAcceptableOrUnknown(data['program_id']!, _programIdMeta),
      );
    } else if (isInserting) {
      context.missing(_programIdMeta);
    }
    if (data.containsKey('sort')) {
      context.handle(
        _sortMeta,
        sort.isAcceptableOrUnknown(data['sort']!, _sortMeta),
      );
    } else if (isInserting) {
      context.missing(_sortMeta);
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgramDayRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgramDayRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      programId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_id'],
      )!,
      sort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_id'],
      ),
    );
  }

  @override
  $ProgramDaysTable createAlias(String alias) {
    return $ProgramDaysTable(attachedDatabase, alias);
  }
}

class ProgramDayRow extends DataClass implements Insertable<ProgramDayRow> {
  final int id;
  final int programId;
  final int sort;
  final int? routineId;
  const ProgramDayRow({
    required this.id,
    required this.programId,
    required this.sort,
    this.routineId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['program_id'] = Variable<int>(programId);
    map['sort'] = Variable<int>(sort);
    if (!nullToAbsent || routineId != null) {
      map['routine_id'] = Variable<int>(routineId);
    }
    return map;
  }

  ProgramDaysCompanion toCompanion(bool nullToAbsent) {
    return ProgramDaysCompanion(
      id: Value(id),
      programId: Value(programId),
      sort: Value(sort),
      routineId: routineId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineId),
    );
  }

  factory ProgramDayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgramDayRow(
      id: serializer.fromJson<int>(json['id']),
      programId: serializer.fromJson<int>(json['programId']),
      sort: serializer.fromJson<int>(json['sort']),
      routineId: serializer.fromJson<int?>(json['routineId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'programId': serializer.toJson<int>(programId),
      'sort': serializer.toJson<int>(sort),
      'routineId': serializer.toJson<int?>(routineId),
    };
  }

  ProgramDayRow copyWith({
    int? id,
    int? programId,
    int? sort,
    Value<int?> routineId = const Value.absent(),
  }) => ProgramDayRow(
    id: id ?? this.id,
    programId: programId ?? this.programId,
    sort: sort ?? this.sort,
    routineId: routineId.present ? routineId.value : this.routineId,
  );
  ProgramDayRow copyWithCompanion(ProgramDaysCompanion data) {
    return ProgramDayRow(
      id: data.id.present ? data.id.value : this.id,
      programId: data.programId.present ? data.programId.value : this.programId,
      sort: data.sort.present ? data.sort.value : this.sort,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgramDayRow(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('sort: $sort, ')
          ..write('routineId: $routineId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, programId, sort, routineId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgramDayRow &&
          other.id == this.id &&
          other.programId == this.programId &&
          other.sort == this.sort &&
          other.routineId == this.routineId);
}

class ProgramDaysCompanion extends UpdateCompanion<ProgramDayRow> {
  final Value<int> id;
  final Value<int> programId;
  final Value<int> sort;
  final Value<int?> routineId;
  const ProgramDaysCompanion({
    this.id = const Value.absent(),
    this.programId = const Value.absent(),
    this.sort = const Value.absent(),
    this.routineId = const Value.absent(),
  });
  ProgramDaysCompanion.insert({
    this.id = const Value.absent(),
    required int programId,
    required int sort,
    this.routineId = const Value.absent(),
  }) : programId = Value(programId),
       sort = Value(sort);
  static Insertable<ProgramDayRow> custom({
    Expression<int>? id,
    Expression<int>? programId,
    Expression<int>? sort,
    Expression<int>? routineId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (programId != null) 'program_id': programId,
      if (sort != null) 'sort': sort,
      if (routineId != null) 'routine_id': routineId,
    });
  }

  ProgramDaysCompanion copyWith({
    Value<int>? id,
    Value<int>? programId,
    Value<int>? sort,
    Value<int?>? routineId,
  }) {
    return ProgramDaysCompanion(
      id: id ?? this.id,
      programId: programId ?? this.programId,
      sort: sort ?? this.sort,
      routineId: routineId ?? this.routineId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (programId.present) {
      map['program_id'] = Variable<int>(programId.value);
    }
    if (sort.present) {
      map['sort'] = Variable<int>(sort.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgramDaysCompanion(')
          ..write('id: $id, ')
          ..write('programId: $programId, ')
          ..write('sort: $sort, ')
          ..write('routineId: $routineId')
          ..write(')'))
        .toString();
  }
}

class $WorkoutsTable extends Workouts
    with TableInfo<$WorkoutsTable, WorkoutRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _routineIdMeta = const VerificationMeta(
    'routineId',
  );
  @override
  late final GeneratedColumn<int> routineId = GeneratedColumn<int>(
    'routine_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES routines (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inSetupMeta = const VerificationMeta(
    'inSetup',
  );
  @override
  late final GeneratedColumn<bool> inSetup = GeneratedColumn<bool>(
    'in_setup',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("in_setup" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _programDayIdMeta = const VerificationMeta(
    'programDayId',
  );
  @override
  late final GeneratedColumn<int> programDayId = GeneratedColumn<int>(
    'program_day_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES program_days (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _avgHeartRateMeta = const VerificationMeta(
    'avgHeartRate',
  );
  @override
  late final GeneratedColumn<int> avgHeartRate = GeneratedColumn<int>(
    'avg_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxHeartRateMeta = const VerificationMeta(
    'maxHeartRate',
  );
  @override
  late final GeneratedColumn<int> maxHeartRate = GeneratedColumn<int>(
    'max_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    routineId,
    name,
    startedAt,
    endedAt,
    notes,
    inSetup,
    programDayId,
    avgHeartRate,
    maxHeartRate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workouts';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('routine_id')) {
      context.handle(
        _routineIdMeta,
        routineId.isAcceptableOrUnknown(data['routine_id']!, _routineIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('in_setup')) {
      context.handle(
        _inSetupMeta,
        inSetup.isAcceptableOrUnknown(data['in_setup']!, _inSetupMeta),
      );
    }
    if (data.containsKey('program_day_id')) {
      context.handle(
        _programDayIdMeta,
        programDayId.isAcceptableOrUnknown(
          data['program_day_id']!,
          _programDayIdMeta,
        ),
      );
    }
    if (data.containsKey('avg_heart_rate')) {
      context.handle(
        _avgHeartRateMeta,
        avgHeartRate.isAcceptableOrUnknown(
          data['avg_heart_rate']!,
          _avgHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('max_heart_rate')) {
      context.handle(
        _maxHeartRateMeta,
        maxHeartRate.isAcceptableOrUnknown(
          data['max_heart_rate']!,
          _maxHeartRateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      routineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}routine_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      inSetup: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}in_setup'],
      )!,
      programDayId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}program_day_id'],
      ),
      avgHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avg_heart_rate'],
      ),
      maxHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_heart_rate'],
      ),
    );
  }

  @override
  $WorkoutsTable createAlias(String alias) {
    return $WorkoutsTable(attachedDatabase, alias);
  }
}

class WorkoutRow extends DataClass implements Insertable<WorkoutRow> {
  final int id;

  /// The routine it was started from. Survives the routine being deleted.
  final int? routineId;
  final String name;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String? notes;

  /// Still being set up: exercises are being added and arranged, and the
  /// clock hasn't started. "Start workout" clears it and resets
  /// [startedAt] to that moment, so time spent setting up never counts.
  /// Schema v7.
  final bool inSetup;

  /// The program day it was started as — how a program knows what's next.
  /// Survives the program being deleted. Schema v7.
  final int? programDayId;

  /// From a Bluetooth heart-rate strap, when one was connected. Schema v28.
  final int? avgHeartRate;
  final int? maxHeartRate;
  const WorkoutRow({
    required this.id,
    this.routineId,
    required this.name,
    required this.startedAt,
    this.endedAt,
    this.notes,
    required this.inSetup,
    this.programDayId,
    this.avgHeartRate,
    this.maxHeartRate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || routineId != null) {
      map['routine_id'] = Variable<int>(routineId);
    }
    map['name'] = Variable<String>(name);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['in_setup'] = Variable<bool>(inSetup);
    if (!nullToAbsent || programDayId != null) {
      map['program_day_id'] = Variable<int>(programDayId);
    }
    if (!nullToAbsent || avgHeartRate != null) {
      map['avg_heart_rate'] = Variable<int>(avgHeartRate);
    }
    if (!nullToAbsent || maxHeartRate != null) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate);
    }
    return map;
  }

  WorkoutsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutsCompanion(
      id: Value(id),
      routineId: routineId == null && nullToAbsent
          ? const Value.absent()
          : Value(routineId),
      name: Value(name),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      inSetup: Value(inSetup),
      programDayId: programDayId == null && nullToAbsent
          ? const Value.absent()
          : Value(programDayId),
      avgHeartRate: avgHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(avgHeartRate),
      maxHeartRate: maxHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(maxHeartRate),
    );
  }

  factory WorkoutRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutRow(
      id: serializer.fromJson<int>(json['id']),
      routineId: serializer.fromJson<int?>(json['routineId']),
      name: serializer.fromJson<String>(json['name']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      notes: serializer.fromJson<String?>(json['notes']),
      inSetup: serializer.fromJson<bool>(json['inSetup']),
      programDayId: serializer.fromJson<int?>(json['programDayId']),
      avgHeartRate: serializer.fromJson<int?>(json['avgHeartRate']),
      maxHeartRate: serializer.fromJson<int?>(json['maxHeartRate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'routineId': serializer.toJson<int?>(routineId),
      'name': serializer.toJson<String>(name),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'notes': serializer.toJson<String?>(notes),
      'inSetup': serializer.toJson<bool>(inSetup),
      'programDayId': serializer.toJson<int?>(programDayId),
      'avgHeartRate': serializer.toJson<int?>(avgHeartRate),
      'maxHeartRate': serializer.toJson<int?>(maxHeartRate),
    };
  }

  WorkoutRow copyWith({
    int? id,
    Value<int?> routineId = const Value.absent(),
    String? name,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? inSetup,
    Value<int?> programDayId = const Value.absent(),
    Value<int?> avgHeartRate = const Value.absent(),
    Value<int?> maxHeartRate = const Value.absent(),
  }) => WorkoutRow(
    id: id ?? this.id,
    routineId: routineId.present ? routineId.value : this.routineId,
    name: name ?? this.name,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    notes: notes.present ? notes.value : this.notes,
    inSetup: inSetup ?? this.inSetup,
    programDayId: programDayId.present ? programDayId.value : this.programDayId,
    avgHeartRate: avgHeartRate.present ? avgHeartRate.value : this.avgHeartRate,
    maxHeartRate: maxHeartRate.present ? maxHeartRate.value : this.maxHeartRate,
  );
  WorkoutRow copyWithCompanion(WorkoutsCompanion data) {
    return WorkoutRow(
      id: data.id.present ? data.id.value : this.id,
      routineId: data.routineId.present ? data.routineId.value : this.routineId,
      name: data.name.present ? data.name.value : this.name,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      notes: data.notes.present ? data.notes.value : this.notes,
      inSetup: data.inSetup.present ? data.inSetup.value : this.inSetup,
      programDayId: data.programDayId.present
          ? data.programDayId.value
          : this.programDayId,
      avgHeartRate: data.avgHeartRate.present
          ? data.avgHeartRate.value
          : this.avgHeartRate,
      maxHeartRate: data.maxHeartRate.present
          ? data.maxHeartRate.value
          : this.maxHeartRate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRow(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('name: $name, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('notes: $notes, ')
          ..write('inSetup: $inSetup, ')
          ..write('programDayId: $programDayId, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('maxHeartRate: $maxHeartRate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    routineId,
    name,
    startedAt,
    endedAt,
    notes,
    inSetup,
    programDayId,
    avgHeartRate,
    maxHeartRate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutRow &&
          other.id == this.id &&
          other.routineId == this.routineId &&
          other.name == this.name &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.notes == this.notes &&
          other.inSetup == this.inSetup &&
          other.programDayId == this.programDayId &&
          other.avgHeartRate == this.avgHeartRate &&
          other.maxHeartRate == this.maxHeartRate);
}

class WorkoutsCompanion extends UpdateCompanion<WorkoutRow> {
  final Value<int> id;
  final Value<int?> routineId;
  final Value<String> name;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String?> notes;
  final Value<bool> inSetup;
  final Value<int?> programDayId;
  final Value<int?> avgHeartRate;
  final Value<int?> maxHeartRate;
  const WorkoutsCompanion({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    this.name = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.inSetup = const Value.absent(),
    this.programDayId = const Value.absent(),
    this.avgHeartRate = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
  });
  WorkoutsCompanion.insert({
    this.id = const Value.absent(),
    this.routineId = const Value.absent(),
    required String name,
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.notes = const Value.absent(),
    this.inSetup = const Value.absent(),
    this.programDayId = const Value.absent(),
    this.avgHeartRate = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
  }) : name = Value(name),
       startedAt = Value(startedAt);
  static Insertable<WorkoutRow> custom({
    Expression<int>? id,
    Expression<int>? routineId,
    Expression<String>? name,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? notes,
    Expression<bool>? inSetup,
    Expression<int>? programDayId,
    Expression<int>? avgHeartRate,
    Expression<int>? maxHeartRate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (routineId != null) 'routine_id': routineId,
      if (name != null) 'name': name,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (notes != null) 'notes': notes,
      if (inSetup != null) 'in_setup': inSetup,
      if (programDayId != null) 'program_day_id': programDayId,
      if (avgHeartRate != null) 'avg_heart_rate': avgHeartRate,
      if (maxHeartRate != null) 'max_heart_rate': maxHeartRate,
    });
  }

  WorkoutsCompanion copyWith({
    Value<int>? id,
    Value<int?>? routineId,
    Value<String>? name,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<String?>? notes,
    Value<bool>? inSetup,
    Value<int?>? programDayId,
    Value<int?>? avgHeartRate,
    Value<int?>? maxHeartRate,
  }) {
    return WorkoutsCompanion(
      id: id ?? this.id,
      routineId: routineId ?? this.routineId,
      name: name ?? this.name,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      notes: notes ?? this.notes,
      inSetup: inSetup ?? this.inSetup,
      programDayId: programDayId ?? this.programDayId,
      avgHeartRate: avgHeartRate ?? this.avgHeartRate,
      maxHeartRate: maxHeartRate ?? this.maxHeartRate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (routineId.present) {
      map['routine_id'] = Variable<int>(routineId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (inSetup.present) {
      map['in_setup'] = Variable<bool>(inSetup.value);
    }
    if (programDayId.present) {
      map['program_day_id'] = Variable<int>(programDayId.value);
    }
    if (avgHeartRate.present) {
      map['avg_heart_rate'] = Variable<int>(avgHeartRate.value);
    }
    if (maxHeartRate.present) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutsCompanion(')
          ..write('id: $id, ')
          ..write('routineId: $routineId, ')
          ..write('name: $name, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('notes: $notes, ')
          ..write('inSetup: $inSetup, ')
          ..write('programDayId: $programDayId, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('maxHeartRate: $maxHeartRate')
          ..write(')'))
        .toString();
  }
}

class $WorkoutExercisesTable extends WorkoutExercises
    with TableInfo<$WorkoutExercisesTable, WorkoutExerciseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _workoutIdMeta = const VerificationMeta(
    'workoutId',
  );
  @override
  late final GeneratedColumn<int> workoutId = GeneratedColumn<int>(
    'workout_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workouts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<int> exerciseId = GeneratedColumn<int>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _sortMeta = const VerificationMeta('sort');
  @override
  late final GeneratedColumn<int> sort = GeneratedColumn<int>(
    'sort',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetRepsMeta = const VerificationMeta(
    'targetReps',
  );
  @override
  late final GeneratedColumn<int> targetReps = GeneratedColumn<int>(
    'target_reps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restSecondsMeta = const VerificationMeta(
    'restSeconds',
  );
  @override
  late final GeneratedColumn<int> restSeconds = GeneratedColumn<int>(
    'rest_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _timedSecondsMeta = const VerificationMeta(
    'timedSeconds',
  );
  @override
  late final GeneratedColumn<int> timedSeconds = GeneratedColumn<int>(
    'timed_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _timerSinceMeta = const VerificationMeta(
    'timerSince',
  );
  @override
  late final GeneratedColumn<DateTime> timerSince = GeneratedColumn<DateTime>(
    'timer_since',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _swappedFromIdMeta = const VerificationMeta(
    'swappedFromId',
  );
  @override
  late final GeneratedColumn<int> swappedFromId = GeneratedColumn<int>(
    'swapped_from_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id)',
    ),
  );
  static const VerificationMeta _supersetGroupMeta = const VerificationMeta(
    'supersetGroup',
  );
  @override
  late final GeneratedColumn<int> supersetGroup = GeneratedColumn<int>(
    'superset_group',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workoutId,
    exerciseId,
    sort,
    targetReps,
    restSeconds,
    timedSeconds,
    timerSince,
    swappedFromId,
    supersetGroup,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutExerciseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('workout_id')) {
      context.handle(
        _workoutIdMeta,
        workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workoutIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('sort')) {
      context.handle(
        _sortMeta,
        sort.isAcceptableOrUnknown(data['sort']!, _sortMeta),
      );
    } else if (isInserting) {
      context.missing(_sortMeta);
    }
    if (data.containsKey('target_reps')) {
      context.handle(
        _targetRepsMeta,
        targetReps.isAcceptableOrUnknown(data['target_reps']!, _targetRepsMeta),
      );
    }
    if (data.containsKey('rest_seconds')) {
      context.handle(
        _restSecondsMeta,
        restSeconds.isAcceptableOrUnknown(
          data['rest_seconds']!,
          _restSecondsMeta,
        ),
      );
    }
    if (data.containsKey('timed_seconds')) {
      context.handle(
        _timedSecondsMeta,
        timedSeconds.isAcceptableOrUnknown(
          data['timed_seconds']!,
          _timedSecondsMeta,
        ),
      );
    }
    if (data.containsKey('timer_since')) {
      context.handle(
        _timerSinceMeta,
        timerSince.isAcceptableOrUnknown(data['timer_since']!, _timerSinceMeta),
      );
    }
    if (data.containsKey('swapped_from_id')) {
      context.handle(
        _swappedFromIdMeta,
        swappedFromId.isAcceptableOrUnknown(
          data['swapped_from_id']!,
          _swappedFromIdMeta,
        ),
      );
    }
    if (data.containsKey('superset_group')) {
      context.handle(
        _supersetGroupMeta,
        supersetGroup.isAcceptableOrUnknown(
          data['superset_group']!,
          _supersetGroupMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutExerciseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutExerciseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      workoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}workout_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_id'],
      )!,
      sort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort'],
      )!,
      targetReps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_reps'],
      ),
      restSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_seconds'],
      ),
      timedSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timed_seconds'],
      )!,
      timerSince: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timer_since'],
      ),
      swappedFromId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}swapped_from_id'],
      ),
      supersetGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}superset_group'],
      ),
    );
  }

  @override
  $WorkoutExercisesTable createAlias(String alias) {
    return $WorkoutExercisesTable(attachedDatabase, alias);
  }
}

class WorkoutExerciseRow extends DataClass
    implements Insertable<WorkoutExerciseRow> {
  final int id;
  final int workoutId;
  final int exerciseId;
  final int sort;

  /// Copied from the routine when there was one — a hint, never a value.
  final int? targetReps;

  /// Null → [Settings.defaultRestSeconds].
  final int? restSeconds;

  /// The routine's exercise this one stands in for, when it was swapped to
  /// suit the place or a low-impact day. Null when it is the original.
  /// Schema v7.
  /// Time spent on this exercise, not counting a stretch still running —
  /// see [timerSince]. Schema v8.
  final int timedSeconds;

  /// When its timer last started, while it runs; null when stopped. At most
  /// one exercise of a workout runs at a time. Schema v8.
  final DateTime? timerSince;
  final int? swappedFromId;

  /// Exercises sharing a group are a superset: a set of each in turn, and
  /// the rest only after the last of them. Null: on its own. Schema v27.
  final int? supersetGroup;
  const WorkoutExerciseRow({
    required this.id,
    required this.workoutId,
    required this.exerciseId,
    required this.sort,
    this.targetReps,
    this.restSeconds,
    required this.timedSeconds,
    this.timerSince,
    this.swappedFromId,
    this.supersetGroup,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['workout_id'] = Variable<int>(workoutId);
    map['exercise_id'] = Variable<int>(exerciseId);
    map['sort'] = Variable<int>(sort);
    if (!nullToAbsent || targetReps != null) {
      map['target_reps'] = Variable<int>(targetReps);
    }
    if (!nullToAbsent || restSeconds != null) {
      map['rest_seconds'] = Variable<int>(restSeconds);
    }
    map['timed_seconds'] = Variable<int>(timedSeconds);
    if (!nullToAbsent || timerSince != null) {
      map['timer_since'] = Variable<DateTime>(timerSince);
    }
    if (!nullToAbsent || swappedFromId != null) {
      map['swapped_from_id'] = Variable<int>(swappedFromId);
    }
    if (!nullToAbsent || supersetGroup != null) {
      map['superset_group'] = Variable<int>(supersetGroup);
    }
    return map;
  }

  WorkoutExercisesCompanion toCompanion(bool nullToAbsent) {
    return WorkoutExercisesCompanion(
      id: Value(id),
      workoutId: Value(workoutId),
      exerciseId: Value(exerciseId),
      sort: Value(sort),
      targetReps: targetReps == null && nullToAbsent
          ? const Value.absent()
          : Value(targetReps),
      restSeconds: restSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(restSeconds),
      timedSeconds: Value(timedSeconds),
      timerSince: timerSince == null && nullToAbsent
          ? const Value.absent()
          : Value(timerSince),
      swappedFromId: swappedFromId == null && nullToAbsent
          ? const Value.absent()
          : Value(swappedFromId),
      supersetGroup: supersetGroup == null && nullToAbsent
          ? const Value.absent()
          : Value(supersetGroup),
    );
  }

  factory WorkoutExerciseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutExerciseRow(
      id: serializer.fromJson<int>(json['id']),
      workoutId: serializer.fromJson<int>(json['workoutId']),
      exerciseId: serializer.fromJson<int>(json['exerciseId']),
      sort: serializer.fromJson<int>(json['sort']),
      targetReps: serializer.fromJson<int?>(json['targetReps']),
      restSeconds: serializer.fromJson<int?>(json['restSeconds']),
      timedSeconds: serializer.fromJson<int>(json['timedSeconds']),
      timerSince: serializer.fromJson<DateTime?>(json['timerSince']),
      swappedFromId: serializer.fromJson<int?>(json['swappedFromId']),
      supersetGroup: serializer.fromJson<int?>(json['supersetGroup']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'workoutId': serializer.toJson<int>(workoutId),
      'exerciseId': serializer.toJson<int>(exerciseId),
      'sort': serializer.toJson<int>(sort),
      'targetReps': serializer.toJson<int?>(targetReps),
      'restSeconds': serializer.toJson<int?>(restSeconds),
      'timedSeconds': serializer.toJson<int>(timedSeconds),
      'timerSince': serializer.toJson<DateTime?>(timerSince),
      'swappedFromId': serializer.toJson<int?>(swappedFromId),
      'supersetGroup': serializer.toJson<int?>(supersetGroup),
    };
  }

  WorkoutExerciseRow copyWith({
    int? id,
    int? workoutId,
    int? exerciseId,
    int? sort,
    Value<int?> targetReps = const Value.absent(),
    Value<int?> restSeconds = const Value.absent(),
    int? timedSeconds,
    Value<DateTime?> timerSince = const Value.absent(),
    Value<int?> swappedFromId = const Value.absent(),
    Value<int?> supersetGroup = const Value.absent(),
  }) => WorkoutExerciseRow(
    id: id ?? this.id,
    workoutId: workoutId ?? this.workoutId,
    exerciseId: exerciseId ?? this.exerciseId,
    sort: sort ?? this.sort,
    targetReps: targetReps.present ? targetReps.value : this.targetReps,
    restSeconds: restSeconds.present ? restSeconds.value : this.restSeconds,
    timedSeconds: timedSeconds ?? this.timedSeconds,
    timerSince: timerSince.present ? timerSince.value : this.timerSince,
    swappedFromId: swappedFromId.present
        ? swappedFromId.value
        : this.swappedFromId,
    supersetGroup: supersetGroup.present
        ? supersetGroup.value
        : this.supersetGroup,
  );
  WorkoutExerciseRow copyWithCompanion(WorkoutExercisesCompanion data) {
    return WorkoutExerciseRow(
      id: data.id.present ? data.id.value : this.id,
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      sort: data.sort.present ? data.sort.value : this.sort,
      targetReps: data.targetReps.present
          ? data.targetReps.value
          : this.targetReps,
      restSeconds: data.restSeconds.present
          ? data.restSeconds.value
          : this.restSeconds,
      timedSeconds: data.timedSeconds.present
          ? data.timedSeconds.value
          : this.timedSeconds,
      timerSince: data.timerSince.present
          ? data.timerSince.value
          : this.timerSince,
      swappedFromId: data.swappedFromId.present
          ? data.swappedFromId.value
          : this.swappedFromId,
      supersetGroup: data.supersetGroup.present
          ? data.supersetGroup.value
          : this.supersetGroup,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExerciseRow(')
          ..write('id: $id, ')
          ..write('workoutId: $workoutId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('sort: $sort, ')
          ..write('targetReps: $targetReps, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('timedSeconds: $timedSeconds, ')
          ..write('timerSince: $timerSince, ')
          ..write('swappedFromId: $swappedFromId, ')
          ..write('supersetGroup: $supersetGroup')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workoutId,
    exerciseId,
    sort,
    targetReps,
    restSeconds,
    timedSeconds,
    timerSince,
    swappedFromId,
    supersetGroup,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutExerciseRow &&
          other.id == this.id &&
          other.workoutId == this.workoutId &&
          other.exerciseId == this.exerciseId &&
          other.sort == this.sort &&
          other.targetReps == this.targetReps &&
          other.restSeconds == this.restSeconds &&
          other.timedSeconds == this.timedSeconds &&
          other.timerSince == this.timerSince &&
          other.swappedFromId == this.swappedFromId &&
          other.supersetGroup == this.supersetGroup);
}

class WorkoutExercisesCompanion extends UpdateCompanion<WorkoutExerciseRow> {
  final Value<int> id;
  final Value<int> workoutId;
  final Value<int> exerciseId;
  final Value<int> sort;
  final Value<int?> targetReps;
  final Value<int?> restSeconds;
  final Value<int> timedSeconds;
  final Value<DateTime?> timerSince;
  final Value<int?> swappedFromId;
  final Value<int?> supersetGroup;
  const WorkoutExercisesCompanion({
    this.id = const Value.absent(),
    this.workoutId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.sort = const Value.absent(),
    this.targetReps = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.timedSeconds = const Value.absent(),
    this.timerSince = const Value.absent(),
    this.swappedFromId = const Value.absent(),
    this.supersetGroup = const Value.absent(),
  });
  WorkoutExercisesCompanion.insert({
    this.id = const Value.absent(),
    required int workoutId,
    required int exerciseId,
    required int sort,
    this.targetReps = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.timedSeconds = const Value.absent(),
    this.timerSince = const Value.absent(),
    this.swappedFromId = const Value.absent(),
    this.supersetGroup = const Value.absent(),
  }) : workoutId = Value(workoutId),
       exerciseId = Value(exerciseId),
       sort = Value(sort);
  static Insertable<WorkoutExerciseRow> custom({
    Expression<int>? id,
    Expression<int>? workoutId,
    Expression<int>? exerciseId,
    Expression<int>? sort,
    Expression<int>? targetReps,
    Expression<int>? restSeconds,
    Expression<int>? timedSeconds,
    Expression<DateTime>? timerSince,
    Expression<int>? swappedFromId,
    Expression<int>? supersetGroup,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutId != null) 'workout_id': workoutId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (sort != null) 'sort': sort,
      if (targetReps != null) 'target_reps': targetReps,
      if (restSeconds != null) 'rest_seconds': restSeconds,
      if (timedSeconds != null) 'timed_seconds': timedSeconds,
      if (timerSince != null) 'timer_since': timerSince,
      if (swappedFromId != null) 'swapped_from_id': swappedFromId,
      if (supersetGroup != null) 'superset_group': supersetGroup,
    });
  }

  WorkoutExercisesCompanion copyWith({
    Value<int>? id,
    Value<int>? workoutId,
    Value<int>? exerciseId,
    Value<int>? sort,
    Value<int?>? targetReps,
    Value<int?>? restSeconds,
    Value<int>? timedSeconds,
    Value<DateTime?>? timerSince,
    Value<int?>? swappedFromId,
    Value<int?>? supersetGroup,
  }) {
    return WorkoutExercisesCompanion(
      id: id ?? this.id,
      workoutId: workoutId ?? this.workoutId,
      exerciseId: exerciseId ?? this.exerciseId,
      sort: sort ?? this.sort,
      targetReps: targetReps ?? this.targetReps,
      restSeconds: restSeconds ?? this.restSeconds,
      timedSeconds: timedSeconds ?? this.timedSeconds,
      timerSince: timerSince ?? this.timerSince,
      swappedFromId: swappedFromId ?? this.swappedFromId,
      supersetGroup: supersetGroup ?? this.supersetGroup,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (workoutId.present) {
      map['workout_id'] = Variable<int>(workoutId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<int>(exerciseId.value);
    }
    if (sort.present) {
      map['sort'] = Variable<int>(sort.value);
    }
    if (targetReps.present) {
      map['target_reps'] = Variable<int>(targetReps.value);
    }
    if (restSeconds.present) {
      map['rest_seconds'] = Variable<int>(restSeconds.value);
    }
    if (timedSeconds.present) {
      map['timed_seconds'] = Variable<int>(timedSeconds.value);
    }
    if (timerSince.present) {
      map['timer_since'] = Variable<DateTime>(timerSince.value);
    }
    if (swappedFromId.present) {
      map['swapped_from_id'] = Variable<int>(swappedFromId.value);
    }
    if (supersetGroup.present) {
      map['superset_group'] = Variable<int>(supersetGroup.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutExercisesCompanion(')
          ..write('id: $id, ')
          ..write('workoutId: $workoutId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('sort: $sort, ')
          ..write('targetReps: $targetReps, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('timedSeconds: $timedSeconds, ')
          ..write('timerSince: $timerSince, ')
          ..write('swappedFromId: $swappedFromId, ')
          ..write('supersetGroup: $supersetGroup')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSetsTable extends WorkoutSets
    with TableInfo<$WorkoutSetsTable, WorkoutSetRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _workoutExerciseIdMeta = const VerificationMeta(
    'workoutExerciseId',
  );
  @override
  late final GeneratedColumn<int> workoutExerciseId = GeneratedColumn<int>(
    'workout_exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workout_exercises (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sortMeta = const VerificationMeta('sort');
  @override
  late final GeneratedColumn<int> sort = GeneratedColumn<int>(
    'sort',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightGramsMeta = const VerificationMeta(
    'weightGrams',
  );
  @override
  late final GeneratedColumn<int> weightGrams = GeneratedColumn<int>(
    'weight_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSecondsMeta = const VerificationMeta(
    'durationSeconds',
  );
  @override
  late final GeneratedColumn<int> durationSeconds = GeneratedColumn<int>(
    'duration_seconds',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<bool> done = GeneratedColumn<bool>(
    'done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<DateTime> completedAt = GeneratedColumn<DateTime>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rirMeta = const VerificationMeta('rir');
  @override
  late final GeneratedColumn<int> rir = GeneratedColumn<int>(
    'rir',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workoutExerciseId,
    sort,
    reps,
    weightGrams,
    durationSeconds,
    done,
    completedAt,
    rir,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sets';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSetRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('workout_exercise_id')) {
      context.handle(
        _workoutExerciseIdMeta,
        workoutExerciseId.isAcceptableOrUnknown(
          data['workout_exercise_id']!,
          _workoutExerciseIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_workoutExerciseIdMeta);
    }
    if (data.containsKey('sort')) {
      context.handle(
        _sortMeta,
        sort.isAcceptableOrUnknown(data['sort']!, _sortMeta),
      );
    } else if (isInserting) {
      context.missing(_sortMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    }
    if (data.containsKey('weight_grams')) {
      context.handle(
        _weightGramsMeta,
        weightGrams.isAcceptableOrUnknown(
          data['weight_grams']!,
          _weightGramsMeta,
        ),
      );
    }
    if (data.containsKey('duration_seconds')) {
      context.handle(
        _durationSecondsMeta,
        durationSeconds.isAcceptableOrUnknown(
          data['duration_seconds']!,
          _durationSecondsMeta,
        ),
      );
    }
    if (data.containsKey('done')) {
      context.handle(
        _doneMeta,
        done.isAcceptableOrUnknown(data['done']!, _doneMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('rir')) {
      context.handle(
        _rirMeta,
        rir.isAcceptableOrUnknown(data['rir']!, _rirMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSetRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSetRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      workoutExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}workout_exercise_id'],
      )!,
      sort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      ),
      weightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_grams'],
      ),
      durationSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_seconds'],
      ),
      done: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}done'],
      )!,
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}completed_at'],
      ),
      rir: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rir'],
      ),
    );
  }

  @override
  $WorkoutSetsTable createAlias(String alias) {
    return $WorkoutSetsTable(attachedDatabase, alias);
  }
}

class WorkoutSetRow extends DataClass implements Insertable<WorkoutSetRow> {
  final int id;
  final int workoutExerciseId;
  final int sort;
  final int? reps;
  final int? weightGrams;
  final int? durationSeconds;
  final bool done;
  final DateTime? completedAt;

  /// Reps in reserve — how many more the user could have done, 0–4 (4 means
  /// "4 or more"). Optional; it sharpens the "add weight" suggestion.
  /// Schema v9.
  final int? rir;
  const WorkoutSetRow({
    required this.id,
    required this.workoutExerciseId,
    required this.sort,
    this.reps,
    this.weightGrams,
    this.durationSeconds,
    required this.done,
    this.completedAt,
    this.rir,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['workout_exercise_id'] = Variable<int>(workoutExerciseId);
    map['sort'] = Variable<int>(sort);
    if (!nullToAbsent || reps != null) {
      map['reps'] = Variable<int>(reps);
    }
    if (!nullToAbsent || weightGrams != null) {
      map['weight_grams'] = Variable<int>(weightGrams);
    }
    if (!nullToAbsent || durationSeconds != null) {
      map['duration_seconds'] = Variable<int>(durationSeconds);
    }
    map['done'] = Variable<bool>(done);
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<DateTime>(completedAt);
    }
    if (!nullToAbsent || rir != null) {
      map['rir'] = Variable<int>(rir);
    }
    return map;
  }

  WorkoutSetsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSetsCompanion(
      id: Value(id),
      workoutExerciseId: Value(workoutExerciseId),
      sort: Value(sort),
      reps: reps == null && nullToAbsent ? const Value.absent() : Value(reps),
      weightGrams: weightGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(weightGrams),
      durationSeconds: durationSeconds == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSeconds),
      done: Value(done),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      rir: rir == null && nullToAbsent ? const Value.absent() : Value(rir),
    );
  }

  factory WorkoutSetRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSetRow(
      id: serializer.fromJson<int>(json['id']),
      workoutExerciseId: serializer.fromJson<int>(json['workoutExerciseId']),
      sort: serializer.fromJson<int>(json['sort']),
      reps: serializer.fromJson<int?>(json['reps']),
      weightGrams: serializer.fromJson<int?>(json['weightGrams']),
      durationSeconds: serializer.fromJson<int?>(json['durationSeconds']),
      done: serializer.fromJson<bool>(json['done']),
      completedAt: serializer.fromJson<DateTime?>(json['completedAt']),
      rir: serializer.fromJson<int?>(json['rir']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'workoutExerciseId': serializer.toJson<int>(workoutExerciseId),
      'sort': serializer.toJson<int>(sort),
      'reps': serializer.toJson<int?>(reps),
      'weightGrams': serializer.toJson<int?>(weightGrams),
      'durationSeconds': serializer.toJson<int?>(durationSeconds),
      'done': serializer.toJson<bool>(done),
      'completedAt': serializer.toJson<DateTime?>(completedAt),
      'rir': serializer.toJson<int?>(rir),
    };
  }

  WorkoutSetRow copyWith({
    int? id,
    int? workoutExerciseId,
    int? sort,
    Value<int?> reps = const Value.absent(),
    Value<int?> weightGrams = const Value.absent(),
    Value<int?> durationSeconds = const Value.absent(),
    bool? done,
    Value<DateTime?> completedAt = const Value.absent(),
    Value<int?> rir = const Value.absent(),
  }) => WorkoutSetRow(
    id: id ?? this.id,
    workoutExerciseId: workoutExerciseId ?? this.workoutExerciseId,
    sort: sort ?? this.sort,
    reps: reps.present ? reps.value : this.reps,
    weightGrams: weightGrams.present ? weightGrams.value : this.weightGrams,
    durationSeconds: durationSeconds.present
        ? durationSeconds.value
        : this.durationSeconds,
    done: done ?? this.done,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    rir: rir.present ? rir.value : this.rir,
  );
  WorkoutSetRow copyWithCompanion(WorkoutSetsCompanion data) {
    return WorkoutSetRow(
      id: data.id.present ? data.id.value : this.id,
      workoutExerciseId: data.workoutExerciseId.present
          ? data.workoutExerciseId.value
          : this.workoutExerciseId,
      sort: data.sort.present ? data.sort.value : this.sort,
      reps: data.reps.present ? data.reps.value : this.reps,
      weightGrams: data.weightGrams.present
          ? data.weightGrams.value
          : this.weightGrams,
      durationSeconds: data.durationSeconds.present
          ? data.durationSeconds.value
          : this.durationSeconds,
      done: data.done.present ? data.done.value : this.done,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      rir: data.rir.present ? data.rir.value : this.rir,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetRow(')
          ..write('id: $id, ')
          ..write('workoutExerciseId: $workoutExerciseId, ')
          ..write('sort: $sort, ')
          ..write('reps: $reps, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('done: $done, ')
          ..write('completedAt: $completedAt, ')
          ..write('rir: $rir')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workoutExerciseId,
    sort,
    reps,
    weightGrams,
    durationSeconds,
    done,
    completedAt,
    rir,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSetRow &&
          other.id == this.id &&
          other.workoutExerciseId == this.workoutExerciseId &&
          other.sort == this.sort &&
          other.reps == this.reps &&
          other.weightGrams == this.weightGrams &&
          other.durationSeconds == this.durationSeconds &&
          other.done == this.done &&
          other.completedAt == this.completedAt &&
          other.rir == this.rir);
}

class WorkoutSetsCompanion extends UpdateCompanion<WorkoutSetRow> {
  final Value<int> id;
  final Value<int> workoutExerciseId;
  final Value<int> sort;
  final Value<int?> reps;
  final Value<int?> weightGrams;
  final Value<int?> durationSeconds;
  final Value<bool> done;
  final Value<DateTime?> completedAt;
  final Value<int?> rir;
  const WorkoutSetsCompanion({
    this.id = const Value.absent(),
    this.workoutExerciseId = const Value.absent(),
    this.sort = const Value.absent(),
    this.reps = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.done = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rir = const Value.absent(),
  });
  WorkoutSetsCompanion.insert({
    this.id = const Value.absent(),
    required int workoutExerciseId,
    required int sort,
    this.reps = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.durationSeconds = const Value.absent(),
    this.done = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.rir = const Value.absent(),
  }) : workoutExerciseId = Value(workoutExerciseId),
       sort = Value(sort);
  static Insertable<WorkoutSetRow> custom({
    Expression<int>? id,
    Expression<int>? workoutExerciseId,
    Expression<int>? sort,
    Expression<int>? reps,
    Expression<int>? weightGrams,
    Expression<int>? durationSeconds,
    Expression<bool>? done,
    Expression<DateTime>? completedAt,
    Expression<int>? rir,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workoutExerciseId != null) 'workout_exercise_id': workoutExerciseId,
      if (sort != null) 'sort': sort,
      if (reps != null) 'reps': reps,
      if (weightGrams != null) 'weight_grams': weightGrams,
      if (durationSeconds != null) 'duration_seconds': durationSeconds,
      if (done != null) 'done': done,
      if (completedAt != null) 'completed_at': completedAt,
      if (rir != null) 'rir': rir,
    });
  }

  WorkoutSetsCompanion copyWith({
    Value<int>? id,
    Value<int>? workoutExerciseId,
    Value<int>? sort,
    Value<int?>? reps,
    Value<int?>? weightGrams,
    Value<int?>? durationSeconds,
    Value<bool>? done,
    Value<DateTime?>? completedAt,
    Value<int?>? rir,
  }) {
    return WorkoutSetsCompanion(
      id: id ?? this.id,
      workoutExerciseId: workoutExerciseId ?? this.workoutExerciseId,
      sort: sort ?? this.sort,
      reps: reps ?? this.reps,
      weightGrams: weightGrams ?? this.weightGrams,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      done: done ?? this.done,
      completedAt: completedAt ?? this.completedAt,
      rir: rir ?? this.rir,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (workoutExerciseId.present) {
      map['workout_exercise_id'] = Variable<int>(workoutExerciseId.value);
    }
    if (sort.present) {
      map['sort'] = Variable<int>(sort.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (weightGrams.present) {
      map['weight_grams'] = Variable<int>(weightGrams.value);
    }
    if (durationSeconds.present) {
      map['duration_seconds'] = Variable<int>(durationSeconds.value);
    }
    if (done.present) {
      map['done'] = Variable<bool>(done.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<DateTime>(completedAt.value);
    }
    if (rir.present) {
      map['rir'] = Variable<int>(rir.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetsCompanion(')
          ..write('id: $id, ')
          ..write('workoutExerciseId: $workoutExerciseId, ')
          ..write('sort: $sort, ')
          ..write('reps: $reps, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('durationSeconds: $durationSeconds, ')
          ..write('done: $done, ')
          ..write('completedAt: $completedAt, ')
          ..write('rir: $rir')
          ..write(')'))
        .toString();
  }
}

class $BodyEntriesTable extends BodyEntries
    with TableInfo<$BodyEntriesTable, BodyEntryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BodyEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _measuredAtMeta = const VerificationMeta(
    'measuredAt',
  );
  @override
  late final GeneratedColumn<DateTime> measuredAt = GeneratedColumn<DateTime>(
    'measured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<BodyMetric, String> metric =
      GeneratedColumn<String>(
        'metric',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<BodyMetric>($BodyEntriesTable.$convertermetric);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, measuredAt, metric, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'body_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<BodyEntryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('measured_at')) {
      context.handle(
        _measuredAtMeta,
        measuredAt.isAcceptableOrUnknown(data['measured_at']!, _measuredAtMeta),
      );
    } else if (isInserting) {
      context.missing(_measuredAtMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BodyEntryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BodyEntryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      measuredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}measured_at'],
      )!,
      metric: $BodyEntriesTable.$convertermetric.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}metric'],
        )!,
      ),
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $BodyEntriesTable createAlias(String alias) {
    return $BodyEntriesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<BodyMetric, String, String> $convertermetric =
      const EnumNameConverter<BodyMetric>(BodyMetric.values);
}

class BodyEntryRow extends DataClass implements Insertable<BodyEntryRow> {
  final int id;
  final DateTime measuredAt;
  final BodyMetric metric;

  /// In the metric's base unit — see [BodyQuantity].
  final int value;
  const BodyEntryRow({
    required this.id,
    required this.measuredAt,
    required this.metric,
    required this.value,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['measured_at'] = Variable<DateTime>(measuredAt);
    {
      map['metric'] = Variable<String>(
        $BodyEntriesTable.$convertermetric.toSql(metric),
      );
    }
    map['value'] = Variable<int>(value);
    return map;
  }

  BodyEntriesCompanion toCompanion(bool nullToAbsent) {
    return BodyEntriesCompanion(
      id: Value(id),
      measuredAt: Value(measuredAt),
      metric: Value(metric),
      value: Value(value),
    );
  }

  factory BodyEntryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BodyEntryRow(
      id: serializer.fromJson<int>(json['id']),
      measuredAt: serializer.fromJson<DateTime>(json['measuredAt']),
      metric: $BodyEntriesTable.$convertermetric.fromJson(
        serializer.fromJson<String>(json['metric']),
      ),
      value: serializer.fromJson<int>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'measuredAt': serializer.toJson<DateTime>(measuredAt),
      'metric': serializer.toJson<String>(
        $BodyEntriesTable.$convertermetric.toJson(metric),
      ),
      'value': serializer.toJson<int>(value),
    };
  }

  BodyEntryRow copyWith({
    int? id,
    DateTime? measuredAt,
    BodyMetric? metric,
    int? value,
  }) => BodyEntryRow(
    id: id ?? this.id,
    measuredAt: measuredAt ?? this.measuredAt,
    metric: metric ?? this.metric,
    value: value ?? this.value,
  );
  BodyEntryRow copyWithCompanion(BodyEntriesCompanion data) {
    return BodyEntryRow(
      id: data.id.present ? data.id.value : this.id,
      measuredAt: data.measuredAt.present
          ? data.measuredAt.value
          : this.measuredAt,
      metric: data.metric.present ? data.metric.value : this.metric,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BodyEntryRow(')
          ..write('id: $id, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('metric: $metric, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, measuredAt, metric, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BodyEntryRow &&
          other.id == this.id &&
          other.measuredAt == this.measuredAt &&
          other.metric == this.metric &&
          other.value == this.value);
}

class BodyEntriesCompanion extends UpdateCompanion<BodyEntryRow> {
  final Value<int> id;
  final Value<DateTime> measuredAt;
  final Value<BodyMetric> metric;
  final Value<int> value;
  const BodyEntriesCompanion({
    this.id = const Value.absent(),
    this.measuredAt = const Value.absent(),
    this.metric = const Value.absent(),
    this.value = const Value.absent(),
  });
  BodyEntriesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime measuredAt,
    required BodyMetric metric,
    required int value,
  }) : measuredAt = Value(measuredAt),
       metric = Value(metric),
       value = Value(value);
  static Insertable<BodyEntryRow> custom({
    Expression<int>? id,
    Expression<DateTime>? measuredAt,
    Expression<String>? metric,
    Expression<int>? value,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (measuredAt != null) 'measured_at': measuredAt,
      if (metric != null) 'metric': metric,
      if (value != null) 'value': value,
    });
  }

  BodyEntriesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? measuredAt,
    Value<BodyMetric>? metric,
    Value<int>? value,
  }) {
    return BodyEntriesCompanion(
      id: id ?? this.id,
      measuredAt: measuredAt ?? this.measuredAt,
      metric: metric ?? this.metric,
      value: value ?? this.value,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (measuredAt.present) {
      map['measured_at'] = Variable<DateTime>(measuredAt.value);
    }
    if (metric.present) {
      map['metric'] = Variable<String>(
        $BodyEntriesTable.$convertermetric.toSql(metric.value),
      );
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BodyEntriesCompanion(')
          ..write('id: $id, ')
          ..write('measuredAt: $measuredAt, ')
          ..write('metric: $metric, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }
}

class $StepWatermarksTable extends StepWatermarks
    with TableInfo<$StepWatermarksTable, StepWatermarkRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StepWatermarksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _counterMeta = const VerificationMeta(
    'counter',
  );
  @override
  late final GeneratedColumn<int> counter = GeneratedColumn<int>(
    'counter',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _readAtMeta = const VerificationMeta('readAt');
  @override
  late final GeneratedColumn<DateTime> readAt = GeneratedColumn<DateTime>(
    'read_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, counter, readAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'step_watermarks';
  @override
  VerificationContext validateIntegrity(
    Insertable<StepWatermarkRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('counter')) {
      context.handle(
        _counterMeta,
        counter.isAcceptableOrUnknown(data['counter']!, _counterMeta),
      );
    } else if (isInserting) {
      context.missing(_counterMeta);
    }
    if (data.containsKey('read_at')) {
      context.handle(
        _readAtMeta,
        readAt.isAcceptableOrUnknown(data['read_at']!, _readAtMeta),
      );
    } else if (isInserting) {
      context.missing(_readAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StepWatermarkRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StepWatermarkRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      counter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}counter'],
      )!,
      readAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}read_at'],
      )!,
    );
  }

  @override
  $StepWatermarksTable createAlias(String alias) {
    return $StepWatermarksTable(attachedDatabase, alias);
  }
}

class StepWatermarkRow extends DataClass
    implements Insertable<StepWatermarkRow> {
  final int id;
  final int counter;
  final DateTime readAt;
  const StepWatermarkRow({
    required this.id,
    required this.counter,
    required this.readAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['counter'] = Variable<int>(counter);
    map['read_at'] = Variable<DateTime>(readAt);
    return map;
  }

  StepWatermarksCompanion toCompanion(bool nullToAbsent) {
    return StepWatermarksCompanion(
      id: Value(id),
      counter: Value(counter),
      readAt: Value(readAt),
    );
  }

  factory StepWatermarkRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StepWatermarkRow(
      id: serializer.fromJson<int>(json['id']),
      counter: serializer.fromJson<int>(json['counter']),
      readAt: serializer.fromJson<DateTime>(json['readAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'counter': serializer.toJson<int>(counter),
      'readAt': serializer.toJson<DateTime>(readAt),
    };
  }

  StepWatermarkRow copyWith({int? id, int? counter, DateTime? readAt}) =>
      StepWatermarkRow(
        id: id ?? this.id,
        counter: counter ?? this.counter,
        readAt: readAt ?? this.readAt,
      );
  StepWatermarkRow copyWithCompanion(StepWatermarksCompanion data) {
    return StepWatermarkRow(
      id: data.id.present ? data.id.value : this.id,
      counter: data.counter.present ? data.counter.value : this.counter,
      readAt: data.readAt.present ? data.readAt.value : this.readAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StepWatermarkRow(')
          ..write('id: $id, ')
          ..write('counter: $counter, ')
          ..write('readAt: $readAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, counter, readAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StepWatermarkRow &&
          other.id == this.id &&
          other.counter == this.counter &&
          other.readAt == this.readAt);
}

class StepWatermarksCompanion extends UpdateCompanion<StepWatermarkRow> {
  final Value<int> id;
  final Value<int> counter;
  final Value<DateTime> readAt;
  const StepWatermarksCompanion({
    this.id = const Value.absent(),
    this.counter = const Value.absent(),
    this.readAt = const Value.absent(),
  });
  StepWatermarksCompanion.insert({
    this.id = const Value.absent(),
    required int counter,
    required DateTime readAt,
  }) : counter = Value(counter),
       readAt = Value(readAt);
  static Insertable<StepWatermarkRow> custom({
    Expression<int>? id,
    Expression<int>? counter,
    Expression<DateTime>? readAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (counter != null) 'counter': counter,
      if (readAt != null) 'read_at': readAt,
    });
  }

  StepWatermarksCompanion copyWith({
    Value<int>? id,
    Value<int>? counter,
    Value<DateTime>? readAt,
  }) {
    return StepWatermarksCompanion(
      id: id ?? this.id,
      counter: counter ?? this.counter,
      readAt: readAt ?? this.readAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (counter.present) {
      map['counter'] = Variable<int>(counter.value);
    }
    if (readAt.present) {
      map['read_at'] = Variable<DateTime>(readAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StepWatermarksCompanion(')
          ..write('id: $id, ')
          ..write('counter: $counter, ')
          ..write('readAt: $readAt')
          ..write(')'))
        .toString();
  }
}

class $DailyStepsTable extends DailySteps
    with TableInfo<$DailyStepsTable, DailyStepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyStepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [day, steps];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_steps';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyStepRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  DailyStepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyStepRow(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      )!,
    );
  }

  @override
  $DailyStepsTable createAlias(String alias) {
    return $DailyStepsTable(attachedDatabase, alias);
  }
}

class DailyStepRow extends DataClass implements Insertable<DailyStepRow> {
  /// A [dayKey] — `2026-10-28`.
  final String day;
  final int steps;
  const DailyStepRow({required this.day, required this.steps});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    map['steps'] = Variable<int>(steps);
    return map;
  }

  DailyStepsCompanion toCompanion(bool nullToAbsent) {
    return DailyStepsCompanion(day: Value(day), steps: Value(steps));
  }

  factory DailyStepRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyStepRow(
      day: serializer.fromJson<String>(json['day']),
      steps: serializer.fromJson<int>(json['steps']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'steps': serializer.toJson<int>(steps),
    };
  }

  DailyStepRow copyWith({String? day, int? steps}) =>
      DailyStepRow(day: day ?? this.day, steps: steps ?? this.steps);
  DailyStepRow copyWithCompanion(DailyStepsCompanion data) {
    return DailyStepRow(
      day: data.day.present ? data.day.value : this.day,
      steps: data.steps.present ? data.steps.value : this.steps,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyStepRow(')
          ..write('day: $day, ')
          ..write('steps: $steps')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(day, steps);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyStepRow &&
          other.day == this.day &&
          other.steps == this.steps);
}

class DailyStepsCompanion extends UpdateCompanion<DailyStepRow> {
  final Value<String> day;
  final Value<int> steps;
  final Value<int> rowid;
  const DailyStepsCompanion({
    this.day = const Value.absent(),
    this.steps = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyStepsCompanion.insert({
    required String day,
    this.steps = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day);
  static Insertable<DailyStepRow> custom({
    Expression<String>? day,
    Expression<int>? steps,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (steps != null) 'steps': steps,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyStepsCompanion copyWith({
    Value<String>? day,
    Value<int>? steps,
    Value<int>? rowid,
  }) {
    return DailyStepsCompanion(
      day: day ?? this.day,
      steps: steps ?? this.steps,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyStepsCompanion(')
          ..write('day: $day, ')
          ..write('steps: $steps, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HourlyStepsTable extends HourlySteps
    with TableInfo<$HourlyStepsTable, HourlyStepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HourlyStepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hourMeta = const VerificationMeta('hour');
  @override
  late final GeneratedColumn<int> hour = GeneratedColumn<int>(
    'hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<int> steps = GeneratedColumn<int>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [day, hour, steps];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hourly_steps';
  @override
  VerificationContext validateIntegrity(
    Insertable<HourlyStepRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('hour')) {
      context.handle(
        _hourMeta,
        hour.isAcceptableOrUnknown(data['hour']!, _hourMeta),
      );
    } else if (isInserting) {
      context.missing(_hourMeta);
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day, hour};
  @override
  HourlyStepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HourlyStepRow(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      hour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hour'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps'],
      )!,
    );
  }

  @override
  $HourlyStepsTable createAlias(String alias) {
    return $HourlyStepsTable(attachedDatabase, alias);
  }
}

class HourlyStepRow extends DataClass implements Insertable<HourlyStepRow> {
  /// A [dayKey] — `2026-10-28`.
  final String day;

  /// 0–23, local time.
  final int hour;
  final int steps;
  const HourlyStepRow({
    required this.day,
    required this.hour,
    required this.steps,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    map['hour'] = Variable<int>(hour);
    map['steps'] = Variable<int>(steps);
    return map;
  }

  HourlyStepsCompanion toCompanion(bool nullToAbsent) {
    return HourlyStepsCompanion(
      day: Value(day),
      hour: Value(hour),
      steps: Value(steps),
    );
  }

  factory HourlyStepRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HourlyStepRow(
      day: serializer.fromJson<String>(json['day']),
      hour: serializer.fromJson<int>(json['hour']),
      steps: serializer.fromJson<int>(json['steps']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'day': serializer.toJson<String>(day),
      'hour': serializer.toJson<int>(hour),
      'steps': serializer.toJson<int>(steps),
    };
  }

  HourlyStepRow copyWith({String? day, int? hour, int? steps}) => HourlyStepRow(
    day: day ?? this.day,
    hour: hour ?? this.hour,
    steps: steps ?? this.steps,
  );
  HourlyStepRow copyWithCompanion(HourlyStepsCompanion data) {
    return HourlyStepRow(
      day: data.day.present ? data.day.value : this.day,
      hour: data.hour.present ? data.hour.value : this.hour,
      steps: data.steps.present ? data.steps.value : this.steps,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HourlyStepRow(')
          ..write('day: $day, ')
          ..write('hour: $hour, ')
          ..write('steps: $steps')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(day, hour, steps);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HourlyStepRow &&
          other.day == this.day &&
          other.hour == this.hour &&
          other.steps == this.steps);
}

class HourlyStepsCompanion extends UpdateCompanion<HourlyStepRow> {
  final Value<String> day;
  final Value<int> hour;
  final Value<int> steps;
  final Value<int> rowid;
  const HourlyStepsCompanion({
    this.day = const Value.absent(),
    this.hour = const Value.absent(),
    this.steps = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HourlyStepsCompanion.insert({
    required String day,
    required int hour,
    this.steps = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : day = Value(day),
       hour = Value(hour);
  static Insertable<HourlyStepRow> custom({
    Expression<String>? day,
    Expression<int>? hour,
    Expression<int>? steps,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (hour != null) 'hour': hour,
      if (steps != null) 'steps': steps,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HourlyStepsCompanion copyWith({
    Value<String>? day,
    Value<int>? hour,
    Value<int>? steps,
    Value<int>? rowid,
  }) {
    return HourlyStepsCompanion(
      day: day ?? this.day,
      hour: hour ?? this.hour,
      steps: steps ?? this.steps,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (hour.present) {
      map['hour'] = Variable<int>(hour.value);
    }
    if (steps.present) {
      map['steps'] = Variable<int>(steps.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HourlyStepsCompanion(')
          ..write('day: $day, ')
          ..write('hour: $hour, ')
          ..write('steps: $steps, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WaterLogsTable extends WaterLogs
    with TableInfo<$WaterLogsTable, WaterLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mlMeta = const VerificationMeta('ml');
  @override
  late final GeneratedColumn<int> ml = GeneratedColumn<int>(
    'ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, loggedAt, ml];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('ml')) {
      context.handle(_mlMeta, ml.isAcceptableOrUnknown(data['ml']!, _mlMeta));
    } else if (isInserting) {
      context.missing(_mlMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WaterLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
      ml: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ml'],
      )!,
    );
  }

  @override
  $WaterLogsTable createAlias(String alias) {
    return $WaterLogsTable(attachedDatabase, alias);
  }
}

class WaterLogRow extends DataClass implements Insertable<WaterLogRow> {
  final int id;
  final DateTime loggedAt;
  final int ml;
  const WaterLogRow({
    required this.id,
    required this.loggedAt,
    required this.ml,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['logged_at'] = Variable<DateTime>(loggedAt);
    map['ml'] = Variable<int>(ml);
    return map;
  }

  WaterLogsCompanion toCompanion(bool nullToAbsent) {
    return WaterLogsCompanion(
      id: Value(id),
      loggedAt: Value(loggedAt),
      ml: Value(ml),
    );
  }

  factory WaterLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterLogRow(
      id: serializer.fromJson<int>(json['id']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      ml: serializer.fromJson<int>(json['ml']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'ml': serializer.toJson<int>(ml),
    };
  }

  WaterLogRow copyWith({int? id, DateTime? loggedAt, int? ml}) => WaterLogRow(
    id: id ?? this.id,
    loggedAt: loggedAt ?? this.loggedAt,
    ml: ml ?? this.ml,
  );
  WaterLogRow copyWithCompanion(WaterLogsCompanion data) {
    return WaterLogRow(
      id: data.id.present ? data.id.value : this.id,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      ml: data.ml.present ? data.ml.value : this.ml,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterLogRow(')
          ..write('id: $id, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('ml: $ml')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, loggedAt, ml);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterLogRow &&
          other.id == this.id &&
          other.loggedAt == this.loggedAt &&
          other.ml == this.ml);
}

class WaterLogsCompanion extends UpdateCompanion<WaterLogRow> {
  final Value<int> id;
  final Value<DateTime> loggedAt;
  final Value<int> ml;
  const WaterLogsCompanion({
    this.id = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.ml = const Value.absent(),
  });
  WaterLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime loggedAt,
    required int ml,
  }) : loggedAt = Value(loggedAt),
       ml = Value(ml);
  static Insertable<WaterLogRow> custom({
    Expression<int>? id,
    Expression<DateTime>? loggedAt,
    Expression<int>? ml,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (ml != null) 'ml': ml,
    });
  }

  WaterLogsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? loggedAt,
    Value<int>? ml,
  }) {
    return WaterLogsCompanion(
      id: id ?? this.id,
      loggedAt: loggedAt ?? this.loggedAt,
      ml: ml ?? this.ml,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (ml.present) {
      map['ml'] = Variable<int>(ml.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaterLogsCompanion(')
          ..write('id: $id, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('ml: $ml')
          ..write(')'))
        .toString();
  }
}

class $FoodsTable extends Foods with TableInfo<$FoodsTable, FoodRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _servingLabelMeta = const VerificationMeta(
    'servingLabel',
  );
  @override
  late final GeneratedColumn<String> servingLabel = GeneratedColumn<String>(
    'serving_label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('1 serving'),
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<int> kcal = GeneratedColumn<int>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinTenthsMeta = const VerificationMeta(
    'proteinTenths',
  );
  @override
  late final GeneratedColumn<int> proteinTenths = GeneratedColumn<int>(
    'protein_tenths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _carbsTenthsMeta = const VerificationMeta(
    'carbsTenths',
  );
  @override
  late final GeneratedColumn<int> carbsTenths = GeneratedColumn<int>(
    'carbs_tenths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fatTenthsMeta = const VerificationMeta(
    'fatTenths',
  );
  @override
  late final GeneratedColumn<int> fatTenths = GeneratedColumn<int>(
    'fat_tenths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _barcodeMeta = const VerificationMeta(
    'barcode',
  );
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
    'barcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiberTenthsMeta = const VerificationMeta(
    'fiberTenths',
  );
  @override
  late final GeneratedColumn<int> fiberTenths = GeneratedColumn<int>(
    'fiber_tenths',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sugarTenthsMeta = const VerificationMeta(
    'sugarTenths',
  );
  @override
  late final GeneratedColumn<int> sugarTenths = GeneratedColumn<int>(
    'sugar_tenths',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sodiumMgMeta = const VerificationMeta(
    'sodiumMg',
  );
  @override
  late final GeneratedColumn<int> sodiumMg = GeneratedColumn<int>(
    'sodium_mg',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    servingLabel,
    kcal,
    proteinTenths,
    carbsTenths,
    fatTenths,
    createdAt,
    barcode,
    fiberTenths,
    sugarTenths,
    sodiumMg,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'foods';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('serving_label')) {
      context.handle(
        _servingLabelMeta,
        servingLabel.isAcceptableOrUnknown(
          data['serving_label']!,
          _servingLabelMeta,
        ),
      );
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('protein_tenths')) {
      context.handle(
        _proteinTenthsMeta,
        proteinTenths.isAcceptableOrUnknown(
          data['protein_tenths']!,
          _proteinTenthsMeta,
        ),
      );
    }
    if (data.containsKey('carbs_tenths')) {
      context.handle(
        _carbsTenthsMeta,
        carbsTenths.isAcceptableOrUnknown(
          data['carbs_tenths']!,
          _carbsTenthsMeta,
        ),
      );
    }
    if (data.containsKey('fat_tenths')) {
      context.handle(
        _fatTenthsMeta,
        fatTenths.isAcceptableOrUnknown(data['fat_tenths']!, _fatTenthsMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('barcode')) {
      context.handle(
        _barcodeMeta,
        barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta),
      );
    }
    if (data.containsKey('fiber_tenths')) {
      context.handle(
        _fiberTenthsMeta,
        fiberTenths.isAcceptableOrUnknown(
          data['fiber_tenths']!,
          _fiberTenthsMeta,
        ),
      );
    }
    if (data.containsKey('sugar_tenths')) {
      context.handle(
        _sugarTenthsMeta,
        sugarTenths.isAcceptableOrUnknown(
          data['sugar_tenths']!,
          _sugarTenthsMeta,
        ),
      );
    }
    if (data.containsKey('sodium_mg')) {
      context.handle(
        _sodiumMgMeta,
        sodiumMg.isAcceptableOrUnknown(data['sodium_mg']!, _sodiumMgMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      servingLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serving_label'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kcal'],
      )!,
      proteinTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}protein_tenths'],
      )!,
      carbsTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carbs_tenths'],
      )!,
      fatTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fat_tenths'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      barcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}barcode'],
      ),
      fiberTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fiber_tenths'],
      ),
      sugarTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sugar_tenths'],
      ),
      sodiumMg: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sodium_mg'],
      ),
    );
  }

  @override
  $FoodsTable createAlias(String alias) {
    return $FoodsTable(attachedDatabase, alias);
  }
}

class FoodRow extends DataClass implements Insertable<FoodRow> {
  final int id;
  final String name;

  /// What one serving is: `1 bowl`, `2 rotis`, `100 g`.
  final String servingLabel;
  final int kcal;
  final int proteinTenths;
  final int carbsTenths;
  final int fatTenths;
  final DateTime createdAt;

  /// The packet's barcode, once the user has scanned it — scanning it again
  /// finds this food. Schema v9.
  final String? barcode;

  /// Fibre and sugar in tenths of a gram, salt as sodium in mg; null when
  /// not known. Schema v28.
  final int? fiberTenths;
  final int? sugarTenths;
  final int? sodiumMg;
  const FoodRow({
    required this.id,
    required this.name,
    required this.servingLabel,
    required this.kcal,
    required this.proteinTenths,
    required this.carbsTenths,
    required this.fatTenths,
    required this.createdAt,
    this.barcode,
    this.fiberTenths,
    this.sugarTenths,
    this.sodiumMg,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['serving_label'] = Variable<String>(servingLabel);
    map['kcal'] = Variable<int>(kcal);
    map['protein_tenths'] = Variable<int>(proteinTenths);
    map['carbs_tenths'] = Variable<int>(carbsTenths);
    map['fat_tenths'] = Variable<int>(fatTenths);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || barcode != null) {
      map['barcode'] = Variable<String>(barcode);
    }
    if (!nullToAbsent || fiberTenths != null) {
      map['fiber_tenths'] = Variable<int>(fiberTenths);
    }
    if (!nullToAbsent || sugarTenths != null) {
      map['sugar_tenths'] = Variable<int>(sugarTenths);
    }
    if (!nullToAbsent || sodiumMg != null) {
      map['sodium_mg'] = Variable<int>(sodiumMg);
    }
    return map;
  }

  FoodsCompanion toCompanion(bool nullToAbsent) {
    return FoodsCompanion(
      id: Value(id),
      name: Value(name),
      servingLabel: Value(servingLabel),
      kcal: Value(kcal),
      proteinTenths: Value(proteinTenths),
      carbsTenths: Value(carbsTenths),
      fatTenths: Value(fatTenths),
      createdAt: Value(createdAt),
      barcode: barcode == null && nullToAbsent
          ? const Value.absent()
          : Value(barcode),
      fiberTenths: fiberTenths == null && nullToAbsent
          ? const Value.absent()
          : Value(fiberTenths),
      sugarTenths: sugarTenths == null && nullToAbsent
          ? const Value.absent()
          : Value(sugarTenths),
      sodiumMg: sodiumMg == null && nullToAbsent
          ? const Value.absent()
          : Value(sodiumMg),
    );
  }

  factory FoodRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      servingLabel: serializer.fromJson<String>(json['servingLabel']),
      kcal: serializer.fromJson<int>(json['kcal']),
      proteinTenths: serializer.fromJson<int>(json['proteinTenths']),
      carbsTenths: serializer.fromJson<int>(json['carbsTenths']),
      fatTenths: serializer.fromJson<int>(json['fatTenths']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      barcode: serializer.fromJson<String?>(json['barcode']),
      fiberTenths: serializer.fromJson<int?>(json['fiberTenths']),
      sugarTenths: serializer.fromJson<int?>(json['sugarTenths']),
      sodiumMg: serializer.fromJson<int?>(json['sodiumMg']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'servingLabel': serializer.toJson<String>(servingLabel),
      'kcal': serializer.toJson<int>(kcal),
      'proteinTenths': serializer.toJson<int>(proteinTenths),
      'carbsTenths': serializer.toJson<int>(carbsTenths),
      'fatTenths': serializer.toJson<int>(fatTenths),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'barcode': serializer.toJson<String?>(barcode),
      'fiberTenths': serializer.toJson<int?>(fiberTenths),
      'sugarTenths': serializer.toJson<int?>(sugarTenths),
      'sodiumMg': serializer.toJson<int?>(sodiumMg),
    };
  }

  FoodRow copyWith({
    int? id,
    String? name,
    String? servingLabel,
    int? kcal,
    int? proteinTenths,
    int? carbsTenths,
    int? fatTenths,
    DateTime? createdAt,
    Value<String?> barcode = const Value.absent(),
    Value<int?> fiberTenths = const Value.absent(),
    Value<int?> sugarTenths = const Value.absent(),
    Value<int?> sodiumMg = const Value.absent(),
  }) => FoodRow(
    id: id ?? this.id,
    name: name ?? this.name,
    servingLabel: servingLabel ?? this.servingLabel,
    kcal: kcal ?? this.kcal,
    proteinTenths: proteinTenths ?? this.proteinTenths,
    carbsTenths: carbsTenths ?? this.carbsTenths,
    fatTenths: fatTenths ?? this.fatTenths,
    createdAt: createdAt ?? this.createdAt,
    barcode: barcode.present ? barcode.value : this.barcode,
    fiberTenths: fiberTenths.present ? fiberTenths.value : this.fiberTenths,
    sugarTenths: sugarTenths.present ? sugarTenths.value : this.sugarTenths,
    sodiumMg: sodiumMg.present ? sodiumMg.value : this.sodiumMg,
  );
  FoodRow copyWithCompanion(FoodsCompanion data) {
    return FoodRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      servingLabel: data.servingLabel.present
          ? data.servingLabel.value
          : this.servingLabel,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinTenths: data.proteinTenths.present
          ? data.proteinTenths.value
          : this.proteinTenths,
      carbsTenths: data.carbsTenths.present
          ? data.carbsTenths.value
          : this.carbsTenths,
      fatTenths: data.fatTenths.present ? data.fatTenths.value : this.fatTenths,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      fiberTenths: data.fiberTenths.present
          ? data.fiberTenths.value
          : this.fiberTenths,
      sugarTenths: data.sugarTenths.present
          ? data.sugarTenths.value
          : this.sugarTenths,
      sodiumMg: data.sodiumMg.present ? data.sodiumMg.value : this.sodiumMg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('kcal: $kcal, ')
          ..write('proteinTenths: $proteinTenths, ')
          ..write('carbsTenths: $carbsTenths, ')
          ..write('fatTenths: $fatTenths, ')
          ..write('createdAt: $createdAt, ')
          ..write('barcode: $barcode, ')
          ..write('fiberTenths: $fiberTenths, ')
          ..write('sugarTenths: $sugarTenths, ')
          ..write('sodiumMg: $sodiumMg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    servingLabel,
    kcal,
    proteinTenths,
    carbsTenths,
    fatTenths,
    createdAt,
    barcode,
    fiberTenths,
    sugarTenths,
    sodiumMg,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.servingLabel == this.servingLabel &&
          other.kcal == this.kcal &&
          other.proteinTenths == this.proteinTenths &&
          other.carbsTenths == this.carbsTenths &&
          other.fatTenths == this.fatTenths &&
          other.createdAt == this.createdAt &&
          other.barcode == this.barcode &&
          other.fiberTenths == this.fiberTenths &&
          other.sugarTenths == this.sugarTenths &&
          other.sodiumMg == this.sodiumMg);
}

class FoodsCompanion extends UpdateCompanion<FoodRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> servingLabel;
  final Value<int> kcal;
  final Value<int> proteinTenths;
  final Value<int> carbsTenths;
  final Value<int> fatTenths;
  final Value<DateTime> createdAt;
  final Value<String?> barcode;
  final Value<int?> fiberTenths;
  final Value<int?> sugarTenths;
  final Value<int?> sodiumMg;
  const FoodsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.servingLabel = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinTenths = const Value.absent(),
    this.carbsTenths = const Value.absent(),
    this.fatTenths = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.barcode = const Value.absent(),
    this.fiberTenths = const Value.absent(),
    this.sugarTenths = const Value.absent(),
    this.sodiumMg = const Value.absent(),
  });
  FoodsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.servingLabel = const Value.absent(),
    required int kcal,
    this.proteinTenths = const Value.absent(),
    this.carbsTenths = const Value.absent(),
    this.fatTenths = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.barcode = const Value.absent(),
    this.fiberTenths = const Value.absent(),
    this.sugarTenths = const Value.absent(),
    this.sodiumMg = const Value.absent(),
  }) : name = Value(name),
       kcal = Value(kcal);
  static Insertable<FoodRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? servingLabel,
    Expression<int>? kcal,
    Expression<int>? proteinTenths,
    Expression<int>? carbsTenths,
    Expression<int>? fatTenths,
    Expression<DateTime>? createdAt,
    Expression<String>? barcode,
    Expression<int>? fiberTenths,
    Expression<int>? sugarTenths,
    Expression<int>? sodiumMg,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (servingLabel != null) 'serving_label': servingLabel,
      if (kcal != null) 'kcal': kcal,
      if (proteinTenths != null) 'protein_tenths': proteinTenths,
      if (carbsTenths != null) 'carbs_tenths': carbsTenths,
      if (fatTenths != null) 'fat_tenths': fatTenths,
      if (createdAt != null) 'created_at': createdAt,
      if (barcode != null) 'barcode': barcode,
      if (fiberTenths != null) 'fiber_tenths': fiberTenths,
      if (sugarTenths != null) 'sugar_tenths': sugarTenths,
      if (sodiumMg != null) 'sodium_mg': sodiumMg,
    });
  }

  FoodsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? servingLabel,
    Value<int>? kcal,
    Value<int>? proteinTenths,
    Value<int>? carbsTenths,
    Value<int>? fatTenths,
    Value<DateTime>? createdAt,
    Value<String?>? barcode,
    Value<int?>? fiberTenths,
    Value<int?>? sugarTenths,
    Value<int?>? sodiumMg,
  }) {
    return FoodsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      servingLabel: servingLabel ?? this.servingLabel,
      kcal: kcal ?? this.kcal,
      proteinTenths: proteinTenths ?? this.proteinTenths,
      carbsTenths: carbsTenths ?? this.carbsTenths,
      fatTenths: fatTenths ?? this.fatTenths,
      createdAt: createdAt ?? this.createdAt,
      barcode: barcode ?? this.barcode,
      fiberTenths: fiberTenths ?? this.fiberTenths,
      sugarTenths: sugarTenths ?? this.sugarTenths,
      sodiumMg: sodiumMg ?? this.sodiumMg,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (servingLabel.present) {
      map['serving_label'] = Variable<String>(servingLabel.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<int>(kcal.value);
    }
    if (proteinTenths.present) {
      map['protein_tenths'] = Variable<int>(proteinTenths.value);
    }
    if (carbsTenths.present) {
      map['carbs_tenths'] = Variable<int>(carbsTenths.value);
    }
    if (fatTenths.present) {
      map['fat_tenths'] = Variable<int>(fatTenths.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (fiberTenths.present) {
      map['fiber_tenths'] = Variable<int>(fiberTenths.value);
    }
    if (sugarTenths.present) {
      map['sugar_tenths'] = Variable<int>(sugarTenths.value);
    }
    if (sodiumMg.present) {
      map['sodium_mg'] = Variable<int>(sodiumMg.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('kcal: $kcal, ')
          ..write('proteinTenths: $proteinTenths, ')
          ..write('carbsTenths: $carbsTenths, ')
          ..write('fatTenths: $fatTenths, ')
          ..write('createdAt: $createdAt, ')
          ..write('barcode: $barcode, ')
          ..write('fiberTenths: $fiberTenths, ')
          ..write('sugarTenths: $sugarTenths, ')
          ..write('sodiumMg: $sodiumMg')
          ..write(')'))
        .toString();
  }
}

class $FoodLogsTable extends FoodLogs
    with TableInfo<$FoodLogsTable, FoodLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Meal, String> meal =
      GeneratedColumn<String>(
        'meal',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Meal>($FoodLogsTable.$convertermeal);
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES foods (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _servingLabelMeta = const VerificationMeta(
    'servingLabel',
  );
  @override
  late final GeneratedColumn<String> servingLabel = GeneratedColumn<String>(
    'serving_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _servingsHundredthsMeta =
      const VerificationMeta('servingsHundredths');
  @override
  late final GeneratedColumn<int> servingsHundredths = GeneratedColumn<int>(
    'servings_hundredths',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<int> kcal = GeneratedColumn<int>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinTenthsMeta = const VerificationMeta(
    'proteinTenths',
  );
  @override
  late final GeneratedColumn<int> proteinTenths = GeneratedColumn<int>(
    'protein_tenths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _carbsTenthsMeta = const VerificationMeta(
    'carbsTenths',
  );
  @override
  late final GeneratedColumn<int> carbsTenths = GeneratedColumn<int>(
    'carbs_tenths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fatTenthsMeta = const VerificationMeta(
    'fatTenths',
  );
  @override
  late final GeneratedColumn<int> fatTenths = GeneratedColumn<int>(
    'fat_tenths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fiberTenthsMeta = const VerificationMeta(
    'fiberTenths',
  );
  @override
  late final GeneratedColumn<int> fiberTenths = GeneratedColumn<int>(
    'fiber_tenths',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sugarTenthsMeta = const VerificationMeta(
    'sugarTenths',
  );
  @override
  late final GeneratedColumn<int> sugarTenths = GeneratedColumn<int>(
    'sugar_tenths',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sodiumMgMeta = const VerificationMeta(
    'sodiumMg',
  );
  @override
  late final GeneratedColumn<int> sodiumMg = GeneratedColumn<int>(
    'sodium_mg',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    day,
    meal,
    loggedAt,
    foodId,
    name,
    servingLabel,
    servingsHundredths,
    kcal,
    proteinTenths,
    carbsTenths,
    fatTenths,
    fiberTenths,
    sugarTenths,
    sodiumMg,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('serving_label')) {
      context.handle(
        _servingLabelMeta,
        servingLabel.isAcceptableOrUnknown(
          data['serving_label']!,
          _servingLabelMeta,
        ),
      );
    }
    if (data.containsKey('servings_hundredths')) {
      context.handle(
        _servingsHundredthsMeta,
        servingsHundredths.isAcceptableOrUnknown(
          data['servings_hundredths']!,
          _servingsHundredthsMeta,
        ),
      );
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('protein_tenths')) {
      context.handle(
        _proteinTenthsMeta,
        proteinTenths.isAcceptableOrUnknown(
          data['protein_tenths']!,
          _proteinTenthsMeta,
        ),
      );
    }
    if (data.containsKey('carbs_tenths')) {
      context.handle(
        _carbsTenthsMeta,
        carbsTenths.isAcceptableOrUnknown(
          data['carbs_tenths']!,
          _carbsTenthsMeta,
        ),
      );
    }
    if (data.containsKey('fat_tenths')) {
      context.handle(
        _fatTenthsMeta,
        fatTenths.isAcceptableOrUnknown(data['fat_tenths']!, _fatTenthsMeta),
      );
    }
    if (data.containsKey('fiber_tenths')) {
      context.handle(
        _fiberTenthsMeta,
        fiberTenths.isAcceptableOrUnknown(
          data['fiber_tenths']!,
          _fiberTenthsMeta,
        ),
      );
    }
    if (data.containsKey('sugar_tenths')) {
      context.handle(
        _sugarTenthsMeta,
        sugarTenths.isAcceptableOrUnknown(
          data['sugar_tenths']!,
          _sugarTenthsMeta,
        ),
      );
    }
    if (data.containsKey('sodium_mg')) {
      context.handle(
        _sodiumMgMeta,
        sodiumMg.isAcceptableOrUnknown(data['sodium_mg']!, _sodiumMgMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      meal: $FoodLogsTable.$convertermeal.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meal'],
        )!,
      ),
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}food_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      servingLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serving_label'],
      ),
      servingsHundredths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings_hundredths'],
      ),
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kcal'],
      )!,
      proteinTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}protein_tenths'],
      )!,
      carbsTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carbs_tenths'],
      )!,
      fatTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fat_tenths'],
      )!,
      fiberTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fiber_tenths'],
      ),
      sugarTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sugar_tenths'],
      ),
      sodiumMg: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sodium_mg'],
      ),
    );
  }

  @override
  $FoodLogsTable createAlias(String alias) {
    return $FoodLogsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Meal, String, String> $convertermeal =
      const EnumNameConverter<Meal>(Meal.values);
}

class FoodLogRow extends DataClass implements Insertable<FoodLogRow> {
  final int id;

  /// A `dayKey` — the day it counts towards.
  final String day;
  final Meal meal;
  final DateTime loggedAt;

  /// The saved food it came from; null for a quick add or a deleted food.
  final int? foodId;
  final String name;
  final String? servingLabel;

  /// How many servings, in hundredths: `150` = 1.5. Null for a quick add.
  final int? servingsHundredths;

  /// Totals for this log, not per serving.
  final int kcal;
  final int proteinTenths;
  final int carbsTenths;
  final int fatTenths;

  /// Fibre and sugar in tenths of a gram, salt as sodium in mg; null when
  /// not known. Schema v28.
  final int? fiberTenths;
  final int? sugarTenths;
  final int? sodiumMg;
  const FoodLogRow({
    required this.id,
    required this.day,
    required this.meal,
    required this.loggedAt,
    this.foodId,
    required this.name,
    this.servingLabel,
    this.servingsHundredths,
    required this.kcal,
    required this.proteinTenths,
    required this.carbsTenths,
    required this.fatTenths,
    this.fiberTenths,
    this.sugarTenths,
    this.sodiumMg,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['day'] = Variable<String>(day);
    {
      map['meal'] = Variable<String>($FoodLogsTable.$convertermeal.toSql(meal));
    }
    map['logged_at'] = Variable<DateTime>(loggedAt);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<int>(foodId);
    }
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || servingLabel != null) {
      map['serving_label'] = Variable<String>(servingLabel);
    }
    if (!nullToAbsent || servingsHundredths != null) {
      map['servings_hundredths'] = Variable<int>(servingsHundredths);
    }
    map['kcal'] = Variable<int>(kcal);
    map['protein_tenths'] = Variable<int>(proteinTenths);
    map['carbs_tenths'] = Variable<int>(carbsTenths);
    map['fat_tenths'] = Variable<int>(fatTenths);
    if (!nullToAbsent || fiberTenths != null) {
      map['fiber_tenths'] = Variable<int>(fiberTenths);
    }
    if (!nullToAbsent || sugarTenths != null) {
      map['sugar_tenths'] = Variable<int>(sugarTenths);
    }
    if (!nullToAbsent || sodiumMg != null) {
      map['sodium_mg'] = Variable<int>(sodiumMg);
    }
    return map;
  }

  FoodLogsCompanion toCompanion(bool nullToAbsent) {
    return FoodLogsCompanion(
      id: Value(id),
      day: Value(day),
      meal: Value(meal),
      loggedAt: Value(loggedAt),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      name: Value(name),
      servingLabel: servingLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(servingLabel),
      servingsHundredths: servingsHundredths == null && nullToAbsent
          ? const Value.absent()
          : Value(servingsHundredths),
      kcal: Value(kcal),
      proteinTenths: Value(proteinTenths),
      carbsTenths: Value(carbsTenths),
      fatTenths: Value(fatTenths),
      fiberTenths: fiberTenths == null && nullToAbsent
          ? const Value.absent()
          : Value(fiberTenths),
      sugarTenths: sugarTenths == null && nullToAbsent
          ? const Value.absent()
          : Value(sugarTenths),
      sodiumMg: sodiumMg == null && nullToAbsent
          ? const Value.absent()
          : Value(sodiumMg),
    );
  }

  factory FoodLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodLogRow(
      id: serializer.fromJson<int>(json['id']),
      day: serializer.fromJson<String>(json['day']),
      meal: $FoodLogsTable.$convertermeal.fromJson(
        serializer.fromJson<String>(json['meal']),
      ),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
      foodId: serializer.fromJson<int?>(json['foodId']),
      name: serializer.fromJson<String>(json['name']),
      servingLabel: serializer.fromJson<String?>(json['servingLabel']),
      servingsHundredths: serializer.fromJson<int?>(json['servingsHundredths']),
      kcal: serializer.fromJson<int>(json['kcal']),
      proteinTenths: serializer.fromJson<int>(json['proteinTenths']),
      carbsTenths: serializer.fromJson<int>(json['carbsTenths']),
      fatTenths: serializer.fromJson<int>(json['fatTenths']),
      fiberTenths: serializer.fromJson<int?>(json['fiberTenths']),
      sugarTenths: serializer.fromJson<int?>(json['sugarTenths']),
      sodiumMg: serializer.fromJson<int?>(json['sodiumMg']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'day': serializer.toJson<String>(day),
      'meal': serializer.toJson<String>(
        $FoodLogsTable.$convertermeal.toJson(meal),
      ),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
      'foodId': serializer.toJson<int?>(foodId),
      'name': serializer.toJson<String>(name),
      'servingLabel': serializer.toJson<String?>(servingLabel),
      'servingsHundredths': serializer.toJson<int?>(servingsHundredths),
      'kcal': serializer.toJson<int>(kcal),
      'proteinTenths': serializer.toJson<int>(proteinTenths),
      'carbsTenths': serializer.toJson<int>(carbsTenths),
      'fatTenths': serializer.toJson<int>(fatTenths),
      'fiberTenths': serializer.toJson<int?>(fiberTenths),
      'sugarTenths': serializer.toJson<int?>(sugarTenths),
      'sodiumMg': serializer.toJson<int?>(sodiumMg),
    };
  }

  FoodLogRow copyWith({
    int? id,
    String? day,
    Meal? meal,
    DateTime? loggedAt,
    Value<int?> foodId = const Value.absent(),
    String? name,
    Value<String?> servingLabel = const Value.absent(),
    Value<int?> servingsHundredths = const Value.absent(),
    int? kcal,
    int? proteinTenths,
    int? carbsTenths,
    int? fatTenths,
    Value<int?> fiberTenths = const Value.absent(),
    Value<int?> sugarTenths = const Value.absent(),
    Value<int?> sodiumMg = const Value.absent(),
  }) => FoodLogRow(
    id: id ?? this.id,
    day: day ?? this.day,
    meal: meal ?? this.meal,
    loggedAt: loggedAt ?? this.loggedAt,
    foodId: foodId.present ? foodId.value : this.foodId,
    name: name ?? this.name,
    servingLabel: servingLabel.present ? servingLabel.value : this.servingLabel,
    servingsHundredths: servingsHundredths.present
        ? servingsHundredths.value
        : this.servingsHundredths,
    kcal: kcal ?? this.kcal,
    proteinTenths: proteinTenths ?? this.proteinTenths,
    carbsTenths: carbsTenths ?? this.carbsTenths,
    fatTenths: fatTenths ?? this.fatTenths,
    fiberTenths: fiberTenths.present ? fiberTenths.value : this.fiberTenths,
    sugarTenths: sugarTenths.present ? sugarTenths.value : this.sugarTenths,
    sodiumMg: sodiumMg.present ? sodiumMg.value : this.sodiumMg,
  );
  FoodLogRow copyWithCompanion(FoodLogsCompanion data) {
    return FoodLogRow(
      id: data.id.present ? data.id.value : this.id,
      day: data.day.present ? data.day.value : this.day,
      meal: data.meal.present ? data.meal.value : this.meal,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      name: data.name.present ? data.name.value : this.name,
      servingLabel: data.servingLabel.present
          ? data.servingLabel.value
          : this.servingLabel,
      servingsHundredths: data.servingsHundredths.present
          ? data.servingsHundredths.value
          : this.servingsHundredths,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinTenths: data.proteinTenths.present
          ? data.proteinTenths.value
          : this.proteinTenths,
      carbsTenths: data.carbsTenths.present
          ? data.carbsTenths.value
          : this.carbsTenths,
      fatTenths: data.fatTenths.present ? data.fatTenths.value : this.fatTenths,
      fiberTenths: data.fiberTenths.present
          ? data.fiberTenths.value
          : this.fiberTenths,
      sugarTenths: data.sugarTenths.present
          ? data.sugarTenths.value
          : this.sugarTenths,
      sodiumMg: data.sodiumMg.present ? data.sodiumMg.value : this.sodiumMg,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodLogRow(')
          ..write('id: $id, ')
          ..write('day: $day, ')
          ..write('meal: $meal, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('foodId: $foodId, ')
          ..write('name: $name, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('servingsHundredths: $servingsHundredths, ')
          ..write('kcal: $kcal, ')
          ..write('proteinTenths: $proteinTenths, ')
          ..write('carbsTenths: $carbsTenths, ')
          ..write('fatTenths: $fatTenths, ')
          ..write('fiberTenths: $fiberTenths, ')
          ..write('sugarTenths: $sugarTenths, ')
          ..write('sodiumMg: $sodiumMg')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    day,
    meal,
    loggedAt,
    foodId,
    name,
    servingLabel,
    servingsHundredths,
    kcal,
    proteinTenths,
    carbsTenths,
    fatTenths,
    fiberTenths,
    sugarTenths,
    sodiumMg,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodLogRow &&
          other.id == this.id &&
          other.day == this.day &&
          other.meal == this.meal &&
          other.loggedAt == this.loggedAt &&
          other.foodId == this.foodId &&
          other.name == this.name &&
          other.servingLabel == this.servingLabel &&
          other.servingsHundredths == this.servingsHundredths &&
          other.kcal == this.kcal &&
          other.proteinTenths == this.proteinTenths &&
          other.carbsTenths == this.carbsTenths &&
          other.fatTenths == this.fatTenths &&
          other.fiberTenths == this.fiberTenths &&
          other.sugarTenths == this.sugarTenths &&
          other.sodiumMg == this.sodiumMg);
}

class FoodLogsCompanion extends UpdateCompanion<FoodLogRow> {
  final Value<int> id;
  final Value<String> day;
  final Value<Meal> meal;
  final Value<DateTime> loggedAt;
  final Value<int?> foodId;
  final Value<String> name;
  final Value<String?> servingLabel;
  final Value<int?> servingsHundredths;
  final Value<int> kcal;
  final Value<int> proteinTenths;
  final Value<int> carbsTenths;
  final Value<int> fatTenths;
  final Value<int?> fiberTenths;
  final Value<int?> sugarTenths;
  final Value<int?> sodiumMg;
  const FoodLogsCompanion({
    this.id = const Value.absent(),
    this.day = const Value.absent(),
    this.meal = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.foodId = const Value.absent(),
    this.name = const Value.absent(),
    this.servingLabel = const Value.absent(),
    this.servingsHundredths = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinTenths = const Value.absent(),
    this.carbsTenths = const Value.absent(),
    this.fatTenths = const Value.absent(),
    this.fiberTenths = const Value.absent(),
    this.sugarTenths = const Value.absent(),
    this.sodiumMg = const Value.absent(),
  });
  FoodLogsCompanion.insert({
    this.id = const Value.absent(),
    required String day,
    required Meal meal,
    required DateTime loggedAt,
    this.foodId = const Value.absent(),
    required String name,
    this.servingLabel = const Value.absent(),
    this.servingsHundredths = const Value.absent(),
    required int kcal,
    this.proteinTenths = const Value.absent(),
    this.carbsTenths = const Value.absent(),
    this.fatTenths = const Value.absent(),
    this.fiberTenths = const Value.absent(),
    this.sugarTenths = const Value.absent(),
    this.sodiumMg = const Value.absent(),
  }) : day = Value(day),
       meal = Value(meal),
       loggedAt = Value(loggedAt),
       name = Value(name),
       kcal = Value(kcal);
  static Insertable<FoodLogRow> custom({
    Expression<int>? id,
    Expression<String>? day,
    Expression<String>? meal,
    Expression<DateTime>? loggedAt,
    Expression<int>? foodId,
    Expression<String>? name,
    Expression<String>? servingLabel,
    Expression<int>? servingsHundredths,
    Expression<int>? kcal,
    Expression<int>? proteinTenths,
    Expression<int>? carbsTenths,
    Expression<int>? fatTenths,
    Expression<int>? fiberTenths,
    Expression<int>? sugarTenths,
    Expression<int>? sodiumMg,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (day != null) 'day': day,
      if (meal != null) 'meal': meal,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (foodId != null) 'food_id': foodId,
      if (name != null) 'name': name,
      if (servingLabel != null) 'serving_label': servingLabel,
      if (servingsHundredths != null) 'servings_hundredths': servingsHundredths,
      if (kcal != null) 'kcal': kcal,
      if (proteinTenths != null) 'protein_tenths': proteinTenths,
      if (carbsTenths != null) 'carbs_tenths': carbsTenths,
      if (fatTenths != null) 'fat_tenths': fatTenths,
      if (fiberTenths != null) 'fiber_tenths': fiberTenths,
      if (sugarTenths != null) 'sugar_tenths': sugarTenths,
      if (sodiumMg != null) 'sodium_mg': sodiumMg,
    });
  }

  FoodLogsCompanion copyWith({
    Value<int>? id,
    Value<String>? day,
    Value<Meal>? meal,
    Value<DateTime>? loggedAt,
    Value<int?>? foodId,
    Value<String>? name,
    Value<String?>? servingLabel,
    Value<int?>? servingsHundredths,
    Value<int>? kcal,
    Value<int>? proteinTenths,
    Value<int>? carbsTenths,
    Value<int>? fatTenths,
    Value<int?>? fiberTenths,
    Value<int?>? sugarTenths,
    Value<int?>? sodiumMg,
  }) {
    return FoodLogsCompanion(
      id: id ?? this.id,
      day: day ?? this.day,
      meal: meal ?? this.meal,
      loggedAt: loggedAt ?? this.loggedAt,
      foodId: foodId ?? this.foodId,
      name: name ?? this.name,
      servingLabel: servingLabel ?? this.servingLabel,
      servingsHundredths: servingsHundredths ?? this.servingsHundredths,
      kcal: kcal ?? this.kcal,
      proteinTenths: proteinTenths ?? this.proteinTenths,
      carbsTenths: carbsTenths ?? this.carbsTenths,
      fatTenths: fatTenths ?? this.fatTenths,
      fiberTenths: fiberTenths ?? this.fiberTenths,
      sugarTenths: sugarTenths ?? this.sugarTenths,
      sodiumMg: sodiumMg ?? this.sodiumMg,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (meal.present) {
      map['meal'] = Variable<String>(
        $FoodLogsTable.$convertermeal.toSql(meal.value),
      );
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (servingLabel.present) {
      map['serving_label'] = Variable<String>(servingLabel.value);
    }
    if (servingsHundredths.present) {
      map['servings_hundredths'] = Variable<int>(servingsHundredths.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<int>(kcal.value);
    }
    if (proteinTenths.present) {
      map['protein_tenths'] = Variable<int>(proteinTenths.value);
    }
    if (carbsTenths.present) {
      map['carbs_tenths'] = Variable<int>(carbsTenths.value);
    }
    if (fatTenths.present) {
      map['fat_tenths'] = Variable<int>(fatTenths.value);
    }
    if (fiberTenths.present) {
      map['fiber_tenths'] = Variable<int>(fiberTenths.value);
    }
    if (sugarTenths.present) {
      map['sugar_tenths'] = Variable<int>(sugarTenths.value);
    }
    if (sodiumMg.present) {
      map['sodium_mg'] = Variable<int>(sodiumMg.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodLogsCompanion(')
          ..write('id: $id, ')
          ..write('day: $day, ')
          ..write('meal: $meal, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('foodId: $foodId, ')
          ..write('name: $name, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('servingsHundredths: $servingsHundredths, ')
          ..write('kcal: $kcal, ')
          ..write('proteinTenths: $proteinTenths, ')
          ..write('carbsTenths: $carbsTenths, ')
          ..write('fatTenths: $fatTenths, ')
          ..write('fiberTenths: $fiberTenths, ')
          ..write('sugarTenths: $sugarTenths, ')
          ..write('sodiumMg: $sodiumMg')
          ..write(')'))
        .toString();
  }
}

class $PlacesTable extends Places with TableInfo<$PlacesTable, PlaceRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _equipmentMeta = const VerificationMeta(
    'equipment',
  );
  @override
  late final GeneratedColumn<String> equipment = GeneratedColumn<String>(
    'equipment',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _weightsMeta = const VerificationMeta(
    'weights',
  );
  @override
  late final GeneratedColumn<String> weights = GeneratedColumn<String>(
    'weights',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortMeta = const VerificationMeta('sort');
  @override
  late final GeneratedColumn<int> sort = GeneratedColumn<int>(
    'sort',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, equipment, weights, sort];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'places';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaceRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('equipment')) {
      context.handle(
        _equipmentMeta,
        equipment.isAcceptableOrUnknown(data['equipment']!, _equipmentMeta),
      );
    }
    if (data.containsKey('weights')) {
      context.handle(
        _weightsMeta,
        weights.isAcceptableOrUnknown(data['weights']!, _weightsMeta),
      );
    }
    if (data.containsKey('sort')) {
      context.handle(
        _sortMeta,
        sort.isAcceptableOrUnknown(data['sort']!, _sortMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaceRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaceRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      equipment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipment'],
      )!,
      weights: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weights'],
      ),
      sort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort'],
      )!,
    );
  }

  @override
  $PlacesTable createAlias(String alias) {
    return $PlacesTable(attachedDatabase, alias);
  }
}

class PlaceRow extends DataClass implements Insertable<PlaceRow> {
  final int id;
  final String name;

  /// [Equipment] names, comma-separated: `dumbbell,band`.
  final String equipment;

  /// The exact weights owned here, in grams, per loadable [Equipment]:
  /// `dumbbell:4000,8000;kettlebell:12000`. Equipment not listed (or a null
  /// column) has no limit — a full rack. See `parseWeights`. Schema v10.
  final String? weights;
  final int sort;
  const PlaceRow({
    required this.id,
    required this.name,
    required this.equipment,
    this.weights,
    required this.sort,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['equipment'] = Variable<String>(equipment);
    if (!nullToAbsent || weights != null) {
      map['weights'] = Variable<String>(weights);
    }
    map['sort'] = Variable<int>(sort);
    return map;
  }

  PlacesCompanion toCompanion(bool nullToAbsent) {
    return PlacesCompanion(
      id: Value(id),
      name: Value(name),
      equipment: Value(equipment),
      weights: weights == null && nullToAbsent
          ? const Value.absent()
          : Value(weights),
      sort: Value(sort),
    );
  }

  factory PlaceRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaceRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      equipment: serializer.fromJson<String>(json['equipment']),
      weights: serializer.fromJson<String?>(json['weights']),
      sort: serializer.fromJson<int>(json['sort']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'equipment': serializer.toJson<String>(equipment),
      'weights': serializer.toJson<String?>(weights),
      'sort': serializer.toJson<int>(sort),
    };
  }

  PlaceRow copyWith({
    int? id,
    String? name,
    String? equipment,
    Value<String?> weights = const Value.absent(),
    int? sort,
  }) => PlaceRow(
    id: id ?? this.id,
    name: name ?? this.name,
    equipment: equipment ?? this.equipment,
    weights: weights.present ? weights.value : this.weights,
    sort: sort ?? this.sort,
  );
  PlaceRow copyWithCompanion(PlacesCompanion data) {
    return PlaceRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      equipment: data.equipment.present ? data.equipment.value : this.equipment,
      weights: data.weights.present ? data.weights.value : this.weights,
      sort: data.sort.present ? data.sort.value : this.sort,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaceRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('equipment: $equipment, ')
          ..write('weights: $weights, ')
          ..write('sort: $sort')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, equipment, weights, sort);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaceRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.equipment == this.equipment &&
          other.weights == this.weights &&
          other.sort == this.sort);
}

class PlacesCompanion extends UpdateCompanion<PlaceRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> equipment;
  final Value<String?> weights;
  final Value<int> sort;
  const PlacesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.equipment = const Value.absent(),
    this.weights = const Value.absent(),
    this.sort = const Value.absent(),
  });
  PlacesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.equipment = const Value.absent(),
    this.weights = const Value.absent(),
    this.sort = const Value.absent(),
  }) : name = Value(name);
  static Insertable<PlaceRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? equipment,
    Expression<String>? weights,
    Expression<int>? sort,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (equipment != null) 'equipment': equipment,
      if (weights != null) 'weights': weights,
      if (sort != null) 'sort': sort,
    });
  }

  PlacesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? equipment,
    Value<String?>? weights,
    Value<int>? sort,
  }) {
    return PlacesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      equipment: equipment ?? this.equipment,
      weights: weights ?? this.weights,
      sort: sort ?? this.sort,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (equipment.present) {
      map['equipment'] = Variable<String>(equipment.value);
    }
    if (weights.present) {
      map['weights'] = Variable<String>(weights.value);
    }
    if (sort.present) {
      map['sort'] = Variable<int>(sort.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlacesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('equipment: $equipment, ')
          ..write('weights: $weights, ')
          ..write('sort: $sort')
          ..write(')'))
        .toString();
  }
}

class $SleepLogsTable extends SleepLogs
    with TableInfo<$SleepLogsTable, SleepLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sleptAtMeta = const VerificationMeta(
    'sleptAt',
  );
  @override
  late final GeneratedColumn<DateTime> sleptAt = GeneratedColumn<DateTime>(
    'slept_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wokeAtMeta = const VerificationMeta('wokeAt');
  @override
  late final GeneratedColumn<DateTime> wokeAt = GeneratedColumn<DateTime>(
    'woke_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qualityMeta = const VerificationMeta(
    'quality',
  );
  @override
  late final GeneratedColumn<int> quality = GeneratedColumn<int>(
    'quality',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoMeta = const VerificationMeta('auto');
  @override
  late final GeneratedColumn<bool> auto = GeneratedColumn<bool>(
    'auto',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, sleptAt, wokeAt, quality, auto];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slept_at')) {
      context.handle(
        _sleptAtMeta,
        sleptAt.isAcceptableOrUnknown(data['slept_at']!, _sleptAtMeta),
      );
    } else if (isInserting) {
      context.missing(_sleptAtMeta);
    }
    if (data.containsKey('woke_at')) {
      context.handle(
        _wokeAtMeta,
        wokeAt.isAcceptableOrUnknown(data['woke_at']!, _wokeAtMeta),
      );
    } else if (isInserting) {
      context.missing(_wokeAtMeta);
    }
    if (data.containsKey('quality')) {
      context.handle(
        _qualityMeta,
        quality.isAcceptableOrUnknown(data['quality']!, _qualityMeta),
      );
    }
    if (data.containsKey('auto')) {
      context.handle(
        _autoMeta,
        auto.isAcceptableOrUnknown(data['auto']!, _autoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sleptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}slept_at'],
      )!,
      wokeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}woke_at'],
      )!,
      quality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quality'],
      ),
      auto: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto'],
      )!,
    );
  }

  @override
  $SleepLogsTable createAlias(String alias) {
    return $SleepLogsTable(attachedDatabase, alias);
  }
}

class SleepLogRow extends DataClass implements Insertable<SleepLogRow> {
  final int id;
  final DateTime sleptAt;
  final DateTime wokeAt;

  /// 1 (poor) – 5 (great). Optional.
  final int? quality;

  /// Logged by itself, from the phone left dark overnight. Schema v24.
  final bool auto;
  const SleepLogRow({
    required this.id,
    required this.sleptAt,
    required this.wokeAt,
    this.quality,
    required this.auto,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slept_at'] = Variable<DateTime>(sleptAt);
    map['woke_at'] = Variable<DateTime>(wokeAt);
    if (!nullToAbsent || quality != null) {
      map['quality'] = Variable<int>(quality);
    }
    map['auto'] = Variable<bool>(auto);
    return map;
  }

  SleepLogsCompanion toCompanion(bool nullToAbsent) {
    return SleepLogsCompanion(
      id: Value(id),
      sleptAt: Value(sleptAt),
      wokeAt: Value(wokeAt),
      quality: quality == null && nullToAbsent
          ? const Value.absent()
          : Value(quality),
      auto: Value(auto),
    );
  }

  factory SleepLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepLogRow(
      id: serializer.fromJson<int>(json['id']),
      sleptAt: serializer.fromJson<DateTime>(json['sleptAt']),
      wokeAt: serializer.fromJson<DateTime>(json['wokeAt']),
      quality: serializer.fromJson<int?>(json['quality']),
      auto: serializer.fromJson<bool>(json['auto']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sleptAt': serializer.toJson<DateTime>(sleptAt),
      'wokeAt': serializer.toJson<DateTime>(wokeAt),
      'quality': serializer.toJson<int?>(quality),
      'auto': serializer.toJson<bool>(auto),
    };
  }

  SleepLogRow copyWith({
    int? id,
    DateTime? sleptAt,
    DateTime? wokeAt,
    Value<int?> quality = const Value.absent(),
    bool? auto,
  }) => SleepLogRow(
    id: id ?? this.id,
    sleptAt: sleptAt ?? this.sleptAt,
    wokeAt: wokeAt ?? this.wokeAt,
    quality: quality.present ? quality.value : this.quality,
    auto: auto ?? this.auto,
  );
  SleepLogRow copyWithCompanion(SleepLogsCompanion data) {
    return SleepLogRow(
      id: data.id.present ? data.id.value : this.id,
      sleptAt: data.sleptAt.present ? data.sleptAt.value : this.sleptAt,
      wokeAt: data.wokeAt.present ? data.wokeAt.value : this.wokeAt,
      quality: data.quality.present ? data.quality.value : this.quality,
      auto: data.auto.present ? data.auto.value : this.auto,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepLogRow(')
          ..write('id: $id, ')
          ..write('sleptAt: $sleptAt, ')
          ..write('wokeAt: $wokeAt, ')
          ..write('quality: $quality, ')
          ..write('auto: $auto')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, sleptAt, wokeAt, quality, auto);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepLogRow &&
          other.id == this.id &&
          other.sleptAt == this.sleptAt &&
          other.wokeAt == this.wokeAt &&
          other.quality == this.quality &&
          other.auto == this.auto);
}

class SleepLogsCompanion extends UpdateCompanion<SleepLogRow> {
  final Value<int> id;
  final Value<DateTime> sleptAt;
  final Value<DateTime> wokeAt;
  final Value<int?> quality;
  final Value<bool> auto;
  const SleepLogsCompanion({
    this.id = const Value.absent(),
    this.sleptAt = const Value.absent(),
    this.wokeAt = const Value.absent(),
    this.quality = const Value.absent(),
    this.auto = const Value.absent(),
  });
  SleepLogsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime sleptAt,
    required DateTime wokeAt,
    this.quality = const Value.absent(),
    this.auto = const Value.absent(),
  }) : sleptAt = Value(sleptAt),
       wokeAt = Value(wokeAt);
  static Insertable<SleepLogRow> custom({
    Expression<int>? id,
    Expression<DateTime>? sleptAt,
    Expression<DateTime>? wokeAt,
    Expression<int>? quality,
    Expression<bool>? auto,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sleptAt != null) 'slept_at': sleptAt,
      if (wokeAt != null) 'woke_at': wokeAt,
      if (quality != null) 'quality': quality,
      if (auto != null) 'auto': auto,
    });
  }

  SleepLogsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? sleptAt,
    Value<DateTime>? wokeAt,
    Value<int?>? quality,
    Value<bool>? auto,
  }) {
    return SleepLogsCompanion(
      id: id ?? this.id,
      sleptAt: sleptAt ?? this.sleptAt,
      wokeAt: wokeAt ?? this.wokeAt,
      quality: quality ?? this.quality,
      auto: auto ?? this.auto,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sleptAt.present) {
      map['slept_at'] = Variable<DateTime>(sleptAt.value);
    }
    if (wokeAt.present) {
      map['woke_at'] = Variable<DateTime>(wokeAt.value);
    }
    if (quality.present) {
      map['quality'] = Variable<int>(quality.value);
    }
    if (auto.present) {
      map['auto'] = Variable<bool>(auto.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepLogsCompanion(')
          ..write('id: $id, ')
          ..write('sleptAt: $sleptAt, ')
          ..write('wokeAt: $wokeAt, ')
          ..write('quality: $quality, ')
          ..write('auto: $auto')
          ..write(')'))
        .toString();
  }
}

class $CycleStartsTable extends CycleStarts
    with TableInfo<$CycleStartsTable, CycleStartRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CycleStartsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 10,
      maxTextLength: 10,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [day];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cycle_starts';
  @override
  VerificationContext validateIntegrity(
    Insertable<CycleStartRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {day};
  @override
  CycleStartRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CycleStartRow(
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
    );
  }

  @override
  $CycleStartsTable createAlias(String alias) {
    return $CycleStartsTable(attachedDatabase, alias);
  }
}

class CycleStartRow extends DataClass implements Insertable<CycleStartRow> {
  /// A `dayKey` — `2026-11-06`.
  final String day;
  const CycleStartRow({required this.day});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['day'] = Variable<String>(day);
    return map;
  }

  CycleStartsCompanion toCompanion(bool nullToAbsent) {
    return CycleStartsCompanion(day: Value(day));
  }

  factory CycleStartRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CycleStartRow(day: serializer.fromJson<String>(json['day']));
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'day': serializer.toJson<String>(day)};
  }

  CycleStartRow copyWith({String? day}) => CycleStartRow(day: day ?? this.day);
  CycleStartRow copyWithCompanion(CycleStartsCompanion data) {
    return CycleStartRow(day: data.day.present ? data.day.value : this.day);
  }

  @override
  String toString() {
    return (StringBuffer('CycleStartRow(')
          ..write('day: $day')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => day.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CycleStartRow && other.day == this.day);
}

class CycleStartsCompanion extends UpdateCompanion<CycleStartRow> {
  final Value<String> day;
  final Value<int> rowid;
  const CycleStartsCompanion({
    this.day = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CycleStartsCompanion.insert({
    required String day,
    this.rowid = const Value.absent(),
  }) : day = Value(day);
  static Insertable<CycleStartRow> custom({
    Expression<String>? day,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (day != null) 'day': day,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CycleStartsCompanion copyWith({Value<String>? day, Value<int>? rowid}) {
    return CycleStartsCompanion(
      day: day ?? this.day,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CycleStartsCompanion(')
          ..write('day: $day, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgressPhotosTable extends ProgressPhotos
    with TableInfo<$ProgressPhotosTable, ProgressPhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgressPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _poseMeta = const VerificationMeta('pose');
  @override
  late final GeneratedColumn<String> pose = GeneratedColumn<String>(
    'pose',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, takenAt, path, pose];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'progress_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgressPhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('pose')) {
      context.handle(
        _poseMeta,
        pose.isAcceptableOrUnknown(data['pose']!, _poseMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProgressPhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressPhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      pose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pose'],
      ),
    );
  }

  @override
  $ProgressPhotosTable createAlias(String alias) {
    return $ProgressPhotosTable(attachedDatabase, alias);
  }
}

class ProgressPhotoRow extends DataClass
    implements Insertable<ProgressPhotoRow> {
  final int id;
  final DateTime takenAt;
  final String path;

  /// 'front', 'side' or 'back' — photos are compared pose with pose.
  /// Null: not said. Schema v21.
  final String? pose;
  const ProgressPhotoRow({
    required this.id,
    required this.takenAt,
    required this.path,
    this.pose,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['path'] = Variable<String>(path);
    if (!nullToAbsent || pose != null) {
      map['pose'] = Variable<String>(pose);
    }
    return map;
  }

  ProgressPhotosCompanion toCompanion(bool nullToAbsent) {
    return ProgressPhotosCompanion(
      id: Value(id),
      takenAt: Value(takenAt),
      path: Value(path),
      pose: pose == null && nullToAbsent ? const Value.absent() : Value(pose),
    );
  }

  factory ProgressPhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressPhotoRow(
      id: serializer.fromJson<int>(json['id']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      path: serializer.fromJson<String>(json['path']),
      pose: serializer.fromJson<String?>(json['pose']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'path': serializer.toJson<String>(path),
      'pose': serializer.toJson<String?>(pose),
    };
  }

  ProgressPhotoRow copyWith({
    int? id,
    DateTime? takenAt,
    String? path,
    Value<String?> pose = const Value.absent(),
  }) => ProgressPhotoRow(
    id: id ?? this.id,
    takenAt: takenAt ?? this.takenAt,
    path: path ?? this.path,
    pose: pose.present ? pose.value : this.pose,
  );
  ProgressPhotoRow copyWithCompanion(ProgressPhotosCompanion data) {
    return ProgressPhotoRow(
      id: data.id.present ? data.id.value : this.id,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      path: data.path.present ? data.path.value : this.path,
      pose: data.pose.present ? data.pose.value : this.pose,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhotoRow(')
          ..write('id: $id, ')
          ..write('takenAt: $takenAt, ')
          ..write('path: $path, ')
          ..write('pose: $pose')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, takenAt, path, pose);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressPhotoRow &&
          other.id == this.id &&
          other.takenAt == this.takenAt &&
          other.path == this.path &&
          other.pose == this.pose);
}

class ProgressPhotosCompanion extends UpdateCompanion<ProgressPhotoRow> {
  final Value<int> id;
  final Value<DateTime> takenAt;
  final Value<String> path;
  final Value<String?> pose;
  const ProgressPhotosCompanion({
    this.id = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.path = const Value.absent(),
    this.pose = const Value.absent(),
  });
  ProgressPhotosCompanion.insert({
    this.id = const Value.absent(),
    required DateTime takenAt,
    required String path,
    this.pose = const Value.absent(),
  }) : takenAt = Value(takenAt),
       path = Value(path);
  static Insertable<ProgressPhotoRow> custom({
    Expression<int>? id,
    Expression<DateTime>? takenAt,
    Expression<String>? path,
    Expression<String>? pose,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (takenAt != null) 'taken_at': takenAt,
      if (path != null) 'path': path,
      if (pose != null) 'pose': pose,
    });
  }

  ProgressPhotosCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? takenAt,
    Value<String>? path,
    Value<String?>? pose,
  }) {
    return ProgressPhotosCompanion(
      id: id ?? this.id,
      takenAt: takenAt ?? this.takenAt,
      path: path ?? this.path,
      pose: pose ?? this.pose,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (pose.present) {
      map['pose'] = Variable<String>(pose.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhotosCompanion(')
          ..write('id: $id, ')
          ..write('takenAt: $takenAt, ')
          ..write('path: $path, ')
          ..write('pose: $pose')
          ..write(')'))
        .toString();
  }
}

class $BikeRidesTable extends BikeRides
    with TableInfo<$BikeRidesTable, BikeRideRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BikeRidesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _movingSecondsMeta = const VerificationMeta(
    'movingSeconds',
  );
  @override
  late final GeneratedColumn<int> movingSeconds = GeneratedColumn<int>(
    'moving_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revolutionsMeta = const VerificationMeta(
    'revolutions',
  );
  @override
  late final GeneratedColumn<int> revolutions = GeneratedColumn<int>(
    'revolutions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<int> distanceMeters = GeneratedColumn<int>(
    'distance_meters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<int> kcal = GeneratedColumn<int>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _routeMeta = const VerificationMeta('route');
  @override
  late final GeneratedColumn<String> route = GeneratedColumn<String>(
    'route',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoMeta = const VerificationMeta('auto');
  @override
  late final GeneratedColumn<bool> auto = GeneratedColumn<bool>(
    'auto',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _avgHeartRateMeta = const VerificationMeta(
    'avgHeartRate',
  );
  @override
  late final GeneratedColumn<int> avgHeartRate = GeneratedColumn<int>(
    'avg_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _maxHeartRateMeta = const VerificationMeta(
    'maxHeartRate',
  );
  @override
  late final GeneratedColumn<int> maxHeartRate = GeneratedColumn<int>(
    'max_heart_rate',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAt,
    endedAt,
    movingSeconds,
    revolutions,
    distanceMeters,
    kcal,
    route,
    auto,
    avgHeartRate,
    maxHeartRate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bike_rides';
  @override
  VerificationContext validateIntegrity(
    Insertable<BikeRideRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endedAtMeta);
    }
    if (data.containsKey('moving_seconds')) {
      context.handle(
        _movingSecondsMeta,
        movingSeconds.isAcceptableOrUnknown(
          data['moving_seconds']!,
          _movingSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movingSecondsMeta);
    }
    if (data.containsKey('revolutions')) {
      context.handle(
        _revolutionsMeta,
        revolutions.isAcceptableOrUnknown(
          data['revolutions']!,
          _revolutionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_revolutionsMeta);
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distance_meters']!,
          _distanceMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distanceMetersMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('route')) {
      context.handle(
        _routeMeta,
        route.isAcceptableOrUnknown(data['route']!, _routeMeta),
      );
    }
    if (data.containsKey('auto')) {
      context.handle(
        _autoMeta,
        auto.isAcceptableOrUnknown(data['auto']!, _autoMeta),
      );
    }
    if (data.containsKey('avg_heart_rate')) {
      context.handle(
        _avgHeartRateMeta,
        avgHeartRate.isAcceptableOrUnknown(
          data['avg_heart_rate']!,
          _avgHeartRateMeta,
        ),
      );
    }
    if (data.containsKey('max_heart_rate')) {
      context.handle(
        _maxHeartRateMeta,
        maxHeartRate.isAcceptableOrUnknown(
          data['max_heart_rate']!,
          _maxHeartRateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BikeRideRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BikeRideRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      )!,
      movingSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}moving_seconds'],
      )!,
      revolutions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revolutions'],
      )!,
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_meters'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kcal'],
      )!,
      route: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}route'],
      ),
      auto: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto'],
      )!,
      avgHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avg_heart_rate'],
      ),
      maxHeartRate: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_heart_rate'],
      ),
    );
  }

  @override
  $BikeRidesTable createAlias(String alias) {
    return $BikeRidesTable(attachedDatabase, alias);
  }
}

class BikeRideRow extends DataClass implements Insertable<BikeRideRow> {
  final int id;
  final DateTime startedAt;
  final DateTime endedAt;

  /// Time spent pedalling, pauses left out.
  final int movingSeconds;

  /// Pedal turns counted.
  final int revolutions;
  final int distanceMeters;
  final int kcal;

  /// The way the ride went, from GPS: an encoded polyline (see
  /// `core/cycling/route.dart`). Null without GPS, and for rides saved before
  /// schema v25.
  final String? route;

  /// Logged by itself: noticed from the pedalling, or recorded in ExoMaps.
  /// Schema v26.
  final bool auto;

  /// From a Bluetooth heart-rate strap, when one was connected. Schema v28.
  final int? avgHeartRate;
  final int? maxHeartRate;
  const BikeRideRow({
    required this.id,
    required this.startedAt,
    required this.endedAt,
    required this.movingSeconds,
    required this.revolutions,
    required this.distanceMeters,
    required this.kcal,
    this.route,
    required this.auto,
    this.avgHeartRate,
    this.maxHeartRate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['ended_at'] = Variable<DateTime>(endedAt);
    map['moving_seconds'] = Variable<int>(movingSeconds);
    map['revolutions'] = Variable<int>(revolutions);
    map['distance_meters'] = Variable<int>(distanceMeters);
    map['kcal'] = Variable<int>(kcal);
    if (!nullToAbsent || route != null) {
      map['route'] = Variable<String>(route);
    }
    map['auto'] = Variable<bool>(auto);
    if (!nullToAbsent || avgHeartRate != null) {
      map['avg_heart_rate'] = Variable<int>(avgHeartRate);
    }
    if (!nullToAbsent || maxHeartRate != null) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate);
    }
    return map;
  }

  BikeRidesCompanion toCompanion(bool nullToAbsent) {
    return BikeRidesCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      movingSeconds: Value(movingSeconds),
      revolutions: Value(revolutions),
      distanceMeters: Value(distanceMeters),
      kcal: Value(kcal),
      route: route == null && nullToAbsent
          ? const Value.absent()
          : Value(route),
      auto: Value(auto),
      avgHeartRate: avgHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(avgHeartRate),
      maxHeartRate: maxHeartRate == null && nullToAbsent
          ? const Value.absent()
          : Value(maxHeartRate),
    );
  }

  factory BikeRideRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BikeRideRow(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime>(json['endedAt']),
      movingSeconds: serializer.fromJson<int>(json['movingSeconds']),
      revolutions: serializer.fromJson<int>(json['revolutions']),
      distanceMeters: serializer.fromJson<int>(json['distanceMeters']),
      kcal: serializer.fromJson<int>(json['kcal']),
      route: serializer.fromJson<String?>(json['route']),
      auto: serializer.fromJson<bool>(json['auto']),
      avgHeartRate: serializer.fromJson<int?>(json['avgHeartRate']),
      maxHeartRate: serializer.fromJson<int?>(json['maxHeartRate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime>(endedAt),
      'movingSeconds': serializer.toJson<int>(movingSeconds),
      'revolutions': serializer.toJson<int>(revolutions),
      'distanceMeters': serializer.toJson<int>(distanceMeters),
      'kcal': serializer.toJson<int>(kcal),
      'route': serializer.toJson<String?>(route),
      'auto': serializer.toJson<bool>(auto),
      'avgHeartRate': serializer.toJson<int?>(avgHeartRate),
      'maxHeartRate': serializer.toJson<int?>(maxHeartRate),
    };
  }

  BikeRideRow copyWith({
    int? id,
    DateTime? startedAt,
    DateTime? endedAt,
    int? movingSeconds,
    int? revolutions,
    int? distanceMeters,
    int? kcal,
    Value<String?> route = const Value.absent(),
    bool? auto,
    Value<int?> avgHeartRate = const Value.absent(),
    Value<int?> maxHeartRate = const Value.absent(),
  }) => BikeRideRow(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    movingSeconds: movingSeconds ?? this.movingSeconds,
    revolutions: revolutions ?? this.revolutions,
    distanceMeters: distanceMeters ?? this.distanceMeters,
    kcal: kcal ?? this.kcal,
    route: route.present ? route.value : this.route,
    auto: auto ?? this.auto,
    avgHeartRate: avgHeartRate.present ? avgHeartRate.value : this.avgHeartRate,
    maxHeartRate: maxHeartRate.present ? maxHeartRate.value : this.maxHeartRate,
  );
  BikeRideRow copyWithCompanion(BikeRidesCompanion data) {
    return BikeRideRow(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      movingSeconds: data.movingSeconds.present
          ? data.movingSeconds.value
          : this.movingSeconds,
      revolutions: data.revolutions.present
          ? data.revolutions.value
          : this.revolutions,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      route: data.route.present ? data.route.value : this.route,
      auto: data.auto.present ? data.auto.value : this.auto,
      avgHeartRate: data.avgHeartRate.present
          ? data.avgHeartRate.value
          : this.avgHeartRate,
      maxHeartRate: data.maxHeartRate.present
          ? data.maxHeartRate.value
          : this.maxHeartRate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BikeRideRow(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('movingSeconds: $movingSeconds, ')
          ..write('revolutions: $revolutions, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('kcal: $kcal, ')
          ..write('route: $route, ')
          ..write('auto: $auto, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('maxHeartRate: $maxHeartRate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startedAt,
    endedAt,
    movingSeconds,
    revolutions,
    distanceMeters,
    kcal,
    route,
    auto,
    avgHeartRate,
    maxHeartRate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BikeRideRow &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.movingSeconds == this.movingSeconds &&
          other.revolutions == this.revolutions &&
          other.distanceMeters == this.distanceMeters &&
          other.kcal == this.kcal &&
          other.route == this.route &&
          other.auto == this.auto &&
          other.avgHeartRate == this.avgHeartRate &&
          other.maxHeartRate == this.maxHeartRate);
}

class BikeRidesCompanion extends UpdateCompanion<BikeRideRow> {
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<DateTime> endedAt;
  final Value<int> movingSeconds;
  final Value<int> revolutions;
  final Value<int> distanceMeters;
  final Value<int> kcal;
  final Value<String?> route;
  final Value<bool> auto;
  final Value<int?> avgHeartRate;
  final Value<int?> maxHeartRate;
  const BikeRidesCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.movingSeconds = const Value.absent(),
    this.revolutions = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.kcal = const Value.absent(),
    this.route = const Value.absent(),
    this.auto = const Value.absent(),
    this.avgHeartRate = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
  });
  BikeRidesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startedAt,
    required DateTime endedAt,
    required int movingSeconds,
    required int revolutions,
    required int distanceMeters,
    required int kcal,
    this.route = const Value.absent(),
    this.auto = const Value.absent(),
    this.avgHeartRate = const Value.absent(),
    this.maxHeartRate = const Value.absent(),
  }) : startedAt = Value(startedAt),
       endedAt = Value(endedAt),
       movingSeconds = Value(movingSeconds),
       revolutions = Value(revolutions),
       distanceMeters = Value(distanceMeters),
       kcal = Value(kcal);
  static Insertable<BikeRideRow> custom({
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? movingSeconds,
    Expression<int>? revolutions,
    Expression<int>? distanceMeters,
    Expression<int>? kcal,
    Expression<String>? route,
    Expression<bool>? auto,
    Expression<int>? avgHeartRate,
    Expression<int>? maxHeartRate,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (movingSeconds != null) 'moving_seconds': movingSeconds,
      if (revolutions != null) 'revolutions': revolutions,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (kcal != null) 'kcal': kcal,
      if (route != null) 'route': route,
      if (auto != null) 'auto': auto,
      if (avgHeartRate != null) 'avg_heart_rate': avgHeartRate,
      if (maxHeartRate != null) 'max_heart_rate': maxHeartRate,
    });
  }

  BikeRidesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startedAt,
    Value<DateTime>? endedAt,
    Value<int>? movingSeconds,
    Value<int>? revolutions,
    Value<int>? distanceMeters,
    Value<int>? kcal,
    Value<String?>? route,
    Value<bool>? auto,
    Value<int?>? avgHeartRate,
    Value<int?>? maxHeartRate,
  }) {
    return BikeRidesCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      movingSeconds: movingSeconds ?? this.movingSeconds,
      revolutions: revolutions ?? this.revolutions,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      kcal: kcal ?? this.kcal,
      route: route ?? this.route,
      auto: auto ?? this.auto,
      avgHeartRate: avgHeartRate ?? this.avgHeartRate,
      maxHeartRate: maxHeartRate ?? this.maxHeartRate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (movingSeconds.present) {
      map['moving_seconds'] = Variable<int>(movingSeconds.value);
    }
    if (revolutions.present) {
      map['revolutions'] = Variable<int>(revolutions.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<int>(distanceMeters.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<int>(kcal.value);
    }
    if (route.present) {
      map['route'] = Variable<String>(route.value);
    }
    if (auto.present) {
      map['auto'] = Variable<bool>(auto.value);
    }
    if (avgHeartRate.present) {
      map['avg_heart_rate'] = Variable<int>(avgHeartRate.value);
    }
    if (maxHeartRate.present) {
      map['max_heart_rate'] = Variable<int>(maxHeartRate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BikeRidesCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('movingSeconds: $movingSeconds, ')
          ..write('revolutions: $revolutions, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('kcal: $kcal, ')
          ..write('route: $route, ')
          ..write('auto: $auto, ')
          ..write('avgHeartRate: $avgHeartRate, ')
          ..write('maxHeartRate: $maxHeartRate')
          ..write(')'))
        .toString();
  }
}

class $ActivitiesTable extends Activities
    with TableInfo<$ActivitiesTable, ActivityRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActivitiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ActivityKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ActivityKind>($ActivitiesTable.$converterkind);
  static const VerificationMeta _minutesMeta = const VerificationMeta(
    'minutes',
  );
  @override
  late final GeneratedColumn<int> minutes = GeneratedColumn<int>(
    'minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<int> kcal = GeneratedColumn<int>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<int> distanceMeters = GeneratedColumn<int>(
    'distance_meters',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAt,
    kind,
    minutes,
    kcal,
    distanceMeters,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'activities';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActivityRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('minutes')) {
      context.handle(
        _minutesMeta,
        minutes.isAcceptableOrUnknown(data['minutes']!, _minutesMeta),
      );
    } else if (isInserting) {
      context.missing(_minutesMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distance_meters']!,
          _distanceMetersMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActivityRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActivityRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      kind: $ActivitiesTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      minutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}minutes'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kcal'],
      )!,
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_meters'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $ActivitiesTable createAlias(String alias) {
    return $ActivitiesTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ActivityKind, String, String> $converterkind =
      const EnumNameConverter<ActivityKind>(ActivityKind.values);
}

class ActivityRow extends DataClass implements Insertable<ActivityRow> {
  final int id;
  final DateTime startedAt;
  final ActivityKind kind;
  final int minutes;
  final int kcal;
  final int? distanceMeters;
  final String? note;
  const ActivityRow({
    required this.id,
    required this.startedAt,
    required this.kind,
    required this.minutes,
    required this.kcal,
    this.distanceMeters,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    {
      map['kind'] = Variable<String>(
        $ActivitiesTable.$converterkind.toSql(kind),
      );
    }
    map['minutes'] = Variable<int>(minutes);
    map['kcal'] = Variable<int>(kcal);
    if (!nullToAbsent || distanceMeters != null) {
      map['distance_meters'] = Variable<int>(distanceMeters);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  ActivitiesCompanion toCompanion(bool nullToAbsent) {
    return ActivitiesCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      kind: Value(kind),
      minutes: Value(minutes),
      kcal: Value(kcal),
      distanceMeters: distanceMeters == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceMeters),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory ActivityRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActivityRow(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      kind: $ActivitiesTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      minutes: serializer.fromJson<int>(json['minutes']),
      kcal: serializer.fromJson<int>(json['kcal']),
      distanceMeters: serializer.fromJson<int?>(json['distanceMeters']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'kind': serializer.toJson<String>(
        $ActivitiesTable.$converterkind.toJson(kind),
      ),
      'minutes': serializer.toJson<int>(minutes),
      'kcal': serializer.toJson<int>(kcal),
      'distanceMeters': serializer.toJson<int?>(distanceMeters),
      'note': serializer.toJson<String?>(note),
    };
  }

  ActivityRow copyWith({
    int? id,
    DateTime? startedAt,
    ActivityKind? kind,
    int? minutes,
    int? kcal,
    Value<int?> distanceMeters = const Value.absent(),
    Value<String?> note = const Value.absent(),
  }) => ActivityRow(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    kind: kind ?? this.kind,
    minutes: minutes ?? this.minutes,
    kcal: kcal ?? this.kcal,
    distanceMeters: distanceMeters.present
        ? distanceMeters.value
        : this.distanceMeters,
    note: note.present ? note.value : this.note,
  );
  ActivityRow copyWithCompanion(ActivitiesCompanion data) {
    return ActivityRow(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      kind: data.kind.present ? data.kind.value : this.kind,
      minutes: data.minutes.present ? data.minutes.value : this.minutes,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActivityRow(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('kind: $kind, ')
          ..write('minutes: $minutes, ')
          ..write('kcal: $kcal, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, startedAt, kind, minutes, kcal, distanceMeters, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActivityRow &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.kind == this.kind &&
          other.minutes == this.minutes &&
          other.kcal == this.kcal &&
          other.distanceMeters == this.distanceMeters &&
          other.note == this.note);
}

class ActivitiesCompanion extends UpdateCompanion<ActivityRow> {
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<ActivityKind> kind;
  final Value<int> minutes;
  final Value<int> kcal;
  final Value<int?> distanceMeters;
  final Value<String?> note;
  const ActivitiesCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.kind = const Value.absent(),
    this.minutes = const Value.absent(),
    this.kcal = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.note = const Value.absent(),
  });
  ActivitiesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startedAt,
    required ActivityKind kind,
    required int minutes,
    required int kcal,
    this.distanceMeters = const Value.absent(),
    this.note = const Value.absent(),
  }) : startedAt = Value(startedAt),
       kind = Value(kind),
       minutes = Value(minutes),
       kcal = Value(kcal);
  static Insertable<ActivityRow> custom({
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<String>? kind,
    Expression<int>? minutes,
    Expression<int>? kcal,
    Expression<int>? distanceMeters,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (kind != null) 'kind': kind,
      if (minutes != null) 'minutes': minutes,
      if (kcal != null) 'kcal': kcal,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (note != null) 'note': note,
    });
  }

  ActivitiesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startedAt,
    Value<ActivityKind>? kind,
    Value<int>? minutes,
    Value<int>? kcal,
    Value<int?>? distanceMeters,
    Value<String?>? note,
  }) {
    return ActivitiesCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      kind: kind ?? this.kind,
      minutes: minutes ?? this.minutes,
      kcal: kcal ?? this.kcal,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $ActivitiesTable.$converterkind.toSql(kind.value),
      );
    }
    if (minutes.present) {
      map['minutes'] = Variable<int>(minutes.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<int>(kcal.value);
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<int>(distanceMeters.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActivitiesCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('kind: $kind, ')
          ..write('minutes: $minutes, ')
          ..write('kcal: $kcal, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $MomentsTable extends Moments with TableInfo<$MomentsTable, MomentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MomentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _takenAtMeta = const VerificationMeta(
    'takenAt',
  );
  @override
  late final GeneratedColumn<DateTime> takenAt = GeneratedColumn<DateTime>(
    'taken_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailMeta = const VerificationMeta('detail');
  @override
  late final GeneratedColumn<String> detail = GeneratedColumn<String>(
    'detail',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _workoutIdMeta = const VerificationMeta(
    'workoutId',
  );
  @override
  late final GeneratedColumn<int> workoutId = GeneratedColumn<int>(
    'workout_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workouts (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    takenAt,
    path,
    title,
    detail,
    workoutId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'moments';
  @override
  VerificationContext validateIntegrity(
    Insertable<MomentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('taken_at')) {
      context.handle(
        _takenAtMeta,
        takenAt.isAcceptableOrUnknown(data['taken_at']!, _takenAtMeta),
      );
    } else if (isInserting) {
      context.missing(_takenAtMeta);
    }
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('detail')) {
      context.handle(
        _detailMeta,
        detail.isAcceptableOrUnknown(data['detail']!, _detailMeta),
      );
    }
    if (data.containsKey('workout_id')) {
      context.handle(
        _workoutIdMeta,
        workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MomentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MomentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      takenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}taken_at'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      detail: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}detail'],
      ),
      workoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}workout_id'],
      ),
    );
  }

  @override
  $MomentsTable createAlias(String alias) {
    return $MomentsTable(attachedDatabase, alias);
  }
}

class MomentRow extends DataClass implements Insertable<MomentRow> {
  final int id;
  final DateTime takenAt;
  final String path;

  /// What was done — "Push day", "50 push-ups", "Evening ride".
  final String title;

  /// The numbers under the title — "6 exercises · 42 min". Null: none.
  final String? detail;

  /// The workout it was taken after. Survives the workout being deleted.
  final int? workoutId;
  const MomentRow({
    required this.id,
    required this.takenAt,
    required this.path,
    required this.title,
    this.detail,
    this.workoutId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['taken_at'] = Variable<DateTime>(takenAt);
    map['path'] = Variable<String>(path);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || detail != null) {
      map['detail'] = Variable<String>(detail);
    }
    if (!nullToAbsent || workoutId != null) {
      map['workout_id'] = Variable<int>(workoutId);
    }
    return map;
  }

  MomentsCompanion toCompanion(bool nullToAbsent) {
    return MomentsCompanion(
      id: Value(id),
      takenAt: Value(takenAt),
      path: Value(path),
      title: Value(title),
      detail: detail == null && nullToAbsent
          ? const Value.absent()
          : Value(detail),
      workoutId: workoutId == null && nullToAbsent
          ? const Value.absent()
          : Value(workoutId),
    );
  }

  factory MomentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MomentRow(
      id: serializer.fromJson<int>(json['id']),
      takenAt: serializer.fromJson<DateTime>(json['takenAt']),
      path: serializer.fromJson<String>(json['path']),
      title: serializer.fromJson<String>(json['title']),
      detail: serializer.fromJson<String?>(json['detail']),
      workoutId: serializer.fromJson<int?>(json['workoutId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'takenAt': serializer.toJson<DateTime>(takenAt),
      'path': serializer.toJson<String>(path),
      'title': serializer.toJson<String>(title),
      'detail': serializer.toJson<String?>(detail),
      'workoutId': serializer.toJson<int?>(workoutId),
    };
  }

  MomentRow copyWith({
    int? id,
    DateTime? takenAt,
    String? path,
    String? title,
    Value<String?> detail = const Value.absent(),
    Value<int?> workoutId = const Value.absent(),
  }) => MomentRow(
    id: id ?? this.id,
    takenAt: takenAt ?? this.takenAt,
    path: path ?? this.path,
    title: title ?? this.title,
    detail: detail.present ? detail.value : this.detail,
    workoutId: workoutId.present ? workoutId.value : this.workoutId,
  );
  MomentRow copyWithCompanion(MomentsCompanion data) {
    return MomentRow(
      id: data.id.present ? data.id.value : this.id,
      takenAt: data.takenAt.present ? data.takenAt.value : this.takenAt,
      path: data.path.present ? data.path.value : this.path,
      title: data.title.present ? data.title.value : this.title,
      detail: data.detail.present ? data.detail.value : this.detail,
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MomentRow(')
          ..write('id: $id, ')
          ..write('takenAt: $takenAt, ')
          ..write('path: $path, ')
          ..write('title: $title, ')
          ..write('detail: $detail, ')
          ..write('workoutId: $workoutId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, takenAt, path, title, detail, workoutId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MomentRow &&
          other.id == this.id &&
          other.takenAt == this.takenAt &&
          other.path == this.path &&
          other.title == this.title &&
          other.detail == this.detail &&
          other.workoutId == this.workoutId);
}

class MomentsCompanion extends UpdateCompanion<MomentRow> {
  final Value<int> id;
  final Value<DateTime> takenAt;
  final Value<String> path;
  final Value<String> title;
  final Value<String?> detail;
  final Value<int?> workoutId;
  const MomentsCompanion({
    this.id = const Value.absent(),
    this.takenAt = const Value.absent(),
    this.path = const Value.absent(),
    this.title = const Value.absent(),
    this.detail = const Value.absent(),
    this.workoutId = const Value.absent(),
  });
  MomentsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime takenAt,
    required String path,
    required String title,
    this.detail = const Value.absent(),
    this.workoutId = const Value.absent(),
  }) : takenAt = Value(takenAt),
       path = Value(path),
       title = Value(title);
  static Insertable<MomentRow> custom({
    Expression<int>? id,
    Expression<DateTime>? takenAt,
    Expression<String>? path,
    Expression<String>? title,
    Expression<String>? detail,
    Expression<int>? workoutId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (takenAt != null) 'taken_at': takenAt,
      if (path != null) 'path': path,
      if (title != null) 'title': title,
      if (detail != null) 'detail': detail,
      if (workoutId != null) 'workout_id': workoutId,
    });
  }

  MomentsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? takenAt,
    Value<String>? path,
    Value<String>? title,
    Value<String?>? detail,
    Value<int?>? workoutId,
  }) {
    return MomentsCompanion(
      id: id ?? this.id,
      takenAt: takenAt ?? this.takenAt,
      path: path ?? this.path,
      title: title ?? this.title,
      detail: detail ?? this.detail,
      workoutId: workoutId ?? this.workoutId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (takenAt.present) {
      map['taken_at'] = Variable<DateTime>(takenAt.value);
    }
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (detail.present) {
      map['detail'] = Variable<String>(detail.value);
    }
    if (workoutId.present) {
      map['workout_id'] = Variable<int>(workoutId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MomentsCompanion(')
          ..write('id: $id, ')
          ..write('takenAt: $takenAt, ')
          ..write('path: $path, ')
          ..write('title: $title, ')
          ..write('detail: $detail, ')
          ..write('workoutId: $workoutId')
          ..write(')'))
        .toString();
  }
}

class $TripsTable extends Trips with TableInfo<$TripsTable, TripRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TripsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ActivityKind, String> kind =
      GeneratedColumn<String>(
        'kind',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<ActivityKind>($TripsTable.$converterkind);
  static const VerificationMeta _distanceMetersMeta = const VerificationMeta(
    'distanceMeters',
  );
  @override
  late final GeneratedColumn<int> distanceMeters = GeneratedColumn<int>(
    'distance_meters',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _movingSecondsMeta = const VerificationMeta(
    'movingSeconds',
  );
  @override
  late final GeneratedColumn<int> movingSeconds = GeneratedColumn<int>(
    'moving_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _topSpeedMeta = const VerificationMeta(
    'topSpeed',
  );
  @override
  late final GeneratedColumn<int> topSpeed = GeneratedColumn<int>(
    'top_speed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _trackMeta = const VerificationMeta('track');
  @override
  late final GeneratedColumn<String> track = GeneratedColumn<String>(
    'track',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _placesMeta = const VerificationMeta('places');
  @override
  late final GeneratedColumn<String> places = GeneratedColumn<String>(
    'places',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAt,
    endedAt,
    kind,
    distanceMeters,
    movingSeconds,
    topSpeed,
    track,
    places,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trips';
  @override
  VerificationContext validateIntegrity(
    Insertable<TripRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endedAtMeta);
    }
    if (data.containsKey('distance_meters')) {
      context.handle(
        _distanceMetersMeta,
        distanceMeters.isAcceptableOrUnknown(
          data['distance_meters']!,
          _distanceMetersMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_distanceMetersMeta);
    }
    if (data.containsKey('moving_seconds')) {
      context.handle(
        _movingSecondsMeta,
        movingSeconds.isAcceptableOrUnknown(
          data['moving_seconds']!,
          _movingSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_movingSecondsMeta);
    }
    if (data.containsKey('top_speed')) {
      context.handle(
        _topSpeedMeta,
        topSpeed.isAcceptableOrUnknown(data['top_speed']!, _topSpeedMeta),
      );
    } else if (isInserting) {
      context.missing(_topSpeedMeta);
    }
    if (data.containsKey('track')) {
      context.handle(
        _trackMeta,
        track.isAcceptableOrUnknown(data['track']!, _trackMeta),
      );
    } else if (isInserting) {
      context.missing(_trackMeta);
    }
    if (data.containsKey('places')) {
      context.handle(
        _placesMeta,
        places.isAcceptableOrUnknown(data['places']!, _placesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TripRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TripRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      )!,
      kind: $TripsTable.$converterkind.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}kind'],
        )!,
      ),
      distanceMeters: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}distance_meters'],
      )!,
      movingSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}moving_seconds'],
      )!,
      topSpeed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}top_speed'],
      )!,
      track: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}track'],
      )!,
      places: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}places'],
      )!,
    );
  }

  @override
  $TripsTable createAlias(String alias) {
    return $TripsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ActivityKind, String, String> $converterkind =
      const EnumNameConverter<ActivityKind>(ActivityKind.values);
}

class TripRow extends DataClass implements Insertable<TripRow> {
  /// ExoMaps' own id, so bringing trips over again changes nothing.
  final String id;
  final DateTime startedAt;
  final DateTime endedAt;
  final ActivityKind kind;
  final int distanceMeters;
  final int movingSeconds;

  /// Tenths of a km/h.
  final int topSpeed;

  /// `[[lat, lon, km/h, seconds from the start], …]` as JSON. The last two
  /// are missing from a trip recorded before ExoMaps kept them.
  final String track;

  /// The user's own places along the way, `[{name, lat, lon}, …]` as JSON,
  /// to name the areas with.
  final String places;
  const TripRow({
    required this.id,
    required this.startedAt,
    required this.endedAt,
    required this.kind,
    required this.distanceMeters,
    required this.movingSeconds,
    required this.topSpeed,
    required this.track,
    required this.places,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['ended_at'] = Variable<DateTime>(endedAt);
    {
      map['kind'] = Variable<String>($TripsTable.$converterkind.toSql(kind));
    }
    map['distance_meters'] = Variable<int>(distanceMeters);
    map['moving_seconds'] = Variable<int>(movingSeconds);
    map['top_speed'] = Variable<int>(topSpeed);
    map['track'] = Variable<String>(track);
    map['places'] = Variable<String>(places);
    return map;
  }

  TripsCompanion toCompanion(bool nullToAbsent) {
    return TripsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      kind: Value(kind),
      distanceMeters: Value(distanceMeters),
      movingSeconds: Value(movingSeconds),
      topSpeed: Value(topSpeed),
      track: Value(track),
      places: Value(places),
    );
  }

  factory TripRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TripRow(
      id: serializer.fromJson<String>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime>(json['endedAt']),
      kind: $TripsTable.$converterkind.fromJson(
        serializer.fromJson<String>(json['kind']),
      ),
      distanceMeters: serializer.fromJson<int>(json['distanceMeters']),
      movingSeconds: serializer.fromJson<int>(json['movingSeconds']),
      topSpeed: serializer.fromJson<int>(json['topSpeed']),
      track: serializer.fromJson<String>(json['track']),
      places: serializer.fromJson<String>(json['places']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime>(endedAt),
      'kind': serializer.toJson<String>(
        $TripsTable.$converterkind.toJson(kind),
      ),
      'distanceMeters': serializer.toJson<int>(distanceMeters),
      'movingSeconds': serializer.toJson<int>(movingSeconds),
      'topSpeed': serializer.toJson<int>(topSpeed),
      'track': serializer.toJson<String>(track),
      'places': serializer.toJson<String>(places),
    };
  }

  TripRow copyWith({
    String? id,
    DateTime? startedAt,
    DateTime? endedAt,
    ActivityKind? kind,
    int? distanceMeters,
    int? movingSeconds,
    int? topSpeed,
    String? track,
    String? places,
  }) => TripRow(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    kind: kind ?? this.kind,
    distanceMeters: distanceMeters ?? this.distanceMeters,
    movingSeconds: movingSeconds ?? this.movingSeconds,
    topSpeed: topSpeed ?? this.topSpeed,
    track: track ?? this.track,
    places: places ?? this.places,
  );
  TripRow copyWithCompanion(TripsCompanion data) {
    return TripRow(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      kind: data.kind.present ? data.kind.value : this.kind,
      distanceMeters: data.distanceMeters.present
          ? data.distanceMeters.value
          : this.distanceMeters,
      movingSeconds: data.movingSeconds.present
          ? data.movingSeconds.value
          : this.movingSeconds,
      topSpeed: data.topSpeed.present ? data.topSpeed.value : this.topSpeed,
      track: data.track.present ? data.track.value : this.track,
      places: data.places.present ? data.places.value : this.places,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TripRow(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('kind: $kind, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('movingSeconds: $movingSeconds, ')
          ..write('topSpeed: $topSpeed, ')
          ..write('track: $track, ')
          ..write('places: $places')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startedAt,
    endedAt,
    kind,
    distanceMeters,
    movingSeconds,
    topSpeed,
    track,
    places,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TripRow &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.kind == this.kind &&
          other.distanceMeters == this.distanceMeters &&
          other.movingSeconds == this.movingSeconds &&
          other.topSpeed == this.topSpeed &&
          other.track == this.track &&
          other.places == this.places);
}

class TripsCompanion extends UpdateCompanion<TripRow> {
  final Value<String> id;
  final Value<DateTime> startedAt;
  final Value<DateTime> endedAt;
  final Value<ActivityKind> kind;
  final Value<int> distanceMeters;
  final Value<int> movingSeconds;
  final Value<int> topSpeed;
  final Value<String> track;
  final Value<String> places;
  final Value<int> rowid;
  const TripsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.kind = const Value.absent(),
    this.distanceMeters = const Value.absent(),
    this.movingSeconds = const Value.absent(),
    this.topSpeed = const Value.absent(),
    this.track = const Value.absent(),
    this.places = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TripsCompanion.insert({
    required String id,
    required DateTime startedAt,
    required DateTime endedAt,
    required ActivityKind kind,
    required int distanceMeters,
    required int movingSeconds,
    required int topSpeed,
    required String track,
    this.places = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startedAt = Value(startedAt),
       endedAt = Value(endedAt),
       kind = Value(kind),
       distanceMeters = Value(distanceMeters),
       movingSeconds = Value(movingSeconds),
       topSpeed = Value(topSpeed),
       track = Value(track);
  static Insertable<TripRow> custom({
    Expression<String>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? kind,
    Expression<int>? distanceMeters,
    Expression<int>? movingSeconds,
    Expression<int>? topSpeed,
    Expression<String>? track,
    Expression<String>? places,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (kind != null) 'kind': kind,
      if (distanceMeters != null) 'distance_meters': distanceMeters,
      if (movingSeconds != null) 'moving_seconds': movingSeconds,
      if (topSpeed != null) 'top_speed': topSpeed,
      if (track != null) 'track': track,
      if (places != null) 'places': places,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TripsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? startedAt,
    Value<DateTime>? endedAt,
    Value<ActivityKind>? kind,
    Value<int>? distanceMeters,
    Value<int>? movingSeconds,
    Value<int>? topSpeed,
    Value<String>? track,
    Value<String>? places,
    Value<int>? rowid,
  }) {
    return TripsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      kind: kind ?? this.kind,
      distanceMeters: distanceMeters ?? this.distanceMeters,
      movingSeconds: movingSeconds ?? this.movingSeconds,
      topSpeed: topSpeed ?? this.topSpeed,
      track: track ?? this.track,
      places: places ?? this.places,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
        $TripsTable.$converterkind.toSql(kind.value),
      );
    }
    if (distanceMeters.present) {
      map['distance_meters'] = Variable<int>(distanceMeters.value);
    }
    if (movingSeconds.present) {
      map['moving_seconds'] = Variable<int>(movingSeconds.value);
    }
    if (topSpeed.present) {
      map['top_speed'] = Variable<int>(topSpeed.value);
    }
    if (track.present) {
      map['track'] = Variable<String>(track.value);
    }
    if (places.present) {
      map['places'] = Variable<String>(places.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TripsCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('kind: $kind, ')
          ..write('distanceMeters: $distanceMeters, ')
          ..write('movingSeconds: $movingSeconds, ')
          ..write('topSpeed: $topSpeed, ')
          ..write('track: $track, ')
          ..write('places: $places, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FastsTable extends Fasts with TableInfo<$FastsTable, FastRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FastsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _goalHoursMeta = const VerificationMeta(
    'goalHours',
  );
  @override
  late final GeneratedColumn<int> goalHours = GeneratedColumn<int>(
    'goal_hours',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, startedAt, endedAt, goalHours];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fasts';
  @override
  VerificationContext validateIntegrity(
    Insertable<FastRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_endedAtMeta);
    }
    if (data.containsKey('goal_hours')) {
      context.handle(
        _goalHoursMeta,
        goalHours.isAcceptableOrUnknown(data['goal_hours']!, _goalHoursMeta),
      );
    } else if (isInserting) {
      context.missing(_goalHoursMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FastRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FastRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      )!,
      goalHours: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_hours'],
      )!,
    );
  }

  @override
  $FastsTable createAlias(String alias) {
    return $FastsTable(attachedDatabase, alias);
  }
}

class FastRow extends DataClass implements Insertable<FastRow> {
  final int id;
  final DateTime startedAt;
  final DateTime endedAt;
  final int goalHours;
  const FastRow({
    required this.id,
    required this.startedAt,
    required this.endedAt,
    required this.goalHours,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['ended_at'] = Variable<DateTime>(endedAt);
    map['goal_hours'] = Variable<int>(goalHours);
    return map;
  }

  FastsCompanion toCompanion(bool nullToAbsent) {
    return FastsCompanion(
      id: Value(id),
      startedAt: Value(startedAt),
      endedAt: Value(endedAt),
      goalHours: Value(goalHours),
    );
  }

  factory FastRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FastRow(
      id: serializer.fromJson<int>(json['id']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime>(json['endedAt']),
      goalHours: serializer.fromJson<int>(json['goalHours']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime>(endedAt),
      'goalHours': serializer.toJson<int>(goalHours),
    };
  }

  FastRow copyWith({
    int? id,
    DateTime? startedAt,
    DateTime? endedAt,
    int? goalHours,
  }) => FastRow(
    id: id ?? this.id,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt ?? this.endedAt,
    goalHours: goalHours ?? this.goalHours,
  );
  FastRow copyWithCompanion(FastsCompanion data) {
    return FastRow(
      id: data.id.present ? data.id.value : this.id,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      goalHours: data.goalHours.present ? data.goalHours.value : this.goalHours,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FastRow(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('goalHours: $goalHours')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, startedAt, endedAt, goalHours);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FastRow &&
          other.id == this.id &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.goalHours == this.goalHours);
}

class FastsCompanion extends UpdateCompanion<FastRow> {
  final Value<int> id;
  final Value<DateTime> startedAt;
  final Value<DateTime> endedAt;
  final Value<int> goalHours;
  const FastsCompanion({
    this.id = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.goalHours = const Value.absent(),
  });
  FastsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startedAt,
    required DateTime endedAt,
    required int goalHours,
  }) : startedAt = Value(startedAt),
       endedAt = Value(endedAt),
       goalHours = Value(goalHours);
  static Insertable<FastRow> custom({
    Expression<int>? id,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<int>? goalHours,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (goalHours != null) 'goal_hours': goalHours,
    });
  }

  FastsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startedAt,
    Value<DateTime>? endedAt,
    Value<int>? goalHours,
  }) {
    return FastsCompanion(
      id: id ?? this.id,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      goalHours: goalHours ?? this.goalHours,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (goalHours.present) {
      map['goal_hours'] = Variable<int>(goalHours.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FastsCompanion(')
          ..write('id: $id, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('goalHours: $goalHours')
          ..write(')'))
        .toString();
  }
}

class $RepeatFoodsTable extends RepeatFoods
    with TableInfo<$RepeatFoodsTable, RepeatFoodRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RepeatFoodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 80,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Meal, String> meal =
      GeneratedColumn<String>(
        'meal',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Meal>($RepeatFoodsTable.$convertermeal);
  static const VerificationMeta _weekdaysMeta = const VerificationMeta(
    'weekdays',
  );
  @override
  late final GeneratedColumn<int> weekdays = GeneratedColumn<int>(
    'weekdays',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0x7f),
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES foods (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _servingLabelMeta = const VerificationMeta(
    'servingLabel',
  );
  @override
  late final GeneratedColumn<String> servingLabel = GeneratedColumn<String>(
    'serving_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _servingsHundredthsMeta =
      const VerificationMeta('servingsHundredths');
  @override
  late final GeneratedColumn<int> servingsHundredths = GeneratedColumn<int>(
    'servings_hundredths',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<int> kcal = GeneratedColumn<int>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinTenthsMeta = const VerificationMeta(
    'proteinTenths',
  );
  @override
  late final GeneratedColumn<int> proteinTenths = GeneratedColumn<int>(
    'protein_tenths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _carbsTenthsMeta = const VerificationMeta(
    'carbsTenths',
  );
  @override
  late final GeneratedColumn<int> carbsTenths = GeneratedColumn<int>(
    'carbs_tenths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fatTenthsMeta = const VerificationMeta(
    'fatTenths',
  );
  @override
  late final GeneratedColumn<int> fatTenths = GeneratedColumn<int>(
    'fat_tenths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fiberTenthsMeta = const VerificationMeta(
    'fiberTenths',
  );
  @override
  late final GeneratedColumn<int> fiberTenths = GeneratedColumn<int>(
    'fiber_tenths',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sugarTenthsMeta = const VerificationMeta(
    'sugarTenths',
  );
  @override
  late final GeneratedColumn<int> sugarTenths = GeneratedColumn<int>(
    'sugar_tenths',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sodiumMgMeta = const VerificationMeta(
    'sodiumMg',
  );
  @override
  late final GeneratedColumn<int> sodiumMg = GeneratedColumn<int>(
    'sodium_mg',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDayMeta = const VerificationMeta(
    'lastDay',
  );
  @override
  late final GeneratedColumn<String> lastDay = GeneratedColumn<String>(
    'last_day',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    meal,
    weekdays,
    foodId,
    servingLabel,
    servingsHundredths,
    kcal,
    proteinTenths,
    carbsTenths,
    fatTenths,
    fiberTenths,
    sugarTenths,
    sodiumMg,
    lastDay,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'repeat_foods';
  @override
  VerificationContext validateIntegrity(
    Insertable<RepeatFoodRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('weekdays')) {
      context.handle(
        _weekdaysMeta,
        weekdays.isAcceptableOrUnknown(data['weekdays']!, _weekdaysMeta),
      );
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('serving_label')) {
      context.handle(
        _servingLabelMeta,
        servingLabel.isAcceptableOrUnknown(
          data['serving_label']!,
          _servingLabelMeta,
        ),
      );
    }
    if (data.containsKey('servings_hundredths')) {
      context.handle(
        _servingsHundredthsMeta,
        servingsHundredths.isAcceptableOrUnknown(
          data['servings_hundredths']!,
          _servingsHundredthsMeta,
        ),
      );
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('protein_tenths')) {
      context.handle(
        _proteinTenthsMeta,
        proteinTenths.isAcceptableOrUnknown(
          data['protein_tenths']!,
          _proteinTenthsMeta,
        ),
      );
    }
    if (data.containsKey('carbs_tenths')) {
      context.handle(
        _carbsTenthsMeta,
        carbsTenths.isAcceptableOrUnknown(
          data['carbs_tenths']!,
          _carbsTenthsMeta,
        ),
      );
    }
    if (data.containsKey('fat_tenths')) {
      context.handle(
        _fatTenthsMeta,
        fatTenths.isAcceptableOrUnknown(data['fat_tenths']!, _fatTenthsMeta),
      );
    }
    if (data.containsKey('fiber_tenths')) {
      context.handle(
        _fiberTenthsMeta,
        fiberTenths.isAcceptableOrUnknown(
          data['fiber_tenths']!,
          _fiberTenthsMeta,
        ),
      );
    }
    if (data.containsKey('sugar_tenths')) {
      context.handle(
        _sugarTenthsMeta,
        sugarTenths.isAcceptableOrUnknown(
          data['sugar_tenths']!,
          _sugarTenthsMeta,
        ),
      );
    }
    if (data.containsKey('sodium_mg')) {
      context.handle(
        _sodiumMgMeta,
        sodiumMg.isAcceptableOrUnknown(data['sodium_mg']!, _sodiumMgMeta),
      );
    }
    if (data.containsKey('last_day')) {
      context.handle(
        _lastDayMeta,
        lastDay.isAcceptableOrUnknown(data['last_day']!, _lastDayMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RepeatFoodRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RepeatFoodRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      meal: $RepeatFoodsTable.$convertermeal.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}meal'],
        )!,
      ),
      weekdays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekdays'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}food_id'],
      ),
      servingLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serving_label'],
      ),
      servingsHundredths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings_hundredths'],
      ),
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kcal'],
      )!,
      proteinTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}protein_tenths'],
      )!,
      carbsTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carbs_tenths'],
      )!,
      fatTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fat_tenths'],
      )!,
      fiberTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fiber_tenths'],
      ),
      sugarTenths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sugar_tenths'],
      ),
      sodiumMg: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sodium_mg'],
      ),
      lastDay: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_day'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $RepeatFoodsTable createAlias(String alias) {
    return $RepeatFoodsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<Meal, String, String> $convertermeal =
      const EnumNameConverter<Meal>(Meal.values);
}

class RepeatFoodRow extends DataClass implements Insertable<RepeatFoodRow> {
  final int id;
  final String name;
  final Meal meal;

  /// Days it goes in: bit 0 Monday … bit 6 Sunday.
  final int weekdays;
  final int? foodId;
  final String? servingLabel;
  final int? servingsHundredths;
  final int kcal;
  final int proteinTenths;
  final int carbsTenths;
  final int fatTenths;

  /// Fibre and sugar in tenths of a gram, salt as sodium in mg; null when
  /// not known. Schema v28.
  final int? fiberTenths;
  final int? sugarTenths;
  final int? sodiumMg;

  /// The last day (a `dayKey`) it was logged on — so it goes in once a day,
  /// and not again after being deleted that day.
  final String? lastDay;
  final DateTime createdAt;
  const RepeatFoodRow({
    required this.id,
    required this.name,
    required this.meal,
    required this.weekdays,
    this.foodId,
    this.servingLabel,
    this.servingsHundredths,
    required this.kcal,
    required this.proteinTenths,
    required this.carbsTenths,
    required this.fatTenths,
    this.fiberTenths,
    this.sugarTenths,
    this.sodiumMg,
    this.lastDay,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['meal'] = Variable<String>(
        $RepeatFoodsTable.$convertermeal.toSql(meal),
      );
    }
    map['weekdays'] = Variable<int>(weekdays);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<int>(foodId);
    }
    if (!nullToAbsent || servingLabel != null) {
      map['serving_label'] = Variable<String>(servingLabel);
    }
    if (!nullToAbsent || servingsHundredths != null) {
      map['servings_hundredths'] = Variable<int>(servingsHundredths);
    }
    map['kcal'] = Variable<int>(kcal);
    map['protein_tenths'] = Variable<int>(proteinTenths);
    map['carbs_tenths'] = Variable<int>(carbsTenths);
    map['fat_tenths'] = Variable<int>(fatTenths);
    if (!nullToAbsent || fiberTenths != null) {
      map['fiber_tenths'] = Variable<int>(fiberTenths);
    }
    if (!nullToAbsent || sugarTenths != null) {
      map['sugar_tenths'] = Variable<int>(sugarTenths);
    }
    if (!nullToAbsent || sodiumMg != null) {
      map['sodium_mg'] = Variable<int>(sodiumMg);
    }
    if (!nullToAbsent || lastDay != null) {
      map['last_day'] = Variable<String>(lastDay);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RepeatFoodsCompanion toCompanion(bool nullToAbsent) {
    return RepeatFoodsCompanion(
      id: Value(id),
      name: Value(name),
      meal: Value(meal),
      weekdays: Value(weekdays),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      servingLabel: servingLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(servingLabel),
      servingsHundredths: servingsHundredths == null && nullToAbsent
          ? const Value.absent()
          : Value(servingsHundredths),
      kcal: Value(kcal),
      proteinTenths: Value(proteinTenths),
      carbsTenths: Value(carbsTenths),
      fatTenths: Value(fatTenths),
      fiberTenths: fiberTenths == null && nullToAbsent
          ? const Value.absent()
          : Value(fiberTenths),
      sugarTenths: sugarTenths == null && nullToAbsent
          ? const Value.absent()
          : Value(sugarTenths),
      sodiumMg: sodiumMg == null && nullToAbsent
          ? const Value.absent()
          : Value(sodiumMg),
      lastDay: lastDay == null && nullToAbsent
          ? const Value.absent()
          : Value(lastDay),
      createdAt: Value(createdAt),
    );
  }

  factory RepeatFoodRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RepeatFoodRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      meal: $RepeatFoodsTable.$convertermeal.fromJson(
        serializer.fromJson<String>(json['meal']),
      ),
      weekdays: serializer.fromJson<int>(json['weekdays']),
      foodId: serializer.fromJson<int?>(json['foodId']),
      servingLabel: serializer.fromJson<String?>(json['servingLabel']),
      servingsHundredths: serializer.fromJson<int?>(json['servingsHundredths']),
      kcal: serializer.fromJson<int>(json['kcal']),
      proteinTenths: serializer.fromJson<int>(json['proteinTenths']),
      carbsTenths: serializer.fromJson<int>(json['carbsTenths']),
      fatTenths: serializer.fromJson<int>(json['fatTenths']),
      fiberTenths: serializer.fromJson<int?>(json['fiberTenths']),
      sugarTenths: serializer.fromJson<int?>(json['sugarTenths']),
      sodiumMg: serializer.fromJson<int?>(json['sodiumMg']),
      lastDay: serializer.fromJson<String?>(json['lastDay']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'meal': serializer.toJson<String>(
        $RepeatFoodsTable.$convertermeal.toJson(meal),
      ),
      'weekdays': serializer.toJson<int>(weekdays),
      'foodId': serializer.toJson<int?>(foodId),
      'servingLabel': serializer.toJson<String?>(servingLabel),
      'servingsHundredths': serializer.toJson<int?>(servingsHundredths),
      'kcal': serializer.toJson<int>(kcal),
      'proteinTenths': serializer.toJson<int>(proteinTenths),
      'carbsTenths': serializer.toJson<int>(carbsTenths),
      'fatTenths': serializer.toJson<int>(fatTenths),
      'fiberTenths': serializer.toJson<int?>(fiberTenths),
      'sugarTenths': serializer.toJson<int?>(sugarTenths),
      'sodiumMg': serializer.toJson<int?>(sodiumMg),
      'lastDay': serializer.toJson<String?>(lastDay),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RepeatFoodRow copyWith({
    int? id,
    String? name,
    Meal? meal,
    int? weekdays,
    Value<int?> foodId = const Value.absent(),
    Value<String?> servingLabel = const Value.absent(),
    Value<int?> servingsHundredths = const Value.absent(),
    int? kcal,
    int? proteinTenths,
    int? carbsTenths,
    int? fatTenths,
    Value<int?> fiberTenths = const Value.absent(),
    Value<int?> sugarTenths = const Value.absent(),
    Value<int?> sodiumMg = const Value.absent(),
    Value<String?> lastDay = const Value.absent(),
    DateTime? createdAt,
  }) => RepeatFoodRow(
    id: id ?? this.id,
    name: name ?? this.name,
    meal: meal ?? this.meal,
    weekdays: weekdays ?? this.weekdays,
    foodId: foodId.present ? foodId.value : this.foodId,
    servingLabel: servingLabel.present ? servingLabel.value : this.servingLabel,
    servingsHundredths: servingsHundredths.present
        ? servingsHundredths.value
        : this.servingsHundredths,
    kcal: kcal ?? this.kcal,
    proteinTenths: proteinTenths ?? this.proteinTenths,
    carbsTenths: carbsTenths ?? this.carbsTenths,
    fatTenths: fatTenths ?? this.fatTenths,
    fiberTenths: fiberTenths.present ? fiberTenths.value : this.fiberTenths,
    sugarTenths: sugarTenths.present ? sugarTenths.value : this.sugarTenths,
    sodiumMg: sodiumMg.present ? sodiumMg.value : this.sodiumMg,
    lastDay: lastDay.present ? lastDay.value : this.lastDay,
    createdAt: createdAt ?? this.createdAt,
  );
  RepeatFoodRow copyWithCompanion(RepeatFoodsCompanion data) {
    return RepeatFoodRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      meal: data.meal.present ? data.meal.value : this.meal,
      weekdays: data.weekdays.present ? data.weekdays.value : this.weekdays,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      servingLabel: data.servingLabel.present
          ? data.servingLabel.value
          : this.servingLabel,
      servingsHundredths: data.servingsHundredths.present
          ? data.servingsHundredths.value
          : this.servingsHundredths,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      proteinTenths: data.proteinTenths.present
          ? data.proteinTenths.value
          : this.proteinTenths,
      carbsTenths: data.carbsTenths.present
          ? data.carbsTenths.value
          : this.carbsTenths,
      fatTenths: data.fatTenths.present ? data.fatTenths.value : this.fatTenths,
      fiberTenths: data.fiberTenths.present
          ? data.fiberTenths.value
          : this.fiberTenths,
      sugarTenths: data.sugarTenths.present
          ? data.sugarTenths.value
          : this.sugarTenths,
      sodiumMg: data.sodiumMg.present ? data.sodiumMg.value : this.sodiumMg,
      lastDay: data.lastDay.present ? data.lastDay.value : this.lastDay,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RepeatFoodRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('meal: $meal, ')
          ..write('weekdays: $weekdays, ')
          ..write('foodId: $foodId, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('servingsHundredths: $servingsHundredths, ')
          ..write('kcal: $kcal, ')
          ..write('proteinTenths: $proteinTenths, ')
          ..write('carbsTenths: $carbsTenths, ')
          ..write('fatTenths: $fatTenths, ')
          ..write('fiberTenths: $fiberTenths, ')
          ..write('sugarTenths: $sugarTenths, ')
          ..write('sodiumMg: $sodiumMg, ')
          ..write('lastDay: $lastDay, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    meal,
    weekdays,
    foodId,
    servingLabel,
    servingsHundredths,
    kcal,
    proteinTenths,
    carbsTenths,
    fatTenths,
    fiberTenths,
    sugarTenths,
    sodiumMg,
    lastDay,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RepeatFoodRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.meal == this.meal &&
          other.weekdays == this.weekdays &&
          other.foodId == this.foodId &&
          other.servingLabel == this.servingLabel &&
          other.servingsHundredths == this.servingsHundredths &&
          other.kcal == this.kcal &&
          other.proteinTenths == this.proteinTenths &&
          other.carbsTenths == this.carbsTenths &&
          other.fatTenths == this.fatTenths &&
          other.fiberTenths == this.fiberTenths &&
          other.sugarTenths == this.sugarTenths &&
          other.sodiumMg == this.sodiumMg &&
          other.lastDay == this.lastDay &&
          other.createdAt == this.createdAt);
}

class RepeatFoodsCompanion extends UpdateCompanion<RepeatFoodRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<Meal> meal;
  final Value<int> weekdays;
  final Value<int?> foodId;
  final Value<String?> servingLabel;
  final Value<int?> servingsHundredths;
  final Value<int> kcal;
  final Value<int> proteinTenths;
  final Value<int> carbsTenths;
  final Value<int> fatTenths;
  final Value<int?> fiberTenths;
  final Value<int?> sugarTenths;
  final Value<int?> sodiumMg;
  final Value<String?> lastDay;
  final Value<DateTime> createdAt;
  const RepeatFoodsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.meal = const Value.absent(),
    this.weekdays = const Value.absent(),
    this.foodId = const Value.absent(),
    this.servingLabel = const Value.absent(),
    this.servingsHundredths = const Value.absent(),
    this.kcal = const Value.absent(),
    this.proteinTenths = const Value.absent(),
    this.carbsTenths = const Value.absent(),
    this.fatTenths = const Value.absent(),
    this.fiberTenths = const Value.absent(),
    this.sugarTenths = const Value.absent(),
    this.sodiumMg = const Value.absent(),
    this.lastDay = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  RepeatFoodsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required Meal meal,
    this.weekdays = const Value.absent(),
    this.foodId = const Value.absent(),
    this.servingLabel = const Value.absent(),
    this.servingsHundredths = const Value.absent(),
    required int kcal,
    this.proteinTenths = const Value.absent(),
    this.carbsTenths = const Value.absent(),
    this.fatTenths = const Value.absent(),
    this.fiberTenths = const Value.absent(),
    this.sugarTenths = const Value.absent(),
    this.sodiumMg = const Value.absent(),
    this.lastDay = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : name = Value(name),
       meal = Value(meal),
       kcal = Value(kcal);
  static Insertable<RepeatFoodRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? meal,
    Expression<int>? weekdays,
    Expression<int>? foodId,
    Expression<String>? servingLabel,
    Expression<int>? servingsHundredths,
    Expression<int>? kcal,
    Expression<int>? proteinTenths,
    Expression<int>? carbsTenths,
    Expression<int>? fatTenths,
    Expression<int>? fiberTenths,
    Expression<int>? sugarTenths,
    Expression<int>? sodiumMg,
    Expression<String>? lastDay,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (meal != null) 'meal': meal,
      if (weekdays != null) 'weekdays': weekdays,
      if (foodId != null) 'food_id': foodId,
      if (servingLabel != null) 'serving_label': servingLabel,
      if (servingsHundredths != null) 'servings_hundredths': servingsHundredths,
      if (kcal != null) 'kcal': kcal,
      if (proteinTenths != null) 'protein_tenths': proteinTenths,
      if (carbsTenths != null) 'carbs_tenths': carbsTenths,
      if (fatTenths != null) 'fat_tenths': fatTenths,
      if (fiberTenths != null) 'fiber_tenths': fiberTenths,
      if (sugarTenths != null) 'sugar_tenths': sugarTenths,
      if (sodiumMg != null) 'sodium_mg': sodiumMg,
      if (lastDay != null) 'last_day': lastDay,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  RepeatFoodsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<Meal>? meal,
    Value<int>? weekdays,
    Value<int?>? foodId,
    Value<String?>? servingLabel,
    Value<int?>? servingsHundredths,
    Value<int>? kcal,
    Value<int>? proteinTenths,
    Value<int>? carbsTenths,
    Value<int>? fatTenths,
    Value<int?>? fiberTenths,
    Value<int?>? sugarTenths,
    Value<int?>? sodiumMg,
    Value<String?>? lastDay,
    Value<DateTime>? createdAt,
  }) {
    return RepeatFoodsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      meal: meal ?? this.meal,
      weekdays: weekdays ?? this.weekdays,
      foodId: foodId ?? this.foodId,
      servingLabel: servingLabel ?? this.servingLabel,
      servingsHundredths: servingsHundredths ?? this.servingsHundredths,
      kcal: kcal ?? this.kcal,
      proteinTenths: proteinTenths ?? this.proteinTenths,
      carbsTenths: carbsTenths ?? this.carbsTenths,
      fatTenths: fatTenths ?? this.fatTenths,
      fiberTenths: fiberTenths ?? this.fiberTenths,
      sugarTenths: sugarTenths ?? this.sugarTenths,
      sodiumMg: sodiumMg ?? this.sodiumMg,
      lastDay: lastDay ?? this.lastDay,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (meal.present) {
      map['meal'] = Variable<String>(
        $RepeatFoodsTable.$convertermeal.toSql(meal.value),
      );
    }
    if (weekdays.present) {
      map['weekdays'] = Variable<int>(weekdays.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (servingLabel.present) {
      map['serving_label'] = Variable<String>(servingLabel.value);
    }
    if (servingsHundredths.present) {
      map['servings_hundredths'] = Variable<int>(servingsHundredths.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<int>(kcal.value);
    }
    if (proteinTenths.present) {
      map['protein_tenths'] = Variable<int>(proteinTenths.value);
    }
    if (carbsTenths.present) {
      map['carbs_tenths'] = Variable<int>(carbsTenths.value);
    }
    if (fatTenths.present) {
      map['fat_tenths'] = Variable<int>(fatTenths.value);
    }
    if (fiberTenths.present) {
      map['fiber_tenths'] = Variable<int>(fiberTenths.value);
    }
    if (sugarTenths.present) {
      map['sugar_tenths'] = Variable<int>(sugarTenths.value);
    }
    if (sodiumMg.present) {
      map['sodium_mg'] = Variable<int>(sodiumMg.value);
    }
    if (lastDay.present) {
      map['last_day'] = Variable<String>(lastDay.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RepeatFoodsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('meal: $meal, ')
          ..write('weekdays: $weekdays, ')
          ..write('foodId: $foodId, ')
          ..write('servingLabel: $servingLabel, ')
          ..write('servingsHundredths: $servingsHundredths, ')
          ..write('kcal: $kcal, ')
          ..write('proteinTenths: $proteinTenths, ')
          ..write('carbsTenths: $carbsTenths, ')
          ..write('fatTenths: $fatTenths, ')
          ..write('fiberTenths: $fiberTenths, ')
          ..write('sugarTenths: $sugarTenths, ')
          ..write('sodiumMg: $sodiumMg, ')
          ..write('lastDay: $lastDay, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $FoodUnitsTable extends FoodUnits
    with TableInfo<$FoodUnitsTable, FoodUnitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodUnitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<int> foodId = GeneratedColumn<int>(
    'food_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES foods (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 40,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _servingsHundredthsMeta =
      const VerificationMeta('servingsHundredths');
  @override
  late final GeneratedColumn<int> servingsHundredths = GeneratedColumn<int>(
    'servings_hundredths',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, foodId, label, servingsHundredths];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_units';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodUnitRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    } else if (isInserting) {
      context.missing(_foodIdMeta);
    }
    if (data.containsKey('label')) {
      context.handle(
        _labelMeta,
        label.isAcceptableOrUnknown(data['label']!, _labelMeta),
      );
    } else if (isInserting) {
      context.missing(_labelMeta);
    }
    if (data.containsKey('servings_hundredths')) {
      context.handle(
        _servingsHundredthsMeta,
        servingsHundredths.isAcceptableOrUnknown(
          data['servings_hundredths']!,
          _servingsHundredthsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_servingsHundredthsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodUnitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodUnitRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}food_id'],
      )!,
      label: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}label'],
      )!,
      servingsHundredths: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings_hundredths'],
      )!,
    );
  }

  @override
  $FoodUnitsTable createAlias(String alias) {
    return $FoodUnitsTable(attachedDatabase, alias);
  }
}

class FoodUnitRow extends DataClass implements Insertable<FoodUnitRow> {
  final int id;
  final int foodId;
  final String label;

  /// How many of the food's servings one of these is, in hundredths.
  final int servingsHundredths;
  const FoodUnitRow({
    required this.id,
    required this.foodId,
    required this.label,
    required this.servingsHundredths,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['food_id'] = Variable<int>(foodId);
    map['label'] = Variable<String>(label);
    map['servings_hundredths'] = Variable<int>(servingsHundredths);
    return map;
  }

  FoodUnitsCompanion toCompanion(bool nullToAbsent) {
    return FoodUnitsCompanion(
      id: Value(id),
      foodId: Value(foodId),
      label: Value(label),
      servingsHundredths: Value(servingsHundredths),
    );
  }

  factory FoodUnitRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodUnitRow(
      id: serializer.fromJson<int>(json['id']),
      foodId: serializer.fromJson<int>(json['foodId']),
      label: serializer.fromJson<String>(json['label']),
      servingsHundredths: serializer.fromJson<int>(json['servingsHundredths']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'foodId': serializer.toJson<int>(foodId),
      'label': serializer.toJson<String>(label),
      'servingsHundredths': serializer.toJson<int>(servingsHundredths),
    };
  }

  FoodUnitRow copyWith({
    int? id,
    int? foodId,
    String? label,
    int? servingsHundredths,
  }) => FoodUnitRow(
    id: id ?? this.id,
    foodId: foodId ?? this.foodId,
    label: label ?? this.label,
    servingsHundredths: servingsHundredths ?? this.servingsHundredths,
  );
  FoodUnitRow copyWithCompanion(FoodUnitsCompanion data) {
    return FoodUnitRow(
      id: data.id.present ? data.id.value : this.id,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      label: data.label.present ? data.label.value : this.label,
      servingsHundredths: data.servingsHundredths.present
          ? data.servingsHundredths.value
          : this.servingsHundredths,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodUnitRow(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('label: $label, ')
          ..write('servingsHundredths: $servingsHundredths')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, foodId, label, servingsHundredths);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodUnitRow &&
          other.id == this.id &&
          other.foodId == this.foodId &&
          other.label == this.label &&
          other.servingsHundredths == this.servingsHundredths);
}

class FoodUnitsCompanion extends UpdateCompanion<FoodUnitRow> {
  final Value<int> id;
  final Value<int> foodId;
  final Value<String> label;
  final Value<int> servingsHundredths;
  const FoodUnitsCompanion({
    this.id = const Value.absent(),
    this.foodId = const Value.absent(),
    this.label = const Value.absent(),
    this.servingsHundredths = const Value.absent(),
  });
  FoodUnitsCompanion.insert({
    this.id = const Value.absent(),
    required int foodId,
    required String label,
    required int servingsHundredths,
  }) : foodId = Value(foodId),
       label = Value(label),
       servingsHundredths = Value(servingsHundredths);
  static Insertable<FoodUnitRow> custom({
    Expression<int>? id,
    Expression<int>? foodId,
    Expression<String>? label,
    Expression<int>? servingsHundredths,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (foodId != null) 'food_id': foodId,
      if (label != null) 'label': label,
      if (servingsHundredths != null) 'servings_hundredths': servingsHundredths,
    });
  }

  FoodUnitsCompanion copyWith({
    Value<int>? id,
    Value<int>? foodId,
    Value<String>? label,
    Value<int>? servingsHundredths,
  }) {
    return FoodUnitsCompanion(
      id: id ?? this.id,
      foodId: foodId ?? this.foodId,
      label: label ?? this.label,
      servingsHundredths: servingsHundredths ?? this.servingsHundredths,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<int>(foodId.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (servingsHundredths.present) {
      map['servings_hundredths'] = Variable<int>(servingsHundredths.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodUnitsCompanion(')
          ..write('id: $id, ')
          ..write('foodId: $foodId, ')
          ..write('label: $label, ')
          ..write('servingsHundredths: $servingsHundredths')
          ..write(')'))
        .toString();
  }
}

class $PlaylistsTable extends Playlists
    with TableInfo<$PlaylistsTable, PlaylistRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 60,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlists';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaylistRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaylistRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PlaylistsTable createAlias(String alias) {
    return $PlaylistsTable(attachedDatabase, alias);
  }
}

class PlaylistRow extends DataClass implements Insertable<PlaylistRow> {
  final int id;
  final String name;
  final DateTime createdAt;
  const PlaylistRow({
    required this.id,
    required this.name,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PlaylistsCompanion toCompanion(bool nullToAbsent) {
    return PlaylistsCompanion(
      id: Value(id),
      name: Value(name),
      createdAt: Value(createdAt),
    );
  }

  factory PlaylistRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaylistRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PlaylistRow copyWith({int? id, String? name, DateTime? createdAt}) =>
      PlaylistRow(
        id: id ?? this.id,
        name: name ?? this.name,
        createdAt: createdAt ?? this.createdAt,
      );
  PlaylistRow copyWithCompanion(PlaylistsCompanion data) {
    return PlaylistRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaylistRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.createdAt == this.createdAt);
}

class PlaylistsCompanion extends UpdateCompanion<PlaylistRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> createdAt;
  const PlaylistsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PlaylistsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.createdAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<PlaylistRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PlaylistsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? createdAt,
  }) {
    return PlaylistsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PlaylistSongsTable extends PlaylistSongs
    with TableInfo<$PlaylistSongsTable, PlaylistSongRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlaylistSongsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _playlistIdMeta = const VerificationMeta(
    'playlistId',
  );
  @override
  late final GeneratedColumn<int> playlistId = GeneratedColumn<int>(
    'playlist_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES playlists (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _uriMeta = const VerificationMeta('uri');
  @override
  late final GeneratedColumn<String> uri = GeneratedColumn<String>(
    'uri',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _artistMeta = const VerificationMeta('artist');
  @override
  late final GeneratedColumn<String> artist = GeneratedColumn<String>(
    'artist',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sortMeta = const VerificationMeta('sort');
  @override
  late final GeneratedColumn<int> sort = GeneratedColumn<int>(
    'sort',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    playlistId,
    uri,
    title,
    artist,
    sort,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'playlist_songs';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlaylistSongRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('playlist_id')) {
      context.handle(
        _playlistIdMeta,
        playlistId.isAcceptableOrUnknown(data['playlist_id']!, _playlistIdMeta),
      );
    } else if (isInserting) {
      context.missing(_playlistIdMeta);
    }
    if (data.containsKey('uri')) {
      context.handle(
        _uriMeta,
        uri.isAcceptableOrUnknown(data['uri']!, _uriMeta),
      );
    } else if (isInserting) {
      context.missing(_uriMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('artist')) {
      context.handle(
        _artistMeta,
        artist.isAcceptableOrUnknown(data['artist']!, _artistMeta),
      );
    }
    if (data.containsKey('sort')) {
      context.handle(
        _sortMeta,
        sort.isAcceptableOrUnknown(data['sort']!, _sortMeta),
      );
    } else if (isInserting) {
      context.missing(_sortMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PlaylistSongRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlaylistSongRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      playlistId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}playlist_id'],
      )!,
      uri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uri'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      artist: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}artist'],
      ),
      sort: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort'],
      )!,
    );
  }

  @override
  $PlaylistSongsTable createAlias(String alias) {
    return $PlaylistSongsTable(attachedDatabase, alias);
  }
}

class PlaylistSongRow extends DataClass implements Insertable<PlaylistSongRow> {
  final int id;
  final int playlistId;
  final String uri;
  final String title;
  final String? artist;
  final int sort;
  const PlaylistSongRow({
    required this.id,
    required this.playlistId,
    required this.uri,
    required this.title,
    this.artist,
    required this.sort,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['playlist_id'] = Variable<int>(playlistId);
    map['uri'] = Variable<String>(uri);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || artist != null) {
      map['artist'] = Variable<String>(artist);
    }
    map['sort'] = Variable<int>(sort);
    return map;
  }

  PlaylistSongsCompanion toCompanion(bool nullToAbsent) {
    return PlaylistSongsCompanion(
      id: Value(id),
      playlistId: Value(playlistId),
      uri: Value(uri),
      title: Value(title),
      artist: artist == null && nullToAbsent
          ? const Value.absent()
          : Value(artist),
      sort: Value(sort),
    );
  }

  factory PlaylistSongRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlaylistSongRow(
      id: serializer.fromJson<int>(json['id']),
      playlistId: serializer.fromJson<int>(json['playlistId']),
      uri: serializer.fromJson<String>(json['uri']),
      title: serializer.fromJson<String>(json['title']),
      artist: serializer.fromJson<String?>(json['artist']),
      sort: serializer.fromJson<int>(json['sort']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'playlistId': serializer.toJson<int>(playlistId),
      'uri': serializer.toJson<String>(uri),
      'title': serializer.toJson<String>(title),
      'artist': serializer.toJson<String?>(artist),
      'sort': serializer.toJson<int>(sort),
    };
  }

  PlaylistSongRow copyWith({
    int? id,
    int? playlistId,
    String? uri,
    String? title,
    Value<String?> artist = const Value.absent(),
    int? sort,
  }) => PlaylistSongRow(
    id: id ?? this.id,
    playlistId: playlistId ?? this.playlistId,
    uri: uri ?? this.uri,
    title: title ?? this.title,
    artist: artist.present ? artist.value : this.artist,
    sort: sort ?? this.sort,
  );
  PlaylistSongRow copyWithCompanion(PlaylistSongsCompanion data) {
    return PlaylistSongRow(
      id: data.id.present ? data.id.value : this.id,
      playlistId: data.playlistId.present
          ? data.playlistId.value
          : this.playlistId,
      uri: data.uri.present ? data.uri.value : this.uri,
      title: data.title.present ? data.title.value : this.title,
      artist: data.artist.present ? data.artist.value : this.artist,
      sort: data.sort.present ? data.sort.value : this.sort,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistSongRow(')
          ..write('id: $id, ')
          ..write('playlistId: $playlistId, ')
          ..write('uri: $uri, ')
          ..write('title: $title, ')
          ..write('artist: $artist, ')
          ..write('sort: $sort')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, playlistId, uri, title, artist, sort);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlaylistSongRow &&
          other.id == this.id &&
          other.playlistId == this.playlistId &&
          other.uri == this.uri &&
          other.title == this.title &&
          other.artist == this.artist &&
          other.sort == this.sort);
}

class PlaylistSongsCompanion extends UpdateCompanion<PlaylistSongRow> {
  final Value<int> id;
  final Value<int> playlistId;
  final Value<String> uri;
  final Value<String> title;
  final Value<String?> artist;
  final Value<int> sort;
  const PlaylistSongsCompanion({
    this.id = const Value.absent(),
    this.playlistId = const Value.absent(),
    this.uri = const Value.absent(),
    this.title = const Value.absent(),
    this.artist = const Value.absent(),
    this.sort = const Value.absent(),
  });
  PlaylistSongsCompanion.insert({
    this.id = const Value.absent(),
    required int playlistId,
    required String uri,
    required String title,
    this.artist = const Value.absent(),
    required int sort,
  }) : playlistId = Value(playlistId),
       uri = Value(uri),
       title = Value(title),
       sort = Value(sort);
  static Insertable<PlaylistSongRow> custom({
    Expression<int>? id,
    Expression<int>? playlistId,
    Expression<String>? uri,
    Expression<String>? title,
    Expression<String>? artist,
    Expression<int>? sort,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (playlistId != null) 'playlist_id': playlistId,
      if (uri != null) 'uri': uri,
      if (title != null) 'title': title,
      if (artist != null) 'artist': artist,
      if (sort != null) 'sort': sort,
    });
  }

  PlaylistSongsCompanion copyWith({
    Value<int>? id,
    Value<int>? playlistId,
    Value<String>? uri,
    Value<String>? title,
    Value<String?>? artist,
    Value<int>? sort,
  }) {
    return PlaylistSongsCompanion(
      id: id ?? this.id,
      playlistId: playlistId ?? this.playlistId,
      uri: uri ?? this.uri,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      sort: sort ?? this.sort,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (playlistId.present) {
      map['playlist_id'] = Variable<int>(playlistId.value);
    }
    if (uri.present) {
      map['uri'] = Variable<String>(uri.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (artist.present) {
      map['artist'] = Variable<String>(artist.value);
    }
    if (sort.present) {
      map['sort'] = Variable<int>(sort.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlaylistSongsCompanion(')
          ..write('id: $id, ')
          ..write('playlistId: $playlistId, ')
          ..write('uri: $uri, ')
          ..write('title: $title, ')
          ..write('artist: $artist, ')
          ..write('sort: $sort')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SettingsTable settings = $SettingsTable(this);
  late final $ExercisesTable exercises = $ExercisesTable(this);
  late final $RoutinesTable routines = $RoutinesTable(this);
  late final $RoutineExercisesTable routineExercises = $RoutineExercisesTable(
    this,
  );
  late final $ProgramsTable programs = $ProgramsTable(this);
  late final $ProgramDaysTable programDays = $ProgramDaysTable(this);
  late final $WorkoutsTable workouts = $WorkoutsTable(this);
  late final $WorkoutExercisesTable workoutExercises = $WorkoutExercisesTable(
    this,
  );
  late final $WorkoutSetsTable workoutSets = $WorkoutSetsTable(this);
  late final $BodyEntriesTable bodyEntries = $BodyEntriesTable(this);
  late final $StepWatermarksTable stepWatermarks = $StepWatermarksTable(this);
  late final $DailyStepsTable dailySteps = $DailyStepsTable(this);
  late final $HourlyStepsTable hourlySteps = $HourlyStepsTable(this);
  late final $WaterLogsTable waterLogs = $WaterLogsTable(this);
  late final $FoodsTable foods = $FoodsTable(this);
  late final $FoodLogsTable foodLogs = $FoodLogsTable(this);
  late final $PlacesTable places = $PlacesTable(this);
  late final $SleepLogsTable sleepLogs = $SleepLogsTable(this);
  late final $CycleStartsTable cycleStarts = $CycleStartsTable(this);
  late final $ProgressPhotosTable progressPhotos = $ProgressPhotosTable(this);
  late final $BikeRidesTable bikeRides = $BikeRidesTable(this);
  late final $ActivitiesTable activities = $ActivitiesTable(this);
  late final $MomentsTable moments = $MomentsTable(this);
  late final $TripsTable trips = $TripsTable(this);
  late final $FastsTable fasts = $FastsTable(this);
  late final $RepeatFoodsTable repeatFoods = $RepeatFoodsTable(this);
  late final $FoodUnitsTable foodUnits = $FoodUnitsTable(this);
  late final $PlaylistsTable playlists = $PlaylistsTable(this);
  late final $PlaylistSongsTable playlistSongs = $PlaylistSongsTable(this);
  late final Index routineExercisesRoutine = Index(
    'routine_exercises_routine',
    'CREATE INDEX routine_exercises_routine ON routine_exercises (routine_id)',
  );
  late final Index workoutsEndedStarted = Index(
    'workouts_ended_started',
    'CREATE INDEX workouts_ended_started ON workouts (ended_at, started_at)',
  );
  late final Index workoutExercisesWorkout = Index(
    'workout_exercises_workout',
    'CREATE INDEX workout_exercises_workout ON workout_exercises (workout_id)',
  );
  late final Index workoutExercisesExercise = Index(
    'workout_exercises_exercise',
    'CREATE INDEX workout_exercises_exercise ON workout_exercises (exercise_id)',
  );
  late final Index workoutSetsItem = Index(
    'workout_sets_item',
    'CREATE INDEX workout_sets_item ON workout_sets (workout_exercise_id)',
  );
  late final Index bodyEntriesMetricTime = Index(
    'body_entries_metric_time',
    'CREATE INDEX body_entries_metric_time ON body_entries (metric, measured_at)',
  );
  late final Index waterLogsTime = Index(
    'water_logs_time',
    'CREATE INDEX water_logs_time ON water_logs (logged_at)',
  );
  late final Index foodLogsDay = Index(
    'food_logs_day',
    'CREATE INDEX food_logs_day ON food_logs (day)',
  );
  late final Index foodLogsFood = Index(
    'food_logs_food',
    'CREATE INDEX food_logs_food ON food_logs (food_id)',
  );
  late final Index programDaysProgram = Index(
    'program_days_program',
    'CREATE INDEX program_days_program ON program_days (program_id)',
  );
  late final Index sleepLogsWoke = Index(
    'sleep_logs_woke',
    'CREATE INDEX sleep_logs_woke ON sleep_logs (woke_at)',
  );
  late final Index bikeRidesTime = Index(
    'bike_rides_time',
    'CREATE INDEX bike_rides_time ON bike_rides (started_at)',
  );
  late final Index activitiesTime = Index(
    'activities_time',
    'CREATE INDEX activities_time ON activities (started_at)',
  );
  late final Index momentsTime = Index(
    'moments_time',
    'CREATE INDEX moments_time ON moments (taken_at)',
  );
  late final Index tripsTime = Index(
    'trips_time',
    'CREATE INDEX trips_time ON trips (started_at)',
  );
  late final Index fastsTime = Index(
    'fasts_time',
    'CREATE INDEX fasts_time ON fasts (started_at)',
  );
  late final Index foodUnitsFood = Index(
    'food_units_food',
    'CREATE INDEX food_units_food ON food_units (food_id)',
  );
  late final Index playlistSongsList = Index(
    'playlist_songs_list',
    'CREATE INDEX playlist_songs_list ON playlist_songs (playlist_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    settings,
    exercises,
    routines,
    routineExercises,
    programs,
    programDays,
    workouts,
    workoutExercises,
    workoutSets,
    bodyEntries,
    stepWatermarks,
    dailySteps,
    hourlySteps,
    waterLogs,
    foods,
    foodLogs,
    places,
    sleepLogs,
    cycleStarts,
    progressPhotos,
    bikeRides,
    activities,
    moments,
    trips,
    fasts,
    repeatFoods,
    foodUnits,
    playlists,
    playlistSongs,
    routineExercisesRoutine,
    workoutsEndedStarted,
    workoutExercisesWorkout,
    workoutExercisesExercise,
    workoutSetsItem,
    bodyEntriesMetricTime,
    waterLogsTime,
    foodLogsDay,
    foodLogsFood,
    programDaysProgram,
    sleepLogsWoke,
    bikeRidesTime,
    activitiesTime,
    momentsTime,
    tripsTime,
    fastsTime,
    foodUnitsFood,
    playlistSongsList,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('routine_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'programs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('program_days', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('program_days', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'routines',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workouts', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'program_days',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workouts', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workouts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_sets', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'foods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('food_logs', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workouts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('moments', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'foods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('repeat_foods', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'foods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('food_units', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'playlists',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('playlist_songs', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<UnitSystem> unitSystem,
      Value<int?> heightMm,
      Value<int> dailyStepGoal,
      Value<bool> allDaySteps,
      Value<int> defaultRestSeconds,
      Value<int> waterGoalMl,
      Value<String> waterPresetsMl,
      Value<int?> calorieGoal,
      Value<int?> proteinGoalG,
      Value<int?> carbsGoalG,
      Value<int?> fatGoalG,
      Value<int?> birthYear,
      Value<Sex?> sex,
      Value<ActivityLevel?> activityLevel,
      Value<int?> activePlaceId,
      Value<bool> lowImpactOnly,
      Value<WeightGoal?> weightGoal,
      Value<int?> targetWeightGrams,
      Value<int?> weeklyChangeGrams,
      Value<int?> goalStartWeightGrams,
      Value<DateTime?> goalSetAt,
      Value<int?> trainingDaysPerWeek,
      Value<DietType?> dietType,
      Value<DateTime?> lastCheckInAt,
      Value<int?> workoutReminderMinute,
      Value<int> workoutReminderDays,
      Value<bool> waterReminders,
      Value<int> waterIntervalMinutes,
      Value<int> waterStartMinute,
      Value<int> waterEndMinute,
      Value<bool> waterInNotificationBar,
      Value<bool> mealReminders,
      Value<bool> autoSleep,
      Value<String> fontFamily,
      Value<String?> dreamBodyPath,
      Value<int?> bedtimeReminderMinute,
      Value<int?> weighInReminderMinute,
      Value<int> weighInReminderWeekday,
      Value<bool> cycleTracking,
      Value<bool> healthConnect,
      Value<bool> exerciseAnimations,
      Value<bool> setupDone,
      Value<bool> tipsSeen,
      Value<bool> swipeHintDone,
      Value<bool> holdHintDone,
      Value<String> navStyle,
      Value<String> tabBarStyle,
      Value<bool> tabLabels,
      Value<int> navExtraInset,
      Value<String?> holdShortcuts,
      Value<bool> holdTabs,
      Value<String> glassBackdrop,
      Value<bool> restRing,
      Value<String> accentColor,
      Value<DateTime?> fastStartedAt,
      Value<int> fastHours,
      Value<bool> voiceCues,
      Value<String?> sleepPending,
      Value<String> energyUnit,
      Value<int?> photoReminderMinute,
      Value<String?> heartRateDevice,
      Value<String?> heartRateName,
      Value<String?> musicSound,
      Value<String?> musicTracks,
      Value<bool> conectrAi,
      Value<String> aiAnswers,
      Value<bool> conectrBackup,
      Value<bool> conectrTrips,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<int> id,
      Value<String> themeMode,
      Value<UnitSystem> unitSystem,
      Value<int?> heightMm,
      Value<int> dailyStepGoal,
      Value<bool> allDaySteps,
      Value<int> defaultRestSeconds,
      Value<int> waterGoalMl,
      Value<String> waterPresetsMl,
      Value<int?> calorieGoal,
      Value<int?> proteinGoalG,
      Value<int?> carbsGoalG,
      Value<int?> fatGoalG,
      Value<int?> birthYear,
      Value<Sex?> sex,
      Value<ActivityLevel?> activityLevel,
      Value<int?> activePlaceId,
      Value<bool> lowImpactOnly,
      Value<WeightGoal?> weightGoal,
      Value<int?> targetWeightGrams,
      Value<int?> weeklyChangeGrams,
      Value<int?> goalStartWeightGrams,
      Value<DateTime?> goalSetAt,
      Value<int?> trainingDaysPerWeek,
      Value<DietType?> dietType,
      Value<DateTime?> lastCheckInAt,
      Value<int?> workoutReminderMinute,
      Value<int> workoutReminderDays,
      Value<bool> waterReminders,
      Value<int> waterIntervalMinutes,
      Value<int> waterStartMinute,
      Value<int> waterEndMinute,
      Value<bool> waterInNotificationBar,
      Value<bool> mealReminders,
      Value<bool> autoSleep,
      Value<String> fontFamily,
      Value<String?> dreamBodyPath,
      Value<int?> bedtimeReminderMinute,
      Value<int?> weighInReminderMinute,
      Value<int> weighInReminderWeekday,
      Value<bool> cycleTracking,
      Value<bool> healthConnect,
      Value<bool> exerciseAnimations,
      Value<bool> setupDone,
      Value<bool> tipsSeen,
      Value<bool> swipeHintDone,
      Value<bool> holdHintDone,
      Value<String> navStyle,
      Value<String> tabBarStyle,
      Value<bool> tabLabels,
      Value<int> navExtraInset,
      Value<String?> holdShortcuts,
      Value<bool> holdTabs,
      Value<String> glassBackdrop,
      Value<bool> restRing,
      Value<String> accentColor,
      Value<DateTime?> fastStartedAt,
      Value<int> fastHours,
      Value<bool> voiceCues,
      Value<String?> sleepPending,
      Value<String> energyUnit,
      Value<int?> photoReminderMinute,
      Value<String?> heartRateDevice,
      Value<String?> heartRateName,
      Value<String?> musicSound,
      Value<String?> musicTracks,
      Value<bool> conectrAi,
      Value<String> aiAnswers,
      Value<bool> conectrBackup,
      Value<bool> conectrTrips,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<UnitSystem, UnitSystem, String>
  get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get heightMm => $composableBuilder(
    column: $table.heightMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyStepGoal => $composableBuilder(
    column: $table.dailyStepGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allDaySteps => $composableBuilder(
    column: $table.allDaySteps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get defaultRestSeconds => $composableBuilder(
    column: $table.defaultRestSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterGoalMl => $composableBuilder(
    column: $table.waterGoalMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get waterPresetsMl => $composableBuilder(
    column: $table.waterPresetsMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get calorieGoal => $composableBuilder(
    column: $table.calorieGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proteinGoalG => $composableBuilder(
    column: $table.proteinGoalG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carbsGoalG => $composableBuilder(
    column: $table.carbsGoalG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatGoalG => $composableBuilder(
    column: $table.fatGoalG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Sex?, Sex, String> get sex =>
      $composableBuilder(
        column: $table.sex,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<ActivityLevel?, ActivityLevel, String>
  get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get activePlaceId => $composableBuilder(
    column: $table.activePlaceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get lowImpactOnly => $composableBuilder(
    column: $table.lowImpactOnly,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<WeightGoal?, WeightGoal, String>
  get weightGoal => $composableBuilder(
    column: $table.weightGoal,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get targetWeightGrams => $composableBuilder(
    column: $table.targetWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weeklyChangeGrams => $composableBuilder(
    column: $table.weeklyChangeGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get goalStartWeightGrams => $composableBuilder(
    column: $table.goalStartWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get goalSetAt => $composableBuilder(
    column: $table.goalSetAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get trainingDaysPerWeek => $composableBuilder(
    column: $table.trainingDaysPerWeek,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<DietType?, DietType, String> get dietType =>
      $composableBuilder(
        column: $table.dietType,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get lastCheckInAt => $composableBuilder(
    column: $table.lastCheckInAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get workoutReminderMinute => $composableBuilder(
    column: $table.workoutReminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get workoutReminderDays => $composableBuilder(
    column: $table.workoutReminderDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get waterReminders => $composableBuilder(
    column: $table.waterReminders,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterIntervalMinutes => $composableBuilder(
    column: $table.waterIntervalMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterStartMinute => $composableBuilder(
    column: $table.waterStartMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterEndMinute => $composableBuilder(
    column: $table.waterEndMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get waterInNotificationBar => $composableBuilder(
    column: $table.waterInNotificationBar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get mealReminders => $composableBuilder(
    column: $table.mealReminders,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoSleep => $composableBuilder(
    column: $table.autoSleep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fontFamily => $composableBuilder(
    column: $table.fontFamily,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dreamBodyPath => $composableBuilder(
    column: $table.dreamBodyPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bedtimeReminderMinute => $composableBuilder(
    column: $table.bedtimeReminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weighInReminderMinute => $composableBuilder(
    column: $table.weighInReminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weighInReminderWeekday => $composableBuilder(
    column: $table.weighInReminderWeekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get cycleTracking => $composableBuilder(
    column: $table.cycleTracking,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get healthConnect => $composableBuilder(
    column: $table.healthConnect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get exerciseAnimations => $composableBuilder(
    column: $table.exerciseAnimations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get setupDone => $composableBuilder(
    column: $table.setupDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tipsSeen => $composableBuilder(
    column: $table.tipsSeen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get swipeHintDone => $composableBuilder(
    column: $table.swipeHintDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get holdHintDone => $composableBuilder(
    column: $table.holdHintDone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get navStyle => $composableBuilder(
    column: $table.navStyle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tabBarStyle => $composableBuilder(
    column: $table.tabBarStyle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get tabLabels => $composableBuilder(
    column: $table.tabLabels,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get navExtraInset => $composableBuilder(
    column: $table.navExtraInset,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get holdShortcuts => $composableBuilder(
    column: $table.holdShortcuts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get holdTabs => $composableBuilder(
    column: $table.holdTabs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get glassBackdrop => $composableBuilder(
    column: $table.glassBackdrop,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get restRing => $composableBuilder(
    column: $table.restRing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accentColor => $composableBuilder(
    column: $table.accentColor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fastStartedAt => $composableBuilder(
    column: $table.fastStartedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fastHours => $composableBuilder(
    column: $table.fastHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get voiceCues => $composableBuilder(
    column: $table.voiceCues,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sleepPending => $composableBuilder(
    column: $table.sleepPending,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get energyUnit => $composableBuilder(
    column: $table.energyUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get photoReminderMinute => $composableBuilder(
    column: $table.photoReminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heartRateDevice => $composableBuilder(
    column: $table.heartRateDevice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get heartRateName => $composableBuilder(
    column: $table.heartRateName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get musicSound => $composableBuilder(
    column: $table.musicSound,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get musicTracks => $composableBuilder(
    column: $table.musicTracks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get conectrAi => $composableBuilder(
    column: $table.conectrAi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aiAnswers => $composableBuilder(
    column: $table.aiAnswers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get conectrBackup => $composableBuilder(
    column: $table.conectrBackup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get conectrTrips => $composableBuilder(
    column: $table.conectrTrips,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unitSystem => $composableBuilder(
    column: $table.unitSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get heightMm => $composableBuilder(
    column: $table.heightMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyStepGoal => $composableBuilder(
    column: $table.dailyStepGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allDaySteps => $composableBuilder(
    column: $table.allDaySteps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get defaultRestSeconds => $composableBuilder(
    column: $table.defaultRestSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterGoalMl => $composableBuilder(
    column: $table.waterGoalMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get waterPresetsMl => $composableBuilder(
    column: $table.waterPresetsMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get calorieGoal => $composableBuilder(
    column: $table.calorieGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proteinGoalG => $composableBuilder(
    column: $table.proteinGoalG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carbsGoalG => $composableBuilder(
    column: $table.carbsGoalG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatGoalG => $composableBuilder(
    column: $table.fatGoalG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sex => $composableBuilder(
    column: $table.sex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityLevel => $composableBuilder(
    column: $table.activityLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activePlaceId => $composableBuilder(
    column: $table.activePlaceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get lowImpactOnly => $composableBuilder(
    column: $table.lowImpactOnly,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weightGoal => $composableBuilder(
    column: $table.weightGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetWeightGrams => $composableBuilder(
    column: $table.targetWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weeklyChangeGrams => $composableBuilder(
    column: $table.weeklyChangeGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get goalStartWeightGrams => $composableBuilder(
    column: $table.goalStartWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get goalSetAt => $composableBuilder(
    column: $table.goalSetAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trainingDaysPerWeek => $composableBuilder(
    column: $table.trainingDaysPerWeek,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dietType => $composableBuilder(
    column: $table.dietType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCheckInAt => $composableBuilder(
    column: $table.lastCheckInAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get workoutReminderMinute => $composableBuilder(
    column: $table.workoutReminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get workoutReminderDays => $composableBuilder(
    column: $table.workoutReminderDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get waterReminders => $composableBuilder(
    column: $table.waterReminders,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterIntervalMinutes => $composableBuilder(
    column: $table.waterIntervalMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterStartMinute => $composableBuilder(
    column: $table.waterStartMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterEndMinute => $composableBuilder(
    column: $table.waterEndMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get waterInNotificationBar => $composableBuilder(
    column: $table.waterInNotificationBar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get mealReminders => $composableBuilder(
    column: $table.mealReminders,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoSleep => $composableBuilder(
    column: $table.autoSleep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fontFamily => $composableBuilder(
    column: $table.fontFamily,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dreamBodyPath => $composableBuilder(
    column: $table.dreamBodyPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bedtimeReminderMinute => $composableBuilder(
    column: $table.bedtimeReminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weighInReminderMinute => $composableBuilder(
    column: $table.weighInReminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weighInReminderWeekday => $composableBuilder(
    column: $table.weighInReminderWeekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get cycleTracking => $composableBuilder(
    column: $table.cycleTracking,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get healthConnect => $composableBuilder(
    column: $table.healthConnect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get exerciseAnimations => $composableBuilder(
    column: $table.exerciseAnimations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get setupDone => $composableBuilder(
    column: $table.setupDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tipsSeen => $composableBuilder(
    column: $table.tipsSeen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get swipeHintDone => $composableBuilder(
    column: $table.swipeHintDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get holdHintDone => $composableBuilder(
    column: $table.holdHintDone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get navStyle => $composableBuilder(
    column: $table.navStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tabBarStyle => $composableBuilder(
    column: $table.tabBarStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get tabLabels => $composableBuilder(
    column: $table.tabLabels,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get navExtraInset => $composableBuilder(
    column: $table.navExtraInset,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get holdShortcuts => $composableBuilder(
    column: $table.holdShortcuts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get holdTabs => $composableBuilder(
    column: $table.holdTabs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get glassBackdrop => $composableBuilder(
    column: $table.glassBackdrop,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get restRing => $composableBuilder(
    column: $table.restRing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accentColor => $composableBuilder(
    column: $table.accentColor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fastStartedAt => $composableBuilder(
    column: $table.fastStartedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fastHours => $composableBuilder(
    column: $table.fastHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get voiceCues => $composableBuilder(
    column: $table.voiceCues,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sleepPending => $composableBuilder(
    column: $table.sleepPending,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get energyUnit => $composableBuilder(
    column: $table.energyUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get photoReminderMinute => $composableBuilder(
    column: $table.photoReminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heartRateDevice => $composableBuilder(
    column: $table.heartRateDevice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get heartRateName => $composableBuilder(
    column: $table.heartRateName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get musicSound => $composableBuilder(
    column: $table.musicSound,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get musicTracks => $composableBuilder(
    column: $table.musicTracks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get conectrAi => $composableBuilder(
    column: $table.conectrAi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aiAnswers => $composableBuilder(
    column: $table.aiAnswers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get conectrBackup => $composableBuilder(
    column: $table.conectrBackup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get conectrTrips => $composableBuilder(
    column: $table.conectrTrips,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UnitSystem, String> get unitSystem =>
      $composableBuilder(
        column: $table.unitSystem,
        builder: (column) => column,
      );

  GeneratedColumn<int> get heightMm =>
      $composableBuilder(column: $table.heightMm, builder: (column) => column);

  GeneratedColumn<int> get dailyStepGoal => $composableBuilder(
    column: $table.dailyStepGoal,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allDaySteps => $composableBuilder(
    column: $table.allDaySteps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get defaultRestSeconds => $composableBuilder(
    column: $table.defaultRestSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterGoalMl => $composableBuilder(
    column: $table.waterGoalMl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get waterPresetsMl => $composableBuilder(
    column: $table.waterPresetsMl,
    builder: (column) => column,
  );

  GeneratedColumn<int> get calorieGoal => $composableBuilder(
    column: $table.calorieGoal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get proteinGoalG => $composableBuilder(
    column: $table.proteinGoalG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carbsGoalG => $composableBuilder(
    column: $table.carbsGoalG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fatGoalG =>
      $composableBuilder(column: $table.fatGoalG, builder: (column) => column);

  GeneratedColumn<int> get birthYear =>
      $composableBuilder(column: $table.birthYear, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Sex?, String> get sex =>
      $composableBuilder(column: $table.sex, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ActivityLevel?, String> get activityLevel =>
      $composableBuilder(
        column: $table.activityLevel,
        builder: (column) => column,
      );

  GeneratedColumn<int> get activePlaceId => $composableBuilder(
    column: $table.activePlaceId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get lowImpactOnly => $composableBuilder(
    column: $table.lowImpactOnly,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<WeightGoal?, String> get weightGoal =>
      $composableBuilder(
        column: $table.weightGoal,
        builder: (column) => column,
      );

  GeneratedColumn<int> get targetWeightGrams => $composableBuilder(
    column: $table.targetWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weeklyChangeGrams => $composableBuilder(
    column: $table.weeklyChangeGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get goalStartWeightGrams => $composableBuilder(
    column: $table.goalStartWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get goalSetAt =>
      $composableBuilder(column: $table.goalSetAt, builder: (column) => column);

  GeneratedColumn<int> get trainingDaysPerWeek => $composableBuilder(
    column: $table.trainingDaysPerWeek,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<DietType?, String> get dietType =>
      $composableBuilder(column: $table.dietType, builder: (column) => column);

  GeneratedColumn<DateTime> get lastCheckInAt => $composableBuilder(
    column: $table.lastCheckInAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get workoutReminderMinute => $composableBuilder(
    column: $table.workoutReminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get workoutReminderDays => $composableBuilder(
    column: $table.workoutReminderDays,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get waterReminders => $composableBuilder(
    column: $table.waterReminders,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterIntervalMinutes => $composableBuilder(
    column: $table.waterIntervalMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterStartMinute => $composableBuilder(
    column: $table.waterStartMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waterEndMinute => $composableBuilder(
    column: $table.waterEndMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get waterInNotificationBar => $composableBuilder(
    column: $table.waterInNotificationBar,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get mealReminders => $composableBuilder(
    column: $table.mealReminders,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoSleep =>
      $composableBuilder(column: $table.autoSleep, builder: (column) => column);

  GeneratedColumn<String> get fontFamily => $composableBuilder(
    column: $table.fontFamily,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dreamBodyPath => $composableBuilder(
    column: $table.dreamBodyPath,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bedtimeReminderMinute => $composableBuilder(
    column: $table.bedtimeReminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weighInReminderMinute => $composableBuilder(
    column: $table.weighInReminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weighInReminderWeekday => $composableBuilder(
    column: $table.weighInReminderWeekday,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get cycleTracking => $composableBuilder(
    column: $table.cycleTracking,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get healthConnect => $composableBuilder(
    column: $table.healthConnect,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get exerciseAnimations => $composableBuilder(
    column: $table.exerciseAnimations,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get setupDone =>
      $composableBuilder(column: $table.setupDone, builder: (column) => column);

  GeneratedColumn<bool> get tipsSeen =>
      $composableBuilder(column: $table.tipsSeen, builder: (column) => column);

  GeneratedColumn<bool> get swipeHintDone => $composableBuilder(
    column: $table.swipeHintDone,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get holdHintDone => $composableBuilder(
    column: $table.holdHintDone,
    builder: (column) => column,
  );

  GeneratedColumn<String> get navStyle =>
      $composableBuilder(column: $table.navStyle, builder: (column) => column);

  GeneratedColumn<String> get tabBarStyle => $composableBuilder(
    column: $table.tabBarStyle,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get tabLabels =>
      $composableBuilder(column: $table.tabLabels, builder: (column) => column);

  GeneratedColumn<int> get navExtraInset => $composableBuilder(
    column: $table.navExtraInset,
    builder: (column) => column,
  );

  GeneratedColumn<String> get holdShortcuts => $composableBuilder(
    column: $table.holdShortcuts,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get holdTabs =>
      $composableBuilder(column: $table.holdTabs, builder: (column) => column);

  GeneratedColumn<String> get glassBackdrop => $composableBuilder(
    column: $table.glassBackdrop,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get restRing =>
      $composableBuilder(column: $table.restRing, builder: (column) => column);

  GeneratedColumn<String> get accentColor => $composableBuilder(
    column: $table.accentColor,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get fastStartedAt => $composableBuilder(
    column: $table.fastStartedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fastHours =>
      $composableBuilder(column: $table.fastHours, builder: (column) => column);

  GeneratedColumn<bool> get voiceCues =>
      $composableBuilder(column: $table.voiceCues, builder: (column) => column);

  GeneratedColumn<String> get sleepPending => $composableBuilder(
    column: $table.sleepPending,
    builder: (column) => column,
  );

  GeneratedColumn<String> get energyUnit => $composableBuilder(
    column: $table.energyUnit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get photoReminderMinute => $composableBuilder(
    column: $table.photoReminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<String> get heartRateDevice => $composableBuilder(
    column: $table.heartRateDevice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get heartRateName => $composableBuilder(
    column: $table.heartRateName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get musicSound => $composableBuilder(
    column: $table.musicSound,
    builder: (column) => column,
  );

  GeneratedColumn<String> get musicTracks => $composableBuilder(
    column: $table.musicTracks,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get conectrAi =>
      $composableBuilder(column: $table.conectrAi, builder: (column) => column);

  GeneratedColumn<String> get aiAnswers =>
      $composableBuilder(column: $table.aiAnswers, builder: (column) => column);

  GeneratedColumn<bool> get conectrBackup => $composableBuilder(
    column: $table.conectrBackup,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get conectrTrips => $composableBuilder(
    column: $table.conectrTrips,
    builder: (column) => column,
  );
}

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          SettingRow,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            SettingRow,
            BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>,
          ),
          SettingRow,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<UnitSystem> unitSystem = const Value.absent(),
                Value<int?> heightMm = const Value.absent(),
                Value<int> dailyStepGoal = const Value.absent(),
                Value<bool> allDaySteps = const Value.absent(),
                Value<int> defaultRestSeconds = const Value.absent(),
                Value<int> waterGoalMl = const Value.absent(),
                Value<String> waterPresetsMl = const Value.absent(),
                Value<int?> calorieGoal = const Value.absent(),
                Value<int?> proteinGoalG = const Value.absent(),
                Value<int?> carbsGoalG = const Value.absent(),
                Value<int?> fatGoalG = const Value.absent(),
                Value<int?> birthYear = const Value.absent(),
                Value<Sex?> sex = const Value.absent(),
                Value<ActivityLevel?> activityLevel = const Value.absent(),
                Value<int?> activePlaceId = const Value.absent(),
                Value<bool> lowImpactOnly = const Value.absent(),
                Value<WeightGoal?> weightGoal = const Value.absent(),
                Value<int?> targetWeightGrams = const Value.absent(),
                Value<int?> weeklyChangeGrams = const Value.absent(),
                Value<int?> goalStartWeightGrams = const Value.absent(),
                Value<DateTime?> goalSetAt = const Value.absent(),
                Value<int?> trainingDaysPerWeek = const Value.absent(),
                Value<DietType?> dietType = const Value.absent(),
                Value<DateTime?> lastCheckInAt = const Value.absent(),
                Value<int?> workoutReminderMinute = const Value.absent(),
                Value<int> workoutReminderDays = const Value.absent(),
                Value<bool> waterReminders = const Value.absent(),
                Value<int> waterIntervalMinutes = const Value.absent(),
                Value<int> waterStartMinute = const Value.absent(),
                Value<int> waterEndMinute = const Value.absent(),
                Value<bool> waterInNotificationBar = const Value.absent(),
                Value<bool> mealReminders = const Value.absent(),
                Value<bool> autoSleep = const Value.absent(),
                Value<String> fontFamily = const Value.absent(),
                Value<String?> dreamBodyPath = const Value.absent(),
                Value<int?> bedtimeReminderMinute = const Value.absent(),
                Value<int?> weighInReminderMinute = const Value.absent(),
                Value<int> weighInReminderWeekday = const Value.absent(),
                Value<bool> cycleTracking = const Value.absent(),
                Value<bool> healthConnect = const Value.absent(),
                Value<bool> exerciseAnimations = const Value.absent(),
                Value<bool> setupDone = const Value.absent(),
                Value<bool> tipsSeen = const Value.absent(),
                Value<bool> swipeHintDone = const Value.absent(),
                Value<bool> holdHintDone = const Value.absent(),
                Value<String> navStyle = const Value.absent(),
                Value<String> tabBarStyle = const Value.absent(),
                Value<bool> tabLabels = const Value.absent(),
                Value<int> navExtraInset = const Value.absent(),
                Value<String?> holdShortcuts = const Value.absent(),
                Value<bool> holdTabs = const Value.absent(),
                Value<String> glassBackdrop = const Value.absent(),
                Value<bool> restRing = const Value.absent(),
                Value<String> accentColor = const Value.absent(),
                Value<DateTime?> fastStartedAt = const Value.absent(),
                Value<int> fastHours = const Value.absent(),
                Value<bool> voiceCues = const Value.absent(),
                Value<String?> sleepPending = const Value.absent(),
                Value<String> energyUnit = const Value.absent(),
                Value<int?> photoReminderMinute = const Value.absent(),
                Value<String?> heartRateDevice = const Value.absent(),
                Value<String?> heartRateName = const Value.absent(),
                Value<String?> musicSound = const Value.absent(),
                Value<String?> musicTracks = const Value.absent(),
                Value<bool> conectrAi = const Value.absent(),
                Value<String> aiAnswers = const Value.absent(),
                Value<bool> conectrBackup = const Value.absent(),
                Value<bool> conectrTrips = const Value.absent(),
              }) => SettingsCompanion(
                id: id,
                themeMode: themeMode,
                unitSystem: unitSystem,
                heightMm: heightMm,
                dailyStepGoal: dailyStepGoal,
                allDaySteps: allDaySteps,
                defaultRestSeconds: defaultRestSeconds,
                waterGoalMl: waterGoalMl,
                waterPresetsMl: waterPresetsMl,
                calorieGoal: calorieGoal,
                proteinGoalG: proteinGoalG,
                carbsGoalG: carbsGoalG,
                fatGoalG: fatGoalG,
                birthYear: birthYear,
                sex: sex,
                activityLevel: activityLevel,
                activePlaceId: activePlaceId,
                lowImpactOnly: lowImpactOnly,
                weightGoal: weightGoal,
                targetWeightGrams: targetWeightGrams,
                weeklyChangeGrams: weeklyChangeGrams,
                goalStartWeightGrams: goalStartWeightGrams,
                goalSetAt: goalSetAt,
                trainingDaysPerWeek: trainingDaysPerWeek,
                dietType: dietType,
                lastCheckInAt: lastCheckInAt,
                workoutReminderMinute: workoutReminderMinute,
                workoutReminderDays: workoutReminderDays,
                waterReminders: waterReminders,
                waterIntervalMinutes: waterIntervalMinutes,
                waterStartMinute: waterStartMinute,
                waterEndMinute: waterEndMinute,
                waterInNotificationBar: waterInNotificationBar,
                mealReminders: mealReminders,
                autoSleep: autoSleep,
                fontFamily: fontFamily,
                dreamBodyPath: dreamBodyPath,
                bedtimeReminderMinute: bedtimeReminderMinute,
                weighInReminderMinute: weighInReminderMinute,
                weighInReminderWeekday: weighInReminderWeekday,
                cycleTracking: cycleTracking,
                healthConnect: healthConnect,
                exerciseAnimations: exerciseAnimations,
                setupDone: setupDone,
                tipsSeen: tipsSeen,
                swipeHintDone: swipeHintDone,
                holdHintDone: holdHintDone,
                navStyle: navStyle,
                tabBarStyle: tabBarStyle,
                tabLabels: tabLabels,
                navExtraInset: navExtraInset,
                holdShortcuts: holdShortcuts,
                holdTabs: holdTabs,
                glassBackdrop: glassBackdrop,
                restRing: restRing,
                accentColor: accentColor,
                fastStartedAt: fastStartedAt,
                fastHours: fastHours,
                voiceCues: voiceCues,
                sleepPending: sleepPending,
                energyUnit: energyUnit,
                photoReminderMinute: photoReminderMinute,
                heartRateDevice: heartRateDevice,
                heartRateName: heartRateName,
                musicSound: musicSound,
                musicTracks: musicTracks,
                conectrAi: conectrAi,
                aiAnswers: aiAnswers,
                conectrBackup: conectrBackup,
                conectrTrips: conectrTrips,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<UnitSystem> unitSystem = const Value.absent(),
                Value<int?> heightMm = const Value.absent(),
                Value<int> dailyStepGoal = const Value.absent(),
                Value<bool> allDaySteps = const Value.absent(),
                Value<int> defaultRestSeconds = const Value.absent(),
                Value<int> waterGoalMl = const Value.absent(),
                Value<String> waterPresetsMl = const Value.absent(),
                Value<int?> calorieGoal = const Value.absent(),
                Value<int?> proteinGoalG = const Value.absent(),
                Value<int?> carbsGoalG = const Value.absent(),
                Value<int?> fatGoalG = const Value.absent(),
                Value<int?> birthYear = const Value.absent(),
                Value<Sex?> sex = const Value.absent(),
                Value<ActivityLevel?> activityLevel = const Value.absent(),
                Value<int?> activePlaceId = const Value.absent(),
                Value<bool> lowImpactOnly = const Value.absent(),
                Value<WeightGoal?> weightGoal = const Value.absent(),
                Value<int?> targetWeightGrams = const Value.absent(),
                Value<int?> weeklyChangeGrams = const Value.absent(),
                Value<int?> goalStartWeightGrams = const Value.absent(),
                Value<DateTime?> goalSetAt = const Value.absent(),
                Value<int?> trainingDaysPerWeek = const Value.absent(),
                Value<DietType?> dietType = const Value.absent(),
                Value<DateTime?> lastCheckInAt = const Value.absent(),
                Value<int?> workoutReminderMinute = const Value.absent(),
                Value<int> workoutReminderDays = const Value.absent(),
                Value<bool> waterReminders = const Value.absent(),
                Value<int> waterIntervalMinutes = const Value.absent(),
                Value<int> waterStartMinute = const Value.absent(),
                Value<int> waterEndMinute = const Value.absent(),
                Value<bool> waterInNotificationBar = const Value.absent(),
                Value<bool> mealReminders = const Value.absent(),
                Value<bool> autoSleep = const Value.absent(),
                Value<String> fontFamily = const Value.absent(),
                Value<String?> dreamBodyPath = const Value.absent(),
                Value<int?> bedtimeReminderMinute = const Value.absent(),
                Value<int?> weighInReminderMinute = const Value.absent(),
                Value<int> weighInReminderWeekday = const Value.absent(),
                Value<bool> cycleTracking = const Value.absent(),
                Value<bool> healthConnect = const Value.absent(),
                Value<bool> exerciseAnimations = const Value.absent(),
                Value<bool> setupDone = const Value.absent(),
                Value<bool> tipsSeen = const Value.absent(),
                Value<bool> swipeHintDone = const Value.absent(),
                Value<bool> holdHintDone = const Value.absent(),
                Value<String> navStyle = const Value.absent(),
                Value<String> tabBarStyle = const Value.absent(),
                Value<bool> tabLabels = const Value.absent(),
                Value<int> navExtraInset = const Value.absent(),
                Value<String?> holdShortcuts = const Value.absent(),
                Value<bool> holdTabs = const Value.absent(),
                Value<String> glassBackdrop = const Value.absent(),
                Value<bool> restRing = const Value.absent(),
                Value<String> accentColor = const Value.absent(),
                Value<DateTime?> fastStartedAt = const Value.absent(),
                Value<int> fastHours = const Value.absent(),
                Value<bool> voiceCues = const Value.absent(),
                Value<String?> sleepPending = const Value.absent(),
                Value<String> energyUnit = const Value.absent(),
                Value<int?> photoReminderMinute = const Value.absent(),
                Value<String?> heartRateDevice = const Value.absent(),
                Value<String?> heartRateName = const Value.absent(),
                Value<String?> musicSound = const Value.absent(),
                Value<String?> musicTracks = const Value.absent(),
                Value<bool> conectrAi = const Value.absent(),
                Value<String> aiAnswers = const Value.absent(),
                Value<bool> conectrBackup = const Value.absent(),
                Value<bool> conectrTrips = const Value.absent(),
              }) => SettingsCompanion.insert(
                id: id,
                themeMode: themeMode,
                unitSystem: unitSystem,
                heightMm: heightMm,
                dailyStepGoal: dailyStepGoal,
                allDaySteps: allDaySteps,
                defaultRestSeconds: defaultRestSeconds,
                waterGoalMl: waterGoalMl,
                waterPresetsMl: waterPresetsMl,
                calorieGoal: calorieGoal,
                proteinGoalG: proteinGoalG,
                carbsGoalG: carbsGoalG,
                fatGoalG: fatGoalG,
                birthYear: birthYear,
                sex: sex,
                activityLevel: activityLevel,
                activePlaceId: activePlaceId,
                lowImpactOnly: lowImpactOnly,
                weightGoal: weightGoal,
                targetWeightGrams: targetWeightGrams,
                weeklyChangeGrams: weeklyChangeGrams,
                goalStartWeightGrams: goalStartWeightGrams,
                goalSetAt: goalSetAt,
                trainingDaysPerWeek: trainingDaysPerWeek,
                dietType: dietType,
                lastCheckInAt: lastCheckInAt,
                workoutReminderMinute: workoutReminderMinute,
                workoutReminderDays: workoutReminderDays,
                waterReminders: waterReminders,
                waterIntervalMinutes: waterIntervalMinutes,
                waterStartMinute: waterStartMinute,
                waterEndMinute: waterEndMinute,
                waterInNotificationBar: waterInNotificationBar,
                mealReminders: mealReminders,
                autoSleep: autoSleep,
                fontFamily: fontFamily,
                dreamBodyPath: dreamBodyPath,
                bedtimeReminderMinute: bedtimeReminderMinute,
                weighInReminderMinute: weighInReminderMinute,
                weighInReminderWeekday: weighInReminderWeekday,
                cycleTracking: cycleTracking,
                healthConnect: healthConnect,
                exerciseAnimations: exerciseAnimations,
                setupDone: setupDone,
                tipsSeen: tipsSeen,
                swipeHintDone: swipeHintDone,
                holdHintDone: holdHintDone,
                navStyle: navStyle,
                tabBarStyle: tabBarStyle,
                tabLabels: tabLabels,
                navExtraInset: navExtraInset,
                holdShortcuts: holdShortcuts,
                holdTabs: holdTabs,
                glassBackdrop: glassBackdrop,
                restRing: restRing,
                accentColor: accentColor,
                fastStartedAt: fastStartedAt,
                fastHours: fastHours,
                voiceCues: voiceCues,
                sleepPending: sleepPending,
                energyUnit: energyUnit,
                photoReminderMinute: photoReminderMinute,
                heartRateDevice: heartRateDevice,
                heartRateName: heartRateName,
                musicSound: musicSound,
                musicTracks: musicTracks,
                conectrAi: conectrAi,
                aiAnswers: aiAnswers,
                conectrBackup: conectrBackup,
                conectrTrips: conectrTrips,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      SettingRow,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (SettingRow, BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>),
      SettingRow,
      PrefetchHooks Function()
    >;
typedef $$ExercisesTableCreateCompanionBuilder =
    ExercisesCompanion Function({
      Value<int> id,
      required String name,
      required MuscleGroup muscle,
      required Equipment equipment,
      required ExerciseKind kind,
      Value<ExerciseIcon?> icon,
      Value<String?> seedKey,
      Value<bool> isCustom,
      Value<bool> highImpact,
      Value<bool> isArchived,
      Value<DateTime> createdAt,
    });
typedef $$ExercisesTableUpdateCompanionBuilder =
    ExercisesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<MuscleGroup> muscle,
      Value<Equipment> equipment,
      Value<ExerciseKind> kind,
      Value<ExerciseIcon?> icon,
      Value<String?> seedKey,
      Value<bool> isCustom,
      Value<bool> highImpact,
      Value<bool> isArchived,
      Value<DateTime> createdAt,
    });

final class $$ExercisesTableReferences
    extends BaseReferences<_$AppDatabase, $ExercisesTable, ExerciseRow> {
  $$ExercisesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RoutineExercisesTable, List<RoutineExerciseRow>>
  _routineExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routineExercises,
    aliasName: $_aliasNameGenerator(
      db.exercises.id,
      db.routineExercises.exerciseId,
    ),
  );

  $$RoutineExercisesTableProcessedTableManager get routineExercisesRefs {
    final manager = $$RoutineExercisesTableTableManager(
      $_db,
      $_db.routineExercises,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _routineExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WorkoutExercisesTable, List<WorkoutExerciseRow>>
  _workoutExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutExercises,
    aliasName: $_aliasNameGenerator(
      db.exercises.id,
      db.workoutExercises.exerciseId,
    ),
  );

  $$WorkoutExercisesTableProcessedTableManager get workoutExercisesRefs {
    final manager = $$WorkoutExercisesTableTableManager(
      $_db,
      $_db.workoutExercises,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _workoutExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WorkoutExercisesTable, List<WorkoutExerciseRow>>
  _swappedInWorkoutExercisesTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.workoutExercises,
        aliasName: $_aliasNameGenerator(
          db.exercises.id,
          db.workoutExercises.swappedFromId,
        ),
      );

  $$WorkoutExercisesTableProcessedTableManager get swappedInWorkoutExercises {
    final manager = $$WorkoutExercisesTableTableManager(
      $_db,
      $_db.workoutExercises,
    ).filter((f) => f.swappedFromId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _swappedInWorkoutExercisesTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<MuscleGroup, MuscleGroup, String> get muscle =>
      $composableBuilder(
        column: $table.muscle,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Equipment, Equipment, String> get equipment =>
      $composableBuilder(
        column: $table.equipment,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<ExerciseKind, ExerciseKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<ExerciseIcon?, ExerciseIcon, String>
  get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get seedKey => $composableBuilder(
    column: $table.seedKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get highImpact => $composableBuilder(
    column: $table.highImpact,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> routineExercisesRefs(
    Expression<bool> Function($$RoutineExercisesTableFilterComposer f) f,
  ) {
    final $$RoutineExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineExercisesTableFilterComposer(
            $db: $db,
            $table: $db.routineExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> workoutExercisesRefs(
    Expression<bool> Function($$WorkoutExercisesTableFilterComposer f) f,
  ) {
    final $$WorkoutExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableFilterComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> swappedInWorkoutExercises(
    Expression<bool> Function($$WorkoutExercisesTableFilterComposer f) f,
  ) {
    final $$WorkoutExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.swappedFromId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableFilterComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get muscle => $composableBuilder(
    column: $table.muscle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipment => $composableBuilder(
    column: $table.equipment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get seedKey => $composableBuilder(
    column: $table.seedKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get highImpact => $composableBuilder(
    column: $table.highImpact,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MuscleGroup, String> get muscle =>
      $composableBuilder(column: $table.muscle, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Equipment, String> get equipment =>
      $composableBuilder(column: $table.equipment, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExerciseKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ExerciseIcon?, String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<String> get seedKey =>
      $composableBuilder(column: $table.seedKey, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<bool> get highImpact => $composableBuilder(
    column: $table.highImpact,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> routineExercisesRefs<T extends Object>(
    Expression<T> Function($$RoutineExercisesTableAnnotationComposer a) f,
  ) {
    final $$RoutineExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.routineExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> workoutExercisesRefs<T extends Object>(
    Expression<T> Function($$WorkoutExercisesTableAnnotationComposer a) f,
  ) {
    final $$WorkoutExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> swappedInWorkoutExercises<T extends Object>(
    Expression<T> Function($$WorkoutExercisesTableAnnotationComposer a) f,
  ) {
    final $$WorkoutExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.swappedFromId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExercisesTable,
          ExerciseRow,
          $$ExercisesTableFilterComposer,
          $$ExercisesTableOrderingComposer,
          $$ExercisesTableAnnotationComposer,
          $$ExercisesTableCreateCompanionBuilder,
          $$ExercisesTableUpdateCompanionBuilder,
          (ExerciseRow, $$ExercisesTableReferences),
          ExerciseRow,
          PrefetchHooks Function({
            bool routineExercisesRefs,
            bool workoutExercisesRefs,
            bool swappedInWorkoutExercises,
          })
        > {
  $$ExercisesTableTableManager(_$AppDatabase db, $ExercisesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<MuscleGroup> muscle = const Value.absent(),
                Value<Equipment> equipment = const Value.absent(),
                Value<ExerciseKind> kind = const Value.absent(),
                Value<ExerciseIcon?> icon = const Value.absent(),
                Value<String?> seedKey = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> highImpact = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ExercisesCompanion(
                id: id,
                name: name,
                muscle: muscle,
                equipment: equipment,
                kind: kind,
                icon: icon,
                seedKey: seedKey,
                isCustom: isCustom,
                highImpact: highImpact,
                isArchived: isArchived,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required MuscleGroup muscle,
                required Equipment equipment,
                required ExerciseKind kind,
                Value<ExerciseIcon?> icon = const Value.absent(),
                Value<String?> seedKey = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<bool> highImpact = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ExercisesCompanion.insert(
                id: id,
                name: name,
                muscle: muscle,
                equipment: equipment,
                kind: kind,
                icon: icon,
                seedKey: seedKey,
                isCustom: isCustom,
                highImpact: highImpact,
                isArchived: isArchived,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                routineExercisesRefs = false,
                workoutExercisesRefs = false,
                swappedInWorkoutExercises = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (routineExercisesRefs) db.routineExercises,
                    if (workoutExercisesRefs) db.workoutExercises,
                    if (swappedInWorkoutExercises) db.workoutExercises,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (routineExercisesRefs)
                        await $_getPrefetchedData<
                          ExerciseRow,
                          $ExercisesTable,
                          RoutineExerciseRow
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._routineExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).routineExercisesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.exerciseId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (workoutExercisesRefs)
                        await $_getPrefetchedData<
                          ExerciseRow,
                          $ExercisesTable,
                          WorkoutExerciseRow
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._workoutExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutExercisesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.exerciseId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (swappedInWorkoutExercises)
                        await $_getPrefetchedData<
                          ExerciseRow,
                          $ExercisesTable,
                          WorkoutExerciseRow
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._swappedInWorkoutExercisesTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).swappedInWorkoutExercises,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.swappedFromId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExercisesTable,
      ExerciseRow,
      $$ExercisesTableFilterComposer,
      $$ExercisesTableOrderingComposer,
      $$ExercisesTableAnnotationComposer,
      $$ExercisesTableCreateCompanionBuilder,
      $$ExercisesTableUpdateCompanionBuilder,
      (ExerciseRow, $$ExercisesTableReferences),
      ExerciseRow,
      PrefetchHooks Function({
        bool routineExercisesRefs,
        bool workoutExercisesRefs,
        bool swappedInWorkoutExercises,
      })
    >;
typedef $$RoutinesTableCreateCompanionBuilder =
    RoutinesCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> notes,
      Value<int> sort,
      Value<DateTime> createdAt,
    });
typedef $$RoutinesTableUpdateCompanionBuilder =
    RoutinesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> notes,
      Value<int> sort,
      Value<DateTime> createdAt,
    });

final class $$RoutinesTableReferences
    extends BaseReferences<_$AppDatabase, $RoutinesTable, RoutineRow> {
  $$RoutinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RoutineExercisesTable, List<RoutineExerciseRow>>
  _routineExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.routineExercises,
    aliasName: $_aliasNameGenerator(
      db.routines.id,
      db.routineExercises.routineId,
    ),
  );

  $$RoutineExercisesTableProcessedTableManager get routineExercisesRefs {
    final manager = $$RoutineExercisesTableTableManager(
      $_db,
      $_db.routineExercises,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _routineExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProgramDaysTable, List<ProgramDayRow>>
  _programDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.programDays,
    aliasName: $_aliasNameGenerator(db.routines.id, db.programDays.routineId),
  );

  $$ProgramDaysTableProcessedTableManager get programDaysRefs {
    final manager = $$ProgramDaysTableTableManager(
      $_db,
      $_db.programDays,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_programDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WorkoutsTable, List<WorkoutRow>>
  _workoutsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workouts,
    aliasName: $_aliasNameGenerator(db.routines.id, db.workouts.routineId),
  );

  $$WorkoutsTableProcessedTableManager get workoutsRefs {
    final manager = $$WorkoutsTableTableManager(
      $_db,
      $_db.workouts,
    ).filter((f) => f.routineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_workoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$RoutinesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> routineExercisesRefs(
    Expression<bool> Function($$RoutineExercisesTableFilterComposer f) f,
  ) {
    final $$RoutineExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineExercises,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineExercisesTableFilterComposer(
            $db: $db,
            $table: $db.routineExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> programDaysRefs(
    Expression<bool> Function($$ProgramDaysTableFilterComposer f) f,
  ) {
    final $$ProgramDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programDays,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDaysTableFilterComposer(
            $db: $db,
            $table: $db.programDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> workoutsRefs(
    Expression<bool> Function($$WorkoutsTableFilterComposer f) f,
  ) {
    final $$WorkoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableFilterComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutinesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RoutinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutinesTable> {
  $$RoutinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get sort =>
      $composableBuilder(column: $table.sort, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> routineExercisesRefs<T extends Object>(
    Expression<T> Function($$RoutineExercisesTableAnnotationComposer a) f,
  ) {
    final $$RoutineExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routineExercises,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutineExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.routineExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> programDaysRefs<T extends Object>(
    Expression<T> Function($$ProgramDaysTableAnnotationComposer a) f,
  ) {
    final $$ProgramDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programDays,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.programDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> workoutsRefs<T extends Object>(
    Expression<T> Function($$WorkoutsTableAnnotationComposer a) f,
  ) {
    final $$WorkoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.routineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutinesTable,
          RoutineRow,
          $$RoutinesTableFilterComposer,
          $$RoutinesTableOrderingComposer,
          $$RoutinesTableAnnotationComposer,
          $$RoutinesTableCreateCompanionBuilder,
          $$RoutinesTableUpdateCompanionBuilder,
          (RoutineRow, $$RoutinesTableReferences),
          RoutineRow,
          PrefetchHooks Function({
            bool routineExercisesRefs,
            bool programDaysRefs,
            bool workoutsRefs,
          })
        > {
  $$RoutinesTableTableManager(_$AppDatabase db, $RoutinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> sort = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => RoutinesCompanion(
                id: id,
                name: name,
                notes: notes,
                sort: sort,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> notes = const Value.absent(),
                Value<int> sort = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => RoutinesCompanion.insert(
                id: id,
                name: name,
                notes: notes,
                sort: sort,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RoutinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                routineExercisesRefs = false,
                programDaysRefs = false,
                workoutsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (routineExercisesRefs) db.routineExercises,
                    if (programDaysRefs) db.programDays,
                    if (workoutsRefs) db.workouts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (routineExercisesRefs)
                        await $_getPrefetchedData<
                          RoutineRow,
                          $RoutinesTable,
                          RoutineExerciseRow
                        >(
                          currentTable: table,
                          referencedTable: $$RoutinesTableReferences
                              ._routineExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoutinesTableReferences(
                                db,
                                table,
                                p0,
                              ).routineExercisesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.routineId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (programDaysRefs)
                        await $_getPrefetchedData<
                          RoutineRow,
                          $RoutinesTable,
                          ProgramDayRow
                        >(
                          currentTable: table,
                          referencedTable: $$RoutinesTableReferences
                              ._programDaysRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoutinesTableReferences(
                                db,
                                table,
                                p0,
                              ).programDaysRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.routineId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (workoutsRefs)
                        await $_getPrefetchedData<
                          RoutineRow,
                          $RoutinesTable,
                          WorkoutRow
                        >(
                          currentTable: table,
                          referencedTable: $$RoutinesTableReferences
                              ._workoutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$RoutinesTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.routineId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$RoutinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutinesTable,
      RoutineRow,
      $$RoutinesTableFilterComposer,
      $$RoutinesTableOrderingComposer,
      $$RoutinesTableAnnotationComposer,
      $$RoutinesTableCreateCompanionBuilder,
      $$RoutinesTableUpdateCompanionBuilder,
      (RoutineRow, $$RoutinesTableReferences),
      RoutineRow,
      PrefetchHooks Function({
        bool routineExercisesRefs,
        bool programDaysRefs,
        bool workoutsRefs,
      })
    >;
typedef $$RoutineExercisesTableCreateCompanionBuilder =
    RoutineExercisesCompanion Function({
      Value<int> id,
      required int routineId,
      required int exerciseId,
      required int sort,
      Value<int> targetSets,
      Value<int?> targetReps,
      Value<int?> restSeconds,
      Value<int?> supersetGroup,
    });
typedef $$RoutineExercisesTableUpdateCompanionBuilder =
    RoutineExercisesCompanion Function({
      Value<int> id,
      Value<int> routineId,
      Value<int> exerciseId,
      Value<int> sort,
      Value<int> targetSets,
      Value<int?> targetReps,
      Value<int?> restSeconds,
      Value<int?> supersetGroup,
    });

final class $$RoutineExercisesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $RoutineExercisesTable,
          RoutineExerciseRow
        > {
  $$RoutineExercisesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $RoutinesTable _routineIdTable(_$AppDatabase db) =>
      db.routines.createAlias(
        $_aliasNameGenerator(db.routineExercises.routineId, db.routines.id),
      );

  $$RoutinesTableProcessedTableManager get routineId {
    final $_column = $_itemColumn<int>('routine_id')!;

    final manager = $$RoutinesTableTableManager(
      $_db,
      $_db.routines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias(
        $_aliasNameGenerator(db.routineExercises.exerciseId, db.exercises.id),
      );

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<int>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RoutineExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $RoutineExercisesTable> {
  $$RoutineExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnFilters(column),
  );

  $$RoutinesTableFilterComposer get routineId {
    final $$RoutinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableFilterComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutineExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $RoutineExercisesTable> {
  $$RoutineExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoutinesTableOrderingComposer get routineId {
    final $$RoutinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableOrderingComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutineExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RoutineExercisesTable> {
  $$RoutineExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sort =>
      $composableBuilder(column: $table.sort, builder: (column) => column);

  GeneratedColumn<int> get targetSets => $composableBuilder(
    column: $table.targetSets,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => column,
  );

  $$RoutinesTableAnnotationComposer get routineId {
    final $$RoutinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableAnnotationComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutineExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutineExercisesTable,
          RoutineExerciseRow,
          $$RoutineExercisesTableFilterComposer,
          $$RoutineExercisesTableOrderingComposer,
          $$RoutineExercisesTableAnnotationComposer,
          $$RoutineExercisesTableCreateCompanionBuilder,
          $$RoutineExercisesTableUpdateCompanionBuilder,
          (RoutineExerciseRow, $$RoutineExercisesTableReferences),
          RoutineExerciseRow,
          PrefetchHooks Function({bool routineId, bool exerciseId})
        > {
  $$RoutineExercisesTableTableManager(
    _$AppDatabase db,
    $RoutineExercisesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RoutineExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RoutineExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RoutineExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> routineId = const Value.absent(),
                Value<int> exerciseId = const Value.absent(),
                Value<int> sort = const Value.absent(),
                Value<int> targetSets = const Value.absent(),
                Value<int?> targetReps = const Value.absent(),
                Value<int?> restSeconds = const Value.absent(),
                Value<int?> supersetGroup = const Value.absent(),
              }) => RoutineExercisesCompanion(
                id: id,
                routineId: routineId,
                exerciseId: exerciseId,
                sort: sort,
                targetSets: targetSets,
                targetReps: targetReps,
                restSeconds: restSeconds,
                supersetGroup: supersetGroup,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int routineId,
                required int exerciseId,
                required int sort,
                Value<int> targetSets = const Value.absent(),
                Value<int?> targetReps = const Value.absent(),
                Value<int?> restSeconds = const Value.absent(),
                Value<int?> supersetGroup = const Value.absent(),
              }) => RoutineExercisesCompanion.insert(
                id: id,
                routineId: routineId,
                exerciseId: exerciseId,
                sort: sort,
                targetSets: targetSets,
                targetReps: targetReps,
                restSeconds: restSeconds,
                supersetGroup: supersetGroup,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RoutineExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({routineId = false, exerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (routineId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.routineId,
                                referencedTable:
                                    $$RoutineExercisesTableReferences
                                        ._routineIdTable(db),
                                referencedColumn:
                                    $$RoutineExercisesTableReferences
                                        ._routineIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (exerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.exerciseId,
                                referencedTable:
                                    $$RoutineExercisesTableReferences
                                        ._exerciseIdTable(db),
                                referencedColumn:
                                    $$RoutineExercisesTableReferences
                                        ._exerciseIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RoutineExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutineExercisesTable,
      RoutineExerciseRow,
      $$RoutineExercisesTableFilterComposer,
      $$RoutineExercisesTableOrderingComposer,
      $$RoutineExercisesTableAnnotationComposer,
      $$RoutineExercisesTableCreateCompanionBuilder,
      $$RoutineExercisesTableUpdateCompanionBuilder,
      (RoutineExerciseRow, $$RoutineExercisesTableReferences),
      RoutineExerciseRow,
      PrefetchHooks Function({bool routineId, bool exerciseId})
    >;
typedef $$ProgramsTableCreateCompanionBuilder =
    ProgramsCompanion Function({
      Value<int> id,
      required String name,
      Value<int> sort,
      Value<DateTime> createdAt,
    });
typedef $$ProgramsTableUpdateCompanionBuilder =
    ProgramsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> sort,
      Value<DateTime> createdAt,
    });

final class $$ProgramsTableReferences
    extends BaseReferences<_$AppDatabase, $ProgramsTable, ProgramRow> {
  $$ProgramsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProgramDaysTable, List<ProgramDayRow>>
  _programDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.programDays,
    aliasName: $_aliasNameGenerator(db.programs.id, db.programDays.programId),
  );

  $$ProgramDaysTableProcessedTableManager get programDaysRefs {
    final manager = $$ProgramDaysTableTableManager(
      $_db,
      $_db.programDays,
    ).filter((f) => f.programId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_programDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProgramsTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> programDaysRefs(
    Expression<bool> Function($$ProgramDaysTableFilterComposer f) f,
  ) {
    final $$ProgramDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programDays,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDaysTableFilterComposer(
            $db: $db,
            $table: $db.programDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProgramsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramsTable> {
  $$ProgramsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sort =>
      $composableBuilder(column: $table.sort, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> programDaysRefs<T extends Object>(
    Expression<T> Function($$ProgramDaysTableAnnotationComposer a) f,
  ) {
    final $$ProgramDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.programDays,
      getReferencedColumn: (t) => t.programId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.programDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramsTable,
          ProgramRow,
          $$ProgramsTableFilterComposer,
          $$ProgramsTableOrderingComposer,
          $$ProgramsTableAnnotationComposer,
          $$ProgramsTableCreateCompanionBuilder,
          $$ProgramsTableUpdateCompanionBuilder,
          (ProgramRow, $$ProgramsTableReferences),
          ProgramRow,
          PrefetchHooks Function({bool programDaysRefs})
        > {
  $$ProgramsTableTableManager(_$AppDatabase db, $ProgramsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgramsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgramsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sort = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProgramsCompanion(
                id: id,
                name: name,
                sort: sort,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int> sort = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ProgramsCompanion.insert(
                id: id,
                name: name,
                sort: sort,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProgramsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({programDaysRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (programDaysRefs) db.programDays],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (programDaysRefs)
                    await $_getPrefetchedData<
                      ProgramRow,
                      $ProgramsTable,
                      ProgramDayRow
                    >(
                      currentTable: table,
                      referencedTable: $$ProgramsTableReferences
                          ._programDaysRefsTable(db),
                      managerFromTypedResult: (p0) => $$ProgramsTableReferences(
                        db,
                        table,
                        p0,
                      ).programDaysRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.programId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ProgramsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramsTable,
      ProgramRow,
      $$ProgramsTableFilterComposer,
      $$ProgramsTableOrderingComposer,
      $$ProgramsTableAnnotationComposer,
      $$ProgramsTableCreateCompanionBuilder,
      $$ProgramsTableUpdateCompanionBuilder,
      (ProgramRow, $$ProgramsTableReferences),
      ProgramRow,
      PrefetchHooks Function({bool programDaysRefs})
    >;
typedef $$ProgramDaysTableCreateCompanionBuilder =
    ProgramDaysCompanion Function({
      Value<int> id,
      required int programId,
      required int sort,
      Value<int?> routineId,
    });
typedef $$ProgramDaysTableUpdateCompanionBuilder =
    ProgramDaysCompanion Function({
      Value<int> id,
      Value<int> programId,
      Value<int> sort,
      Value<int?> routineId,
    });

final class $$ProgramDaysTableReferences
    extends BaseReferences<_$AppDatabase, $ProgramDaysTable, ProgramDayRow> {
  $$ProgramDaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProgramsTable _programIdTable(_$AppDatabase db) =>
      db.programs.createAlias(
        $_aliasNameGenerator(db.programDays.programId, db.programs.id),
      );

  $$ProgramsTableProcessedTableManager get programId {
    final $_column = $_itemColumn<int>('program_id')!;

    final manager = $$ProgramsTableTableManager(
      $_db,
      $_db.programs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $RoutinesTable _routineIdTable(_$AppDatabase db) =>
      db.routines.createAlias(
        $_aliasNameGenerator(db.programDays.routineId, db.routines.id),
      );

  $$RoutinesTableProcessedTableManager? get routineId {
    final $_column = $_itemColumn<int>('routine_id');
    if ($_column == null) return null;
    final manager = $$RoutinesTableTableManager(
      $_db,
      $_db.routines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$WorkoutsTable, List<WorkoutRow>>
  _workoutsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workouts,
    aliasName: $_aliasNameGenerator(
      db.programDays.id,
      db.workouts.programDayId,
    ),
  );

  $$WorkoutsTableProcessedTableManager get workoutsRefs {
    final manager = $$WorkoutsTableTableManager(
      $_db,
      $_db.workouts,
    ).filter((f) => f.programDayId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_workoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProgramDaysTableFilterComposer
    extends Composer<_$AppDatabase, $ProgramDaysTable> {
  $$ProgramDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnFilters(column),
  );

  $$ProgramsTableFilterComposer get programId {
    final $$ProgramsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableFilterComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutinesTableFilterComposer get routineId {
    final $$RoutinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableFilterComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> workoutsRefs(
    Expression<bool> Function($$WorkoutsTableFilterComposer f) f,
  ) {
    final $$WorkoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.programDayId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableFilterComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgramDaysTable> {
  $$ProgramDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProgramsTableOrderingComposer get programId {
    final $$ProgramsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableOrderingComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutinesTableOrderingComposer get routineId {
    final $$RoutinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableOrderingComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProgramDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgramDaysTable> {
  $$ProgramDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sort =>
      $composableBuilder(column: $table.sort, builder: (column) => column);

  $$ProgramsTableAnnotationComposer get programId {
    final $$ProgramsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programId,
      referencedTable: $db.programs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramsTableAnnotationComposer(
            $db: $db,
            $table: $db.programs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutinesTableAnnotationComposer get routineId {
    final $$RoutinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableAnnotationComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> workoutsRefs<T extends Object>(
    Expression<T> Function($$WorkoutsTableAnnotationComposer a) f,
  ) {
    final $$WorkoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.programDayId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProgramDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgramDaysTable,
          ProgramDayRow,
          $$ProgramDaysTableFilterComposer,
          $$ProgramDaysTableOrderingComposer,
          $$ProgramDaysTableAnnotationComposer,
          $$ProgramDaysTableCreateCompanionBuilder,
          $$ProgramDaysTableUpdateCompanionBuilder,
          (ProgramDayRow, $$ProgramDaysTableReferences),
          ProgramDayRow,
          PrefetchHooks Function({
            bool programId,
            bool routineId,
            bool workoutsRefs,
          })
        > {
  $$ProgramDaysTableTableManager(_$AppDatabase db, $ProgramDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgramDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgramDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgramDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> programId = const Value.absent(),
                Value<int> sort = const Value.absent(),
                Value<int?> routineId = const Value.absent(),
              }) => ProgramDaysCompanion(
                id: id,
                programId: programId,
                sort: sort,
                routineId: routineId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int programId,
                required int sort,
                Value<int?> routineId = const Value.absent(),
              }) => ProgramDaysCompanion.insert(
                id: id,
                programId: programId,
                sort: sort,
                routineId: routineId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProgramDaysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({programId = false, routineId = false, workoutsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (workoutsRefs) db.workouts],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (programId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.programId,
                                    referencedTable:
                                        $$ProgramDaysTableReferences
                                            ._programIdTable(db),
                                    referencedColumn:
                                        $$ProgramDaysTableReferences
                                            ._programIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (routineId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.routineId,
                                    referencedTable:
                                        $$ProgramDaysTableReferences
                                            ._routineIdTable(db),
                                    referencedColumn:
                                        $$ProgramDaysTableReferences
                                            ._routineIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (workoutsRefs)
                        await $_getPrefetchedData<
                          ProgramDayRow,
                          $ProgramDaysTable,
                          WorkoutRow
                        >(
                          currentTable: table,
                          referencedTable: $$ProgramDaysTableReferences
                              ._workoutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProgramDaysTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.programDayId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProgramDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgramDaysTable,
      ProgramDayRow,
      $$ProgramDaysTableFilterComposer,
      $$ProgramDaysTableOrderingComposer,
      $$ProgramDaysTableAnnotationComposer,
      $$ProgramDaysTableCreateCompanionBuilder,
      $$ProgramDaysTableUpdateCompanionBuilder,
      (ProgramDayRow, $$ProgramDaysTableReferences),
      ProgramDayRow,
      PrefetchHooks Function({
        bool programId,
        bool routineId,
        bool workoutsRefs,
      })
    >;
typedef $$WorkoutsTableCreateCompanionBuilder =
    WorkoutsCompanion Function({
      Value<int> id,
      Value<int?> routineId,
      required String name,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<String?> notes,
      Value<bool> inSetup,
      Value<int?> programDayId,
      Value<int?> avgHeartRate,
      Value<int?> maxHeartRate,
    });
typedef $$WorkoutsTableUpdateCompanionBuilder =
    WorkoutsCompanion Function({
      Value<int> id,
      Value<int?> routineId,
      Value<String> name,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<String?> notes,
      Value<bool> inSetup,
      Value<int?> programDayId,
      Value<int?> avgHeartRate,
      Value<int?> maxHeartRate,
    });

final class $$WorkoutsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkoutsTable, WorkoutRow> {
  $$WorkoutsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RoutinesTable _routineIdTable(_$AppDatabase db) => db.routines
      .createAlias($_aliasNameGenerator(db.workouts.routineId, db.routines.id));

  $$RoutinesTableProcessedTableManager? get routineId {
    final $_column = $_itemColumn<int>('routine_id');
    if ($_column == null) return null;
    final manager = $$RoutinesTableTableManager(
      $_db,
      $_db.routines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProgramDaysTable _programDayIdTable(_$AppDatabase db) =>
      db.programDays.createAlias(
        $_aliasNameGenerator(db.workouts.programDayId, db.programDays.id),
      );

  $$ProgramDaysTableProcessedTableManager? get programDayId {
    final $_column = $_itemColumn<int>('program_day_id');
    if ($_column == null) return null;
    final manager = $$ProgramDaysTableTableManager(
      $_db,
      $_db.programDays,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_programDayIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$WorkoutExercisesTable, List<WorkoutExerciseRow>>
  _workoutExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutExercises,
    aliasName: $_aliasNameGenerator(
      db.workouts.id,
      db.workoutExercises.workoutId,
    ),
  );

  $$WorkoutExercisesTableProcessedTableManager get workoutExercisesRefs {
    final manager = $$WorkoutExercisesTableTableManager(
      $_db,
      $_db.workoutExercises,
    ).filter((f) => f.workoutId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _workoutExercisesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MomentsTable, List<MomentRow>> _momentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.moments,
    aliasName: $_aliasNameGenerator(db.workouts.id, db.moments.workoutId),
  );

  $$MomentsTableProcessedTableManager get momentsRefs {
    final manager = $$MomentsTableTableManager(
      $_db,
      $_db.moments,
    ).filter((f) => f.workoutId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_momentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkoutsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutsTable> {
  $$WorkoutsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inSetup => $composableBuilder(
    column: $table.inSetup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxHeartRate => $composableBuilder(
    column: $table.maxHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  $$RoutinesTableFilterComposer get routineId {
    final $$RoutinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableFilterComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProgramDaysTableFilterComposer get programDayId {
    final $$ProgramDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programDayId,
      referencedTable: $db.programDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDaysTableFilterComposer(
            $db: $db,
            $table: $db.programDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> workoutExercisesRefs(
    Expression<bool> Function($$WorkoutExercisesTableFilterComposer f) f,
  ) {
    final $$WorkoutExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.workoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableFilterComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> momentsRefs(
    Expression<bool> Function($$MomentsTableFilterComposer f) f,
  ) {
    final $$MomentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.moments,
      getReferencedColumn: (t) => t.workoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MomentsTableFilterComposer(
            $db: $db,
            $table: $db.moments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutsTable> {
  $$WorkoutsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inSetup => $composableBuilder(
    column: $table.inSetup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxHeartRate => $composableBuilder(
    column: $table.maxHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  $$RoutinesTableOrderingComposer get routineId {
    final $$RoutinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableOrderingComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProgramDaysTableOrderingComposer get programDayId {
    final $$ProgramDaysTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programDayId,
      referencedTable: $db.programDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDaysTableOrderingComposer(
            $db: $db,
            $table: $db.programDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutsTable> {
  $$WorkoutsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get inSetup =>
      $composableBuilder(column: $table.inSetup, builder: (column) => column);

  GeneratedColumn<int> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxHeartRate => $composableBuilder(
    column: $table.maxHeartRate,
    builder: (column) => column,
  );

  $$RoutinesTableAnnotationComposer get routineId {
    final $$RoutinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routineId,
      referencedTable: $db.routines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RoutinesTableAnnotationComposer(
            $db: $db,
            $table: $db.routines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProgramDaysTableAnnotationComposer get programDayId {
    final $$ProgramDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.programDayId,
      referencedTable: $db.programDays,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProgramDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.programDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> workoutExercisesRefs<T extends Object>(
    Expression<T> Function($$WorkoutExercisesTableAnnotationComposer a) f,
  ) {
    final $$WorkoutExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.workoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> momentsRefs<T extends Object>(
    Expression<T> Function($$MomentsTableAnnotationComposer a) f,
  ) {
    final $$MomentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.moments,
      getReferencedColumn: (t) => t.workoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MomentsTableAnnotationComposer(
            $db: $db,
            $table: $db.moments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutsTable,
          WorkoutRow,
          $$WorkoutsTableFilterComposer,
          $$WorkoutsTableOrderingComposer,
          $$WorkoutsTableAnnotationComposer,
          $$WorkoutsTableCreateCompanionBuilder,
          $$WorkoutsTableUpdateCompanionBuilder,
          (WorkoutRow, $$WorkoutsTableReferences),
          WorkoutRow,
          PrefetchHooks Function({
            bool routineId,
            bool programDayId,
            bool workoutExercisesRefs,
            bool momentsRefs,
          })
        > {
  $$WorkoutsTableTableManager(_$AppDatabase db, $WorkoutsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> routineId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> inSetup = const Value.absent(),
                Value<int?> programDayId = const Value.absent(),
                Value<int?> avgHeartRate = const Value.absent(),
                Value<int?> maxHeartRate = const Value.absent(),
              }) => WorkoutsCompanion(
                id: id,
                routineId: routineId,
                name: name,
                startedAt: startedAt,
                endedAt: endedAt,
                notes: notes,
                inSetup: inSetup,
                programDayId: programDayId,
                avgHeartRate: avgHeartRate,
                maxHeartRate: maxHeartRate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> routineId = const Value.absent(),
                required String name,
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> inSetup = const Value.absent(),
                Value<int?> programDayId = const Value.absent(),
                Value<int?> avgHeartRate = const Value.absent(),
                Value<int?> maxHeartRate = const Value.absent(),
              }) => WorkoutsCompanion.insert(
                id: id,
                routineId: routineId,
                name: name,
                startedAt: startedAt,
                endedAt: endedAt,
                notes: notes,
                inSetup: inSetup,
                programDayId: programDayId,
                avgHeartRate: avgHeartRate,
                maxHeartRate: maxHeartRate,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WorkoutsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                routineId = false,
                programDayId = false,
                workoutExercisesRefs = false,
                momentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (workoutExercisesRefs) db.workoutExercises,
                    if (momentsRefs) db.moments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (routineId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.routineId,
                                    referencedTable: $$WorkoutsTableReferences
                                        ._routineIdTable(db),
                                    referencedColumn: $$WorkoutsTableReferences
                                        ._routineIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (programDayId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.programDayId,
                                    referencedTable: $$WorkoutsTableReferences
                                        ._programDayIdTable(db),
                                    referencedColumn: $$WorkoutsTableReferences
                                        ._programDayIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (workoutExercisesRefs)
                        await $_getPrefetchedData<
                          WorkoutRow,
                          $WorkoutsTable,
                          WorkoutExerciseRow
                        >(
                          currentTable: table,
                          referencedTable: $$WorkoutsTableReferences
                              ._workoutExercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkoutsTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutExercisesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workoutId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (momentsRefs)
                        await $_getPrefetchedData<
                          WorkoutRow,
                          $WorkoutsTable,
                          MomentRow
                        >(
                          currentTable: table,
                          referencedTable: $$WorkoutsTableReferences
                              ._momentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkoutsTableReferences(
                                db,
                                table,
                                p0,
                              ).momentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workoutId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WorkoutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutsTable,
      WorkoutRow,
      $$WorkoutsTableFilterComposer,
      $$WorkoutsTableOrderingComposer,
      $$WorkoutsTableAnnotationComposer,
      $$WorkoutsTableCreateCompanionBuilder,
      $$WorkoutsTableUpdateCompanionBuilder,
      (WorkoutRow, $$WorkoutsTableReferences),
      WorkoutRow,
      PrefetchHooks Function({
        bool routineId,
        bool programDayId,
        bool workoutExercisesRefs,
        bool momentsRefs,
      })
    >;
typedef $$WorkoutExercisesTableCreateCompanionBuilder =
    WorkoutExercisesCompanion Function({
      Value<int> id,
      required int workoutId,
      required int exerciseId,
      required int sort,
      Value<int?> targetReps,
      Value<int?> restSeconds,
      Value<int> timedSeconds,
      Value<DateTime?> timerSince,
      Value<int?> swappedFromId,
      Value<int?> supersetGroup,
    });
typedef $$WorkoutExercisesTableUpdateCompanionBuilder =
    WorkoutExercisesCompanion Function({
      Value<int> id,
      Value<int> workoutId,
      Value<int> exerciseId,
      Value<int> sort,
      Value<int?> targetReps,
      Value<int?> restSeconds,
      Value<int> timedSeconds,
      Value<DateTime?> timerSince,
      Value<int?> swappedFromId,
      Value<int?> supersetGroup,
    });

final class $$WorkoutExercisesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $WorkoutExercisesTable,
          WorkoutExerciseRow
        > {
  $$WorkoutExercisesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WorkoutsTable _workoutIdTable(_$AppDatabase db) =>
      db.workouts.createAlias(
        $_aliasNameGenerator(db.workoutExercises.workoutId, db.workouts.id),
      );

  $$WorkoutsTableProcessedTableManager get workoutId {
    final $_column = $_itemColumn<int>('workout_id')!;

    final manager = $$WorkoutsTableTableManager(
      $_db,
      $_db.workouts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) =>
      db.exercises.createAlias(
        $_aliasNameGenerator(db.workoutExercises.exerciseId, db.exercises.id),
      );

  $$ExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<int>('exercise_id')!;

    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _swappedFromIdTable(_$AppDatabase db) =>
      db.exercises.createAlias(
        $_aliasNameGenerator(
          db.workoutExercises.swappedFromId,
          db.exercises.id,
        ),
      );

  $$ExercisesTableProcessedTableManager? get swappedFromId {
    final $_column = $_itemColumn<int>('swapped_from_id');
    if ($_column == null) return null;
    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_swappedFromIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$WorkoutSetsTable, List<WorkoutSetRow>>
  _workoutSetsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutSets,
    aliasName: $_aliasNameGenerator(
      db.workoutExercises.id,
      db.workoutSets.workoutExerciseId,
    ),
  );

  $$WorkoutSetsTableProcessedTableManager get workoutSetsRefs {
    final manager = $$WorkoutSetsTableTableManager(
      $_db,
      $_db.workoutSets,
    ).filter((f) => f.workoutExerciseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_workoutSetsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkoutExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timedSeconds => $composableBuilder(
    column: $table.timedSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timerSince => $composableBuilder(
    column: $table.timerSince,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkoutsTableFilterComposer get workoutId {
    final $$WorkoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableFilterComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get swappedFromId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.swappedFromId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> workoutSetsRefs(
    Expression<bool> Function($$WorkoutSetsTableFilterComposer f) f,
  ) {
    final $$WorkoutSetsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSets,
      getReferencedColumn: (t) => t.workoutExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSetsTableFilterComposer(
            $db: $db,
            $table: $db.workoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timedSeconds => $composableBuilder(
    column: $table.timedSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timerSince => $composableBuilder(
    column: $table.timerSince,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkoutsTableOrderingComposer get workoutId {
    final $$WorkoutsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableOrderingComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get swappedFromId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.swappedFromId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutExercisesTable> {
  $$WorkoutExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sort =>
      $composableBuilder(column: $table.sort, builder: (column) => column);

  GeneratedColumn<int> get targetReps => $composableBuilder(
    column: $table.targetReps,
    builder: (column) => column,
  );

  GeneratedColumn<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get timedSeconds => $composableBuilder(
    column: $table.timedSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get timerSince => $composableBuilder(
    column: $table.timerSince,
    builder: (column) => column,
  );

  GeneratedColumn<int> get supersetGroup => $composableBuilder(
    column: $table.supersetGroup,
    builder: (column) => column,
  );

  $$WorkoutsTableAnnotationComposer get workoutId {
    final $$WorkoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get swappedFromId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.swappedFromId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> workoutSetsRefs<T extends Object>(
    Expression<T> Function($$WorkoutSetsTableAnnotationComposer a) f,
  ) {
    final $$WorkoutSetsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSets,
      getReferencedColumn: (t) => t.workoutExerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSetsTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutSets,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutExercisesTable,
          WorkoutExerciseRow,
          $$WorkoutExercisesTableFilterComposer,
          $$WorkoutExercisesTableOrderingComposer,
          $$WorkoutExercisesTableAnnotationComposer,
          $$WorkoutExercisesTableCreateCompanionBuilder,
          $$WorkoutExercisesTableUpdateCompanionBuilder,
          (WorkoutExerciseRow, $$WorkoutExercisesTableReferences),
          WorkoutExerciseRow,
          PrefetchHooks Function({
            bool workoutId,
            bool exerciseId,
            bool swappedFromId,
            bool workoutSetsRefs,
          })
        > {
  $$WorkoutExercisesTableTableManager(
    _$AppDatabase db,
    $WorkoutExercisesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> workoutId = const Value.absent(),
                Value<int> exerciseId = const Value.absent(),
                Value<int> sort = const Value.absent(),
                Value<int?> targetReps = const Value.absent(),
                Value<int?> restSeconds = const Value.absent(),
                Value<int> timedSeconds = const Value.absent(),
                Value<DateTime?> timerSince = const Value.absent(),
                Value<int?> swappedFromId = const Value.absent(),
                Value<int?> supersetGroup = const Value.absent(),
              }) => WorkoutExercisesCompanion(
                id: id,
                workoutId: workoutId,
                exerciseId: exerciseId,
                sort: sort,
                targetReps: targetReps,
                restSeconds: restSeconds,
                timedSeconds: timedSeconds,
                timerSince: timerSince,
                swappedFromId: swappedFromId,
                supersetGroup: supersetGroup,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int workoutId,
                required int exerciseId,
                required int sort,
                Value<int?> targetReps = const Value.absent(),
                Value<int?> restSeconds = const Value.absent(),
                Value<int> timedSeconds = const Value.absent(),
                Value<DateTime?> timerSince = const Value.absent(),
                Value<int?> swappedFromId = const Value.absent(),
                Value<int?> supersetGroup = const Value.absent(),
              }) => WorkoutExercisesCompanion.insert(
                id: id,
                workoutId: workoutId,
                exerciseId: exerciseId,
                sort: sort,
                targetReps: targetReps,
                restSeconds: restSeconds,
                timedSeconds: timedSeconds,
                timerSince: timerSince,
                swappedFromId: swappedFromId,
                supersetGroup: supersetGroup,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WorkoutExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                workoutId = false,
                exerciseId = false,
                swappedFromId = false,
                workoutSetsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (workoutSetsRefs) db.workoutSets,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (workoutId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.workoutId,
                                    referencedTable:
                                        $$WorkoutExercisesTableReferences
                                            ._workoutIdTable(db),
                                    referencedColumn:
                                        $$WorkoutExercisesTableReferences
                                            ._workoutIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (exerciseId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.exerciseId,
                                    referencedTable:
                                        $$WorkoutExercisesTableReferences
                                            ._exerciseIdTable(db),
                                    referencedColumn:
                                        $$WorkoutExercisesTableReferences
                                            ._exerciseIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (swappedFromId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.swappedFromId,
                                    referencedTable:
                                        $$WorkoutExercisesTableReferences
                                            ._swappedFromIdTable(db),
                                    referencedColumn:
                                        $$WorkoutExercisesTableReferences
                                            ._swappedFromIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (workoutSetsRefs)
                        await $_getPrefetchedData<
                          WorkoutExerciseRow,
                          $WorkoutExercisesTable,
                          WorkoutSetRow
                        >(
                          currentTable: table,
                          referencedTable: $$WorkoutExercisesTableReferences
                              ._workoutSetsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkoutExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutSetsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.workoutExerciseId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WorkoutExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutExercisesTable,
      WorkoutExerciseRow,
      $$WorkoutExercisesTableFilterComposer,
      $$WorkoutExercisesTableOrderingComposer,
      $$WorkoutExercisesTableAnnotationComposer,
      $$WorkoutExercisesTableCreateCompanionBuilder,
      $$WorkoutExercisesTableUpdateCompanionBuilder,
      (WorkoutExerciseRow, $$WorkoutExercisesTableReferences),
      WorkoutExerciseRow,
      PrefetchHooks Function({
        bool workoutId,
        bool exerciseId,
        bool swappedFromId,
        bool workoutSetsRefs,
      })
    >;
typedef $$WorkoutSetsTableCreateCompanionBuilder =
    WorkoutSetsCompanion Function({
      Value<int> id,
      required int workoutExerciseId,
      required int sort,
      Value<int?> reps,
      Value<int?> weightGrams,
      Value<int?> durationSeconds,
      Value<bool> done,
      Value<DateTime?> completedAt,
      Value<int?> rir,
    });
typedef $$WorkoutSetsTableUpdateCompanionBuilder =
    WorkoutSetsCompanion Function({
      Value<int> id,
      Value<int> workoutExerciseId,
      Value<int> sort,
      Value<int?> reps,
      Value<int?> weightGrams,
      Value<int?> durationSeconds,
      Value<bool> done,
      Value<DateTime?> completedAt,
      Value<int?> rir,
    });

final class $$WorkoutSetsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkoutSetsTable, WorkoutSetRow> {
  $$WorkoutSetsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkoutExercisesTable _workoutExerciseIdTable(_$AppDatabase db) =>
      db.workoutExercises.createAlias(
        $_aliasNameGenerator(
          db.workoutSets.workoutExerciseId,
          db.workoutExercises.id,
        ),
      );

  $$WorkoutExercisesTableProcessedTableManager get workoutExerciseId {
    final $_column = $_itemColumn<int>('workout_exercise_id')!;

    final manager = $$WorkoutExercisesTableTableManager(
      $_db,
      $_db.workoutExercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutExerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WorkoutSetsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get rir => $composableBuilder(
    column: $table.rir,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkoutExercisesTableFilterComposer get workoutExerciseId {
    final $$WorkoutExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutExerciseId,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableFilterComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutSetsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get rir => $composableBuilder(
    column: $table.rir,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkoutExercisesTableOrderingComposer get workoutExerciseId {
    final $$WorkoutExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutExerciseId,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutSetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSetsTable> {
  $$WorkoutSetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sort =>
      $composableBuilder(column: $table.sort, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSeconds => $composableBuilder(
    column: $table.durationSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);

  GeneratedColumn<DateTime> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get rir =>
      $composableBuilder(column: $table.rir, builder: (column) => column);

  $$WorkoutExercisesTableAnnotationComposer get workoutExerciseId {
    final $$WorkoutExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutExerciseId,
      referencedTable: $db.workoutExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutSetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutSetsTable,
          WorkoutSetRow,
          $$WorkoutSetsTableFilterComposer,
          $$WorkoutSetsTableOrderingComposer,
          $$WorkoutSetsTableAnnotationComposer,
          $$WorkoutSetsTableCreateCompanionBuilder,
          $$WorkoutSetsTableUpdateCompanionBuilder,
          (WorkoutSetRow, $$WorkoutSetsTableReferences),
          WorkoutSetRow,
          PrefetchHooks Function({bool workoutExerciseId})
        > {
  $$WorkoutSetsTableTableManager(_$AppDatabase db, $WorkoutSetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> workoutExerciseId = const Value.absent(),
                Value<int> sort = const Value.absent(),
                Value<int?> reps = const Value.absent(),
                Value<int?> weightGrams = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<bool> done = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int?> rir = const Value.absent(),
              }) => WorkoutSetsCompanion(
                id: id,
                workoutExerciseId: workoutExerciseId,
                sort: sort,
                reps: reps,
                weightGrams: weightGrams,
                durationSeconds: durationSeconds,
                done: done,
                completedAt: completedAt,
                rir: rir,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int workoutExerciseId,
                required int sort,
                Value<int?> reps = const Value.absent(),
                Value<int?> weightGrams = const Value.absent(),
                Value<int?> durationSeconds = const Value.absent(),
                Value<bool> done = const Value.absent(),
                Value<DateTime?> completedAt = const Value.absent(),
                Value<int?> rir = const Value.absent(),
              }) => WorkoutSetsCompanion.insert(
                id: id,
                workoutExerciseId: workoutExerciseId,
                sort: sort,
                reps: reps,
                weightGrams: weightGrams,
                durationSeconds: durationSeconds,
                done: done,
                completedAt: completedAt,
                rir: rir,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WorkoutSetsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workoutExerciseId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workoutExerciseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.workoutExerciseId,
                                referencedTable: $$WorkoutSetsTableReferences
                                    ._workoutExerciseIdTable(db),
                                referencedColumn: $$WorkoutSetsTableReferences
                                    ._workoutExerciseIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WorkoutSetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutSetsTable,
      WorkoutSetRow,
      $$WorkoutSetsTableFilterComposer,
      $$WorkoutSetsTableOrderingComposer,
      $$WorkoutSetsTableAnnotationComposer,
      $$WorkoutSetsTableCreateCompanionBuilder,
      $$WorkoutSetsTableUpdateCompanionBuilder,
      (WorkoutSetRow, $$WorkoutSetsTableReferences),
      WorkoutSetRow,
      PrefetchHooks Function({bool workoutExerciseId})
    >;
typedef $$BodyEntriesTableCreateCompanionBuilder =
    BodyEntriesCompanion Function({
      Value<int> id,
      required DateTime measuredAt,
      required BodyMetric metric,
      required int value,
    });
typedef $$BodyEntriesTableUpdateCompanionBuilder =
    BodyEntriesCompanion Function({
      Value<int> id,
      Value<DateTime> measuredAt,
      Value<BodyMetric> metric,
      Value<int> value,
    });

class $$BodyEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $BodyEntriesTable> {
  $$BodyEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<BodyMetric, BodyMetric, String> get metric =>
      $composableBuilder(
        column: $table.metric,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BodyEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $BodyEntriesTable> {
  $$BodyEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metric => $composableBuilder(
    column: $table.metric,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BodyEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BodyEntriesTable> {
  $$BodyEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get measuredAt => $composableBuilder(
    column: $table.measuredAt,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<BodyMetric, String> get metric =>
      $composableBuilder(column: $table.metric, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$BodyEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BodyEntriesTable,
          BodyEntryRow,
          $$BodyEntriesTableFilterComposer,
          $$BodyEntriesTableOrderingComposer,
          $$BodyEntriesTableAnnotationComposer,
          $$BodyEntriesTableCreateCompanionBuilder,
          $$BodyEntriesTableUpdateCompanionBuilder,
          (
            BodyEntryRow,
            BaseReferences<_$AppDatabase, $BodyEntriesTable, BodyEntryRow>,
          ),
          BodyEntryRow,
          PrefetchHooks Function()
        > {
  $$BodyEntriesTableTableManager(_$AppDatabase db, $BodyEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BodyEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BodyEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BodyEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> measuredAt = const Value.absent(),
                Value<BodyMetric> metric = const Value.absent(),
                Value<int> value = const Value.absent(),
              }) => BodyEntriesCompanion(
                id: id,
                measuredAt: measuredAt,
                metric: metric,
                value: value,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime measuredAt,
                required BodyMetric metric,
                required int value,
              }) => BodyEntriesCompanion.insert(
                id: id,
                measuredAt: measuredAt,
                metric: metric,
                value: value,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BodyEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BodyEntriesTable,
      BodyEntryRow,
      $$BodyEntriesTableFilterComposer,
      $$BodyEntriesTableOrderingComposer,
      $$BodyEntriesTableAnnotationComposer,
      $$BodyEntriesTableCreateCompanionBuilder,
      $$BodyEntriesTableUpdateCompanionBuilder,
      (
        BodyEntryRow,
        BaseReferences<_$AppDatabase, $BodyEntriesTable, BodyEntryRow>,
      ),
      BodyEntryRow,
      PrefetchHooks Function()
    >;
typedef $$StepWatermarksTableCreateCompanionBuilder =
    StepWatermarksCompanion Function({
      Value<int> id,
      required int counter,
      required DateTime readAt,
    });
typedef $$StepWatermarksTableUpdateCompanionBuilder =
    StepWatermarksCompanion Function({
      Value<int> id,
      Value<int> counter,
      Value<DateTime> readAt,
    });

class $$StepWatermarksTableFilterComposer
    extends Composer<_$AppDatabase, $StepWatermarksTable> {
  $$StepWatermarksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get counter => $composableBuilder(
    column: $table.counter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StepWatermarksTableOrderingComposer
    extends Composer<_$AppDatabase, $StepWatermarksTable> {
  $$StepWatermarksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get counter => $composableBuilder(
    column: $table.counter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get readAt => $composableBuilder(
    column: $table.readAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StepWatermarksTableAnnotationComposer
    extends Composer<_$AppDatabase, $StepWatermarksTable> {
  $$StepWatermarksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get counter =>
      $composableBuilder(column: $table.counter, builder: (column) => column);

  GeneratedColumn<DateTime> get readAt =>
      $composableBuilder(column: $table.readAt, builder: (column) => column);
}

class $$StepWatermarksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StepWatermarksTable,
          StepWatermarkRow,
          $$StepWatermarksTableFilterComposer,
          $$StepWatermarksTableOrderingComposer,
          $$StepWatermarksTableAnnotationComposer,
          $$StepWatermarksTableCreateCompanionBuilder,
          $$StepWatermarksTableUpdateCompanionBuilder,
          (
            StepWatermarkRow,
            BaseReferences<
              _$AppDatabase,
              $StepWatermarksTable,
              StepWatermarkRow
            >,
          ),
          StepWatermarkRow,
          PrefetchHooks Function()
        > {
  $$StepWatermarksTableTableManager(
    _$AppDatabase db,
    $StepWatermarksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StepWatermarksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StepWatermarksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StepWatermarksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> counter = const Value.absent(),
                Value<DateTime> readAt = const Value.absent(),
              }) => StepWatermarksCompanion(
                id: id,
                counter: counter,
                readAt: readAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int counter,
                required DateTime readAt,
              }) => StepWatermarksCompanion.insert(
                id: id,
                counter: counter,
                readAt: readAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StepWatermarksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StepWatermarksTable,
      StepWatermarkRow,
      $$StepWatermarksTableFilterComposer,
      $$StepWatermarksTableOrderingComposer,
      $$StepWatermarksTableAnnotationComposer,
      $$StepWatermarksTableCreateCompanionBuilder,
      $$StepWatermarksTableUpdateCompanionBuilder,
      (
        StepWatermarkRow,
        BaseReferences<_$AppDatabase, $StepWatermarksTable, StepWatermarkRow>,
      ),
      StepWatermarkRow,
      PrefetchHooks Function()
    >;
typedef $$DailyStepsTableCreateCompanionBuilder =
    DailyStepsCompanion Function({
      required String day,
      Value<int> steps,
      Value<int> rowid,
    });
typedef $$DailyStepsTableUpdateCompanionBuilder =
    DailyStepsCompanion Function({
      Value<String> day,
      Value<int> steps,
      Value<int> rowid,
    });

class $$DailyStepsTableFilterComposer
    extends Composer<_$AppDatabase, $DailyStepsTable> {
  $$DailyStepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyStepsTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyStepsTable> {
  $$DailyStepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyStepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyStepsTable> {
  $$DailyStepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);
}

class $$DailyStepsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyStepsTable,
          DailyStepRow,
          $$DailyStepsTableFilterComposer,
          $$DailyStepsTableOrderingComposer,
          $$DailyStepsTableAnnotationComposer,
          $$DailyStepsTableCreateCompanionBuilder,
          $$DailyStepsTableUpdateCompanionBuilder,
          (
            DailyStepRow,
            BaseReferences<_$AppDatabase, $DailyStepsTable, DailyStepRow>,
          ),
          DailyStepRow,
          PrefetchHooks Function()
        > {
  $$DailyStepsTableTableManager(_$AppDatabase db, $DailyStepsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> day = const Value.absent(),
                Value<int> steps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyStepsCompanion(day: day, steps: steps, rowid: rowid),
          createCompanionCallback:
              ({
                required String day,
                Value<int> steps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyStepsCompanion.insert(
                day: day,
                steps: steps,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyStepsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyStepsTable,
      DailyStepRow,
      $$DailyStepsTableFilterComposer,
      $$DailyStepsTableOrderingComposer,
      $$DailyStepsTableAnnotationComposer,
      $$DailyStepsTableCreateCompanionBuilder,
      $$DailyStepsTableUpdateCompanionBuilder,
      (
        DailyStepRow,
        BaseReferences<_$AppDatabase, $DailyStepsTable, DailyStepRow>,
      ),
      DailyStepRow,
      PrefetchHooks Function()
    >;
typedef $$HourlyStepsTableCreateCompanionBuilder =
    HourlyStepsCompanion Function({
      required String day,
      required int hour,
      Value<int> steps,
      Value<int> rowid,
    });
typedef $$HourlyStepsTableUpdateCompanionBuilder =
    HourlyStepsCompanion Function({
      Value<String> day,
      Value<int> hour,
      Value<int> steps,
      Value<int> rowid,
    });

class $$HourlyStepsTableFilterComposer
    extends Composer<_$AppDatabase, $HourlyStepsTable> {
  $$HourlyStepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HourlyStepsTableOrderingComposer
    extends Composer<_$AppDatabase, $HourlyStepsTable> {
  $$HourlyStepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hour => $composableBuilder(
    column: $table.hour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HourlyStepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HourlyStepsTable> {
  $$HourlyStepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<int> get hour =>
      $composableBuilder(column: $table.hour, builder: (column) => column);

  GeneratedColumn<int> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);
}

class $$HourlyStepsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HourlyStepsTable,
          HourlyStepRow,
          $$HourlyStepsTableFilterComposer,
          $$HourlyStepsTableOrderingComposer,
          $$HourlyStepsTableAnnotationComposer,
          $$HourlyStepsTableCreateCompanionBuilder,
          $$HourlyStepsTableUpdateCompanionBuilder,
          (
            HourlyStepRow,
            BaseReferences<_$AppDatabase, $HourlyStepsTable, HourlyStepRow>,
          ),
          HourlyStepRow,
          PrefetchHooks Function()
        > {
  $$HourlyStepsTableTableManager(_$AppDatabase db, $HourlyStepsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HourlyStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HourlyStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HourlyStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> day = const Value.absent(),
                Value<int> hour = const Value.absent(),
                Value<int> steps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HourlyStepsCompanion(
                day: day,
                hour: hour,
                steps: steps,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String day,
                required int hour,
                Value<int> steps = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HourlyStepsCompanion.insert(
                day: day,
                hour: hour,
                steps: steps,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HourlyStepsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HourlyStepsTable,
      HourlyStepRow,
      $$HourlyStepsTableFilterComposer,
      $$HourlyStepsTableOrderingComposer,
      $$HourlyStepsTableAnnotationComposer,
      $$HourlyStepsTableCreateCompanionBuilder,
      $$HourlyStepsTableUpdateCompanionBuilder,
      (
        HourlyStepRow,
        BaseReferences<_$AppDatabase, $HourlyStepsTable, HourlyStepRow>,
      ),
      HourlyStepRow,
      PrefetchHooks Function()
    >;
typedef $$WaterLogsTableCreateCompanionBuilder =
    WaterLogsCompanion Function({
      Value<int> id,
      required DateTime loggedAt,
      required int ml,
    });
typedef $$WaterLogsTableUpdateCompanionBuilder =
    WaterLogsCompanion Function({
      Value<int> id,
      Value<DateTime> loggedAt,
      Value<int> ml,
    });

class $$WaterLogsTableFilterComposer
    extends Composer<_$AppDatabase, $WaterLogsTable> {
  $$WaterLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ml => $composableBuilder(
    column: $table.ml,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WaterLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterLogsTable> {
  $$WaterLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ml => $composableBuilder(
    column: $table.ml,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WaterLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterLogsTable> {
  $$WaterLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<int> get ml =>
      $composableBuilder(column: $table.ml, builder: (column) => column);
}

class $$WaterLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterLogsTable,
          WaterLogRow,
          $$WaterLogsTableFilterComposer,
          $$WaterLogsTableOrderingComposer,
          $$WaterLogsTableAnnotationComposer,
          $$WaterLogsTableCreateCompanionBuilder,
          $$WaterLogsTableUpdateCompanionBuilder,
          (
            WaterLogRow,
            BaseReferences<_$AppDatabase, $WaterLogsTable, WaterLogRow>,
          ),
          WaterLogRow,
          PrefetchHooks Function()
        > {
  $$WaterLogsTableTableManager(_$AppDatabase db, $WaterLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<int> ml = const Value.absent(),
              }) => WaterLogsCompanion(id: id, loggedAt: loggedAt, ml: ml),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime loggedAt,
                required int ml,
              }) =>
                  WaterLogsCompanion.insert(id: id, loggedAt: loggedAt, ml: ml),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WaterLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterLogsTable,
      WaterLogRow,
      $$WaterLogsTableFilterComposer,
      $$WaterLogsTableOrderingComposer,
      $$WaterLogsTableAnnotationComposer,
      $$WaterLogsTableCreateCompanionBuilder,
      $$WaterLogsTableUpdateCompanionBuilder,
      (
        WaterLogRow,
        BaseReferences<_$AppDatabase, $WaterLogsTable, WaterLogRow>,
      ),
      WaterLogRow,
      PrefetchHooks Function()
    >;
typedef $$FoodsTableCreateCompanionBuilder =
    FoodsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> servingLabel,
      required int kcal,
      Value<int> proteinTenths,
      Value<int> carbsTenths,
      Value<int> fatTenths,
      Value<DateTime> createdAt,
      Value<String?> barcode,
      Value<int?> fiberTenths,
      Value<int?> sugarTenths,
      Value<int?> sodiumMg,
    });
typedef $$FoodsTableUpdateCompanionBuilder =
    FoodsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> servingLabel,
      Value<int> kcal,
      Value<int> proteinTenths,
      Value<int> carbsTenths,
      Value<int> fatTenths,
      Value<DateTime> createdAt,
      Value<String?> barcode,
      Value<int?> fiberTenths,
      Value<int?> sugarTenths,
      Value<int?> sodiumMg,
    });

final class $$FoodsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodsTable, FoodRow> {
  $$FoodsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$FoodLogsTable, List<FoodLogRow>>
  _foodLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.foodLogs,
    aliasName: $_aliasNameGenerator(db.foods.id, db.foodLogs.foodId),
  );

  $$FoodLogsTableProcessedTableManager get foodLogsRefs {
    final manager = $$FoodLogsTableTableManager(
      $_db,
      $_db.foodLogs,
    ).filter((f) => f.foodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_foodLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RepeatFoodsTable, List<RepeatFoodRow>>
  _repeatFoodsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.repeatFoods,
    aliasName: $_aliasNameGenerator(db.foods.id, db.repeatFoods.foodId),
  );

  $$RepeatFoodsTableProcessedTableManager get repeatFoodsRefs {
    final manager = $$RepeatFoodsTableTableManager(
      $_db,
      $_db.repeatFoods,
    ).filter((f) => f.foodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_repeatFoodsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FoodUnitsTable, List<FoodUnitRow>>
  _foodUnitsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.foodUnits,
    aliasName: $_aliasNameGenerator(db.foods.id, db.foodUnits.foodId),
  );

  $$FoodUnitsTableProcessedTableManager get foodUnitsRefs {
    final manager = $$FoodUnitsTableTableManager(
      $_db,
      $_db.foodUnits,
    ).filter((f) => f.foodId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_foodUnitsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FoodsTableFilterComposer extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proteinTenths => $composableBuilder(
    column: $table.proteinTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carbsTenths => $composableBuilder(
    column: $table.carbsTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatTenths => $composableBuilder(
    column: $table.fatTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fiberTenths => $composableBuilder(
    column: $table.fiberTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sugarTenths => $composableBuilder(
    column: $table.sugarTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sodiumMg => $composableBuilder(
    column: $table.sodiumMg,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> foodLogsRefs(
    Expression<bool> Function($$FoodLogsTableFilterComposer f) f,
  ) {
    final $$FoodLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodLogs,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodLogsTableFilterComposer(
            $db: $db,
            $table: $db.foodLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> repeatFoodsRefs(
    Expression<bool> Function($$RepeatFoodsTableFilterComposer f) f,
  ) {
    final $$RepeatFoodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.repeatFoods,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RepeatFoodsTableFilterComposer(
            $db: $db,
            $table: $db.repeatFoods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> foodUnitsRefs(
    Expression<bool> Function($$FoodUnitsTableFilterComposer f) f,
  ) {
    final $$FoodUnitsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodUnits,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodUnitsTableFilterComposer(
            $db: $db,
            $table: $db.foodUnits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proteinTenths => $composableBuilder(
    column: $table.proteinTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carbsTenths => $composableBuilder(
    column: $table.carbsTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatTenths => $composableBuilder(
    column: $table.fatTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fiberTenths => $composableBuilder(
    column: $table.fiberTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sugarTenths => $composableBuilder(
    column: $table.sugarTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sodiumMg => $composableBuilder(
    column: $table.sodiumMg,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<int> get proteinTenths => $composableBuilder(
    column: $table.proteinTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carbsTenths => $composableBuilder(
    column: $table.carbsTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fatTenths =>
      $composableBuilder(column: $table.fatTenths, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumn<int> get fiberTenths => $composableBuilder(
    column: $table.fiberTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sugarTenths => $composableBuilder(
    column: $table.sugarTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sodiumMg =>
      $composableBuilder(column: $table.sodiumMg, builder: (column) => column);

  Expression<T> foodLogsRefs<T extends Object>(
    Expression<T> Function($$FoodLogsTableAnnotationComposer a) f,
  ) {
    final $$FoodLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodLogs,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.foodLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> repeatFoodsRefs<T extends Object>(
    Expression<T> Function($$RepeatFoodsTableAnnotationComposer a) f,
  ) {
    final $$RepeatFoodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.repeatFoods,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RepeatFoodsTableAnnotationComposer(
            $db: $db,
            $table: $db.repeatFoods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> foodUnitsRefs<T extends Object>(
    Expression<T> Function($$FoodUnitsTableAnnotationComposer a) f,
  ) {
    final $$FoodUnitsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodUnits,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodUnitsTableAnnotationComposer(
            $db: $db,
            $table: $db.foodUnits,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodsTable,
          FoodRow,
          $$FoodsTableFilterComposer,
          $$FoodsTableOrderingComposer,
          $$FoodsTableAnnotationComposer,
          $$FoodsTableCreateCompanionBuilder,
          $$FoodsTableUpdateCompanionBuilder,
          (FoodRow, $$FoodsTableReferences),
          FoodRow,
          PrefetchHooks Function({
            bool foodLogsRefs,
            bool repeatFoodsRefs,
            bool foodUnitsRefs,
          })
        > {
  $$FoodsTableTableManager(_$AppDatabase db, $FoodsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> servingLabel = const Value.absent(),
                Value<int> kcal = const Value.absent(),
                Value<int> proteinTenths = const Value.absent(),
                Value<int> carbsTenths = const Value.absent(),
                Value<int> fatTenths = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> barcode = const Value.absent(),
                Value<int?> fiberTenths = const Value.absent(),
                Value<int?> sugarTenths = const Value.absent(),
                Value<int?> sodiumMg = const Value.absent(),
              }) => FoodsCompanion(
                id: id,
                name: name,
                servingLabel: servingLabel,
                kcal: kcal,
                proteinTenths: proteinTenths,
                carbsTenths: carbsTenths,
                fatTenths: fatTenths,
                createdAt: createdAt,
                barcode: barcode,
                fiberTenths: fiberTenths,
                sugarTenths: sugarTenths,
                sodiumMg: sodiumMg,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> servingLabel = const Value.absent(),
                required int kcal,
                Value<int> proteinTenths = const Value.absent(),
                Value<int> carbsTenths = const Value.absent(),
                Value<int> fatTenths = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> barcode = const Value.absent(),
                Value<int?> fiberTenths = const Value.absent(),
                Value<int?> sugarTenths = const Value.absent(),
                Value<int?> sodiumMg = const Value.absent(),
              }) => FoodsCompanion.insert(
                id: id,
                name: name,
                servingLabel: servingLabel,
                kcal: kcal,
                proteinTenths: proteinTenths,
                carbsTenths: carbsTenths,
                fatTenths: fatTenths,
                createdAt: createdAt,
                barcode: barcode,
                fiberTenths: fiberTenths,
                sugarTenths: sugarTenths,
                sodiumMg: sodiumMg,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$FoodsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                foodLogsRefs = false,
                repeatFoodsRefs = false,
                foodUnitsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (foodLogsRefs) db.foodLogs,
                    if (repeatFoodsRefs) db.repeatFoods,
                    if (foodUnitsRefs) db.foodUnits,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (foodLogsRefs)
                        await $_getPrefetchedData<
                          FoodRow,
                          $FoodsTable,
                          FoodLogRow
                        >(
                          currentTable: table,
                          referencedTable: $$FoodsTableReferences
                              ._foodLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FoodsTableReferences(
                                db,
                                table,
                                p0,
                              ).foodLogsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.foodId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (repeatFoodsRefs)
                        await $_getPrefetchedData<
                          FoodRow,
                          $FoodsTable,
                          RepeatFoodRow
                        >(
                          currentTable: table,
                          referencedTable: $$FoodsTableReferences
                              ._repeatFoodsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FoodsTableReferences(
                                db,
                                table,
                                p0,
                              ).repeatFoodsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.foodId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (foodUnitsRefs)
                        await $_getPrefetchedData<
                          FoodRow,
                          $FoodsTable,
                          FoodUnitRow
                        >(
                          currentTable: table,
                          referencedTable: $$FoodsTableReferences
                              ._foodUnitsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FoodsTableReferences(
                                db,
                                table,
                                p0,
                              ).foodUnitsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.foodId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FoodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodsTable,
      FoodRow,
      $$FoodsTableFilterComposer,
      $$FoodsTableOrderingComposer,
      $$FoodsTableAnnotationComposer,
      $$FoodsTableCreateCompanionBuilder,
      $$FoodsTableUpdateCompanionBuilder,
      (FoodRow, $$FoodsTableReferences),
      FoodRow,
      PrefetchHooks Function({
        bool foodLogsRefs,
        bool repeatFoodsRefs,
        bool foodUnitsRefs,
      })
    >;
typedef $$FoodLogsTableCreateCompanionBuilder =
    FoodLogsCompanion Function({
      Value<int> id,
      required String day,
      required Meal meal,
      required DateTime loggedAt,
      Value<int?> foodId,
      required String name,
      Value<String?> servingLabel,
      Value<int?> servingsHundredths,
      required int kcal,
      Value<int> proteinTenths,
      Value<int> carbsTenths,
      Value<int> fatTenths,
      Value<int?> fiberTenths,
      Value<int?> sugarTenths,
      Value<int?> sodiumMg,
    });
typedef $$FoodLogsTableUpdateCompanionBuilder =
    FoodLogsCompanion Function({
      Value<int> id,
      Value<String> day,
      Value<Meal> meal,
      Value<DateTime> loggedAt,
      Value<int?> foodId,
      Value<String> name,
      Value<String?> servingLabel,
      Value<int?> servingsHundredths,
      Value<int> kcal,
      Value<int> proteinTenths,
      Value<int> carbsTenths,
      Value<int> fatTenths,
      Value<int?> fiberTenths,
      Value<int?> sugarTenths,
      Value<int?> sodiumMg,
    });

final class $$FoodLogsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodLogsTable, FoodLogRow> {
  $$FoodLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FoodsTable _foodIdTable(_$AppDatabase db) => db.foods.createAlias(
    $_aliasNameGenerator(db.foodLogs.foodId, db.foods.id),
  );

  $$FoodsTableProcessedTableManager? get foodId {
    final $_column = $_itemColumn<int>('food_id');
    if ($_column == null) return null;
    final manager = $$FoodsTableTableManager(
      $_db,
      $_db.foods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FoodLogsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodLogsTable> {
  $$FoodLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Meal, Meal, String> get meal =>
      $composableBuilder(
        column: $table.meal,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servingsHundredths => $composableBuilder(
    column: $table.servingsHundredths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proteinTenths => $composableBuilder(
    column: $table.proteinTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carbsTenths => $composableBuilder(
    column: $table.carbsTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatTenths => $composableBuilder(
    column: $table.fatTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fiberTenths => $composableBuilder(
    column: $table.fiberTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sugarTenths => $composableBuilder(
    column: $table.sugarTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sodiumMg => $composableBuilder(
    column: $table.sodiumMg,
    builder: (column) => ColumnFilters(column),
  );

  $$FoodsTableFilterComposer get foodId {
    final $$FoodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableFilterComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodLogsTable> {
  $$FoodLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meal => $composableBuilder(
    column: $table.meal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servingsHundredths => $composableBuilder(
    column: $table.servingsHundredths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proteinTenths => $composableBuilder(
    column: $table.proteinTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carbsTenths => $composableBuilder(
    column: $table.carbsTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatTenths => $composableBuilder(
    column: $table.fatTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fiberTenths => $composableBuilder(
    column: $table.fiberTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sugarTenths => $composableBuilder(
    column: $table.sugarTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sodiumMg => $composableBuilder(
    column: $table.sodiumMg,
    builder: (column) => ColumnOrderings(column),
  );

  $$FoodsTableOrderingComposer get foodId {
    final $$FoodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableOrderingComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodLogsTable> {
  $$FoodLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Meal, String> get meal =>
      $composableBuilder(column: $table.meal, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get servingsHundredths => $composableBuilder(
    column: $table.servingsHundredths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<int> get proteinTenths => $composableBuilder(
    column: $table.proteinTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carbsTenths => $composableBuilder(
    column: $table.carbsTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fatTenths =>
      $composableBuilder(column: $table.fatTenths, builder: (column) => column);

  GeneratedColumn<int> get fiberTenths => $composableBuilder(
    column: $table.fiberTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sugarTenths => $composableBuilder(
    column: $table.sugarTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sodiumMg =>
      $composableBuilder(column: $table.sodiumMg, builder: (column) => column);

  $$FoodsTableAnnotationComposer get foodId {
    final $$FoodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableAnnotationComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodLogsTable,
          FoodLogRow,
          $$FoodLogsTableFilterComposer,
          $$FoodLogsTableOrderingComposer,
          $$FoodLogsTableAnnotationComposer,
          $$FoodLogsTableCreateCompanionBuilder,
          $$FoodLogsTableUpdateCompanionBuilder,
          (FoodLogRow, $$FoodLogsTableReferences),
          FoodLogRow,
          PrefetchHooks Function({bool foodId})
        > {
  $$FoodLogsTableTableManager(_$AppDatabase db, $FoodLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<Meal> meal = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
                Value<int?> foodId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> servingLabel = const Value.absent(),
                Value<int?> servingsHundredths = const Value.absent(),
                Value<int> kcal = const Value.absent(),
                Value<int> proteinTenths = const Value.absent(),
                Value<int> carbsTenths = const Value.absent(),
                Value<int> fatTenths = const Value.absent(),
                Value<int?> fiberTenths = const Value.absent(),
                Value<int?> sugarTenths = const Value.absent(),
                Value<int?> sodiumMg = const Value.absent(),
              }) => FoodLogsCompanion(
                id: id,
                day: day,
                meal: meal,
                loggedAt: loggedAt,
                foodId: foodId,
                name: name,
                servingLabel: servingLabel,
                servingsHundredths: servingsHundredths,
                kcal: kcal,
                proteinTenths: proteinTenths,
                carbsTenths: carbsTenths,
                fatTenths: fatTenths,
                fiberTenths: fiberTenths,
                sugarTenths: sugarTenths,
                sodiumMg: sodiumMg,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String day,
                required Meal meal,
                required DateTime loggedAt,
                Value<int?> foodId = const Value.absent(),
                required String name,
                Value<String?> servingLabel = const Value.absent(),
                Value<int?> servingsHundredths = const Value.absent(),
                required int kcal,
                Value<int> proteinTenths = const Value.absent(),
                Value<int> carbsTenths = const Value.absent(),
                Value<int> fatTenths = const Value.absent(),
                Value<int?> fiberTenths = const Value.absent(),
                Value<int?> sugarTenths = const Value.absent(),
                Value<int?> sodiumMg = const Value.absent(),
              }) => FoodLogsCompanion.insert(
                id: id,
                day: day,
                meal: meal,
                loggedAt: loggedAt,
                foodId: foodId,
                name: name,
                servingLabel: servingLabel,
                servingsHundredths: servingsHundredths,
                kcal: kcal,
                proteinTenths: proteinTenths,
                carbsTenths: carbsTenths,
                fatTenths: fatTenths,
                fiberTenths: fiberTenths,
                sugarTenths: sugarTenths,
                sodiumMg: sodiumMg,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FoodLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({foodId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (foodId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.foodId,
                                referencedTable: $$FoodLogsTableReferences
                                    ._foodIdTable(db),
                                referencedColumn: $$FoodLogsTableReferences
                                    ._foodIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FoodLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodLogsTable,
      FoodLogRow,
      $$FoodLogsTableFilterComposer,
      $$FoodLogsTableOrderingComposer,
      $$FoodLogsTableAnnotationComposer,
      $$FoodLogsTableCreateCompanionBuilder,
      $$FoodLogsTableUpdateCompanionBuilder,
      (FoodLogRow, $$FoodLogsTableReferences),
      FoodLogRow,
      PrefetchHooks Function({bool foodId})
    >;
typedef $$PlacesTableCreateCompanionBuilder =
    PlacesCompanion Function({
      Value<int> id,
      required String name,
      Value<String> equipment,
      Value<String?> weights,
      Value<int> sort,
    });
typedef $$PlacesTableUpdateCompanionBuilder =
    PlacesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> equipment,
      Value<String?> weights,
      Value<int> sort,
    });

class $$PlacesTableFilterComposer
    extends Composer<_$AppDatabase, $PlacesTable> {
  $$PlacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipment => $composableBuilder(
    column: $table.equipment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get weights => $composableBuilder(
    column: $table.weights,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlacesTableOrderingComposer
    extends Composer<_$AppDatabase, $PlacesTable> {
  $$PlacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipment => $composableBuilder(
    column: $table.equipment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get weights => $composableBuilder(
    column: $table.weights,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlacesTable> {
  $$PlacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get equipment =>
      $composableBuilder(column: $table.equipment, builder: (column) => column);

  GeneratedColumn<String> get weights =>
      $composableBuilder(column: $table.weights, builder: (column) => column);

  GeneratedColumn<int> get sort =>
      $composableBuilder(column: $table.sort, builder: (column) => column);
}

class $$PlacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlacesTable,
          PlaceRow,
          $$PlacesTableFilterComposer,
          $$PlacesTableOrderingComposer,
          $$PlacesTableAnnotationComposer,
          $$PlacesTableCreateCompanionBuilder,
          $$PlacesTableUpdateCompanionBuilder,
          (PlaceRow, BaseReferences<_$AppDatabase, $PlacesTable, PlaceRow>),
          PlaceRow,
          PrefetchHooks Function()
        > {
  $$PlacesTableTableManager(_$AppDatabase db, $PlacesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> equipment = const Value.absent(),
                Value<String?> weights = const Value.absent(),
                Value<int> sort = const Value.absent(),
              }) => PlacesCompanion(
                id: id,
                name: name,
                equipment: equipment,
                weights: weights,
                sort: sort,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> equipment = const Value.absent(),
                Value<String?> weights = const Value.absent(),
                Value<int> sort = const Value.absent(),
              }) => PlacesCompanion.insert(
                id: id,
                name: name,
                equipment: equipment,
                weights: weights,
                sort: sort,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlacesTable,
      PlaceRow,
      $$PlacesTableFilterComposer,
      $$PlacesTableOrderingComposer,
      $$PlacesTableAnnotationComposer,
      $$PlacesTableCreateCompanionBuilder,
      $$PlacesTableUpdateCompanionBuilder,
      (PlaceRow, BaseReferences<_$AppDatabase, $PlacesTable, PlaceRow>),
      PlaceRow,
      PrefetchHooks Function()
    >;
typedef $$SleepLogsTableCreateCompanionBuilder =
    SleepLogsCompanion Function({
      Value<int> id,
      required DateTime sleptAt,
      required DateTime wokeAt,
      Value<int?> quality,
      Value<bool> auto,
    });
typedef $$SleepLogsTableUpdateCompanionBuilder =
    SleepLogsCompanion Function({
      Value<int> id,
      Value<DateTime> sleptAt,
      Value<DateTime> wokeAt,
      Value<int?> quality,
      Value<bool> auto,
    });

class $$SleepLogsTableFilterComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get sleptAt => $composableBuilder(
    column: $table.sleptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get wokeAt => $composableBuilder(
    column: $table.wokeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get auto => $composableBuilder(
    column: $table.auto,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SleepLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get sleptAt => $composableBuilder(
    column: $table.sleptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get wokeAt => $composableBuilder(
    column: $table.wokeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quality => $composableBuilder(
    column: $table.quality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get auto => $composableBuilder(
    column: $table.auto,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SleepLogsTable> {
  $$SleepLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get sleptAt =>
      $composableBuilder(column: $table.sleptAt, builder: (column) => column);

  GeneratedColumn<DateTime> get wokeAt =>
      $composableBuilder(column: $table.wokeAt, builder: (column) => column);

  GeneratedColumn<int> get quality =>
      $composableBuilder(column: $table.quality, builder: (column) => column);

  GeneratedColumn<bool> get auto =>
      $composableBuilder(column: $table.auto, builder: (column) => column);
}

class $$SleepLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SleepLogsTable,
          SleepLogRow,
          $$SleepLogsTableFilterComposer,
          $$SleepLogsTableOrderingComposer,
          $$SleepLogsTableAnnotationComposer,
          $$SleepLogsTableCreateCompanionBuilder,
          $$SleepLogsTableUpdateCompanionBuilder,
          (
            SleepLogRow,
            BaseReferences<_$AppDatabase, $SleepLogsTable, SleepLogRow>,
          ),
          SleepLogRow,
          PrefetchHooks Function()
        > {
  $$SleepLogsTableTableManager(_$AppDatabase db, $SleepLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> sleptAt = const Value.absent(),
                Value<DateTime> wokeAt = const Value.absent(),
                Value<int?> quality = const Value.absent(),
                Value<bool> auto = const Value.absent(),
              }) => SleepLogsCompanion(
                id: id,
                sleptAt: sleptAt,
                wokeAt: wokeAt,
                quality: quality,
                auto: auto,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime sleptAt,
                required DateTime wokeAt,
                Value<int?> quality = const Value.absent(),
                Value<bool> auto = const Value.absent(),
              }) => SleepLogsCompanion.insert(
                id: id,
                sleptAt: sleptAt,
                wokeAt: wokeAt,
                quality: quality,
                auto: auto,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SleepLogsTable,
      SleepLogRow,
      $$SleepLogsTableFilterComposer,
      $$SleepLogsTableOrderingComposer,
      $$SleepLogsTableAnnotationComposer,
      $$SleepLogsTableCreateCompanionBuilder,
      $$SleepLogsTableUpdateCompanionBuilder,
      (
        SleepLogRow,
        BaseReferences<_$AppDatabase, $SleepLogsTable, SleepLogRow>,
      ),
      SleepLogRow,
      PrefetchHooks Function()
    >;
typedef $$CycleStartsTableCreateCompanionBuilder =
    CycleStartsCompanion Function({required String day, Value<int> rowid});
typedef $$CycleStartsTableUpdateCompanionBuilder =
    CycleStartsCompanion Function({Value<String> day, Value<int> rowid});

class $$CycleStartsTableFilterComposer
    extends Composer<_$AppDatabase, $CycleStartsTable> {
  $$CycleStartsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CycleStartsTableOrderingComposer
    extends Composer<_$AppDatabase, $CycleStartsTable> {
  $$CycleStartsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CycleStartsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CycleStartsTable> {
  $$CycleStartsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);
}

class $$CycleStartsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CycleStartsTable,
          CycleStartRow,
          $$CycleStartsTableFilterComposer,
          $$CycleStartsTableOrderingComposer,
          $$CycleStartsTableAnnotationComposer,
          $$CycleStartsTableCreateCompanionBuilder,
          $$CycleStartsTableUpdateCompanionBuilder,
          (
            CycleStartRow,
            BaseReferences<_$AppDatabase, $CycleStartsTable, CycleStartRow>,
          ),
          CycleStartRow,
          PrefetchHooks Function()
        > {
  $$CycleStartsTableTableManager(_$AppDatabase db, $CycleStartsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CycleStartsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CycleStartsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CycleStartsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> day = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CycleStartsCompanion(day: day, rowid: rowid),
          createCompanionCallback:
              ({
                required String day,
                Value<int> rowid = const Value.absent(),
              }) => CycleStartsCompanion.insert(day: day, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CycleStartsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CycleStartsTable,
      CycleStartRow,
      $$CycleStartsTableFilterComposer,
      $$CycleStartsTableOrderingComposer,
      $$CycleStartsTableAnnotationComposer,
      $$CycleStartsTableCreateCompanionBuilder,
      $$CycleStartsTableUpdateCompanionBuilder,
      (
        CycleStartRow,
        BaseReferences<_$AppDatabase, $CycleStartsTable, CycleStartRow>,
      ),
      CycleStartRow,
      PrefetchHooks Function()
    >;
typedef $$ProgressPhotosTableCreateCompanionBuilder =
    ProgressPhotosCompanion Function({
      Value<int> id,
      required DateTime takenAt,
      required String path,
      Value<String?> pose,
    });
typedef $$ProgressPhotosTableUpdateCompanionBuilder =
    ProgressPhotosCompanion Function({
      Value<int> id,
      Value<DateTime> takenAt,
      Value<String> path,
      Value<String?> pose,
    });

class $$ProgressPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pose => $composableBuilder(
    column: $table.pose,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProgressPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pose => $composableBuilder(
    column: $table.pose,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProgressPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get pose =>
      $composableBuilder(column: $table.pose, builder: (column) => column);
}

class $$ProgressPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgressPhotosTable,
          ProgressPhotoRow,
          $$ProgressPhotosTableFilterComposer,
          $$ProgressPhotosTableOrderingComposer,
          $$ProgressPhotosTableAnnotationComposer,
          $$ProgressPhotosTableCreateCompanionBuilder,
          $$ProgressPhotosTableUpdateCompanionBuilder,
          (
            ProgressPhotoRow,
            BaseReferences<
              _$AppDatabase,
              $ProgressPhotosTable,
              ProgressPhotoRow
            >,
          ),
          ProgressPhotoRow,
          PrefetchHooks Function()
        > {
  $$ProgressPhotosTableTableManager(
    _$AppDatabase db,
    $ProgressPhotosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgressPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgressPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgressPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<String?> pose = const Value.absent(),
              }) => ProgressPhotosCompanion(
                id: id,
                takenAt: takenAt,
                path: path,
                pose: pose,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime takenAt,
                required String path,
                Value<String?> pose = const Value.absent(),
              }) => ProgressPhotosCompanion.insert(
                id: id,
                takenAt: takenAt,
                path: path,
                pose: pose,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProgressPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgressPhotosTable,
      ProgressPhotoRow,
      $$ProgressPhotosTableFilterComposer,
      $$ProgressPhotosTableOrderingComposer,
      $$ProgressPhotosTableAnnotationComposer,
      $$ProgressPhotosTableCreateCompanionBuilder,
      $$ProgressPhotosTableUpdateCompanionBuilder,
      (
        ProgressPhotoRow,
        BaseReferences<_$AppDatabase, $ProgressPhotosTable, ProgressPhotoRow>,
      ),
      ProgressPhotoRow,
      PrefetchHooks Function()
    >;
typedef $$BikeRidesTableCreateCompanionBuilder =
    BikeRidesCompanion Function({
      Value<int> id,
      required DateTime startedAt,
      required DateTime endedAt,
      required int movingSeconds,
      required int revolutions,
      required int distanceMeters,
      required int kcal,
      Value<String?> route,
      Value<bool> auto,
      Value<int?> avgHeartRate,
      Value<int?> maxHeartRate,
    });
typedef $$BikeRidesTableUpdateCompanionBuilder =
    BikeRidesCompanion Function({
      Value<int> id,
      Value<DateTime> startedAt,
      Value<DateTime> endedAt,
      Value<int> movingSeconds,
      Value<int> revolutions,
      Value<int> distanceMeters,
      Value<int> kcal,
      Value<String?> route,
      Value<bool> auto,
      Value<int?> avgHeartRate,
      Value<int?> maxHeartRate,
    });

class $$BikeRidesTableFilterComposer
    extends Composer<_$AppDatabase, $BikeRidesTable> {
  $$BikeRidesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get movingSeconds => $composableBuilder(
    column: $table.movingSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revolutions => $composableBuilder(
    column: $table.revolutions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get auto => $composableBuilder(
    column: $table.auto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxHeartRate => $composableBuilder(
    column: $table.maxHeartRate,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BikeRidesTableOrderingComposer
    extends Composer<_$AppDatabase, $BikeRidesTable> {
  $$BikeRidesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get movingSeconds => $composableBuilder(
    column: $table.movingSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revolutions => $composableBuilder(
    column: $table.revolutions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get route => $composableBuilder(
    column: $table.route,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get auto => $composableBuilder(
    column: $table.auto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxHeartRate => $composableBuilder(
    column: $table.maxHeartRate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BikeRidesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BikeRidesTable> {
  $$BikeRidesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get movingSeconds => $composableBuilder(
    column: $table.movingSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get revolutions => $composableBuilder(
    column: $table.revolutions,
    builder: (column) => column,
  );

  GeneratedColumn<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<String> get route =>
      $composableBuilder(column: $table.route, builder: (column) => column);

  GeneratedColumn<bool> get auto =>
      $composableBuilder(column: $table.auto, builder: (column) => column);

  GeneratedColumn<int> get avgHeartRate => $composableBuilder(
    column: $table.avgHeartRate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxHeartRate => $composableBuilder(
    column: $table.maxHeartRate,
    builder: (column) => column,
  );
}

class $$BikeRidesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BikeRidesTable,
          BikeRideRow,
          $$BikeRidesTableFilterComposer,
          $$BikeRidesTableOrderingComposer,
          $$BikeRidesTableAnnotationComposer,
          $$BikeRidesTableCreateCompanionBuilder,
          $$BikeRidesTableUpdateCompanionBuilder,
          (
            BikeRideRow,
            BaseReferences<_$AppDatabase, $BikeRidesTable, BikeRideRow>,
          ),
          BikeRideRow,
          PrefetchHooks Function()
        > {
  $$BikeRidesTableTableManager(_$AppDatabase db, $BikeRidesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BikeRidesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BikeRidesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BikeRidesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> endedAt = const Value.absent(),
                Value<int> movingSeconds = const Value.absent(),
                Value<int> revolutions = const Value.absent(),
                Value<int> distanceMeters = const Value.absent(),
                Value<int> kcal = const Value.absent(),
                Value<String?> route = const Value.absent(),
                Value<bool> auto = const Value.absent(),
                Value<int?> avgHeartRate = const Value.absent(),
                Value<int?> maxHeartRate = const Value.absent(),
              }) => BikeRidesCompanion(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                movingSeconds: movingSeconds,
                revolutions: revolutions,
                distanceMeters: distanceMeters,
                kcal: kcal,
                route: route,
                auto: auto,
                avgHeartRate: avgHeartRate,
                maxHeartRate: maxHeartRate,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startedAt,
                required DateTime endedAt,
                required int movingSeconds,
                required int revolutions,
                required int distanceMeters,
                required int kcal,
                Value<String?> route = const Value.absent(),
                Value<bool> auto = const Value.absent(),
                Value<int?> avgHeartRate = const Value.absent(),
                Value<int?> maxHeartRate = const Value.absent(),
              }) => BikeRidesCompanion.insert(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                movingSeconds: movingSeconds,
                revolutions: revolutions,
                distanceMeters: distanceMeters,
                kcal: kcal,
                route: route,
                auto: auto,
                avgHeartRate: avgHeartRate,
                maxHeartRate: maxHeartRate,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BikeRidesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BikeRidesTable,
      BikeRideRow,
      $$BikeRidesTableFilterComposer,
      $$BikeRidesTableOrderingComposer,
      $$BikeRidesTableAnnotationComposer,
      $$BikeRidesTableCreateCompanionBuilder,
      $$BikeRidesTableUpdateCompanionBuilder,
      (
        BikeRideRow,
        BaseReferences<_$AppDatabase, $BikeRidesTable, BikeRideRow>,
      ),
      BikeRideRow,
      PrefetchHooks Function()
    >;
typedef $$ActivitiesTableCreateCompanionBuilder =
    ActivitiesCompanion Function({
      Value<int> id,
      required DateTime startedAt,
      required ActivityKind kind,
      required int minutes,
      required int kcal,
      Value<int?> distanceMeters,
      Value<String?> note,
    });
typedef $$ActivitiesTableUpdateCompanionBuilder =
    ActivitiesCompanion Function({
      Value<int> id,
      Value<DateTime> startedAt,
      Value<ActivityKind> kind,
      Value<int> minutes,
      Value<int> kcal,
      Value<int?> distanceMeters,
      Value<String?> note,
    });

class $$ActivitiesTableFilterComposer
    extends Composer<_$AppDatabase, $ActivitiesTable> {
  $$ActivitiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ActivityKind, ActivityKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ActivitiesTableOrderingComposer
    extends Composer<_$AppDatabase, $ActivitiesTable> {
  $$ActivitiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get minutes => $composableBuilder(
    column: $table.minutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActivitiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActivitiesTable> {
  $$ActivitiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ActivityKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get minutes =>
      $composableBuilder(column: $table.minutes, builder: (column) => column);

  GeneratedColumn<int> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$ActivitiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActivitiesTable,
          ActivityRow,
          $$ActivitiesTableFilterComposer,
          $$ActivitiesTableOrderingComposer,
          $$ActivitiesTableAnnotationComposer,
          $$ActivitiesTableCreateCompanionBuilder,
          $$ActivitiesTableUpdateCompanionBuilder,
          (
            ActivityRow,
            BaseReferences<_$AppDatabase, $ActivitiesTable, ActivityRow>,
          ),
          ActivityRow,
          PrefetchHooks Function()
        > {
  $$ActivitiesTableTableManager(_$AppDatabase db, $ActivitiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActivitiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActivitiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActivitiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<ActivityKind> kind = const Value.absent(),
                Value<int> minutes = const Value.absent(),
                Value<int> kcal = const Value.absent(),
                Value<int?> distanceMeters = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => ActivitiesCompanion(
                id: id,
                startedAt: startedAt,
                kind: kind,
                minutes: minutes,
                kcal: kcal,
                distanceMeters: distanceMeters,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startedAt,
                required ActivityKind kind,
                required int minutes,
                required int kcal,
                Value<int?> distanceMeters = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => ActivitiesCompanion.insert(
                id: id,
                startedAt: startedAt,
                kind: kind,
                minutes: minutes,
                kcal: kcal,
                distanceMeters: distanceMeters,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActivitiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActivitiesTable,
      ActivityRow,
      $$ActivitiesTableFilterComposer,
      $$ActivitiesTableOrderingComposer,
      $$ActivitiesTableAnnotationComposer,
      $$ActivitiesTableCreateCompanionBuilder,
      $$ActivitiesTableUpdateCompanionBuilder,
      (
        ActivityRow,
        BaseReferences<_$AppDatabase, $ActivitiesTable, ActivityRow>,
      ),
      ActivityRow,
      PrefetchHooks Function()
    >;
typedef $$MomentsTableCreateCompanionBuilder =
    MomentsCompanion Function({
      Value<int> id,
      required DateTime takenAt,
      required String path,
      required String title,
      Value<String?> detail,
      Value<int?> workoutId,
    });
typedef $$MomentsTableUpdateCompanionBuilder =
    MomentsCompanion Function({
      Value<int> id,
      Value<DateTime> takenAt,
      Value<String> path,
      Value<String> title,
      Value<String?> detail,
      Value<int?> workoutId,
    });

final class $$MomentsTableReferences
    extends BaseReferences<_$AppDatabase, $MomentsTable, MomentRow> {
  $$MomentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkoutsTable _workoutIdTable(_$AppDatabase db) => db.workouts
      .createAlias($_aliasNameGenerator(db.moments.workoutId, db.workouts.id));

  $$WorkoutsTableProcessedTableManager? get workoutId {
    final $_column = $_itemColumn<int>('workout_id');
    if ($_column == null) return null;
    final manager = $$WorkoutsTableTableManager(
      $_db,
      $_db.workouts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MomentsTableFilterComposer
    extends Composer<_$AppDatabase, $MomentsTable> {
  $$MomentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkoutsTableFilterComposer get workoutId {
    final $$WorkoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableFilterComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MomentsTableOrderingComposer
    extends Composer<_$AppDatabase, $MomentsTable> {
  $$MomentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get takenAt => $composableBuilder(
    column: $table.takenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get detail => $composableBuilder(
    column: $table.detail,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkoutsTableOrderingComposer get workoutId {
    final $$WorkoutsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableOrderingComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MomentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MomentsTable> {
  $$MomentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get takenAt =>
      $composableBuilder(column: $table.takenAt, builder: (column) => column);

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get detail =>
      $composableBuilder(column: $table.detail, builder: (column) => column);

  $$WorkoutsTableAnnotationComposer get workoutId {
    final $$WorkoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.workouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MomentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MomentsTable,
          MomentRow,
          $$MomentsTableFilterComposer,
          $$MomentsTableOrderingComposer,
          $$MomentsTableAnnotationComposer,
          $$MomentsTableCreateCompanionBuilder,
          $$MomentsTableUpdateCompanionBuilder,
          (MomentRow, $$MomentsTableReferences),
          MomentRow,
          PrefetchHooks Function({bool workoutId})
        > {
  $$MomentsTableTableManager(_$AppDatabase db, $MomentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MomentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MomentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MomentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> takenAt = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> detail = const Value.absent(),
                Value<int?> workoutId = const Value.absent(),
              }) => MomentsCompanion(
                id: id,
                takenAt: takenAt,
                path: path,
                title: title,
                detail: detail,
                workoutId: workoutId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime takenAt,
                required String path,
                required String title,
                Value<String?> detail = const Value.absent(),
                Value<int?> workoutId = const Value.absent(),
              }) => MomentsCompanion.insert(
                id: id,
                takenAt: takenAt,
                path: path,
                title: title,
                detail: detail,
                workoutId: workoutId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MomentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workoutId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workoutId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.workoutId,
                                referencedTable: $$MomentsTableReferences
                                    ._workoutIdTable(db),
                                referencedColumn: $$MomentsTableReferences
                                    ._workoutIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MomentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MomentsTable,
      MomentRow,
      $$MomentsTableFilterComposer,
      $$MomentsTableOrderingComposer,
      $$MomentsTableAnnotationComposer,
      $$MomentsTableCreateCompanionBuilder,
      $$MomentsTableUpdateCompanionBuilder,
      (MomentRow, $$MomentsTableReferences),
      MomentRow,
      PrefetchHooks Function({bool workoutId})
    >;
typedef $$TripsTableCreateCompanionBuilder =
    TripsCompanion Function({
      required String id,
      required DateTime startedAt,
      required DateTime endedAt,
      required ActivityKind kind,
      required int distanceMeters,
      required int movingSeconds,
      required int topSpeed,
      required String track,
      Value<String> places,
      Value<int> rowid,
    });
typedef $$TripsTableUpdateCompanionBuilder =
    TripsCompanion Function({
      Value<String> id,
      Value<DateTime> startedAt,
      Value<DateTime> endedAt,
      Value<ActivityKind> kind,
      Value<int> distanceMeters,
      Value<int> movingSeconds,
      Value<int> topSpeed,
      Value<String> track,
      Value<String> places,
      Value<int> rowid,
    });

class $$TripsTableFilterComposer extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ActivityKind, ActivityKind, String> get kind =>
      $composableBuilder(
        column: $table.kind,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get movingSeconds => $composableBuilder(
    column: $table.movingSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get topSpeed => $composableBuilder(
    column: $table.topSpeed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get places => $composableBuilder(
    column: $table.places,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TripsTableOrderingComposer
    extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get movingSeconds => $composableBuilder(
    column: $table.movingSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get topSpeed => $composableBuilder(
    column: $table.topSpeed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get track => $composableBuilder(
    column: $table.track,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get places => $composableBuilder(
    column: $table.places,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TripsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TripsTable> {
  $$TripsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ActivityKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get distanceMeters => $composableBuilder(
    column: $table.distanceMeters,
    builder: (column) => column,
  );

  GeneratedColumn<int> get movingSeconds => $composableBuilder(
    column: $table.movingSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<int> get topSpeed =>
      $composableBuilder(column: $table.topSpeed, builder: (column) => column);

  GeneratedColumn<String> get track =>
      $composableBuilder(column: $table.track, builder: (column) => column);

  GeneratedColumn<String> get places =>
      $composableBuilder(column: $table.places, builder: (column) => column);
}

class $$TripsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TripsTable,
          TripRow,
          $$TripsTableFilterComposer,
          $$TripsTableOrderingComposer,
          $$TripsTableAnnotationComposer,
          $$TripsTableCreateCompanionBuilder,
          $$TripsTableUpdateCompanionBuilder,
          (TripRow, BaseReferences<_$AppDatabase, $TripsTable, TripRow>),
          TripRow,
          PrefetchHooks Function()
        > {
  $$TripsTableTableManager(_$AppDatabase db, $TripsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TripsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TripsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TripsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> endedAt = const Value.absent(),
                Value<ActivityKind> kind = const Value.absent(),
                Value<int> distanceMeters = const Value.absent(),
                Value<int> movingSeconds = const Value.absent(),
                Value<int> topSpeed = const Value.absent(),
                Value<String> track = const Value.absent(),
                Value<String> places = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripsCompanion(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                kind: kind,
                distanceMeters: distanceMeters,
                movingSeconds: movingSeconds,
                topSpeed: topSpeed,
                track: track,
                places: places,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime startedAt,
                required DateTime endedAt,
                required ActivityKind kind,
                required int distanceMeters,
                required int movingSeconds,
                required int topSpeed,
                required String track,
                Value<String> places = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TripsCompanion.insert(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                kind: kind,
                distanceMeters: distanceMeters,
                movingSeconds: movingSeconds,
                topSpeed: topSpeed,
                track: track,
                places: places,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TripsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TripsTable,
      TripRow,
      $$TripsTableFilterComposer,
      $$TripsTableOrderingComposer,
      $$TripsTableAnnotationComposer,
      $$TripsTableCreateCompanionBuilder,
      $$TripsTableUpdateCompanionBuilder,
      (TripRow, BaseReferences<_$AppDatabase, $TripsTable, TripRow>),
      TripRow,
      PrefetchHooks Function()
    >;
typedef $$FastsTableCreateCompanionBuilder =
    FastsCompanion Function({
      Value<int> id,
      required DateTime startedAt,
      required DateTime endedAt,
      required int goalHours,
    });
typedef $$FastsTableUpdateCompanionBuilder =
    FastsCompanion Function({
      Value<int> id,
      Value<DateTime> startedAt,
      Value<DateTime> endedAt,
      Value<int> goalHours,
    });

class $$FastsTableFilterComposer extends Composer<_$AppDatabase, $FastsTable> {
  $$FastsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get goalHours => $composableBuilder(
    column: $table.goalHours,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FastsTableOrderingComposer
    extends Composer<_$AppDatabase, $FastsTable> {
  $$FastsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get goalHours => $composableBuilder(
    column: $table.goalHours,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FastsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FastsTable> {
  $$FastsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<int> get goalHours =>
      $composableBuilder(column: $table.goalHours, builder: (column) => column);
}

class $$FastsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FastsTable,
          FastRow,
          $$FastsTableFilterComposer,
          $$FastsTableOrderingComposer,
          $$FastsTableAnnotationComposer,
          $$FastsTableCreateCompanionBuilder,
          $$FastsTableUpdateCompanionBuilder,
          (FastRow, BaseReferences<_$AppDatabase, $FastsTable, FastRow>),
          FastRow,
          PrefetchHooks Function()
        > {
  $$FastsTableTableManager(_$AppDatabase db, $FastsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FastsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FastsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FastsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime> endedAt = const Value.absent(),
                Value<int> goalHours = const Value.absent(),
              }) => FastsCompanion(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                goalHours: goalHours,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startedAt,
                required DateTime endedAt,
                required int goalHours,
              }) => FastsCompanion.insert(
                id: id,
                startedAt: startedAt,
                endedAt: endedAt,
                goalHours: goalHours,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FastsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FastsTable,
      FastRow,
      $$FastsTableFilterComposer,
      $$FastsTableOrderingComposer,
      $$FastsTableAnnotationComposer,
      $$FastsTableCreateCompanionBuilder,
      $$FastsTableUpdateCompanionBuilder,
      (FastRow, BaseReferences<_$AppDatabase, $FastsTable, FastRow>),
      FastRow,
      PrefetchHooks Function()
    >;
typedef $$RepeatFoodsTableCreateCompanionBuilder =
    RepeatFoodsCompanion Function({
      Value<int> id,
      required String name,
      required Meal meal,
      Value<int> weekdays,
      Value<int?> foodId,
      Value<String?> servingLabel,
      Value<int?> servingsHundredths,
      required int kcal,
      Value<int> proteinTenths,
      Value<int> carbsTenths,
      Value<int> fatTenths,
      Value<int?> fiberTenths,
      Value<int?> sugarTenths,
      Value<int?> sodiumMg,
      Value<String?> lastDay,
      Value<DateTime> createdAt,
    });
typedef $$RepeatFoodsTableUpdateCompanionBuilder =
    RepeatFoodsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<Meal> meal,
      Value<int> weekdays,
      Value<int?> foodId,
      Value<String?> servingLabel,
      Value<int?> servingsHundredths,
      Value<int> kcal,
      Value<int> proteinTenths,
      Value<int> carbsTenths,
      Value<int> fatTenths,
      Value<int?> fiberTenths,
      Value<int?> sugarTenths,
      Value<int?> sodiumMg,
      Value<String?> lastDay,
      Value<DateTime> createdAt,
    });

final class $$RepeatFoodsTableReferences
    extends BaseReferences<_$AppDatabase, $RepeatFoodsTable, RepeatFoodRow> {
  $$RepeatFoodsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FoodsTable _foodIdTable(_$AppDatabase db) => db.foods.createAlias(
    $_aliasNameGenerator(db.repeatFoods.foodId, db.foods.id),
  );

  $$FoodsTableProcessedTableManager? get foodId {
    final $_column = $_itemColumn<int>('food_id');
    if ($_column == null) return null;
    final manager = $$FoodsTableTableManager(
      $_db,
      $_db.foods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RepeatFoodsTableFilterComposer
    extends Composer<_$AppDatabase, $RepeatFoodsTable> {
  $$RepeatFoodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Meal, Meal, String> get meal =>
      $composableBuilder(
        column: $table.meal,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servingsHundredths => $composableBuilder(
    column: $table.servingsHundredths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proteinTenths => $composableBuilder(
    column: $table.proteinTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carbsTenths => $composableBuilder(
    column: $table.carbsTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatTenths => $composableBuilder(
    column: $table.fatTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fiberTenths => $composableBuilder(
    column: $table.fiberTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sugarTenths => $composableBuilder(
    column: $table.sugarTenths,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sodiumMg => $composableBuilder(
    column: $table.sodiumMg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastDay => $composableBuilder(
    column: $table.lastDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$FoodsTableFilterComposer get foodId {
    final $$FoodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableFilterComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RepeatFoodsTableOrderingComposer
    extends Composer<_$AppDatabase, $RepeatFoodsTable> {
  $$RepeatFoodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get meal => $composableBuilder(
    column: $table.meal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekdays => $composableBuilder(
    column: $table.weekdays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servingsHundredths => $composableBuilder(
    column: $table.servingsHundredths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proteinTenths => $composableBuilder(
    column: $table.proteinTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carbsTenths => $composableBuilder(
    column: $table.carbsTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatTenths => $composableBuilder(
    column: $table.fatTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fiberTenths => $composableBuilder(
    column: $table.fiberTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sugarTenths => $composableBuilder(
    column: $table.sugarTenths,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sodiumMg => $composableBuilder(
    column: $table.sodiumMg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastDay => $composableBuilder(
    column: $table.lastDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$FoodsTableOrderingComposer get foodId {
    final $$FoodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableOrderingComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RepeatFoodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RepeatFoodsTable> {
  $$RepeatFoodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Meal, String> get meal =>
      $composableBuilder(column: $table.meal, builder: (column) => column);

  GeneratedColumn<int> get weekdays =>
      $composableBuilder(column: $table.weekdays, builder: (column) => column);

  GeneratedColumn<String> get servingLabel => $composableBuilder(
    column: $table.servingLabel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get servingsHundredths => $composableBuilder(
    column: $table.servingsHundredths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<int> get proteinTenths => $composableBuilder(
    column: $table.proteinTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carbsTenths => $composableBuilder(
    column: $table.carbsTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fatTenths =>
      $composableBuilder(column: $table.fatTenths, builder: (column) => column);

  GeneratedColumn<int> get fiberTenths => $composableBuilder(
    column: $table.fiberTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sugarTenths => $composableBuilder(
    column: $table.sugarTenths,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sodiumMg =>
      $composableBuilder(column: $table.sodiumMg, builder: (column) => column);

  GeneratedColumn<String> get lastDay =>
      $composableBuilder(column: $table.lastDay, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$FoodsTableAnnotationComposer get foodId {
    final $$FoodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableAnnotationComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RepeatFoodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RepeatFoodsTable,
          RepeatFoodRow,
          $$RepeatFoodsTableFilterComposer,
          $$RepeatFoodsTableOrderingComposer,
          $$RepeatFoodsTableAnnotationComposer,
          $$RepeatFoodsTableCreateCompanionBuilder,
          $$RepeatFoodsTableUpdateCompanionBuilder,
          (RepeatFoodRow, $$RepeatFoodsTableReferences),
          RepeatFoodRow,
          PrefetchHooks Function({bool foodId})
        > {
  $$RepeatFoodsTableTableManager(_$AppDatabase db, $RepeatFoodsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RepeatFoodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RepeatFoodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RepeatFoodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<Meal> meal = const Value.absent(),
                Value<int> weekdays = const Value.absent(),
                Value<int?> foodId = const Value.absent(),
                Value<String?> servingLabel = const Value.absent(),
                Value<int?> servingsHundredths = const Value.absent(),
                Value<int> kcal = const Value.absent(),
                Value<int> proteinTenths = const Value.absent(),
                Value<int> carbsTenths = const Value.absent(),
                Value<int> fatTenths = const Value.absent(),
                Value<int?> fiberTenths = const Value.absent(),
                Value<int?> sugarTenths = const Value.absent(),
                Value<int?> sodiumMg = const Value.absent(),
                Value<String?> lastDay = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => RepeatFoodsCompanion(
                id: id,
                name: name,
                meal: meal,
                weekdays: weekdays,
                foodId: foodId,
                servingLabel: servingLabel,
                servingsHundredths: servingsHundredths,
                kcal: kcal,
                proteinTenths: proteinTenths,
                carbsTenths: carbsTenths,
                fatTenths: fatTenths,
                fiberTenths: fiberTenths,
                sugarTenths: sugarTenths,
                sodiumMg: sodiumMg,
                lastDay: lastDay,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required Meal meal,
                Value<int> weekdays = const Value.absent(),
                Value<int?> foodId = const Value.absent(),
                Value<String?> servingLabel = const Value.absent(),
                Value<int?> servingsHundredths = const Value.absent(),
                required int kcal,
                Value<int> proteinTenths = const Value.absent(),
                Value<int> carbsTenths = const Value.absent(),
                Value<int> fatTenths = const Value.absent(),
                Value<int?> fiberTenths = const Value.absent(),
                Value<int?> sugarTenths = const Value.absent(),
                Value<int?> sodiumMg = const Value.absent(),
                Value<String?> lastDay = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => RepeatFoodsCompanion.insert(
                id: id,
                name: name,
                meal: meal,
                weekdays: weekdays,
                foodId: foodId,
                servingLabel: servingLabel,
                servingsHundredths: servingsHundredths,
                kcal: kcal,
                proteinTenths: proteinTenths,
                carbsTenths: carbsTenths,
                fatTenths: fatTenths,
                fiberTenths: fiberTenths,
                sugarTenths: sugarTenths,
                sodiumMg: sodiumMg,
                lastDay: lastDay,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$RepeatFoodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({foodId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (foodId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.foodId,
                                referencedTable: $$RepeatFoodsTableReferences
                                    ._foodIdTable(db),
                                referencedColumn: $$RepeatFoodsTableReferences
                                    ._foodIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RepeatFoodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RepeatFoodsTable,
      RepeatFoodRow,
      $$RepeatFoodsTableFilterComposer,
      $$RepeatFoodsTableOrderingComposer,
      $$RepeatFoodsTableAnnotationComposer,
      $$RepeatFoodsTableCreateCompanionBuilder,
      $$RepeatFoodsTableUpdateCompanionBuilder,
      (RepeatFoodRow, $$RepeatFoodsTableReferences),
      RepeatFoodRow,
      PrefetchHooks Function({bool foodId})
    >;
typedef $$FoodUnitsTableCreateCompanionBuilder =
    FoodUnitsCompanion Function({
      Value<int> id,
      required int foodId,
      required String label,
      required int servingsHundredths,
    });
typedef $$FoodUnitsTableUpdateCompanionBuilder =
    FoodUnitsCompanion Function({
      Value<int> id,
      Value<int> foodId,
      Value<String> label,
      Value<int> servingsHundredths,
    });

final class $$FoodUnitsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodUnitsTable, FoodUnitRow> {
  $$FoodUnitsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FoodsTable _foodIdTable(_$AppDatabase db) => db.foods.createAlias(
    $_aliasNameGenerator(db.foodUnits.foodId, db.foods.id),
  );

  $$FoodsTableProcessedTableManager get foodId {
    final $_column = $_itemColumn<int>('food_id')!;

    final manager = $$FoodsTableTableManager(
      $_db,
      $_db.foods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FoodUnitsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodUnitsTable> {
  $$FoodUnitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servingsHundredths => $composableBuilder(
    column: $table.servingsHundredths,
    builder: (column) => ColumnFilters(column),
  );

  $$FoodsTableFilterComposer get foodId {
    final $$FoodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableFilterComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodUnitsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodUnitsTable> {
  $$FoodUnitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get label => $composableBuilder(
    column: $table.label,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servingsHundredths => $composableBuilder(
    column: $table.servingsHundredths,
    builder: (column) => ColumnOrderings(column),
  );

  $$FoodsTableOrderingComposer get foodId {
    final $$FoodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableOrderingComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodUnitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodUnitsTable> {
  $$FoodUnitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<int> get servingsHundredths => $composableBuilder(
    column: $table.servingsHundredths,
    builder: (column) => column,
  );

  $$FoodsTableAnnotationComposer get foodId {
    final $$FoodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableAnnotationComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodUnitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodUnitsTable,
          FoodUnitRow,
          $$FoodUnitsTableFilterComposer,
          $$FoodUnitsTableOrderingComposer,
          $$FoodUnitsTableAnnotationComposer,
          $$FoodUnitsTableCreateCompanionBuilder,
          $$FoodUnitsTableUpdateCompanionBuilder,
          (FoodUnitRow, $$FoodUnitsTableReferences),
          FoodUnitRow,
          PrefetchHooks Function({bool foodId})
        > {
  $$FoodUnitsTableTableManager(_$AppDatabase db, $FoodUnitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodUnitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodUnitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodUnitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> foodId = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<int> servingsHundredths = const Value.absent(),
              }) => FoodUnitsCompanion(
                id: id,
                foodId: foodId,
                label: label,
                servingsHundredths: servingsHundredths,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int foodId,
                required String label,
                required int servingsHundredths,
              }) => FoodUnitsCompanion.insert(
                id: id,
                foodId: foodId,
                label: label,
                servingsHundredths: servingsHundredths,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FoodUnitsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({foodId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (foodId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.foodId,
                                referencedTable: $$FoodUnitsTableReferences
                                    ._foodIdTable(db),
                                referencedColumn: $$FoodUnitsTableReferences
                                    ._foodIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FoodUnitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodUnitsTable,
      FoodUnitRow,
      $$FoodUnitsTableFilterComposer,
      $$FoodUnitsTableOrderingComposer,
      $$FoodUnitsTableAnnotationComposer,
      $$FoodUnitsTableCreateCompanionBuilder,
      $$FoodUnitsTableUpdateCompanionBuilder,
      (FoodUnitRow, $$FoodUnitsTableReferences),
      FoodUnitRow,
      PrefetchHooks Function({bool foodId})
    >;
typedef $$PlaylistsTableCreateCompanionBuilder =
    PlaylistsCompanion Function({
      Value<int> id,
      required String name,
      Value<DateTime> createdAt,
    });
typedef $$PlaylistsTableUpdateCompanionBuilder =
    PlaylistsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> createdAt,
    });

final class $$PlaylistsTableReferences
    extends BaseReferences<_$AppDatabase, $PlaylistsTable, PlaylistRow> {
  $$PlaylistsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PlaylistSongsTable, List<PlaylistSongRow>>
  _playlistSongsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.playlistSongs,
    aliasName: $_aliasNameGenerator(
      db.playlists.id,
      db.playlistSongs.playlistId,
    ),
  );

  $$PlaylistSongsTableProcessedTableManager get playlistSongsRefs {
    final manager = $$PlaylistSongsTableTableManager(
      $_db,
      $_db.playlistSongs,
    ).filter((f) => f.playlistId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_playlistSongsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlaylistsTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistsTable> {
  $$PlaylistsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> playlistSongsRefs(
    Expression<bool> Function($$PlaylistSongsTableFilterComposer f) f,
  ) {
    final $$PlaylistSongsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.playlistSongs,
      getReferencedColumn: (t) => t.playlistId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistSongsTableFilterComposer(
            $db: $db,
            $table: $db.playlistSongs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlaylistsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistsTable> {
  $$PlaylistsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlaylistsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistsTable> {
  $$PlaylistsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> playlistSongsRefs<T extends Object>(
    Expression<T> Function($$PlaylistSongsTableAnnotationComposer a) f,
  ) {
    final $$PlaylistSongsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.playlistSongs,
      getReferencedColumn: (t) => t.playlistId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistSongsTableAnnotationComposer(
            $db: $db,
            $table: $db.playlistSongs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlaylistsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaylistsTable,
          PlaylistRow,
          $$PlaylistsTableFilterComposer,
          $$PlaylistsTableOrderingComposer,
          $$PlaylistsTableAnnotationComposer,
          $$PlaylistsTableCreateCompanionBuilder,
          $$PlaylistsTableUpdateCompanionBuilder,
          (PlaylistRow, $$PlaylistsTableReferences),
          PlaylistRow,
          PrefetchHooks Function({bool playlistSongsRefs})
        > {
  $$PlaylistsTableTableManager(_$AppDatabase db, $PlaylistsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaylistsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) =>
                  PlaylistsCompanion(id: id, name: name, createdAt: createdAt),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<DateTime> createdAt = const Value.absent(),
              }) => PlaylistsCompanion.insert(
                id: id,
                name: name,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlaylistsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({playlistSongsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (playlistSongsRefs) db.playlistSongs,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (playlistSongsRefs)
                    await $_getPrefetchedData<
                      PlaylistRow,
                      $PlaylistsTable,
                      PlaylistSongRow
                    >(
                      currentTable: table,
                      referencedTable: $$PlaylistsTableReferences
                          ._playlistSongsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$PlaylistsTableReferences(
                            db,
                            table,
                            p0,
                          ).playlistSongsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.playlistId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PlaylistsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaylistsTable,
      PlaylistRow,
      $$PlaylistsTableFilterComposer,
      $$PlaylistsTableOrderingComposer,
      $$PlaylistsTableAnnotationComposer,
      $$PlaylistsTableCreateCompanionBuilder,
      $$PlaylistsTableUpdateCompanionBuilder,
      (PlaylistRow, $$PlaylistsTableReferences),
      PlaylistRow,
      PrefetchHooks Function({bool playlistSongsRefs})
    >;
typedef $$PlaylistSongsTableCreateCompanionBuilder =
    PlaylistSongsCompanion Function({
      Value<int> id,
      required int playlistId,
      required String uri,
      required String title,
      Value<String?> artist,
      required int sort,
    });
typedef $$PlaylistSongsTableUpdateCompanionBuilder =
    PlaylistSongsCompanion Function({
      Value<int> id,
      Value<int> playlistId,
      Value<String> uri,
      Value<String> title,
      Value<String?> artist,
      Value<int> sort,
    });

final class $$PlaylistSongsTableReferences
    extends
        BaseReferences<_$AppDatabase, $PlaylistSongsTable, PlaylistSongRow> {
  $$PlaylistSongsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlaylistsTable _playlistIdTable(_$AppDatabase db) =>
      db.playlists.createAlias(
        $_aliasNameGenerator(db.playlistSongs.playlistId, db.playlists.id),
      );

  $$PlaylistsTableProcessedTableManager get playlistId {
    final $_column = $_itemColumn<int>('playlist_id')!;

    final manager = $$PlaylistsTableTableManager(
      $_db,
      $_db.playlists,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_playlistIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PlaylistSongsTableFilterComposer
    extends Composer<_$AppDatabase, $PlaylistSongsTable> {
  $$PlaylistSongsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uri => $composableBuilder(
    column: $table.uri,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get artist => $composableBuilder(
    column: $table.artist,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnFilters(column),
  );

  $$PlaylistsTableFilterComposer get playlistId {
    final $$PlaylistsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistsTableFilterComposer(
            $db: $db,
            $table: $db.playlists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistSongsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlaylistSongsTable> {
  $$PlaylistSongsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uri => $composableBuilder(
    column: $table.uri,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get artist => $composableBuilder(
    column: $table.artist,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlaylistsTableOrderingComposer get playlistId {
    final $$PlaylistsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistsTableOrderingComposer(
            $db: $db,
            $table: $db.playlists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistSongsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlaylistSongsTable> {
  $$PlaylistSongsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uri =>
      $composableBuilder(column: $table.uri, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get artist =>
      $composableBuilder(column: $table.artist, builder: (column) => column);

  GeneratedColumn<int> get sort =>
      $composableBuilder(column: $table.sort, builder: (column) => column);

  $$PlaylistsTableAnnotationComposer get playlistId {
    final $$PlaylistsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.playlistId,
      referencedTable: $db.playlists,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlaylistsTableAnnotationComposer(
            $db: $db,
            $table: $db.playlists,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlaylistSongsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlaylistSongsTable,
          PlaylistSongRow,
          $$PlaylistSongsTableFilterComposer,
          $$PlaylistSongsTableOrderingComposer,
          $$PlaylistSongsTableAnnotationComposer,
          $$PlaylistSongsTableCreateCompanionBuilder,
          $$PlaylistSongsTableUpdateCompanionBuilder,
          (PlaylistSongRow, $$PlaylistSongsTableReferences),
          PlaylistSongRow,
          PrefetchHooks Function({bool playlistId})
        > {
  $$PlaylistSongsTableTableManager(_$AppDatabase db, $PlaylistSongsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlaylistSongsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlaylistSongsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlaylistSongsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> playlistId = const Value.absent(),
                Value<String> uri = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> artist = const Value.absent(),
                Value<int> sort = const Value.absent(),
              }) => PlaylistSongsCompanion(
                id: id,
                playlistId: playlistId,
                uri: uri,
                title: title,
                artist: artist,
                sort: sort,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int playlistId,
                required String uri,
                required String title,
                Value<String?> artist = const Value.absent(),
                required int sort,
              }) => PlaylistSongsCompanion.insert(
                id: id,
                playlistId: playlistId,
                uri: uri,
                title: title,
                artist: artist,
                sort: sort,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PlaylistSongsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({playlistId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (playlistId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.playlistId,
                                referencedTable: $$PlaylistSongsTableReferences
                                    ._playlistIdTable(db),
                                referencedColumn: $$PlaylistSongsTableReferences
                                    ._playlistIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PlaylistSongsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlaylistSongsTable,
      PlaylistSongRow,
      $$PlaylistSongsTableFilterComposer,
      $$PlaylistSongsTableOrderingComposer,
      $$PlaylistSongsTableAnnotationComposer,
      $$PlaylistSongsTableCreateCompanionBuilder,
      $$PlaylistSongsTableUpdateCompanionBuilder,
      (PlaylistSongRow, $$PlaylistSongsTableReferences),
      PlaylistSongRow,
      PrefetchHooks Function({bool playlistId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db, _db.exercises);
  $$RoutinesTableTableManager get routines =>
      $$RoutinesTableTableManager(_db, _db.routines);
  $$RoutineExercisesTableTableManager get routineExercises =>
      $$RoutineExercisesTableTableManager(_db, _db.routineExercises);
  $$ProgramsTableTableManager get programs =>
      $$ProgramsTableTableManager(_db, _db.programs);
  $$ProgramDaysTableTableManager get programDays =>
      $$ProgramDaysTableTableManager(_db, _db.programDays);
  $$WorkoutsTableTableManager get workouts =>
      $$WorkoutsTableTableManager(_db, _db.workouts);
  $$WorkoutExercisesTableTableManager get workoutExercises =>
      $$WorkoutExercisesTableTableManager(_db, _db.workoutExercises);
  $$WorkoutSetsTableTableManager get workoutSets =>
      $$WorkoutSetsTableTableManager(_db, _db.workoutSets);
  $$BodyEntriesTableTableManager get bodyEntries =>
      $$BodyEntriesTableTableManager(_db, _db.bodyEntries);
  $$StepWatermarksTableTableManager get stepWatermarks =>
      $$StepWatermarksTableTableManager(_db, _db.stepWatermarks);
  $$DailyStepsTableTableManager get dailySteps =>
      $$DailyStepsTableTableManager(_db, _db.dailySteps);
  $$HourlyStepsTableTableManager get hourlySteps =>
      $$HourlyStepsTableTableManager(_db, _db.hourlySteps);
  $$WaterLogsTableTableManager get waterLogs =>
      $$WaterLogsTableTableManager(_db, _db.waterLogs);
  $$FoodsTableTableManager get foods =>
      $$FoodsTableTableManager(_db, _db.foods);
  $$FoodLogsTableTableManager get foodLogs =>
      $$FoodLogsTableTableManager(_db, _db.foodLogs);
  $$PlacesTableTableManager get places =>
      $$PlacesTableTableManager(_db, _db.places);
  $$SleepLogsTableTableManager get sleepLogs =>
      $$SleepLogsTableTableManager(_db, _db.sleepLogs);
  $$CycleStartsTableTableManager get cycleStarts =>
      $$CycleStartsTableTableManager(_db, _db.cycleStarts);
  $$ProgressPhotosTableTableManager get progressPhotos =>
      $$ProgressPhotosTableTableManager(_db, _db.progressPhotos);
  $$BikeRidesTableTableManager get bikeRides =>
      $$BikeRidesTableTableManager(_db, _db.bikeRides);
  $$ActivitiesTableTableManager get activities =>
      $$ActivitiesTableTableManager(_db, _db.activities);
  $$MomentsTableTableManager get moments =>
      $$MomentsTableTableManager(_db, _db.moments);
  $$TripsTableTableManager get trips =>
      $$TripsTableTableManager(_db, _db.trips);
  $$FastsTableTableManager get fasts =>
      $$FastsTableTableManager(_db, _db.fasts);
  $$RepeatFoodsTableTableManager get repeatFoods =>
      $$RepeatFoodsTableTableManager(_db, _db.repeatFoods);
  $$FoodUnitsTableTableManager get foodUnits =>
      $$FoodUnitsTableTableManager(_db, _db.foodUnits);
  $$PlaylistsTableTableManager get playlists =>
      $$PlaylistsTableTableManager(_db, _db.playlists);
  $$PlaylistSongsTableTableManager get playlistSongs =>
      $$PlaylistSongsTableTableManager(_db, _db.playlistSongs);
}
