import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/conectr/trip_speed.dart';
import '../../core/conectr/trips.dart';
import '../../core/cycling/ride_math.dart';
import '../../core/dates.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'speed_route.dart';

/// A walk or ride from ExoMaps as a card: its way in small, how far, and
/// how fast. Opens [the whole trip](TripScreen).
class TripTile extends ConsumerWidget {
  const TripTile(this.trip, {super.key});

  final TripRow trip;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final points = pointsOf(trip);
    return SectionCard(
      padding: const EdgeInsets.all(14),
      onTap: () => context.push('/trip/${Uri.encodeComponent(trip.id)}'),
      child: Row(
        children: [
          ExcludeSemantics(
            child: IgnorePointer(
              child: SizedBox(
                width: 84,
                height: 72,
                child: SpeedRoute(
                  points: points,
                  steps: speedSteps([for (final p in points) ?p.kmh], units),
                  units: units,
                  small: true,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tripName(trip),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${formatRideDistance(trip.distanceMeters, units)} at '
                  '${formatSpeed(tripAverageKmh(trip), units)}',
                  style: theme.textTheme.bodyMedium,
                ),
                Text(
                  relativeDay(trip.startedAt),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: theme.muted),
        ],
      ),
    );
  }
}
