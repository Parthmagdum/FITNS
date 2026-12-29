/// Walks and rides recorded with GPS in ExoMaps, as CONECTR hands them over:
/// reading the file, and how fast it went in which area. FITNS itself never
/// asks for the location. Pure logic.
library;

import 'dart:convert';
import 'dart:math' as math;

import '../../data/database.dart' show TripRow;
import '../../data/tables.dart' show ActivityKind;

/// A point on the way. Speed and time are null for a trip recorded before
/// ExoMaps kept them.
typedef TripPoint = ({double lat, double lon, double? kmh, int? second});

typedef TripPlace = ({String name, double lat, double lon});

/// The trips on foot or by bike in ExoMaps' `exomaps-trips` file; anything
/// by car or motorbike is left out — it's no exercise. Broken entries are
/// skipped, and an unreadable file is just empty.
List<TripRow> parseTrips(String text) {
  final Object? root;
  try {
    root = jsonDecode(text);
  } on FormatException {
    return const [];
  }
  if (root is! Map || root['format'] != 'exomaps-trips') return const [];
  final list = root['trips'];
  if (list is! List) return const [];
  return [for (final t in list) ?_trip(t)];
}

TripRow? _trip(Object? json) {
  if (json is! Map) return null;
  final id = json['id'], start = json['start'], end = json['end'];
  if (id is! String || id.isEmpty || start is! int || end is! int) return null;
  if (end <= start) return null;
  final distance = json['distance_m'], moving = json['moving_s'];
  final top = json['top_kmh'];
  if (distance is! num || moving is! num || distance <= 0) return null;
  final average = moving <= 0 ? 0 : distance / moving * 3.6;
  final kind = switch (json['mode']) {
    'Walk' => average >= 7.5 ? ActivityKind.running : ActivityKind.walking,
    'Cycle' => ActivityKind.cycling,
    _ => null,
  };
  if (kind == null) return null;
  return TripRow(
    id: id,
    startedAt: DateTime.fromMillisecondsSinceEpoch(start),
    endedAt: DateTime.fromMillisecondsSinceEpoch(end),
    kind: kind,
    distanceMeters: distance.round(),
    movingSeconds: moving.round(),
    topSpeed: ((top is num ? top : 0) * 10).round(),
    track: jsonEncode([
      for (final p in json['track'] is List ? json['track'] as List : const [])
        if (_point(p) case final q?) _raw(q),
    ]),
    places: jsonEncode([
      for (final p
          in json['places'] is List ? json['places'] as List : const [])
        if (_place(p) case final q?)
          {'name': q.name, 'lat': q.lat, 'lon': q.lon},
    ]),
  );
}

List<num> _raw(TripPoint p) => [
  p.lat,
  p.lon,
  if (p.kmh != null && p.second != null) ...[p.kmh!, p.second!],
];

TripPoint? _point(Object? p) {
  if (p is! List || p.length < 2 || p[0] is! num || p[1] is! num) return null;
  final lat = (p[0] as num).toDouble(), lon = (p[1] as num).toDouble();
  if (lat.abs() > 90 || lon.abs() > 180) return null;
  final timed = p.length >= 4 && p[2] is num && p[3] is num;
  return (
    lat: lat,
    lon: lon,
    kmh: timed ? (p[2] as num).toDouble() : null,
    second: timed ? (p[3] as num).toInt() : null,
  );
}

TripPlace? _place(Object? p) {
  if (p is! Map) return null;
  final name = p['name'], lat = p['lat'], lon = p['lon'];
  if (name is! String || name.trim().isEmpty || lat is! num || lon is! num) {
    return null;
  }
  return (name: name.trim(), lat: lat.toDouble(), lon: lon.toDouble());
}

List<TripPoint> pointsOf(TripRow trip) => _list(trip.track, _point);
List<TripPlace> placesOf(TripRow trip) => _list(trip.places, _place);

List<T> _list<T>(String json, T? Function(Object?) read) {
  try {
    final list = jsonDecode(json);
    return [
      if (list is List)
        for (final e in list) ?read(e),
    ];
  } on FormatException {
    return [];
  }
}

// ── How it went, area by area ───────────────────────────────────────────────

/// One stretch of the way: near one of the user's places, or a kilometre.
typedef TripArea = ({
  String name,
  double meters,

  /// Null when the trip carries no speeds.
  double? averageKmh,
  double? topKmh,

  /// Which points it covers, for drawing it.
  int from,
  int to,
});

/// This close to a saved place, the area takes its name.
const _nearPlace = 350.0;

double metersBetween(double lat1, double lon1, double lat2, double lon2) {
  const metersPerDegree = 111320.0;
  final x =
      (lon2 - lon1) *
      metersPerDegree *
      math.cos((lat1 + lat2) / 2 * math.pi / 180);
  final y = (lat2 - lat1) * metersPerDegree;
  return math.sqrt(x * x + y * y);
}

/// The way cut into areas, in order, each with its own speed. Stretches by
/// one of [places] are named after it, the rest by kilometre.
List<TripArea> tripAreas(List<TripPoint> points, List<TripPlace> places) {
  if (points.length < 2) return const [];
  String? near(TripPoint p) {
    String? name;
    var best = _nearPlace;
    for (final place in places) {
      final d = metersBetween(p.lat, p.lon, place.lat, place.lon);
      if (d < best) {
        best = d;
        name = place.name;
      }
    }
    return name;
  }

  final areas = <TripArea>[];
  var start = 0;
  var total = 0.0, meters = 0.0;
  String label(int i) => near(points[i]) ?? 'Kilometre ${total ~/ 1000 + 1}';
  var name = label(0);

  void close(int end) {
    if (end <= start) return;
    double? average, top;
    final a = points[start].second, b = points[end].second;
    final speeds = [
      for (var i = start + (start == 0 ? 0 : 1); i <= end; i++) ?points[i].kmh,
    ];
    if (speeds.isNotEmpty) top = speeds.reduce(math.max);
    if (a != null && b != null && b > a) {
      average = meters / (b - a) * 3.6;
      // GPS speed can read a shade under what the distance says.
      if (top != null && top < average) top = average;
    }
    areas.add((
      name: name,
      meters: meters,
      averageKmh: average,
      topKmh: top,
      from: start,
      to: end,
    ));
  }

  for (var i = 1; i < points.length; i++) {
    final step = metersBetween(
      points[i - 1].lat,
      points[i - 1].lon,
      points[i].lat,
      points[i].lon,
    );
    total += step;
    meters += step;
    final here = label(i);
    // A sliver between two areas joins the one it's in.
    if (here == name || meters < 120) continue;
    close(i);
    start = i;
    meters = 0;
    name = here;
  }
  close(points.length - 1);
  return areas;
}
