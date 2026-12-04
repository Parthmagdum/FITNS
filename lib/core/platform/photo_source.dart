import 'package:flutter/services.dart';

/// Android's own camera app and photo picker, through `MainActivity` — no
/// camera or storage permission. Either way the chosen image is copied into
/// FITNS's private storage, and its path comes back. Channel name must match
/// `MainActivity.kt`.
class PhotoSource {
  const PhotoSource();

  static const _channel = MethodChannel('fitns/photos');

  /// Whether a camera can be offered: needs Android 10+ (older versions
  /// would need a storage permission for the hand-off) and a camera app.
  Future<bool> canTakePhoto() async {
    try {
      return await _channel.invokeMethod<bool>('canTake') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// The saved photo, or null if the user backed out.
  Future<PickedPhoto?> take() => _call('take');

  /// The saved photo, or null if the user backed out. Keeps the date it was
  /// taken, when the image says.
  Future<PickedPhoto?> pick() => _call('pick');

  Future<PickedPhoto?> _call(String method) async {
    try {
      final result = await _channel.invokeMethod<Object?>(method);
      return switch (result) {
        final String path => (path: path, takenAt: null),
        {'path': final String path, 'takenAt': final Object? at} => (
          path: path,
          takenAt: at is num
              ? DateTime.fromMillisecondsSinceEpoch(at.toInt())
              : null,
        ),
        _ => null,
      };
    } on MissingPluginException {
      return null;
    }
  }
}

/// A photo saved into FITNS's storage, and when it was taken if known.
typedef PickedPhoto = ({String path, DateTime? takenAt});
