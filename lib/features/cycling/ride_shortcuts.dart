import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/providers.dart';

/// This phone can count a ride (it has the motion sensors for it).
final rideAvailableProvider = FutureProvider<bool>(
  (ref) => ref.watch(rideTrackerProvider).available(),
);

/// The Start ride button is in the notification bar. Kept by Android, so
/// the button is there even after a reboot with FITNS closed.
final rideBarProvider = FutureProvider<bool>(
  (ref) => ref.watch(rideTrackerProvider).barOn(),
);

/// Settings → Cycling, and the Cycling page: put a Start ride button in the
/// notification bar. While a ride is on, its notification has Stop.
class RideBarSwitch extends ConsumerWidget {
  const RideBarSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final available = ref.watch(rideAvailableProvider).valueOrNull ?? true;
    final on = ref.watch(rideBarProvider).valueOrNull ?? false;
    return SwitchListTile(
      key: const Key('ride-bar'),
      secondary: const Icon(Icons.pedal_bike_outlined),
      title: const Text('Bike ride in notification bar'),
      subtitle: Text(
        available
            ? 'A Start ride button you can reach from the notification bar. '
                  'While you ride, the same place shows the time and a Stop '
                  'button.'
            : 'This phone has no motion sensor for counting a ride.',
      ),
      value: on && available,
      onChanged: !available
          ? null
          : (value) async {
              // Android 13+ asks before an app may post notifications.
              if (value) {
                await ref.read(restAlertsProvider).requestNotifications();
              }
              await ref.read(rideTrackerProvider).setBar(value);
              ref.invalidate(rideBarProvider);
            },
    );
  }
}

/// Every way to start a ride without opening FITNS: the notification bar,
/// the Quick Settings tile (added in one tap where Android allows) and the
/// home-screen widget.
class RideShortcuts extends ConsumerStatefulWidget {
  const RideShortcuts({super.key});

  @override
  ConsumerState<RideShortcuts> createState() => _RideShortcutsState();
}

class _RideShortcutsState extends ConsumerState<RideShortcuts> {
  var _canAdd = false;
  var _added = false;

  @override
  void initState() {
    super.initState();
    ref.read(rideTrackerProvider).canAddTile().then((v) {
      if (mounted) setState(() => _canAdd = v);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(color: theme.muted);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RideBarSwitch(),
        ListTile(
          leading: const Icon(Icons.grid_view_rounded),
          title: const Text('Quick Settings tile'),
          subtitle: Text(
            _canAdd
                ? 'Tap the Bike ride tile to start, tap again to stop.'
                : 'Swipe down twice, tap the pencil and drag "Bike ride" in. '
                      'Tap it to start, tap again to stop.',
          ),
          trailing: !_canAdd
              ? null
              : TextButton(
                  key: const Key('add-ride-tile'),
                  onPressed: _added
                      ? null
                      : () async {
                          final ok = await ref
                              .read(rideTrackerProvider)
                              .addTile();
                          if (mounted) setState(() => _added = ok);
                        },
                  child: Text(_added ? 'Added' : 'Add'),
                ),
        ),
        const ListTile(
          leading: Icon(Icons.widgets_outlined),
          title: Text('Home-screen widget'),
          subtitle: Text(
            'Long-press the home screen → Widgets → FITNS → "FITNS bike '
            'ride". Wide, or square for a big button and clock.',
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Text(
            'GPS distance needs location "while using the app"; without it '
            'a ride still counts pedal turns and time.',
            style: muted,
          ),
        ),
      ],
    );
  }
}

/// The Cycling page's card of [RideShortcuts].
class RideShortcutsCard extends StatelessWidget {
  const RideShortcutsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SectionCard(
      key: const Key('ride-shortcuts'),
      padding: const EdgeInsets.fromLTRB(0, 14, 0, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Icons.bolt_rounded, color: theme.accent),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Start a ride without opening FITNS',
                    style: theme.textTheme.titleSmall,
                  ),
                ),
              ],
            ),
          ),
          const RideShortcuts(),
        ],
      ),
    );
  }
}
