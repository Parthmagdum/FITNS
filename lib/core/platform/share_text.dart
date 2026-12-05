import 'package:flutter/services.dart';

/// Hands text to another app — the AI food prompt to ChatGPT, Gemini or
/// any app the person picks. Channel name must match `MainActivity.kt`.
class ShareText {
  const ShareText();

  static const _channel = MethodChannel('fitns/share');

  /// Sends [text] to the app with [package], or to one picked from
  /// Android's share sheet when null. False if that app isn't installed,
  /// or off Android.
  Future<bool> send(String text, {String? package}) async {
    try {
      return await _channel.invokeMethod<bool>('send', {
            'text': text,
            'package': package,
          }) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}
