import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/bmi.dart';
import '../../core/plan/plan.dart';
import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../places/training_setup_card.dart';
import '../settings/reminder_tiles.dart';
import '../steps/steps_card.dart';

/// The steps of the guide, in order. The first is a few swipeable welcome
/// slides; then one question a screen, the plan they add up to, and the
/// places FITNS can help from: where you train, steps and reminders.
enum SetupStep {
  welcome,
  units,
  sex,
  born,
  height,
  weight,
  activity,
  goal,
  days,
  diet,
  plan,
  place,
  steps,
  reminders,
}

/// The first-launch guide. It feels like a conversation: welcome slides to
/// swipe, then one question at a time with big choices to tap, sliders and
/// a year wheel, a progress bar, and the plan counting up at the end. Every
/// step can be skipped, and the whole guide too; it opens again from
/// Settings, filled in with what FITNS already knows.
class SetupScreen extends ConsumerStatefulWidget {
  const SetupScreen({super.key});

  /// The welcome slides: icon, title, line.
  static const slides = [
    (
      Icons.fitness_center,
      'Welcome to FITNS',
      'Workouts, food, water, sleep and steps, all in one place.',
    ),
    (
      Icons.auto_graph,
      'A plan made for you',
      'Answer a few quick questions and FITNS works out your calories, '
          'protein, water and steps.',
    ),
    (
      Icons.lock_outline,
      'Yours, on this phone',
      'No account and no internet. Everything you log stays on this phone.',
    ),
  ];

  @override
  ConsumerState<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends ConsumerState<SetupScreen>
    with SingleTickerProviderStateMixin {
  final _slides = PageController();
  late final _float = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat(reverse: true);
  late final FixedExtentScrollController _years;

  var _step = SetupStep.welcome;
  var _forward = true;
  var _slide = 0;
  var _loaded = false;

  // The answers, filled in from Settings where FITNS already knows them.
  Sex? _sex;
  late int _birthYear;
  var _heightMm = 1700;
  var _weightGrams = 70000;
  int? _savedWeight;
  ActivityLevel? _activity;
  WeightGoal? _goal;
  int? _target;
  var _pace = 500;
  var _days = 3;
  var _diet = DietType.vegetarian;
  var _planSaved = false;

  static final _thisYear = DateTime.now().year;

  /// The youngest year in the wheel, which lists newest first.
  static final _youngest = _thisYear - 10;
  static const _oldest = 1930;

  @override
  void initState() {
    super.initState();
    _birthYear = _thisYear - 25;
    _years = FixedExtentScrollController(initialItem: _youngest - _birthYear);
    _load();
  }

  Future<void> _load() async {
    final s = await ref.read(dbProvider).getSettings();
    final weight = ref.read(weightHistoryProvider).firstOrNull?.value;
    if (!mounted) return;
    setState(() {
      _sex = s.sex;
      if (s.birthYear case final year?
          when year >= _oldest && year <= _youngest) {
        _birthYear = year;
      }
      if (s.heightMm != null) _heightMm = s.heightMm!;
      if (weight != null) _weightGrams = _savedWeight = weight;
      _activity = s.activityLevel;
      _goal = s.weightGoal;
      _target = s.targetWeightGrams;
      _pace = s.weeklyChangeGrams ?? 500;
      _days = s.trainingDaysPerWeek ?? 3;
      _diet = s.dietType ?? DietType.vegetarian;
      _loaded = true;
    });
  }

  @override
  void dispose() {
    _slides.dispose();
    _float.dispose();
    _years.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await ref
        .read(dbProvider)
        .updateSettings(const SettingsCompanion(setupDone: Value(true)));
    if (!mounted) return;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/today');
    }
  }

  void _goTo(SetupStep step) {
    HapticFeedback.selectionClick();
    setState(() {
      _forward = step.index > _step.index;
      _step = step;
    });
  }

  void _next() {
    if (_step == SetupStep.welcome && _slide < SetupScreen.slides.length - 1) {
      _slides.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
      return;
    }
    if (_step == SetupStep.reminders) {
      _finish();
      return;
    }
    _goTo(SetupStep.values[_step.index + 1]);
  }

  void _back() => _goTo(SetupStep.values[_step.index - 1]);

  /// A choice that answers the whole question moves on by itself, after a
  /// moment to see it picked.
  void _pickThenNext(VoidCallback pick) {
    setState(pick);
    HapticFeedback.selectionClick();
    final at = _step;
    Future<void>.delayed(const Duration(milliseconds: 280), () {
      if (mounted && _step == at) _next();
    });
  }

  WeightGoal get _goalNow =>
      _goal ?? suggestedGoal(weightGrams: _weightGrams, heightMm: _heightMm);

  int get _targetNow =>
      _target ??
      suggestedTarget(
        weightGrams: _weightGrams,
        heightMm: _heightMm,
        goal: _goalNow,
      );

  Plan get _plan => makePlan(
    PlanInput(
      weightGrams: _weightGrams,
      heightMm: _heightMm,
      age: _thisYear - _birthYear,
      sex: _sex ?? Sex.male,
      activity: _activity ?? ActivityLevel.light,
      goal: _goalNow,
      targetWeightGrams: _goalNow == WeightGoal.maintain ? null : _targetNow,
      weeklyChangeGrams: _pace,
    ),
  );

  Future<void> _savePlan() async {
    final db = ref.read(dbProvider);
    final goal = _goalNow;
    final plan = _plan;
    await db.updateSettings(
      SettingsCompanion(
        birthYear: Value(_birthYear),
        sex: Value(_sex),
        activityLevel: Value(_activity),
        heightMm: Value(_heightMm),
      ),
    );
    if (_savedWeight != _weightGrams) {
      await db.addBodyEntries(DateTime.now(), {
        BodyMetric.weight: _weightGrams,
      });
      _savedWeight = _weightGrams;
    }
    await db.saveGoal(
      goal: goal,
      targetWeightGrams: goal == WeightGoal.maintain ? null : _targetNow,
      weeklyChangeGrams: _pace,
      currentWeightGrams: _weightGrams,
      trainingDays: _days,
      diet: _diet,
      plan: plan,
    );
    if (!mounted) return;
    setState(() => _planSaved = true);
    _next();
  }

  /// Whether Next has what it needs on this step.
  bool get _answered => switch (_step) {
    SetupStep.sex => _sex != null,
    SetupStep.activity => _activity != null,
    _ => true,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = ref.watch(settingsProvider).valueOrNull;
    final welcome = _step == SetupStep.welcome;
    final progress = _step.index / (SetupStep.values.length - 1);
    final reduce = MediaQuery.of(context).disableAnimations;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: welcome
            ? null
            : IconButton(
                key: const Key('setup-back'),
                tooltip: 'Back',
                icon: const Icon(Icons.arrow_back),
                onPressed: _back,
              ),
        title: welcome
            ? null
            : TweenAnimationBuilder<double>(
                tween: Tween(end: progress),
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) => ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    key: const Key('setup-progress'),
                    value: value,
                    minHeight: 8,
                    backgroundColor: theme.track,
                    color: theme.accent,
                  ),
                ),
              ),
        actions: [
          TextButton(onPressed: _finish, child: const Text('Skip all')),
        ],
      ),
      body: settings == null || !_loaded
          ? const SizedBox.shrink()
          : AnimatedSwitcher(
              duration: Duration(milliseconds: reduce ? 0 : 320),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
                final incoming = child.key == ValueKey(_step);
                final dx = (_forward == incoming) ? 0.25 : -0.25;
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween(
                      begin: Offset(dx, 0),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: KeyedSubtree(
                key: ValueKey(_step),
                child: _page(context, settings),
              ),
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              if (welcome)
                for (var i = 0; i < SetupScreen.slides.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.only(right: 6),
                    width: i == _slide ? 22 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _slide ? theme.accent : theme.track,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )
              else if (_step.index < SetupStep.plan.index)
                TextButton(
                  key: const Key('setup-skip-step'),
                  onPressed: _next,
                  child: const Text('Skip'),
                ),
              const Spacer(),
              if (_step == SetupStep.plan && !_planSaved)
                FilledButton.icon(
                  key: const Key('setup-save-plan'),
                  onPressed: _savePlan,
                  icon: const Icon(Icons.check),
                  label: const Text('Save my plan'),
                )
              else
                FilledButton(
                  key: const Key('setup-next'),
                  onPressed: _answered ? _next : null,
                  child: Text(switch (_step) {
                    SetupStep.welcome
                        when _slide == SetupScreen.slides.length - 1 =>
                      "Let's start",
                    SetupStep.reminders => 'Done',
                    _ => 'Next',
                  }),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _page(BuildContext context, SettingRow settings) {
    final theme = Theme.of(context);
    final units = settings.unitSystem;
    final unitStep = units == UnitSystem.metric ? 500.0 : gramsPerPound;
    return switch (_step) {
      SetupStep.welcome => _welcome(context),
      SetupStep.units => _Question(
        title: 'Which units do you use?',
        children: [
          for (final u in UnitSystem.values)
            _Choice(
              key: Key('setup-units-${u.name}'),
              icon: u == UnitSystem.metric
                  ? Icons.straighten
                  : Icons.square_foot,
              title: u.label,
              subtitle: '${u.massUnit} and ${u.lengthUnit}',
              selected: units == u,
              onTap: () => _pickThenNext(() {
                ref
                    .read(dbProvider)
                    .updateSettings(SettingsCompanion(unitSystem: Value(u)));
              }),
            ),
        ],
      ),
      SetupStep.sex => _Question(
        title: 'Your body',
        intro: 'Used only in the calorie formula.',
        children: [
          Row(
            children: [
              for (final (i, s) in Sex.values.indexed) ...[
                if (i > 0) const SizedBox(width: 12),
                Expanded(
                  child: _Choice(
                    key: Key('setup-sex-${s.name}'),
                    icon: s == Sex.male ? Icons.male : Icons.female,
                    title: s.label,
                    selected: _sex == s,
                    tall: true,
                    onTap: () => _pickThenNext(() => _sex = s),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
      SetupStep.born => _Question(
        title: 'When were you born?',
        intro: 'Calorie needs change with age.',
        children: [
          _BigNumber("You're ${_thisYear - _birthYear}"),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: ListWheelScrollView.useDelegate(
              key: const Key('setup-born-wheel'),
              controller: _years,
              itemExtent: 48,
              diameterRatio: 1.6,
              physics: const FixedExtentScrollPhysics(),
              onSelectedItemChanged: (i) {
                HapticFeedback.selectionClick();
                setState(() => _birthYear = _youngest - i);
              },
              childDelegate: ListWheelChildBuilderDelegate(
                childCount: _youngest - _oldest + 1,
                builder: (context, i) {
                  final year = _youngest - i;
                  final picked = year == _birthYear;
                  return Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 150),
                      style:
                          (picked
                                  ? theme.textTheme.headlineMedium
                                  : theme.textTheme.titleMedium)!
                              .copyWith(
                                color: picked ? theme.accent : theme.muted,
                                fontWeight: picked ? FontWeight.w700 : null,
                              ),
                      child: Text('$year'),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      SetupStep.height => _Question(
        title: 'How tall are you?',
        children: [
          _BigNumber(
            formatHeight(_heightMm, units),
            key: const Key('setup-height'),
          ),
          const SizedBox(height: 24),
          _Stepper(
            sliderKey: const Key('setup-height-slider'),
            value: _heightMm.toDouble(),
            min: 1200,
            max: 2200,
            step: units == UnitSystem.metric ? 10 : mmPerInch,
            onChanged: (v) => setState(() {
              _heightMm = v.round();
              _target = null; // a new body, a new suggestion
            }),
          ),
        ],
      ),
      SetupStep.weight => _Question(
        title: 'What do you weigh?',
        intro: 'FITNS logs it as your first weigh-in.',
        children: [
          _BigNumber(
            formatMass(_weightGrams, units),
            key: const Key('setup-weight'),
          ),
          const SizedBox(height: 4),
          _BmiLine(weightGrams: _weightGrams, heightMm: _heightMm),
          const SizedBox(height: 20),
          _Stepper(
            sliderKey: const Key('setup-weight-slider'),
            value: _weightGrams.toDouble(),
            min: 30000,
            max: 200000,
            step: unitStep,
            onChanged: (v) => setState(() {
              _weightGrams = v.round();
              _target = null;
            }),
          ),
        ],
      ),
      SetupStep.activity => _Question(
        title: 'How active is your day?',
        children: [
          for (final a in ActivityLevel.values)
            _Choice(
              key: Key('setup-activity-${a.name}'),
              icon: switch (a) {
                ActivityLevel.sedentary => Icons.weekend_outlined,
                ActivityLevel.light => Icons.directions_walk,
                ActivityLevel.moderate => Icons.directions_run,
                ActivityLevel.active => Icons.fitness_center,
                ActivityLevel.veryActive => Icons.construction,
              },
              title: a.label,
              selected: _activity == a,
              onTap: () => _pickThenNext(() => _activity = a),
            ),
        ],
      ),
      SetupStep.goal => _goalPage(context, units, unitStep),
      SetupStep.days => _Question(
        title: 'How many days a week can you train?',
        children: [
          _BigNumber('$_days days'),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var d = 1; d <= 7; d++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: d <= _days ? theme.accent : theme.track,
                  ),
                  child: Text(
                    'MTWTFSS'[d - 1],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: d <= _days ? Colors.white : theme.muted,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var d = 2; d <= 6; d++)
                ChoiceChip(
                  key: Key('setup-days-$d'),
                  label: Text('$d'),
                  selected: _days == d,
                  onSelected: (_) {
                    HapticFeedback.selectionClick();
                    setState(() => _days = d);
                  },
                ),
            ],
          ),
        ],
      ),
      SetupStep.diet => _Question(
        title: 'What do you eat?',
        intro: 'For the meal ideas in your plan.',
        children: [
          for (final d in DietType.values)
            _Choice(
              key: Key('setup-diet-${d.name}'),
              icon: switch (d) {
                DietType.vegetarian => Icons.eco_outlined,
                DietType.eggetarian => Icons.egg_outlined,
                DietType.nonVegetarian => Icons.set_meal_outlined,
              },
              title: d.label,
              selected: _diet == d,
              onTap: () => _pickThenNext(() => _diet = d),
            ),
        ],
      ),
      SetupStep.plan => _planPage(context, units),
      SetupStep.place => const _Question(
        title: 'Where do you train?',
        intro:
            'Pick the place you train most, and tell FITNS what it has: the '
            'exact dumbbells, say. Workouts then fit that place.',
        children: [TrainingSetupCard()],
      ),
      SetupStep.steps => const _Question(
        title: 'Count your steps',
        intro:
            'FITNS can count your steps all day with the phone’s own step '
            'sensor. No account, no internet.',
        children: [StepsCard()],
      ),
      SetupStep.reminders => _Question(
        title: 'Reminders',
        intro:
            'Nudges to train, drink water, log meals, weigh in and go to '
            'bed. All off unless you turn them on.',
        children: [
          Card(child: DailyRemindersSwitch(settings: settings)),
          ReminderTiles(settings: settings),
        ],
      ),
    };
  }

  Widget _welcome(BuildContext context) {
    final theme = Theme.of(context);
    return PageView(
      key: const Key('setup-slides'),
      controller: _slides,
      onPageChanged: (p) {
        HapticFeedback.selectionClick();
        setState(() => _slide = p);
      },
      children: [
        for (final (i, (icon, title, line)) in SetupScreen.slides.indexed)
          LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: box.maxHeight),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // The picture floats gently, so the screen feels alive.
                      AnimatedBuilder(
                        animation: _float,
                        builder: (context, child) {
                          final t = Curves.easeInOut.transform(_float.value);
                          return Transform.translate(
                            offset: Offset(0, -10 * t),
                            child: Transform.rotate(
                              angle: (t - 0.5) * 0.08 * (i.isEven ? 1 : -1),
                              child: child,
                            ),
                          );
                        },
                        child: Container(
                          width: 148,
                          height: 148,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                theme.accent,
                                Color.lerp(theme.accent, Colors.black, 0.35)!,
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: theme.accent.withValues(alpha: 0.35),
                                blurRadius: 32,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Icon(icon, size: 68, color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        line,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: theme.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _goalPage(BuildContext context, UnitSystem units, double unitStep) {
    final theme = Theme.of(context);
    final goal = _goalNow;
    final suggested = suggestedGoal(
      weightGrams: _weightGrams,
      heightMm: _heightMm,
    );
    final target = _targetNow;
    final gap = target - _weightGrams;
    final paces = goal == WeightGoal.lose ? losePaces : gainPaces;
    final lose = goal == WeightGoal.lose;
    return _Question(
      title: "What's your goal?",
      children: [
        for (final g in WeightGoal.values)
          _Choice(
            key: Key('setup-goal-${g.name}'),
            icon: switch (g) {
              WeightGoal.lose => Icons.trending_down,
              WeightGoal.maintain => Icons.trending_flat,
              WeightGoal.gain => Icons.trending_up,
            },
            title: switch (g) {
              WeightGoal.lose => 'Lose weight',
              WeightGoal.maintain => 'Stay where I am',
              WeightGoal.gain => 'Gain weight',
            },
            subtitle: g == suggested ? 'Suggested from your BMI' : null,
            selected: goal == g,
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() {
                _goal = g;
                _target = null;
              });
            },
          ),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          child: goal == WeightGoal.maintain
              ? const SizedBox(width: double.infinity)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 16),
                    Text('Target weight', style: theme.textTheme.labelLarge),
                    _BigNumber(
                      formatMass(target, units),
                      key: const Key('setup-target'),
                    ),
                    Text(
                      gap == 0
                          ? "That's your weight now"
                          : '${formatMass(gap.abs(), units)} to '
                                '${gap < 0 ? 'lose' : 'gain'}',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.muted,
                      ),
                    ),
                    _Stepper(
                      sliderKey: const Key('setup-target-slider'),
                      value: target.toDouble(),
                      min: lose
                          ? math.max(30000, _weightGrams - 60000).toDouble()
                          : _weightGrams.toDouble(),
                      max: lose
                          ? _weightGrams.toDouble()
                          : math.min(200000, _weightGrams + 40000).toDouble(),
                      step: unitStep,
                      onChanged: (v) => setState(() => _target = v.round()),
                    ),
                    const SizedBox(height: 8),
                    Text('How fast', style: theme.textTheme.labelLarge),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final (i, p) in paces.indexed)
                          ChoiceChip(
                            label: Text(
                              '${['Gentle', 'Steady'][i]} · '
                              '${p <= 250 ? 300 : 500} kcal a day',
                            ),
                            selected: _pace == p,
                            onSelected: (_) => setState(() => _pace = p),
                          ),
                      ],
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _planPage(BuildContext context, UnitSystem units) {
    final theme = Theme.of(context);
    final plan = _plan;
    return _Question(
      title: _planSaved ? 'Your plan is saved' : 'Your daily plan',
      intro:
          'Saving sets your calorie, protein, water and step goals to '
          'these. Change them any time from Today.',
      children: [
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            _CountUp(
              key: const Key('setup-plan-kcal'),
              icon: Icons.local_fire_department_outlined,
              value: plan.dailyKcal,
              label: 'kcal a day',
            ),
            _CountUp(
              icon: Icons.egg_alt_outlined,
              value: plan.proteinG,
              label: 'g protein',
            ),
            _CountUp(
              icon: Icons.water_drop_outlined,
              value: plan.waterMl,
              label: 'ml water',
            ),
            _CountUp(
              icon: Icons.directions_walk,
              value: plan.steps,
              label: 'steps',
            ),
          ],
        ),
        if (plan.weeksToGoal case final weeks?
            when weeks > 0 && _goalNow != WeightGoal.maintain)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(
              'At this pace, about $weeks weeks to '
              '${formatMass(_targetNow, units)}.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Text(
            'These are estimates for healthy adults, from standard formulas, '
            'not medical advice. If you are pregnant, have a medical '
            'condition, or have had an eating disorder, speak to a doctor or '
            'dietitian first.',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
          ),
        ),
      ],
    );
  }
}

/// One question: a big title, a line under it, and the answers.
class _Question extends StatelessWidget {
  const _Question({required this.title, this.intro, required this.children});

  final String title;
  final String? intro;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        Text(
          title,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        if (intro != null) ...[
          const SizedBox(height: 6),
          Text(
            intro!,
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
          ),
        ],
        const SizedBox(height: 20),
        ...children,
      ],
    );
  }
}

/// A big answer to tap: it lifts and fills with the accent when picked.
class _Choice extends StatelessWidget {
  const _Choice({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.selected,
    required this.onTap,
    this.tall = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;
  final bool tall;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = theme.accent;
    final radius = BorderRadius.circular(18);
    final badge = AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: tall ? 64 : 44,
      height: tall ? 64 : 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? accent : accent.withValues(alpha: 0.12),
      ),
      child: Icon(
        icon,
        size: tall ? 34 : 24,
        color: selected ? Colors.white : accent,
      ),
    );
    final text = Column(
      crossAxisAlignment: tall
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: tall ? TextAlign.center : TextAlign.start,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        if (subtitle != null)
          Text(
            subtitle!,
            style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
          ),
      ],
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AnimatedScale(
        scale: selected ? 1.02 : 1,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: EdgeInsets.all(tall ? 20 : 14),
              decoration: BoxDecoration(
                borderRadius: radius,
                color: selected
                    ? accent.withValues(alpha: 0.12)
                    : theme.colorScheme.surfaceContainerHighest.withValues(
                        alpha: 0.5,
                      ),
                border: Border.all(
                  color: selected ? accent : Colors.transparent,
                  width: 2,
                ),
              ),
              child: tall
                  ? Column(children: [badge, const SizedBox(height: 12), text])
                  : Row(
                      children: [
                        badge,
                        const SizedBox(width: 14),
                        Expanded(child: text),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: selected
                              ? Icon(
                                  Icons.check_circle,
                                  key: const ValueKey(true),
                                  color: accent,
                                )
                              : const SizedBox(key: ValueKey(false), width: 24),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A big number that pops to its new value.
class _BigNumber extends StatelessWidget {
  const _BigNumber(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 150),
      transitionBuilder: (child, a) => FadeTransition(
        opacity: a,
        child: ScaleTransition(
          scale: Tween(begin: 0.92, end: 1.0).animate(a),
          child: child,
        ),
      ),
      child: Text(
        text,
        key: ValueKey(text),
        textAlign: TextAlign.center,
        style: theme.textTheme.displaySmall?.copyWith(
          fontWeight: FontWeight.w800,
          color: theme.accent,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

/// A slider with − and + buttons for fine steps.
class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.value,
    required this.min,
    required this.max,
    required this.step,
    required this.onChanged,
    this.sliderKey,
  });

  final double value;
  final double min;
  final double max;
  final double step;
  final ValueChanged<double> onChanged;
  final Key? sliderKey;

  @override
  Widget build(BuildContext context) {
    final top = math.max(max, min + 1);
    final v = value.clamp(min, top).toDouble();
    void set(double x) => onChanged(x.clamp(min, max).toDouble());

    return Row(
      children: [
        IconButton.filledTonal(
          tooltip: 'Less',
          onPressed: v <= min
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  set(v - step);
                },
          icon: const Icon(Icons.remove),
        ),
        Expanded(
          child: Slider(
            key: sliderKey,
            value: v,
            min: min,
            max: top,
            onChanged: (x) {
              // Snap to the unit's step: half kilos, whole pounds, cm, inches.
              final snapped = min + ((x - min) / step).round() * step;
              if ((snapped - v).abs() >= step / 2) {
                HapticFeedback.selectionClick();
              }
              set(snapped);
            },
          ),
        ),
        IconButton.filledTonal(
          tooltip: 'More',
          onPressed: v >= max
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  set(v + step);
                },
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}

/// Where a weight sits on the BMI scale, in a line.
class _BmiLine extends StatelessWidget {
  const _BmiLine({required this.weightGrams, required this.heightMm});

  final int weightGrams;
  final int heightMm;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final value = bmi(weightGrams: weightGrams, heightMm: heightMm);
    return Text(
      'BMI ${value.toStringAsFixed(1)} · ${BmiCategory.of(value).label}',
      textAlign: TextAlign.center,
      style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
    );
  }
}

/// A plan number that counts up from zero the first time it shows.
class _CountUp extends StatelessWidget {
  const _CountUp({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: theme.accent.withValues(alpha: 0.1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: theme.accent),
            const SizedBox(height: 4),
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: value),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => Text(
                '$v',
                key: ValueKey('count-$label'),
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
            ),
          ],
        ),
      ),
    );
  }
}
