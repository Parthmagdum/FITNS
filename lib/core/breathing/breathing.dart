/// One part of a breath.
enum BreathStep {
  inhale('Breathe in'),
  holdIn('Hold'),
  exhale('Breathe out'),
  holdOut('Hold');

  const BreathStep(this.label);
  final String label;
}

/// A guided breathing pattern: seconds for each part of one breath. A part
/// of 0 seconds is skipped.
enum BreathPattern {
  box(
    'Box breathing',
    'In 4, hold 4, out 4, hold 4. Steadies you before a lift, a match or a '
        'hard day.',
    inhale: 4,
    holdIn: 4,
    exhale: 4,
    holdOut: 4,
  ),
  calm(
    'Calm',
    'In 5, out 5: six slow breaths a minute. Settles your heart and mind.',
    inhale: 5,
    exhale: 5,
  ),
  recover(
    'Recover',
    'In 4, out 6. Brings your heart rate down after a workout.',
    inhale: 4,
    exhale: 6,
  ),
  sleep(
    '4-7-8',
    'In 4, hold 7, out 8. Winds you down before sleep.',
    inhale: 4,
    holdIn: 7,
    exhale: 8,
  );

  const BreathPattern(
    this.label,
    this.description, {
    required this.inhale,
    this.holdIn = 0,
    required this.exhale,
    this.holdOut = 0,
  });

  final String label;
  final String description;
  final int inhale;
  final int holdIn;
  final int exhale;
  final int holdOut;

  /// The parts of one breath, in order, with their seconds; none of 0.
  List<(BreathStep, int)> get steps => [
    (BreathStep.inhale, inhale),
    if (holdIn > 0) (BreathStep.holdIn, holdIn),
    (BreathStep.exhale, exhale),
    if (holdOut > 0) (BreathStep.holdOut, holdOut),
  ];

  /// Seconds for one whole breath.
  int get cycleSeconds => inhale + holdIn + exhale + holdOut;

  /// A short summary — "4 · 4 · 4 · 4".
  String get rhythm => [for (final (_, s) in steps) s].join(' · ');
}

/// Where a session is [elapsed] into [pattern].
typedef BreathPhase = ({
  BreathStep step,

  /// Whole breaths finished.
  int breaths,

  /// 0 → 1 through this part.
  double progress,

  /// Seconds left in this part, rounded up.
  int secondsLeft,

  /// How full the lungs are, 0 (empty) → 1 (full): what the circle shows.
  double fill,
});

BreathPhase breathPhaseAt(BreathPattern pattern, Duration elapsed) {
  final cycleMs = pattern.cycleSeconds * 1000;
  final ms = elapsed.inMilliseconds < 0 ? 0 : elapsed.inMilliseconds;
  final breaths = ms ~/ cycleMs;
  var into = ms % cycleMs;
  for (final (step, seconds) in pattern.steps) {
    final length = seconds * 1000;
    if (into < length) {
      final progress = into / length;
      return (
        step: step,
        breaths: breaths,
        progress: progress,
        secondsLeft: ((length - into) / 1000).ceil(),
        fill: switch (step) {
          BreathStep.inhale => _ease(progress),
          BreathStep.holdIn => 1,
          BreathStep.exhale => 1 - _ease(progress),
          BreathStep.holdOut => 0,
        },
      );
    }
    into -= length;
  }
  // Unreachable: the parts add up to the cycle.
  return (
    step: BreathStep.inhale,
    breaths: breaths + 1,
    progress: 0,
    secondsLeft: pattern.inhale,
    fill: 0,
  );
}

/// Ease in and out, so the circle swells like a breath.
double _ease(double t) => t * t * (3 - 2 * t);

/// A session of [minutes], rounded up to finish on a whole breath.
Duration sessionLength(BreathPattern pattern, int minutes) {
  final breaths = (minutes * 60 / pattern.cycleSeconds).ceil();
  return Duration(seconds: breaths * pattern.cycleSeconds);
}
