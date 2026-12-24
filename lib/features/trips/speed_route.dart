import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/conectr/trip_speed.dart';
import '../../core/conectr/trips.dart';
import '../../core/cycling/ride_math.dart' show formatSpeed;
import '../../core/cycling/route.dart';
import '../../core/theme/app_theme.dart';
import '../../core/units.dart';

/// Four steps of one colour, slow to fast: the faster, the further it
/// stands out from the page. Checked for even lightness steps and for
/// contrast on every look's cards.
List<Color> speedColors(Brightness brightness) => brightness == Brightness.dark
    ? const [
        Color(0xFF8F4A1E),
        Color(0xFFC4642A),
        Color(0xFFF08C50),
        Color(0xFFFFC7A0),
      ]
    : const [
        Color(0xFFE8945A),
        Color(0xFFCF6420),
        Color(0xFF9E3F0C),
        Color(0xFF662405),
      ];

/// A trip's way as a line coloured by speed. No map behind it: FITNS stays
/// offline. Tap the line to read the speed there.
class SpeedRoute extends StatefulWidget {
  const SpeedRoute({
    super.key,
    required this.points,
    required this.steps,
    required this.units,
    this.highlight,
    this.small = false,
  });

  final List<TripPoint> points;

  /// A thumbnail: a thinner line, and only a dot where it ended.
  final bool small;

  /// From [speedSteps]; empty when the trip has no speeds.
  final List<double> steps;
  final UnitSystem units;

  /// The stretch to pick out; the rest steps back.
  final ({int from, int to})? highlight;

  @override
  State<SpeedRoute> createState() => _SpeedRouteState();
}

class _SpeedRouteState extends State<SpeedRoute> {
  /// The point tapped.
  int? _at;

  late List<({double x, double y})> _flat = _project();
  late List<double?> _speeds = smoothSpeeds(widget.points);

  List<({double x, double y})> _project() =>
      projectRoute([for (final p in widget.points) (lat: p.lat, lon: p.lon)]);

  @override
  void didUpdateWidget(SpeedRoute old) {
    super.didUpdateWidget(old);
    if (old.points != widget.points) {
      _flat = _project();
      _speeds = smoothSpeeds(widget.points);
      _at = null;
    }
  }

  List<Offset> _way(Size size) =>
      fitRoute(_flat, size, margin: widget.small ? 8 : 22);

  void _tap(Offset at, Size size) {
    final way = _way(size);
    var best = -1;
    var near = 44.0;
    for (final (i, p) in way.indexed) {
      final d = (p - at).distance;
      if (d < near && _speeds[i] != null) {
        near = d;
        best = i;
      }
    }
    setState(() => _at = best < 0 ? null : best);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final at = _at;
    final point = at == null ? null : widget.points[at];
    final speed = at == null ? null : _speeds[at];
    return LayoutBuilder(
      builder: (context, box) {
        final size = box.biggest;
        return Semantics(
          label: 'The way you went, coloured by speed',
          child: GestureDetector(
            onTapUp: widget.steps.isEmpty
                ? null
                : (d) => _tap(d.localPosition, size),
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _SpeedPainter(
                      way: _way(size),
                      speeds: _speeds,
                      steps: widget.steps,
                      colors: speedColors(theme.brightness),
                      plain: theme.accent,
                      surface: theme.colorScheme.surfaceContainerHigh,
                      ink: theme.colorScheme.onSurface,
                      highlight: widget.highlight,
                      marked: at,
                      small: widget.small,
                    ),
                  ),
                ),
                if (point != null && speed != null)
                  Positioned(
                    left: 12,
                    top: 12,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: theme.colorScheme.inverseSurface,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        child: Text(
                          [
                            formatSpeed(speed, widget.units),
                            if (point.second case final s?)
                              '${(s / 60).round()} min in',
                          ].join(', '),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.onInverseSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// [flat] scaled and centred to fit [size], with a margin for the ends.
List<Offset> fitRoute(
  List<({double x, double y})> flat,
  Size size, {
  double margin = 22,
}) {
  if (flat.isEmpty) return const [];
  var w = 0.0, h = 0.0;
  for (final p in flat) {
    w = math.max(w, p.x);
    h = math.max(h, p.y);
  }
  final scale = math.min(
    (size.width - 2 * margin) / math.max(w, 1),
    (size.height - 2 * margin) / math.max(h, 1),
  );
  final dx = (size.width - w * scale) / 2;
  final dy = (size.height - h * scale) / 2;
  return [for (final p in flat) Offset(dx + p.x * scale, dy + p.y * scale)];
}

class _SpeedPainter extends CustomPainter {
  _SpeedPainter({
    required this.way,
    required this.speeds,
    required this.steps,
    required this.colors,
    required this.plain,
    required this.surface,
    required this.ink,
    required this.highlight,
    required this.marked,
    required this.small,
  });

  final List<Offset> way;
  final List<double?> speeds;
  final List<double> steps;
  final List<Color> colors;

  /// The line's colour where there's no speed to show.
  final Color plain;
  final Color surface;
  final Color ink;
  final ({int from, int to})? highlight;
  final int? marked;
  final bool small;

  double get _width => small ? 3 : 5;

  Color _color(int i) {
    final kmh = speeds[i];
    return kmh == null || steps.isEmpty ? plain : colors[speedStep(kmh, steps)];
  }

  bool _picked(int i) {
    final h = highlight;
    return h == null || (i > h.from && i <= h.to);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (way.length < 2) return;
    // Points of one colour in a row are one stroke, so the line stays
    // smooth where nothing changes.
    void stretch({required bool picked}) {
      var i = 1;
      while (i < way.length) {
        if (_picked(i) != picked) {
          i++;
          continue;
        }
        final color = _color(i);
        final path = Path()..moveTo(way[i - 1].dx, way[i - 1].dy);
        while (i < way.length && _picked(i) == picked && _color(i) == color) {
          path.lineTo(way[i].dx, way[i].dy);
          i++;
        }
        canvas.drawPath(
          path,
          Paint()
            ..color = picked ? color : color.withValues(alpha: 0.22)
            ..style = PaintingStyle.stroke
            ..strokeWidth = picked && highlight != null ? _width + 1 : _width
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round,
        );
      }
    }

    if (highlight != null) stretch(picked: false);
    stretch(picked: true);

    if (small) {
      canvas
        ..drawCircle(way.last, 5, Paint()..color = surface)
        ..drawCircle(way.last, 3.5, Paint()..color = ink);
      return;
    }

    // Start: a ring. Finish: a filled dot. Both ringed in the card's colour
    // so they stand off the line.
    void end(Offset at, {required bool filled}) {
      canvas
        ..drawCircle(at, 9, Paint()..color = surface)
        ..drawCircle(at, 7, Paint()..color = ink);
      if (!filled) canvas.drawCircle(at, 3.6, Paint()..color = surface);
    }

    end(way.first, filled: false);
    end(way.last, filled: true);

    if (marked case final i?) {
      canvas
        ..drawCircle(way[i], 11, Paint()..color = surface)
        ..drawCircle(way[i], 9, Paint()..color = ink)
        ..drawCircle(way[i], 6, Paint()..color = _color(i));
    }
  }

  @override
  bool shouldRepaint(_SpeedPainter old) =>
      old.way != way ||
      old.highlight != highlight ||
      old.marked != marked ||
      old.colors != colors ||
      old.surface != surface;
}

/// What the colours stand for, slow to fast.
class SpeedLegend extends StatelessWidget {
  const SpeedLegend({super.key, required this.steps, required this.units});

  final List<double> steps;
  final UnitSystem units;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = speedColors(theme.brightness);
    final labels = speedStepLabels(steps, units);
    if (labels.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (final (i, c) in colors.indexed) ...[
              if (i > 0) const SizedBox(width: 2),
              Expanded(
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: c,
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(i == 0 ? 3 : 0),
                      right: Radius.circular(i == colors.length - 1 ? 3 : 0),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            for (final label in labels)
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
