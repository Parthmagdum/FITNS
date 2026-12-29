import 'package:flutter/services.dart';

/// The Dart end of `Voice.kt`: speaks through the phone's own
/// text-to-speech, so it works offline and in the phone's language voice.
/// Music ducks under it. Channel name must match `MainActivity.kt`. A no-op
/// off Android.
class Voice {
  const Voice();

  static const _channel = MethodChannel('fitns/voice');

  /// Says [text], after anything already being said.
  Future<void> say(String text) =>
      _quietly(() => _channel.invokeMethod('say', text));

  /// Stops talking and drops anything queued.
  Future<void> stop() => _quietly(() => _channel.invokeMethod('stop'));

  /// Tells Android whether cues are on, for the ride tracker, which speaks
  /// each kilometre with FITNS closed.
  Future<void> setEnabled(bool on) =>
      _quietly(() => _channel.invokeMethod('setEnabled', on));

  static Future<void> _quietly(Future<Object?> Function() call) async {
    try {
      await call();
    } on MissingPluginException {
      // Not on Android.
    } on PlatformException {
      // No text-to-speech on this phone: cues are a nicety, not an error.
    }
  }
}
