import 'package:fitns/core/cycling/route.dart';
import 'package:fitns/data/database.dart';
import 'package:fitns/features/cycling/ride_heatmap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

BikeRideRow ride(int id, double lat, double lon) => BikeRideRow(
  id: id,
  startedAt: DateTime(2026, 12, id),
  endedAt: DateTime(2026, 12, id, 1),
  movingSeconds: 3600,
  revolutions: 0,
  distanceMeters: 10000,
  kcal: 200,
  route: encodeRoute([
    (lat: lat, lon: lon),
    (lat: lat + 0.01, lon: lon + 0.01),
  ]),
  auto: false,
);

void main() {
  test('a ride far from home is left out of the map', () {
    final rides = [
      ride(1, 18.52, 73.85), // Pune
      ride(2, 18.53, 73.86),
      ride(3, 18.51, 73.84),
      ride(4, 15.49, 73.82), // Goa, on holiday
    ];
    expect(homeRoutes(rides), hasLength(3));
  });

  testWidgets('the card draws, and opens full screen', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(
            children: [
              RideHeatmapCard(
                rides: [ride(1, 18.52, 73.85), ride(2, 18.53, 73.86)],
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.byKey(const Key('ride-heatmap')), findsOneWidget);
    await tester.tap(find.byKey(const Key('ride-heatmap')));
    await tester.pumpAndSettle();
    expect(find.text('2 rides. Pinch to look closer.'), findsOneWidget);
    await tester.tap(find.text('30 days'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
