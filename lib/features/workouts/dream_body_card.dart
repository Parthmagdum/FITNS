import 'dart:io';
import 'dart:math' as math;

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/dates.dart';
import '../../core/motivation/motivation.dart';
import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'workout_actions.dart';

/// The body the user is working towards, at the top of Workouts: a glowing
/// figure for the goal (broad and muscled to gain, lean to lose) or their
/// own photo, a line to get them moving, how far they've come, and a
/// button to start.
class DreamBodyCard extends ConsumerWidget {
  const DreamBodyCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final settings = ref.watch(settingsProvider).valueOrNull;
    if (settings == null) return const SizedBox.shrink();
    final goal = settings.weightGoal;
    final units = ref.watch(unitsProvider);
    final weights = ref.watch(weightHistoryProvider);
    final history = ref.watch(workoutHistoryProvider).valueOrNull ?? const [];
    final active = ref.watch(activeWorkoutProvider).valueOrNull;
    final today = ref.watch(todayProvider);
    final trainedToday = history.any(
      (h) => isSameDay(h.workout.startedAt, today),
    );
    final line = motivationLine(
      goal: goal,
      now: DateTime.now(),
      trainedToday: trainedToday,
    );

    // How far from where the goal was set to the target.
    final start = settings.goalStartWeightGrams;
    final target = settings.targetWeightGrams;
    final latest = weights.isEmpty ? null : weights.first.value;
    double? progress;
    String? toGo;
    if (goal != null &&
        goal != WeightGoal.maintain &&
        start != null &&
        target != null &&
        latest != null &&
        start != target) {
      progress = ((latest - start) / (target - start)).clamp(0.0, 1.0);
      final left = (target - latest).abs();
      toGo = progress >= 1
          ? 'Goal reached 🏆'
          : '${formatMass(left, units)} to go';
    }

    final photo = settings.dreamBodyPath;
    final hasPhoto = photo != null && File(photo).existsSync();
    const white = Colors.white;
    final radius = BorderRadius.circular(AppTheme.cardRadius);

    return Container(
      key: const Key('dream-body'),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F0F14), Color(0xFF1F1A2E), Color(0xFF2A1408)],
        ),
        boxShadow: [
          BoxShadow(
            color: theme.accent.withValues(alpha: 0.28),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          children: [
            // The goal's glow behind the figure.
            Positioned(
              left: -40,
              top: -30,
              bottom: -30,
              width: 220,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      theme.accent.withValues(alpha: 0.45),
                      theme.accent.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 16, 16, 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => _pickPhoto(context, ref, hasPhoto),
                    child: SizedBox(
                      width: 120,
                      height: 190,
                      child: hasPhoto
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Image.file(
                                File(photo),
                                fit: BoxFit.cover,
                                cacheWidth: 360,
                              ),
                            )
                          : DreamFigure(goal: goal, color: theme.accent),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          goalHeadline(goal).toUpperCase(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.accent,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.4,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          line,
                          key: const Key('motivation-line'),
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: white,
                            fontWeight: FontWeight.w800,
                            height: 1.15,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (progress != null) ...[
                          ClipRRect(
                            borderRadius: BorderRadius.circular(99),
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: progress),
                              duration: const Duration(milliseconds: 900),
                              curve: Curves.easeOutCubic,
                              builder: (context, v, _) =>
                                  LinearProgressIndicator(
                                    value: v,
                                    minHeight: 8,
                                    color: theme.accent,
                                    backgroundColor: white.withValues(
                                      alpha: 0.14,
                                    ),
                                  ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${(progress * 100).round()}% there · $toGo',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: white.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ] else if (goal == null) ...[
                          Text(
                            'Set your goal and FITNS shows the way there.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: white.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton(
                                key: const Key('dream-go'),
                                style: FilledButton.styleFrom(
                                  minimumSize: const Size(0, 46),
                                ),
                                onPressed: goal == null
                                    ? () => context.push('/plan')
                                    : active != null
                                    ? () => context.push(
                                        '/workout/${active.id}/log',
                                      )
                                    : () => startWorkout(context, ref),
                                child: Text(
                                  goal == null
                                      ? 'Set my goal'
                                      : active != null
                                      ? 'Back to it 🔥'
                                      : trainedToday
                                      ? 'Go again 💪'
                                      : "Let's go 💪",
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Your own goal photo, or back to the drawing.
  Future<void> _pickPhoto(
    BuildContext context,
    WidgetRef ref,
    bool hasPhoto,
  ) async {
    HapticFeedback.selectionClick();
    final db = ref.read(dbProvider);
    final choice = await showModalBottomSheet<String>(
      useRootNavigator: true,
      context: context,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Use a photo of my dream body'),
              subtitle: const Text('Any picture that pushes you'),
              onTap: () => Navigator.pop(sheet, 'pick'),
            ),
            if (hasPhoto)
              ListTile(
                leading: const Icon(Icons.accessibility_new),
                title: const Text('Use the drawing again'),
                onTap: () => Navigator.pop(sheet, 'drawing'),
              ),
          ],
        ),
      ),
    );
    if (choice == 'pick') {
      final picked = await ref.read(photoSourceProvider).pick();
      if (picked == null) return;
      await db.updateSettings(
        SettingsCompanion(dreamBodyPath: Value(picked.path)),
      );
    } else if (choice == 'drawing') {
      await db.updateSettings(
        const SettingsCompanion(dreamBodyPath: Value(null)),
      );
    }
  }
}

/// A glowing figure of the body to aim for: broad shoulders and big arms
/// to gain, slim and athletic to lose, in between to keep. It breathes.
class DreamFigure extends StatefulWidget {
  const DreamFigure({super.key, required this.goal, required this.color});

  final WeightGoal? goal;
  final Color color;

  @override
  State<DreamFigure> createState() => _DreamFigureState();
}

class _DreamFigureState extends State<DreamFigure>
    with SingleTickerProviderStateMixin {
  late final _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _breath.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final build = switch (widget.goal) {
      WeightGoal.gain => 1.0,
      WeightGoal.lose => 0.0,
      _ => 0.5,
    };
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _breath,
        builder: (context, _) => CustomPaint(
          painter: _FigurePainter(
            build: build,
            breath: Curves.easeInOut.transform(_breath.value),
            color: widget.color,
          ),
        ),
      ),
    );
  }
}

class _FigurePainter extends CustomPainter {
  _FigurePainter({
    required this.build,
    required this.breath,
    required this.color,
  });

  /// 0 lean … 1 muscled.
  final double build;

  /// 0–1, the chest rising.
  final double breath;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    // Drawn on a 100 × 200 grid, scaled to fit.
    final s = math.min(size.width / 100, size.height / 200);
    canvas.translate((size.width - 100 * s) / 2, (size.height - 200 * s) / 2);
    canvas.scale(s);

    double lerp(double a, double b) => a + (b - a) * build;
    final chest = 1 + 0.015 * breath;
    final shoulder = lerp(27, 36) * chest; // half width
    final waist = lerp(14, 16);
    final hip = lerp(16, 18);
    final delt = lerp(7, 10.5);
    final arm = lerp(5, 8);
    final fore = lerp(4.2, 6);
    final thigh = lerp(8, 10.5);
    final calf = lerp(5.5, 7);

    // Each part on its own: one path would cut holes where they overlap.
    final parts = <Path>[
      // Head and neck.
      Path()
        ..addOval(Rect.fromCircle(center: const Offset(50, 16), radius: 9.5)),
      Path()..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(50 - lerp(5, 7.5), 22, 50 + lerp(5, 7.5), 38),
          const Radius.circular(4),
        ),
      ),
      // Torso: traps out to the shoulders, in to the waist (the V), hips.
      Path()
        ..moveTo(50 - lerp(7, 10), 32)
        ..quadraticBezierTo(50 - shoulder * 0.7, 34, 50 - shoulder, 42)
        ..quadraticBezierTo(50 - shoulder + 2, 58, 50 - waist - 2, 72)
        ..quadraticBezierTo(50 - waist, 90, 50 - hip, 106)
        ..lineTo(50 + hip, 106)
        ..quadraticBezierTo(50 + waist, 90, 50 + waist + 2, 72)
        ..quadraticBezierTo(50 + shoulder - 2, 58, 50 + shoulder, 42)
        ..quadraticBezierTo(50 + shoulder * 0.7, 34, 50 + lerp(7, 10), 32)
        ..close(),
    ];
    for (final side in const [-1.0, 1.0]) {
      final sx = 50 + side * shoulder;
      // Upper arm (with the biceps), forearm, hand.
      final top = Offset(sx - side * 1, 47);
      final elbow = Offset(sx + side * lerp(3, 5), 77);
      final wrist = Offset(sx + side * lerp(4, 7), 104);
      parts
        ..add(_limb(top, elbow, arm, arm * 0.78))
        ..add(_limb(elbow, wrist, fore, fore * 0.7))
        // The elbow, round.
        ..add(Path()..addOval(Rect.fromCircle(center: elbow, radius: fore)))
        ..add(
          Path()..addOval(
            Rect.fromCircle(center: wrist + const Offset(0, 3), radius: 3.6),
          ),
        )
        // Shoulder cap, over the arm.
        ..add(
          Path()..addOval(
            Rect.fromCircle(center: Offset(sx - side * 1.5, 44), radius: delt),
          ),
        );
      // Legs: thigh to knee, calf to ankle, foot.
      final hipJoint = Offset(50 + side * hip * 0.52, 104);
      final knee = Offset(50 + side * lerp(10, 12), 146);
      final ankle = Offset(50 + side * lerp(10, 11.5), 186);
      parts
        ..add(_limb(hipJoint, knee, thigh, thigh * 0.68))
        ..add(_limb(knee, ankle, calf, calf * 0.55))
        ..add(Path()..addOval(Rect.fromCircle(center: knee, radius: calf)))
        ..add(
          Path()..addRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(
                center: ankle + Offset(side * 3, 5),
                width: 11,
                height: 5,
              ),
              const Radius.circular(3),
            ),
          ),
        );
    }

    const bounds = Rect.fromLTWH(0, 0, 100, 200);
    // Glow.
    final glow = Paint()
      ..color = color.withValues(alpha: 0.32)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    for (final part in parts) {
      canvas.drawPath(part, glow);
    }
    // Body: lit from the top left.
    final skin = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(color, Colors.white, 0.45)!,
          color,
          Color.lerp(color, Colors.black, 0.35)!,
        ],
      ).createShader(bounds);
    for (final part in parts) {
      canvas.drawPath(part, skin);
    }

    // Definition: chest, abs, arms — stronger the more muscled.
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.1
      ..color = Colors.black.withValues(alpha: 0.18 + 0.17 * build);
    // Pecs.
    canvas.drawPath(
      Path()
        ..moveTo(50 - shoulder + 6, 52)
        ..quadraticBezierTo(50 - shoulder * 0.4, 62, 50, 56)
        ..quadraticBezierTo(50 + shoulder * 0.4, 62, 50 + shoulder - 6, 52),
      line,
    );
    // The line down the middle, and the abs.
    canvas.drawLine(const Offset(50, 46), const Offset(50, 98), line);
    final rows = build > 0.3 ? 3 : 2;
    for (var i = 0; i < rows; i++) {
      final y = 68.0 + i * 9;
      canvas.drawLine(
        Offset(50 - waist + 4, y),
        Offset(50 + waist - 4, y),
        line,
      );
    }
    // Shine along the shoulders.
    canvas.drawPath(
      Path()
        ..moveTo(50 - shoulder + 2, 40)
        ..quadraticBezierTo(50, 34, 50 + shoulder - 2, 40),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = Colors.white.withValues(alpha: 0.35 + 0.2 * breath),
    );
  }

  /// A tapered limb from [a] to [b], [wa] wide at the top, [wb] at the end.
  static Path _limb(Offset a, Offset b, double wa, double wb) {
    final d = b - a;
    final n = Offset(-d.dy, d.dx) / d.distance;
    final mid = a + d * 0.4;
    return Path()
      ..moveTo((a + n * wa).dx, (a + n * wa).dy)
      ..quadraticBezierTo(
        (mid + n * (wa * 1.15)).dx,
        (mid + n * (wa * 1.15)).dy,
        (b + n * wb).dx,
        (b + n * wb).dy,
      )
      ..lineTo((b - n * wb).dx, (b - n * wb).dy)
      ..quadraticBezierTo(
        (mid - n * (wa * 1.15)).dx,
        (mid - n * (wa * 1.15)).dy,
        (a - n * wa).dx,
        (a - n * wa).dy,
      )
      ..lineTo((a + n * wa).dx, (a + n * wa).dy)
      ..close();
  }

  @override
  bool shouldRepaint(_FigurePainter old) =>
      old.build != build || old.breath != breath || old.color != color;
}
