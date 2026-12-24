import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/app_page.dart';
import '../../data/providers.dart';
import '../coach/coach_data.dart';
import 'trip_tile.dart';

/// Every walk and ride brought over from ExoMaps.
class TripsScreen extends ConsumerWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(tripsProvider).valueOrNull;
    final on = ref.watch(settingsProvider).valueOrNull?.conectrTrips ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Where you went')),
      body: trips == null
          ? const SizedBox.shrink()
          : ListView.separated(
              padding: EdgeInsets.fromLTRB(
                16,
                8,
                16,
                32 + MediaQuery.paddingOf(context).bottom,
              ),
              itemCount: trips.isEmpty ? 1 : trips.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, i) => trips.isEmpty
                  ? SectionCard(
                      child: EmptyHint(
                        icon: Icons.route_outlined,
                        message: on
                            ? 'Record a walk or a ride in ExoMaps and it '
                                  'shows up here, with how fast you went '
                                  'where.'
                            : 'See how fast you went in each area. ExoMaps '
                                  'records the way, and CONECTR brings it '
                                  'here.',
                        action: OutlinedButton(
                          onPressed: () => context.push('/settings/conectr'),
                          child: const Text('Open CONECTR settings'),
                        ),
                      ),
                    )
                  : TripTile(trips[i]),
            ),
    );
  }
}
