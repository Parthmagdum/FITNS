import 'dart:math' as math;

/// A point on a ride's way, in degrees.
typedef RoutePoint = ({double lat, double lon});

/// `[lat, lon, lat, lon, …]` (as `RideService.kt` hands them over) → points.
/// A trailing odd number is dropped.
List<RoutePoint> pairsOf(List<double> flat) => [
  for (var i = 0; i + 1 < flat.length; i += 2) (lat: flat[i], lon: flat[i + 1]),
];

/// The points as an encoded polyline (the widely used format: 5 decimal
/// places, about a metre) — around 6 characters a point, so a long ride
/// stays a few KB in the database and in backups.
String encodeRoute(List<RoutePoint> points) {
  final out = StringBuffer();
  var lastLat = 0;
  var lastLon = 0;
  void write(int delta) {
    var v = delta < 0 ? ~(delta << 1) : delta << 1;
    while (v >= 0x20) {
      out.writeCharCode((0x20 | (v & 0x1f)) + 63);
      v >>= 5;
    }
    out.writeCharCode(v + 63);
  }

  for (final p in points) {
    final lat = (p.lat * 1e5).round();
    final lon = (p.lon * 1e5).round();
    write(lat - lastLat);
    write(lon - lastLon);
    lastLat = lat;
    lastLon = lon;
  }
  return out.toString();
}

/// The points in an encoded polyline; empty if it's damaged.
List<RoutePoint> decodeRoute(String encoded) {
  final points = <RoutePoint>[];
  var i = 0;
  var lat = 0;
  var lon = 0;
  int? read() {
    var result = 0;
    var shift = 0;
    while (true) {
      if (i >= encoded.length) return null;
      final b = encoded.codeUnitAt(i++) - 63;
      if (b < 0 || shift > 30) return null;
      result |= (b & 0x1f) << shift;
      shift += 5;
      if (b < 0x20) break;
    }
    return (result & 1) != 0 ? ~(result >> 1) : result >> 1;
  }

  while (i < encoded.length) {
    final dLat = read();
    final dLon = read();
    if (dLat == null || dLon == null) return const [];
    lat += dLat;
    lon += dLon;
    points.add((lat: lat / 1e5, lon: lon / 1e5));
  }
  return points;
}

/// A flat drawing of the way: each point as x (east) and y (south) in
/// metres from the route's top-left corner. Good enough at the size of a
/// ride — the earth's curve doesn't show in a few tens of km.
List<({double x, double y})> projectRoute(List<RoutePoint> points) {
  if (points.isEmpty) return const [];
  var minLat = points.first.lat, maxLat = minLat;
  var minLon = points.first.lon, maxLon = minLon;
  for (final p in points) {
    minLat = math.min(minLat, p.lat);
    maxLat = math.max(maxLat, p.lat);
    minLon = math.min(minLon, p.lon);
    maxLon = math.max(maxLon, p.lon);
  }
  const metresPerDegree = 111320.0;
  final midLat = (minLat + maxLat) / 2 * math.pi / 180;
  final xScale = metresPerDegree * math.cos(midLat);
  return [
    for (final p in points)
      (x: (p.lon - minLon) * xScale, y: (maxLat - p.lat) * metresPerDegree),
  ];
}

/// At most [max] points of [points], evenly spread, first and last always
/// kept: a long ride has thousands, more than any screen can show.
List<RoutePoint> thinRoute(List<RoutePoint> points, {int max = 400}) {
  if (points.length <= max) return points;
  final step = (points.length - 1) / (max - 1);
  return [for (var i = 0; i < max; i++) points[(i * step).round()]];
}

final _decoded = <String, List<RoutePoint>>{};

/// [decodeRoute], thinned for drawing and kept for the next build, so a
/// list of rides doesn't decode every route each time it scrolls. The same
/// text gives the same list, so a drawing knows it hasn't changed.
List<RoutePoint> routeForDrawing(String encoded) {
  final hit = _decoded.remove(encoded);
  if (hit != null) return _decoded[encoded] = hit; // most recent last
  if (_decoded.length >= 64) _decoded.remove(_decoded.keys.first);
  return _decoded[encoded] = thinRoute(decodeRoute(encoded));
}
