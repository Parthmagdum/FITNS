import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/cycling/gpx.dart';
import '../../core/cycling/ride_math.dart';
import '../../core/cycling/route.dart';
import '../../core/dates.dart';
import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../moments/moments.dart';
import 'route_view.dart';
import '../../core/energy.dart';

/// A saved ride, whole: the way it went (when GPS drew it), its numbers,
/// and a button to keep it as a moment.
Future<void> showRideSheet(BuildContext context, BikeRideRow ride) =>
    showModalBottomSheet<void>(
      useRootNavigator: true,
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => _RideSheet(ride: ride),
    );

class _RideSheet extends ConsumerWidget {
  const _RideSheet({required this.ride});

  final BikeRideRow ride;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final points = switch (ride.route) {
      final String r when r.isNotEmpty => routeForDrawing(r),
      _ => const <RoutePoint>[],
    };
    final distance = formatRideDistance(ride.distanceMeters, units);
    final time = formatDuration(Duration(seconds: ride.movingSeconds));
    final speed = rideSpeed(ride.distanceMeters, ride.movingSeconds, units);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              DateFormat.MMMMEEEEd().add_jm().format(ride.startedAt),
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            AspectRatio(
              aspectRatio: 1.3,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest.withValues(
                    alpha: 0.5,
                  ),
                  borderRadius: BorderRadius.circular(
                    AppLook.of(context).cardRadius,
                  ),
                ),
                child: points.length >= 2
                    ? Padding(
                        padding: const EdgeInsets.all(12),
                        child: RouteView(
                          key: const Key('ride-route'),
                          points: points,
                        ),
                      )
                    : Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            'No route for this ride. With location allowed, '
                            'FITNS draws the way you rode from GPS.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.muted,
                            ),
                          ),
                        ),
                      ),
              ),
            ),
            if (points.length >= 2)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Green dot: start. Drawn from GPS on your phone, no map or '
                  'internet needed.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _Stat('Distance', distance)),
                Expanded(child: _Stat('Time', time)),
                Expanded(
                  child: _Stat(
                    'Average',
                    '${speed.toStringAsFixed(1)} '
                        '${units == UnitSystem.metric ? 'km/h' : 'mph'}',
                  ),
                ),
                Expanded(
                  child: _Stat('Burned', '${inEnergy(ride.kcal)} $energyName'),
                ),
              ],
            ),
            if (ride.avgHeartRate != null) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _Stat('Avg heart', '${ride.avgHeartRate} bpm'),
                  ),
                  Expanded(
                    child: _Stat(
                      'Max heart',
                      '${ride.maxHeartRate ?? '—'} bpm',
                    ),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ],
            const SizedBox(height: 20),
            CaptureMomentButton(
              title: '$distance ride',
              detail: '$time · ${inEnergy(ride.kcal)} $energyName',
            ),
            if (rideGpx(ride) != null) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                key: const Key('ride-gpx'),
                onPressed: () => _saveGpx(context, ref, ride),
                icon: const Icon(Icons.route_outlined),
                label: const Text('Export GPX for Strava or a map app'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Future<void> _saveGpx(
  BuildContext context,
  WidgetRef ref,
  BikeRideRow ride,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final gpx = rideGpx(ride);
  if (gpx == null) return;
  try {
    final saved = await ref
        .read(documentFilesProvider)
        .saveText(
          name: rideGpxName(ride),
          content: gpx,
          mime: 'application/gpx+xml',
        );
    if (saved) {
      messenger.showSnackBar(const SnackBar(content: Text('GPX saved')));
    }
  } on PlatformException {
    messenger.showSnackBar(
      const SnackBar(content: Text("Couldn't save the file")),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
        ),
      ],
    );
  }
}
