import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/cycling/route.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';

/// The routes near where most rides start: a ride on holiday in another
/// city would otherwise shrink home to a dot. Within [km] of the median
/// start.
List<List<RoutePoint>> homeRoutes(List<BikeRideRow> rides, {double km = 40}) {
  final routes = [
    for (final r in rides)
      if (r.route case final String e when e.isNotEmpty) routeForDrawing(e),
  ].where((r) => r.length > 1).toList();
  if (routes.length < 3) return routes;
  final lats = [for (final r in routes) r.first.lat]..sort();
  final lons = [for (final r in routes) r.first.lon]..sort();
  final mid = (lat: lats[lats.length ~/ 2], lon: lons[lons.length ~/ 2]);
  return [
    for (final r in routes)
      if (_km(r.first, mid) <= km) r,
  ];
}

double _km(RoutePoint a, RoutePoint b) {
  const r = 6371.0;
  final dLat = (b.lat - a.lat) * math.pi / 180;
  final dLon = (b.lon - a.lon) * math.pi / 180;
  final h =
      math.pow(math.sin(dLat / 2), 2) +
      math.cos(a.lat * math.pi / 180) *
          math.cos(b.lat * math.pi / 180) *
          math.pow(math.sin(dLon / 2), 2);
  return 2 * r * math.asin(math.sqrt(h));
}

/// All rides' routes drawn over each other in one frame: the roads taken
/// most glow brightest. No map behind it — FITNS stays offline.
class RideHeatmap extends StatelessWidget {
  const RideHeatmap({super.key, required this.routes, this.strokeWidth = 2.5});

  final List<List<RoutePoint>> routes;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      painter: _HeatPainter(
        routes,
        hot: Theme.of(context).accent,
        strokeWidth: strokeWidth,
      ),
      child: const SizedBox.expand(),
    ),
  );
}

class _HeatPainter extends CustomPainter {
  _HeatPainter(this.routes, {required this.hot, required this.strokeWidth});

  final List<List<RoutePoint>> routes;
  final Color hot;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF0B0F14),
    );
    final grid = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 1;
    for (var i = 1; i < 8; i++) {
      canvas
        ..drawLine(
          Offset(size.width * i / 8, 0),
          Offset(size.width * i / 8, size.height),
          grid,
        )
        ..drawLine(
          Offset(0, size.height * i / 8),
          Offset(size.width, size.height * i / 8),
          grid,
        );
    }
    if (routes.isEmpty) return;
    // One projection for all of them, so they line up.
    final all = [for (final r in routes) ...r];
    final xy = projectRoute(all);
    var w = 0.0, h = 0.0;
    for (final p in xy) {
      w = math.max(w, p.x);
      h = math.max(h, p.y);
    }
    final pad = strokeWidth * 6;
    final scale = math.min(
      (size.width - 2 * pad) / math.max(w, 1),
      (size.height - 2 * pad) / math.max(h, 1),
    );
    final dx = (size.width - w * scale) / 2;
    final dy = (size.height - h * scale) / 2;
    final paths = <Path>[];
    var i = 0;
    for (final r in routes) {
      final path = Path();
      for (var j = 0; j < r.length; j++, i++) {
        final o = Offset(dx + xy[i].x * scale, dy + xy[i].y * scale);
        j == 0 ? path.moveTo(o.dx, o.dy) : path.lineTo(o.dx, o.dy);
      }
      paths.add(path);
    }
    // Each ride adds light: where many cross, it burns white-hot.
    final alpha = (0.9 / math.sqrt(routes.length)).clamp(0.12, 0.9);
    canvas.saveLayer(Offset.zero & size, Paint());
    final glow = Paint()
      ..color = hot.withValues(alpha: alpha * 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth * 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..blendMode = BlendMode.plus
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, strokeWidth * 1.5);
    final core = Paint()
      ..color = Color.lerp(hot, Colors.white, 0.35)!.withValues(alpha: alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..blendMode = BlendMode.plus;
    for (final p in paths) {
      canvas.drawPath(p, glow);
    }
    for (final p in paths) {
      canvas.drawPath(p, core);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_HeatPainter old) =>
      !identical(old.routes, routes) || old.hot != hot;
}

/// On the Cycling page: everywhere you've ridden, glowing. Tap for the
/// whole screen, to pinch in.
class RideHeatmapCard extends StatelessWidget {
  const RideHeatmapCard({super.key, required this.rides});

  final List<BikeRideRow> rides;

  @override
  Widget build(BuildContext context) {
    final routes = homeRoutes(rides);
    if (routes.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionLabel('Where you ride'),
        SectionCard(
          key: const Key('ride-heatmap'),
          padding: EdgeInsets.zero,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => _HeatmapScreen(rides: rides),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(aspectRatio: 1.4, child: RideHeatmap(routes: routes)),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                child: Text(
                  '${routes.length} ${routes.length == 1 ? 'ride' : 'rides'}'
                  ' on top of each other — the brighter the road, the more '
                  "you've ridden it.",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeatmapScreen extends StatefulWidget {
  const _HeatmapScreen({required this.rides});

  final List<BikeRideRow> rides;

  @override
  State<_HeatmapScreen> createState() => _HeatmapScreenState();
}

class _HeatmapScreenState extends State<_HeatmapScreen> {
  /// Days back; null for all time.
  int? _days;

  @override
  Widget build(BuildContext context) {
    final from = _days == null
        ? null
        : DateTime.now().subtract(Duration(days: _days!));
    final routes = homeRoutes([
      for (final r in widget.rides)
        if (from == null || r.startedAt.isAfter(from)) r,
    ]);
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F14),
      appBar: AppBar(
        title: const Text('Where you ride'),
        backgroundColor: const Color(0xFF0B0F14),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Wrap(
              spacing: 8,
              children: [
                for (final (days, label) in const [
                  (30, '30 days'),
                  (90, '90 days'),
                  (365, 'Year'),
                  (null, 'All time'),
                ])
                  ChoiceChip(
                    label: Text(label),
                    selected: _days == days,
                    onSelected: (_) => setState(() => _days = days),
                  ),
              ],
            ),
          ),
          Expanded(
            child: InteractiveViewer(
              maxScale: 12,
              child: RideHeatmap(routes: routes, strokeWidth: 1.6),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              routes.isEmpty
                  ? 'No rides with a route in this time.'
                  : '${routes.length} rides. Pinch to look closer.',
              style: const TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }
}
