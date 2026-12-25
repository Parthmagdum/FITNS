import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/conectr/book_trips.dart';
import '../../core/cycling/ride_math.dart' show formatRideDistance;
import '../../core/dates.dart';
import '../../core/steps/auto_detect.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../activities/activity_sheet.dart' show activityIcon;
import '../cycling/ride_sheet.dart';

/// Something that logged itself, as Today lists it.
typedef _Found = ({
  Key key,
  ActivityKind kind,
  DateTime at,
  int minutes,
  int? meters,

  /// Its steps, or where it came from.
  String? extra,
  VoidCallback? open,
  Future<void> Function() remove,
  Future<void> Function() undo,
});

/// The walks, runs and rides of the last day that logged themselves: found
/// by FITNS, or recorded in ExoMaps. There's nothing to answer; the cross
/// takes out one that wasn't a workout. Without any, it takes no room.
class FoundCard extends ConsumerStatefulWidget {
  const FoundCard({super.key});

  @override
  ConsumerState<FoundCard> createState() => _FoundCardState();
}

class _FoundCardState extends ConsumerState<FoundCard> {
  static const _few = 4;
  var _all = false;

  @override
  Widget build(BuildContext context) {
    final db = ref.watch(dbProvider);
    final since = ref.watch(clockProvider)().subtract(const Duration(days: 1));
    final n = NumberFormat('#,##0');
    final found = <_Found>[
      for (final a
          in ref.watch(recentActivitiesProvider).valueOrNull ??
              const <ActivityRow>[])
        if (loggedItself(a) && a.startedAt.isAfter(since))
          (
            key: ValueKey('found-activity-${a.id}'),
            kind: a.kind,
            at: a.startedAt,
            minutes: a.minutes,
            meters: a.distanceMeters,
            extra: switch (stepsInAutoNote(a.note)) {
              final steps? => '${n.format(steps)} steps',
              null => 'from ExoMaps',
            },
            open: null,
            remove: () => db.deleteActivity(a.id),
            undo: () => db.addActivity(a.toCompanion(false)),
          ),
      for (final r
          in ref.watch(bikeRidesProvider).valueOrNull ?? const <BikeRideRow>[])
        if (r.auto && r.startedAt.isAfter(since))
          (
            key: ValueKey('found-ride-${r.id}'),
            kind: ActivityKind.cycling,
            at: r.startedAt,
            minutes: (r.movingSeconds / 60).round(),
            meters: r.distanceMeters,
            extra: null,
            open: () => showRideSheet(context, r),
            remove: () => db.deleteBikeRide(r.id),
            undo: () => db.addBikeRide(r.toCompanion(false)),
          ),
    ]..sort((a, b) => b.at.compareTo(a.at));
    if (found.isEmpty) return const SizedBox.shrink();
    final shown = _all ? found : found.take(_few).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionLabel('Logged by itself'),
        SectionCard(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              for (final f in shown) _FoundRow(f),
              if (shown.length < found.length)
                TextButton(
                  onPressed: () => setState(() => _all = true),
                  child: Text('Show all ${found.length}'),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FoundRow extends ConsumerWidget {
  _FoundRow(this.found) : super(key: found.key);

  final _Found found;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final units = ref.watch(unitsProvider);
    final name = switch (found.kind) {
      ActivityKind.running => 'Run',
      ActivityKind.cycling => 'Bike ride',
      _ => 'Walk',
    };
    final time = DateFormat.jm().format(found.at);
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 20, right: 8),
      leading: Icon(activityIcon(found.kind), color: theme.accent),
      title: Text(
        '$name, ${found.minutes} min',
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        [
          if (found.meters case final m?) formatRideDistance(m, units),
          ?found.extra,
          isSameDay(found.at, ref.watch(clockProvider)())
              ? time
              : 'yesterday $time',
        ].join(', '),
        style: TextStyle(color: theme.muted),
      ),
      trailing: IconButton(
        tooltip: 'Not a workout',
        icon: Icon(Icons.close, color: theme.muted),
        onPressed: () async {
          final messenger = ScaffoldMessenger.of(context);
          await found.remove();
          showUndo(messenger, '$name removed', found.undo);
        },
      ),
      onTap: found.open,
    );
  }
}
