import 'package:flutter/foundation.dart' show FlutterError;
import 'package:flutter/services.dart';

/// What the strap is doing.
typedef HeartState = ({int? bpm, bool connected, String? name});

/// A strap a scan found.
typedef FoundStrap = ({String address, String name, int rssi});

/// Average and peak heart rate over a stretch of time.
typedef HeartSummary = ({int avg, int max});

/// The Dart end of `HeartRate.kt`: a Bluetooth heart-rate strap. Channel
/// name must match `MainActivity.kt`. Off Android every call is a no-op.
class HeartRateBridge {
  const HeartRateBridge();

  static const _channel = MethodChannel('fitns/heart');

  void listen({
    required void Function(HeartState) onState,
    required void Function(FoundStrap) onFound,
  }) => _channel.setMethodCallHandler((call) async {
    final m = call.arguments;
    if (m is! Map) return;
    if (call.method == 'state') onState(readState(m));
    if (call.method == 'found') {
      onFound((
        address: m['address'] as String? ?? '',
        name: m['name'] as String? ?? 'Heart-rate strap',
        rssi: (m['rssi'] as num?)?.toInt() ?? -100,
      ));
    }
  });

  static HeartState readState(Map<Object?, Object?> m) => (
    bpm: (m['bpm'] as num?)?.toInt(),
    connected: m['connected'] == true,
    name: m['name'] as String?,
  );

  Future<T?> _call<T>(String method, [Object? args]) async {
    try {
      return await _channel.invokeMethod<T>(method, args);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    } on FlutterError {
      // No platform at all: a plain Dart test, or booking in the background
      // before Flutter's bindings are up. No strap readings then.
      return null;
    }
  }

  Future<bool> available() async => await _call<bool>('available') ?? false;
  Future<bool> enabled() async => await _call<bool>('enabled') ?? false;
  Future<bool> request() async => await _call<bool>('request') ?? false;
  Future<bool> scan() async => await _call<bool>('scan') ?? false;
  Future<void> stopScan() => _call<void>('stopScan');
  Future<void> connect(String address, String name) =>
      _call<void>('connect', {'address': address, 'name': name});
  Future<void> connectSaved() => _call<void>('connectSaved');
  Future<void> forget() => _call<void>('forget');

  Future<HeartState> state() async {
    final m = await _call<Map<Object?, Object?>>('state');
    return m == null ? (bpm: null, connected: false, name: null) : readState(m);
  }

  /// Average and peak between [from] and [to]; null without enough readings.
  Future<HeartSummary?> summary(DateTime from, DateTime to) async {
    final m = await _call<Map<Object?, Object?>>('summary', {
      'from': from.millisecondsSinceEpoch,
      'to': to.millisecondsSinceEpoch,
    });
    final avg = (m?['avg'] as num?)?.toInt();
    final max = (m?['max'] as num?)?.toInt();
    return avg == null || max == null ? null : (avg: avg, max: max);
  }
}
