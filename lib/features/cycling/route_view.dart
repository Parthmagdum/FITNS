import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/cycling/route.dart';
import '../../core/theme/app_theme.dart';

/// A ride's way, drawn as a line — no map behind it, since FITNS stays
/// offline. Green dot: start; accent dot: finish.
class RouteView extends StatelessWidget {
  const RouteView({super.key, required this.points, this.strokeWidth = 4});

  final List<RoutePoint> points;
  final double strokeWidth;

  /// Each route's projection, worked out once per list of points.
  static final _projected = Expando<List<({double x, double y})>>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final xy = _projected[points] ??= projectRoute(points);
    // Its own layer: a list scrolling past doesn't repaint the line.
    return RepaintBoundary(
      child: CustomPaint(
        painter: _RoutePainter(
          xy,
          line: theme.accent,
          start: Colors.green,
          grid: theme.muted.withValues(alpha: 0.15),
          strokeWidth: strokeWidth,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  _RoutePainter(
    this.xy, {
    required this.line,
    required this.start,
    required this.grid,
    required this.strokeWidth,
  });

  final List<({double x, double y})> xy;
  final Color line;
  final Color start;
  final Color grid;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1;
    const cells = 6;
    for (var i = 1; i < cells; i++) {
      final x = size.width * i / cells;
      final y = size.height * i / cells;
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    if (xy.length < 2) return;
    var w = 0.0, h = 0.0;
    for (final p in xy) {
      w = math.max(w, p.x);
      h = math.max(h, p.y);
    }
    final pad = strokeWidth * 3;
    final scale = math.min(
      (size.width - 2 * pad) / math.max(w, 1),
      (size.height - 2 * pad) / math.max(h, 1),
    );
    // Centre the drawing.
    final dx = (size.width - w * scale) / 2;
    final dy = (size.height - h * scale) / 2;
    Offset at(({double x, double y}) p) =>
        Offset(dx + p.x * scale, dy + p.y * scale);

    final path = Path()..moveTo(at(xy.first).dx, at(xy.first).dy);
    for (final p in xy.skip(1)) {
      final o = at(p);
      path.lineTo(o.dx, o.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawCircle(at(xy.last), strokeWidth * 1.6, Paint()..color = line);
    canvas.drawCircle(at(xy.first), strokeWidth * 1.6, Paint()..color = start);
  }

  @override
  bool shouldRepaint(_RoutePainter old) =>
      !identical(old.xy, xy) ||
      old.line != line ||
      old.grid != grid ||
      old.strokeWidth != strokeWidth;
}
