import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/conectr/trip_speed.dart';
import '../../core/conectr/trips.dart';
import '../../core/cycling/ride_math.dart';
import '../../core/dates.dart';
import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../coach/coach_data.dart';
import 'speed_route.dart';

/// One walk or ride from ExoMaps: the way coloured by speed, and every area
/// it went through with how fast it went there. Tap an area to see it on
/// the way.
class TripScreen extends ConsumerStatefulWidget {
  const TripScreen({super.key, required this.tripId});

  final String tripId;

  @override
  ConsumerState<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends ConsumerState<TripScreen> {
  /// The area picked in the list.
  int? _area;

  /// Read once per trip: a long ride is thousands of points.
  TripRow? _read;
  List<TripPoint> _points = const [];
  List<TripArea> _areas = const [];

  void _load(TripRow trip) {
    if (_read == trip) return;
    _read = trip;
    _points = pointsOf(trip);
    _areas = tripAreas(_points, placesOf(trip));
  }

  @override
  Widget build(BuildContext context) {
    final trip = ref.watch(tripProvider(widget.tripId)).valueOrNull;
    if (trip == null) return Scaffold(appBar: AppBar());
    _load(trip);
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final steps = speedSteps([for (final p in _points) ?p.kmh], units);
    final area = _area == null ? null : _areas[_area!];
    final timed = _areas.where((a) => a.averageKmh != null).toList();
    final fastest = timed.length < 2
        ? null
        : timed.reduce((a, b) => b.averageKmh! > a.averageKmh! ? b : a);
    final slowest = timed.length < 2
        ? null
        : timed.reduce((a, b) => b.averageKmh! < a.averageKmh! ? b : a);

    return Scaffold(
      appBar: AppBar(title: Text(tripName(trip))),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          4,
          16,
          32 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
            child: Text(
              '${relativeDay(trip.startedAt)}, '
              '${DateFormat.jm().format(trip.startedAt)} to '
              '${DateFormat.jm().format(trip.endedAt)}',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
            ),
          ),
          SectionCard(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 280,
                  child: SpeedRoute(
                    points: _points,
                    steps: steps,
                    units: units,
                    highlight: area == null
                        ? null
                        : (from: area.from, to: area.to),
                  ),
                ),
                const SizedBox(height: 8),
                if (steps.isEmpty)
                  Text(
                    'ExoMaps didn\'t keep speeds along the way for this one, '
                    'so only the way shows.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.muted,
                    ),
                  )
                else ...[
                  Text(
                    units == UnitSystem.metric
                        ? 'Speed in km/h'
                        : 'Speed in mph',
                    style: theme.textTheme.labelMedium,
                  ),
                  const SizedBox(height: 6),
                  SpeedLegend(steps: steps, units: units),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: StatTile(
                        label: 'Distance',
                        value: formatRideDistance(trip.distanceMeters, units),
                      ),
                    ),
                    Expanded(
                      child: StatTile(
                        label: 'Moving',
                        value: formatDuration(
                          Duration(seconds: trip.movingSeconds),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: StatTile(
                        label: 'Average speed',
                        value: formatSpeed(tripAverageKmh(trip), units),
                      ),
                    ),
                    Expanded(
                      child: trip.topSpeed <= 0
                          ? const SizedBox.shrink()
                          : StatTile(
                              label: 'Top speed',
                              value: formatSpeed(trip.topSpeed / 10, units),
                            ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (_areas.isNotEmpty) ...[
            const SectionLabel('Area by area'),
            SectionCard(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                children: [
                  for (final (i, a) in _areas.indexed)
                    _AreaRow(
                      a,
                      units: units,
                      steps: steps,
                      most: fastest?.averageKmh,
                      mark: a == fastest
                          ? 'Fastest'
                          : a == slowest
                          ? 'Slowest'
                          : null,
                      selected: i == _area,
                      onTap: () =>
                          setState(() => _area = i == _area ? null : i),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 10, 4, 0),
              child: Text(
                'Areas are named after the places you saved in ExoMaps, and '
                'counted by kilometre in between.',
                style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// An area: its name and length, and its average speed as a bar against
/// the fastest area's.
class _AreaRow extends StatelessWidget {
  const _AreaRow(
    this.area, {
    required this.units,
    required this.steps,
    required this.most,
    required this.mark,
    required this.selected,
    required this.onTap,
  });

  final TripArea area;
  final UnitSystem units;
  final List<double> steps;
  final double? most;
  final String? mark;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final average = area.averageKmh;
    return Material(
      color: selected ? theme.track : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(area.name, style: theme.textTheme.titleSmall),
                        Text(
                          [
                            formatRideDistance(area.meters.round(), units),
                            if (area.topKmh case final top?)
                              'top ${formatSpeed(top, units)}',
                          ].join(', '),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (average != null)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          formatSpeed(average, units),
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                        if (mark != null)
                          Text(mark!, style: theme.textTheme.bodySmall),
                      ],
                    ),
                ],
              ),
              if (average != null && most != null && most! > 0) ...[
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: (average / most!).clamp(0.0, 1.0),
                    minHeight: 6,
                    color: steps.isEmpty
                        ? theme.accent
                        : speedColors(theme.brightness)[speedStep(
                            average,
                            steps,
                          )],
                    backgroundColor: theme.track,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
