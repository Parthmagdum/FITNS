import '../../data/database.dart';
import 'route.dart';

/// [ride]'s way as a GPX 1.1 track — for Strava, Komoot, any map app.
/// FITNS keeps the points without their times, so they're spread evenly
/// over the ride's moving time: right in total, close enough along the way.
/// Null when the ride has no route.
String? rideGpx(BikeRideRow ride) {
  final encoded = ride.route;
  if (encoded == null || encoded.isEmpty) return null;
  final points = decodeRoute(encoded);
  if (points.isEmpty) return null;
  final start = ride.startedAt.toUtc();
  final span = Duration(seconds: ride.movingSeconds);
  final b = StringBuffer()
    ..writeln('<?xml version="1.0" encoding="UTF-8"?>')
    ..writeln(
      '<gpx version="1.1" creator="FITNS" '
      'xmlns="http://www.topografix.com/GPX/1/1">',
    )
    ..writeln('  <metadata><time>${_iso(start)}</time></metadata>')
    ..writeln('  <trk>')
    ..writeln('    <name>${_xml(rideTitle(ride))}</name>')
    ..writeln('    <type>cycling</type>')
    ..writeln('    <trkseg>');
  for (final (i, p) in points.indexed) {
    final at = points.length < 2
        ? start
        : start.add(span * (i / (points.length - 1)));
    b.writeln(
      '      <trkpt lat="${p.lat.toStringAsFixed(6)}" '
      'lon="${p.lon.toStringAsFixed(6)}"><time>${_iso(at)}</time></trkpt>',
    );
  }
  b
    ..writeln('    </trkseg>')
    ..writeln('  </trk>')
    ..writeln('</gpx>');
  return b.toString();
}

/// "Ride 30 Dec 2026, 7:05".
String rideTitle(BikeRideRow ride) {
  final t = ride.startedAt;
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  return 'Ride ${t.day} ${months[t.month - 1]} ${t.year}, '
      '${t.hour}:${t.minute.toString().padLeft(2, '0')}';
}

/// A file name for it: `fitns-ride-2026-12-30-0705.gpx`.
String rideGpxName(BikeRideRow ride) {
  final t = ride.startedAt;
  String two(int n) => n.toString().padLeft(2, '0');
  return 'fitns-ride-${t.year}-${two(t.month)}-${two(t.day)}-'
      '${two(t.hour)}${two(t.minute)}.gpx';
}

String _iso(DateTime t) => '${t.toUtc().toIso8601String().split('.').first}Z';

String _xml(String s) => s
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;');
