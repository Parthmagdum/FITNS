import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/cycling/ride_math.dart';
import '../../core/cycling/ride_tracker.dart';
import '../../core/dates.dart';
import '../../core/steps/step_sensor.dart';
import '../../core/theme/app_theme.dart';
import '../../core/units.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../../core/cycling/route.dart';
import 'ride_heatmap.dart';
import 'ride_sheet.dart';
import 'ride_shortcuts.dart';
import 'route_view.dart';
import '../../core/energy.dart';

/// What to do about location before a ride.
enum _Gps { allow, settings, without }

/// Location first: explains why, asks (or, if it was refused for good,
/// opens Settings), and makes sure the phone's location is switched on.
/// False if the ride shouldn't start yet (the person went to Settings, or
/// backed out).
Future<bool> _locationReady(BuildContext context, WidgetRef ref) async {
  final tracker = ref.read(rideTrackerProvider);
  if (!await tracker.hasGps()) return true;
  if (!await tracker.locationAllowed()) {
    final blocked = await tracker.locationBlocked();
    if (!context.mounted) return false;
    final choice = await showDialog<_Gps>(
      context: context,
      builder: (context) => AlertDialog(
        key: const Key('ride-location'),
        icon: const Icon(Icons.location_on_outlined),
        title: const Text('Allow location for your ride'),
        content: Text(
          'FITNS uses GPS only while you ride, to measure distance and '
          'speed. It stays on your phone.'
          '${blocked ? '\n\nLocation was turned off for FITNS: allow it in '
                    'Settings → Permissions → Location, then tap Start ride '
                    'again.' : ''}'
          '\n\nWithout it, the ride still counts pedal turns and time.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, _Gps.without),
            child: const Text('Ride without GPS'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(context, blocked ? _Gps.settings : _Gps.allow),
            child: Text(blocked ? 'Open Settings' : 'Allow'),
          ),
        ],
      ),
    );
    switch (choice) {
      case null:
        return false;
      case _Gps.without:
        return true;
      case _Gps.settings:
        await ref.read(stepSensorProvider).openSettings();
        return false;
      case _Gps.allow:
        if (!await tracker.requestLocation()) return true;
    }
  }
  if (await tracker.locationOn()) return true;
  if (!context.mounted) return false;
  final turnOn = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      icon: const Icon(Icons.location_off_outlined),
      title: const Text('Turn on location'),
      content: const Text(
        "Your phone's location is off, so GPS can't measure the ride. Turn "
        'it on, come back and tap Start ride.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('Ride without GPS'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Turn on'),
        ),
      ],
    ),
  );
  if (turnOn == null) return false;
  if (turnOn) await tracker.openLocationSettings();
  return !turnOn;
}

/// Starts tracking a bike ride. Location first (GPS distance and speed —
/// asked for, explained, and the phone's switch checked; a ride without it
/// counts distance from the pedal turns), then "Physical activity" (to tell
/// walking from pedalling), then the ride.
Future<void> startRide(BuildContext context, WidgetRef ref) async {
  if (!await _locationReady(context, ref)) return;
  final sensor = ref.read(stepSensorProvider);
  final permission = await sensor.requestPermission();
  final tracker = ref.read(rideTrackerProvider);
  final started = await tracker.start();
  ref.invalidate(rideStatusProvider);
  if (started || !context.mounted) return;
  final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
  if (permission == StepSensorStatus.denied) {
    messenger.showSnackBar(
      SnackBar(
        content: const Text(
          'Allow "Physical activity" for FITNS to count rides.',
        ),
        action: SnackBarAction(
          label: 'Settings',
          onPressed: sensor.openSettings,
        ),
      ),
    );
  } else {
    messenger.showSnackBar(
      const SnackBar(content: Text("This phone can't count bike rides.")),
    );
  }
}

/// Stops the ride; [rideStatusProvider] books it on its next read.
Future<void> stopRide(WidgetRef ref) async {
  await ref.read(rideTrackerProvider).stop();
  ref.invalidate(rideStatusProvider);
}

/// Stops the ride, waits for it to be saved, and says so — with Delete,
/// for a ride started by mistake.
Future<void> _stopAndSay(
  BuildContext context,
  WidgetRef ref,
  DateTime startedAt,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final db = ref.read(dbProvider);
  await stopRide(ref);
  await ref.read(rideStatusProvider.future);
  final saved = await (db.select(
    db.bikeRides,
  )..where((r) => r.startedAt.equals(startedAt))).get();
  messenger.hideCurrentSnackBar();
  if (saved.isEmpty) {
    messenger.showSnackBar(
      const SnackBar(
        content: Text('Ride stopped. Too short to save (under a minute).'),
      ),
    );
    return;
  }
  final ride = saved.first;
  messenger.showSnackBar(
    SnackBar(
      content: const Text('Ride saved'),
      action: SnackBarAction(
        label: 'Delete',
        onPressed: () => deleteRide(messenger, db, ride),
      ),
    ),
  );
}

/// Deletes [ride], with Undo.
void deleteRide(
  ScaffoldMessengerState messenger,
  AppDatabase db,
  BikeRideRow ride,
) {
  db.deleteBikeRide(ride.id);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: const Text('Ride deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => db.addBikeRide(ride.toCompanion(false)),
        ),
      ),
    );
}

/// Bike rides, counted like steps: start a ride, put the phone in a trouser
/// pocket, and FITNS counts each turn of the pedals — with the screen off,
/// no GPS, no internet — then works out distance and calories.
class CyclingScreen extends ConsumerWidget {
  const CyclingScreen({super.key, this.autoStart = false});

  /// Opened by Start ride outside the app before location was allowed:
  /// asks for it, then starts the ride.
  final bool autoStart;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (autoStart) return const _StartOnOpen(child: CyclingScreen());
    return _build(context, ref);
  }

  Widget _build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final ride = ref.watch(rideStatusProvider).valueOrNull;
    final rides = ref.watch(bikeRidesProvider).valueOrNull ?? const [];
    final today = ref.watch(todayProvider);
    final weekStart = startOfDay(
      today.subtract(Duration(days: today.weekday - 1)),
    );
    final monthStart = DateTime(today.year, today.month);
    RideTotals since(DateTime from) => sumRides([
      for (final r in rides)
        if (!r.startedAt.isBefore(from))
          (
            distanceMeters: r.distanceMeters,
            movingSeconds: r.movingSeconds,
            kcal: r.kcal,
          ),
    ]);

    return Scaffold(
      appBar: AppBar(title: const Text('Cycling')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _RideHero(ride: ride, units: units),
          const SizedBox(height: 12),
          const RideShortcutsCard(),
          const SectionLabel('Totals'),
          SectionCard(
            child: Column(
              children: [
                _TotalsRow(
                  label: 'Today',
                  totals: since(startOfDay(today)),
                  units: units,
                ),
                const Divider(height: 24),
                _TotalsRow(
                  label: 'This week',
                  totals: since(weekStart),
                  units: units,
                ),
                const Divider(height: 24),
                _TotalsRow(
                  label: 'This month',
                  totals: since(monthStart),
                  units: units,
                ),
              ],
            ),
          ),
          RideHeatmapCard(
            rides: ref.watch(allBikeRidesProvider).valueOrNull ?? rides,
          ),
          const SectionLabel('Rides'),
          if (rides.isEmpty)
            const EmptyHint(
              icon: Icons.directions_bike,
              message: 'Your rides show up here.',
            )
          else
            for (final r in rides) _RideTile(ride: r, units: units),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              key: const Key('ride-areas'),
              leading: const Icon(Icons.route_outlined),
              title: const Text('How fast, area by area'),
              subtitle: const Text(
                'Rides recorded in ExoMaps, coloured by speed.',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/trips'),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'With location allowed, distance and speed come from your '
            "phone's GPS (no internet needed). FITNS also counts each turn "
            'of the pedals from the motion of your leg, so keep the phone in '
            'a trouser pocket; without GPS, distance is estimated at '
            '${metresPerPedalTurn.toStringAsFixed(0)} m per pedal turn. '
            'Calories use your latest weigh-in. Stops are left out of the '
            'time.',
            style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
          ),
        ],
      ),
    );
  }
}

/// The ride being counted, big — or a Start button.
class _RideHero extends ConsumerWidget {
  const _RideHero({required this.ride, required this.units});

  final RideStatus? ride;
  final UnitSystem units;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final ride = this.ride;
    final big = theme.textTheme.displaySmall?.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w800,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final button = FilledButton.icon(
      style: whiteButton(minimumSize: const Size.fromHeight(52)),
      onPressed: ride == null
          ? () => startRide(context, ref)
          : () => _stopAndSay(context, ref, ride.startedAt),
      icon: Icon(ride == null ? Icons.play_arrow_rounded : Icons.stop_rounded),
      label: Text(ride == null ? 'Start ride' : 'Stop ride'),
    );
    if (ride == null) {
      return HeroCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.directions_bike, size: 40),
            const SizedBox(height: 12),
            Text('Ready to ride?', style: big?.copyWith(fontSize: 28)),
            const SizedBox(height: 6),
            const Text(
              'Tap Start and ride. GPS measures your distance and speed, and '
              'with the phone in a trouser pocket FITNS counts every turn of '
              'the pedals too. Screen off, no internet.',
            ),
            const SizedBox(height: 16),
            button,
          ],
        ),
      );
    }
    final metres = rideMeters(ride);
    final pedalling = ride.cadence > 0;
    final moving = pedalling || ride.speedKmh >= 3;
    return HeroCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.directions_bike),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  moving ? 'Riding' : 'Waiting for you to move',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              TickerBuilder(
                builder: (context, now) => Text(
                  formatClock(now.difference(ride.startedAt)),
                  style: const TextStyle(
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(formatRideDistance(metres, units), style: big),
          const SizedBox(height: 10),
          // What is being tracked right now, live.
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _Live(
                icon: ride.gpsOn
                    ? (ride.gpsFix ? Icons.gps_fixed : Icons.gps_not_fixed)
                    : Icons.gps_off,
                label: !ride.gpsOn
                    ? 'No GPS · distance from pedals'
                    : ride.gpsFix
                    ? 'GPS'
                    : 'Finding GPS…',
                on: ride.gpsOn && ride.gpsFix,
              ),
              _Live(
                icon: Icons.sync,
                label: pedalling ? 'Pedalling' : 'Pedals: not yet',
                on: pedalling,
                spin: pedalling,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _HeroStat(
                  'Speed',
                  ride.gpsOn ? rideSpeedText(ride.speedKmh, units) : '—',
                ),
              ),
              Expanded(child: _HeroStat('Cadence', '${ride.cadence} rpm')),
              Expanded(child: _HeroStat('Pedal turns', '${ride.revolutions}')),
            ],
          ),
          const SizedBox(height: 10),
          _HeroStat('Moving', formatClock(rideMoving(ride))),
          const SizedBox(height: 16),
          button,
        ],
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: Colors.white.withValues(alpha: 0.8),
        ),
      ),
      Text(
        value,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
    ],
  );
}

class _TotalsRow extends StatelessWidget {
  const _TotalsRow({
    required this.label,
    required this.totals,
    required this.units,
  });

  final String label;
  final RideTotals totals;
  final UnitSystem units;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(label, style: theme.textTheme.titleSmall),
        ),
        Expanded(
          flex: 3,
          child: StatTile(
            label: 'Distance',
            value: formatRideDistance(totals.meters, units),
          ),
        ),
        Expanded(
          flex: 3,
          child: StatTile(
            label: 'Time',
            value: formatDuration(Duration(seconds: totals.seconds)),
          ),
        ),
        Expanded(
          flex: 2,
          child: StatTile(label: energyName, value: '${inEnergy(totals.kcal)}'),
        ),
      ],
    );
  }
}

class _RideTile extends ConsumerWidget {
  const _RideTile({required this.ride, required this.units});

  final BikeRideRow ride;
  final UnitSystem units;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final speed = rideSpeed(ride.distanceMeters, ride.movingSeconds, units);
    final cadence = averageCadence(ride.revolutions, ride.movingSeconds);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Dismissible(
        key: ValueKey(ride.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: theme.colorScheme.errorContainer,
            borderRadius: BorderRadius.circular(AppLook.of(context).cardRadius),
          ),
          child: Icon(
            Icons.delete_outline,
            color: theme.colorScheme.onErrorContainer,
          ),
        ),
        onDismissed: (_) => deleteRide(
          ScaffoldMessenger.of(context),
          ref.read(dbProvider),
          ride,
        ),
        child: SectionCard(
          onTap: () => showRideSheet(context, ride),
          child: Row(
            children: [
              if (ride.route case final String r when r.isNotEmpty)
                SizedBox(
                  width: 44,
                  height: 44,
                  child: RouteView(points: routeForDrawing(r), strokeWidth: 2),
                )
              else
                CircleAvatar(
                  backgroundColor: theme.accent.withValues(alpha: 0.16),
                  child: Icon(Icons.directions_bike, color: theme.accent),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${formatRideDistance(ride.distanceMeters, units)} · '
                      '${formatDuration(Duration(seconds: ride.movingSeconds))}',
                      style: theme.textTheme.titleMedium,
                    ),
                    Text(
                      '${DateFormat.MMMEd().add_jm().format(ride.startedAt)}'
                      ' · ${speed.toStringAsFixed(1)} '
                      '${units == UnitSystem.metric ? 'km/h' : 'mph'}'
                      ' · $cadence rpm · ${inEnergy(ride.kcal)} $energyName',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.muted,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                key: Key('ride-delete-${ride.id}'),
                tooltip: 'Delete ride',
                icon: Icon(Icons.delete_outline, color: theme.muted),
                onPressed: () => deleteRide(
                  ScaffoldMessenger.of(context),
                  ref.read(dbProvider),
                  ride,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Today's riding on the Today tab: distance so far, or the ride being
/// counted. Opens the Cycling page.
class CyclingCard extends ConsumerWidget {
  const CyclingCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final ride = ref.watch(rideStatusProvider).valueOrNull;
    final today = startOfDay(ref.watch(todayProvider));
    final rides = ref.watch(bikeRidesProvider).valueOrNull ?? const [];
    final totals = sumRides([
      for (final r in rides)
        if (!r.startedAt.isBefore(today))
          (
            distanceMeters: r.distanceMeters,
            movingSeconds: r.movingSeconds,
            kcal: r.kcal,
          ),
    ]);
    final String line;
    if (ride != null) {
      line =
          'Riding now · ${formatRideDistance(rideMeters(ride), units)}'
          ' · ${ride.revolutions} pedal turns';
    } else if (totals.rides > 0) {
      line =
          '${formatRideDistance(totals.meters, units)} today · '
          '${formatDuration(Duration(seconds: totals.seconds))} · '
          '${inEnergy(totals.kcal)} $energyName';
    } else {
      line = 'No rides today. Start one and FITNS counts your pedal turns.';
    }
    return SectionCard(
      onTap: () => context.push('/cycling'),
      child: Row(
        children: [
          Icon(Icons.directions_bike, color: theme.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Cycling', style: theme.textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(
                  line,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: ride != null ? theme.accent : theme.muted,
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

/// A speed in km/h as "18.4 km/h" (or mph).
String rideSpeedText(double kmh, UnitSystem units) => units == UnitSystem.metric
    ? '${kmh.toStringAsFixed(1)} km/h'
    : '${(kmh / 1.609344).toStringAsFixed(1)} mph';

/// A live status pill on the ride card: bright when it's working.
class _Live extends StatefulWidget {
  const _Live({
    required this.icon,
    required this.label,
    required this.on,
    this.spin = false,
  });

  final IconData icon;
  final String label;
  final bool on;
  final bool spin;

  @override
  State<_Live> createState() => _LiveState();
}

class _LiveState extends State<_Live> with SingleTickerProviderStateMixin {
  late final _turn = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );

  @override
  void initState() {
    super.initState();
    if (widget.spin) _turn.repeat();
  }

  @override
  void didUpdateWidget(_Live old) {
    super.didUpdateWidget(old);
    if (widget.spin && !_turn.isAnimating) _turn.repeat();
    if (!widget.spin && _turn.isAnimating) _turn.stop();
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.on
        ? Colors.white
        : Colors.white.withValues(alpha: 0.6);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: widget.on ? 0.24 : 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            RotationTransition(
              turns: _turn,
              child: Icon(widget.icon, size: 15, color: color),
            ),
            const SizedBox(width: 5),
            Text(
              widget.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The Cycling page that starts a ride as it opens — location asked for
/// first — unless one is already on.
class _StartOnOpen extends ConsumerStatefulWidget {
  const _StartOnOpen({required this.child});

  final Widget child;

  @override
  ConsumerState<_StartOnOpen> createState() => _StartOnOpenState();
}

class _StartOnOpenState extends ConsumerState<_StartOnOpen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final now = await ref.read(rideTrackerProvider).status();
      if (now?.running ?? false) return;
      if (mounted) await startRide(context, ref);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
