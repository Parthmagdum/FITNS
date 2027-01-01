import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:fitns/core/cycling/gpx.dart';
import 'package:fitns/core/cycling/route.dart';
import 'package:fitns/core/export/csv_export.dart';
import 'package:fitns/data/database.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('CSV quotes what needs it', () {
    expect(
      toCsv([
        ['a', 'b, c', 'say "hi"', null, 1.5, 2.0],
      ]),
      'a,"b, c","say ""hi""",,1.50,2\r\n',
    );
  });

  test('every table exports with a header', () async {
    await db.addWater(250, at: DateTime(2026, 12, 30, 9));
    await db.quickAddFood(
      day: DateTime(2026, 12, 30),
      meal: Meal.lunch,
      kcal: 400,
      name: 'Thali, full',
    );
    for (final t in CsvTable.values) {
      final csv = await exportCsv(db, t);
      expect(csv.split('\r\n').first, isNotEmpty, reason: t.name);
    }
    expect(
      await exportCsv(db, CsvTable.water),
      contains('2026-12-30 09:00,250'),
    );
    expect(await exportCsv(db, CsvTable.food), contains('"Thali, full"'));
  });

  test('a ride with a route becomes a GPX track', () {
    final ride = BikeRideRow(
      id: 1,
      startedAt: DateTime.utc(2026, 12, 30, 7),
      endedAt: DateTime.utc(2026, 12, 30, 8),
      movingSeconds: 3000,
      revolutions: 0,
      distanceMeters: 12000,
      kcal: 300,
      route: encodeRoute([(lat: 18.52, lon: 73.85), (lat: 18.53, lon: 73.86)]),
      auto: false,
    );
    final gpx = rideGpx(ride)!;
    expect(gpx, contains('<trkpt lat="18.520000" lon="73.850000">'));
    expect(gpx, contains('<time>2026-12-30T07:00:00Z</time></trkpt>'));
    expect(gpx, contains('<time>2026-12-30T07:50:00Z</time></trkpt>'));
    expect(rideGpxName(ride), startsWith('fitns-ride-2026-12-30-'));
    expect(rideGpx(ride.copyWith(route: const Value(null))), isNull);
  });
}
