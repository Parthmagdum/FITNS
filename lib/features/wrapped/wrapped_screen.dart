import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/branding/fitns_logo.dart';
import '../../core/units.dart';
import '../../core/wrapped.dart';
import '../../data/providers.dart';

/// The top exercises of [year].
final _topExercisesProvider = FutureProvider.autoDispose
    .family<List<({String name, int sets})>, int>(
      (ref, year) => ref
          .watch(dbProvider)
          .topExercises(DateTime(year), DateTime(year + 1)),
    );

final yearInReviewProvider = Provider.autoDispose.family<YearInReview, int>((
  ref,
  year,
) {
  return yearInReview(
    year: year,
    workouts: ref.watch(workoutHistoryProvider).valueOrNull ?? const [],
    steps: ref.watch(stepHistoryProvider).valueOrNull ?? const {},
    rides: ref.watch(allBikeRidesProvider).valueOrNull ?? const [],
    sleep: ref.watch(allSleepProvider).valueOrNull ?? const [],
    foodDays:
        (ref.watch(allDailyNutritionProvider).valueOrNull ?? const {}).keys,
    weights: ref.watch(weightHistoryProvider),
    topExercises:
        ref.watch(_topExercisesProvider(year)).valueOrNull ?? const [],
  );
});

Future<void> openWrapped(BuildContext context, int year) =>
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => WrappedScreen(year: year),
      ),
    );

/// The year in review, story by story: tap to go on, hold to pause, and a
/// card at the end to save or share.
class WrappedScreen extends ConsumerStatefulWidget {
  const WrappedScreen({super.key, required this.year});

  final int year;

  @override
  ConsumerState<WrappedScreen> createState() => _WrappedScreenState();
}

class _WrappedScreenState extends ConsumerState<WrappedScreen> {
  final _pages = PageController();
  final _card = GlobalKey();
  var _page = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int by, int count) {
    final next = (_page + by).clamp(0, count - 1);
    if (next == _page) return;
    HapticFeedback.selectionClick();
    _pages.animateToPage(
      next,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
    );
  }

  Future<String?> _savePng() async {
    final boundary =
        _card.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (bytes == null) return null;
    return ref.read(photoStudioProvider).saveImage(bytes.buffer.asUint8List());
  }

  @override
  Widget build(BuildContext context) {
    final y = ref.watch(yearInReviewProvider(widget.year));
    final units = ref.watch(unitsProvider);
    final slides = _slides(y, units);
    final count = slides.length + 1;
    return Scaffold(
      key: const Key('wrapped'),
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView(
            controller: _pages,
            onPageChanged: (p) => setState(() => _page = p),
            children: [
              ...slides,
              _CardPage(
                y: y,
                units: units,
                cardKey: _card,
                onSave: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  final link = await _savePng();
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(
                        link == null
                            ? "Couldn't save the picture"
                            : 'Saved to Pictures/FITNS',
                      ),
                    ),
                  );
                },
                onShare: () async {
                  final link = await _savePng();
                  if (link != null) {
                    await ref
                        .read(photoStudioProvider)
                        .share(link, 'image/png');
                  }
                },
              ),
            ],
          ),
          // Tap the left third to go back, the rest to go on.
          if (_page < count - 1)
            Positioned.fill(
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () => _go(-1, count),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: GestureDetector(
                      key: const Key('wrapped-next'),
                      behavior: HitTestBehavior.translucent,
                      onTap: () => _go(1, count),
                    ),
                  ),
                ],
              ),
            ),
          // Where you are in the story.
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 4, 0),
              child: Row(
                children: [
                  for (var i = 0; i < count; i++)
                    Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        height: 3,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(
                            alpha: i <= _page ? 0.95 : 0.3,
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                  IconButton(
                    tooltip: 'Close',
                    color: Colors.white,
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _slides(YearInReview y, UnitSystem units) {
    final n = NumberFormat.decimalPattern();
    final hours = (y.trainingMinutes / 60).round();
    return [
      _Slide(
        colors: const [Color(0xFFFF6B2C), Color(0xFF8B1E3F)],
        kicker: 'FITNS',
        big: '${y.year}',
        line: 'Your year, in what you did.\nTap to go on.',
      ),
      if (y.workouts > 0)
        _Slide(
          colors: const [Color(0xFF2563EB), Color(0xFF0F172A)],
          kicker: 'You trained',
          count: y.workouts,
          unit: y.workouts == 1 ? 'workout' : 'workouts',
          line: [
            '$hours hours under the bar and on the mat',
            if (y.volumeKg > 0) '${n.format(y.volumeKg)} kg lifted in all',
            if (y.bestMonth != null)
              'Busiest month: ${DateFormat.MMMM().format(DateTime(y.year, y.bestMonth!))}'
                  ' (${y.bestMonthWorkouts})',
          ].join('\n'),
        )
      else
        const _Slide(
          colors: [Color(0xFF2563EB), Color(0xFF0F172A)],
          kicker: 'Training',
          big: 'Next year',
          line: 'No workouts logged this year. The first one is the hardest.',
        ),
      if (y.topExercise != null)
        _Slide(
          colors: const [Color(0xFF7C3AED), Color(0xFF1E1B4B)],
          kicker: 'Your exercise',
          big: y.topExercise!,
          line:
              '${y.topExerciseSets} sets of it.'
              '${y.longestWeekStreak > 1 ? '\n${y.longestWeekStreak} weeks in a row without a week off.' : ''}',
        ),
      if (y.steps > 0)
        _Slide(
          colors: const [Color(0xFF16A34A), Color(0xFF052E16)],
          kicker: 'You walked',
          count: y.steps,
          unit: 'steps',
          line: [
            'About ${n.format((y.steps * 0.75 / 1000).round())} km',
            if (y.bestStepDate != null)
              'Best day: ${n.format(y.bestStepDay)} on '
                  '${DateFormat.MMMd().format(DateTime.parse(y.bestStepDate!))}',
          ].join('\n'),
        ),
      if (y.rides > 0)
        _Slide(
          colors: const [Color(0xFFF59E0B), Color(0xFF451A03)],
          kicker: 'You rode',
          count: y.rideKm,
          unit: 'km',
          line: 'In ${y.rides} ${y.rides == 1 ? 'ride' : 'rides'}.',
        ),
      if (y.nights > 0 || y.foodDays > 0)
        _Slide(
          colors: const [Color(0xFF0EA5E9), Color(0xFF0C1E3A)],
          kicker: 'You looked after yourself',
          big: y.nights > 0
              ? '${y.avgSleepMinutes ~/ 60}h ${y.avgSleepMinutes % 60}m'
              : '${y.foodDays} days',
          line: [
            if (y.nights > 0) 'Average sleep over ${y.nights} nights',
            if (y.foodDays > 0) 'Food logged on ${y.foodDays} days',
          ].join('\n'),
        ),
      if (y.weightFrom != null && y.weightTo != null)
        _Slide(
          colors: const [Color(0xFFEC4899), Color(0xFF3B0A24)],
          kicker: 'Your body',
          big:
              '${y.weightTo! <= y.weightFrom! ? '−' : '+'}'
              '${formatMass((y.weightTo! - y.weightFrom!).abs(), units)}',
          line:
              'From ${formatMass(y.weightFrom!, units)} to '
              '${formatMass(y.weightTo!, units)}.',
        ),
    ];
  }
}

class _Slide extends StatelessWidget {
  const _Slide({
    required this.colors,
    required this.kicker,
    this.big,
    this.count,
    this.unit,
    required this.line,
  });

  final List<Color> colors;
  final String kicker;
  final String? big;

  /// A number that counts up as the page opens.
  final int? count;
  final String? unit;
  final String line;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final n = NumberFormat.decimalPattern();
    final huge = theme.textTheme.displayLarge?.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w900,
      height: 1,
      letterSpacing: -2,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 64, 28, 48),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                kicker.toUpperCase(),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.white70,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              if (count != null)
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: count!.toDouble()),
                  duration: const Duration(milliseconds: 1400),
                  curve: Curves.easeOutExpo,
                  builder: (_, v, _) => FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(n.format(v.round()), style: huge),
                  ),
                )
              else if (big != null)
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(big!, style: huge),
                ),
              if (unit != null)
                Text(
                  unit!,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              const SizedBox(height: 24),
              Text(
                line,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The last page: one card with the year on it, to keep or share.
class _CardPage extends StatelessWidget {
  const _CardPage({
    required this.y,
    required this.units,
    required this.cardKey,
    required this.onSave,
    required this.onShare,
  });

  final YearInReview y;
  final UnitSystem units;
  final GlobalKey cardKey;
  final VoidCallback onSave;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    final n = NumberFormat.compact();
    final stats = <(String, String)>[
      ('Workouts', '${y.workouts}'),
      ('Hours trained', '${(y.trainingMinutes / 60).round()}'),
      if (y.volumeKg > 0) ('Kg lifted', n.format(y.volumeKg)),
      if (y.steps > 0) ('Steps', n.format(y.steps)),
      if (y.rideKm > 0) ('Km ridden', '${y.rideKm}'),
      if (y.nights > 0)
        ('Avg sleep', '${y.avgSleepMinutes ~/ 60}h ${y.avgSleepMinutes % 60}m'),
      if (y.foodDays > 0) ('Days logged', '${y.foodDays}'),
      if (y.longestWeekStreak > 1) ('Best streak', '${y.longestWeekStreak} wk'),
    ].take(6).toList();
    final theme = Theme.of(context);
    return ColoredBox(
      color: const Color(0xFF0B0F14),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 48, 24, 16),
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: AspectRatio(
                    aspectRatio: 9 / 14,
                    child: RepaintBoundary(
                      key: cardKey,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFFFF6B2C),
                              Color(0xFF8B1E3F),
                              Color(0xFF1E1B4B),
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Row(
                                children: [
                                  FitnsLogo(size: 28),
                                  SizedBox(width: 8),
                                  Text(
                                    'FITNS',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                ],
                              ),
                              const Spacer(),
                              Text(
                                '${y.year}',
                                style: theme.textTheme.displayMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                  height: 1,
                                ),
                              ),
                              Text(
                                'My year in training',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                              ),
                              const SizedBox(height: 20),
                              GridView.count(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisCount: 2,
                                childAspectRatio: 2.1,
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 8,
                                children: [
                                  for (final (label, value) in stats)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(
                                          alpha: 0.12,
                                        ),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                              value,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 22,
                                                fontWeight: FontWeight.w900,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            label,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              color: Colors.white70,
                                              fontSize: 11,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                              if (y.topExercise != null) ...[
                                const SizedBox(height: 12),
                                Text(
                                  'Favourite: ${y.topExercise}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('wrapped-save'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white38),
                      ),
                      onPressed: onSave,
                      icon: const Icon(Icons.download),
                      label: const Text('Save'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      key: const Key('wrapped-share'),
                      onPressed: onShare,
                      icon: const Icon(Icons.share),
                      label: const Text('Share'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
