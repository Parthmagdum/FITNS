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

/// What the guided camera gave back.
sealed class PoseShot {
  const PoseShot();
}

/// A photo, saved into FITNS's storage.
class PoseTaken extends PoseShot {
  const PoseTaken(this.path);
  final String path;
}

/// "Skip" was tapped: on to the next pose.
class PoseSkipped extends PoseShot {
  const PoseSkipped();
}

/// Backed out: the session ends.
class PoseCancelled extends PoseShot {
  const PoseCancelled();
}

/// What a transformation video shows: each photo with three lines over it,
/// a title card first and one at the end.
typedef VideoSpec = ({
  List<({String path, String top, String middle, String bottom})> frames,
  String title,
  String subtitle,
  String endTitle,
  String endSubtitle,
  double secondsEach,
});

/// The camera made for progress photos, the transformation video, and
/// sharing what they make (`PoseCameraActivity.kt`, `TransformationVideo.kt`).
class PhotoStudio {
  const PhotoStudio();

  static const _channel = MethodChannel('fitns/photos');

  Future<bool> hasCamera() async {
    try {
      return await _channel.invokeMethod<bool>('hasCamera') ?? false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }

  /// The camera for [pose], with [ghost] (the last photo of it) faintly
  /// over the picture to line up with. [step] says "1 of 3".
  Future<PoseShot> shoot({
    required String pose,
    String? ghost,
    String? step,
  }) async {
    try {
      final result = await _channel.invokeMethod<Object?>('poseCamera', {
        'pose': pose,
        'ghost': ghost,
        'step': step,
      });
      return switch (result) {
        'skip' => const PoseSkipped(),
        {'path': final String path} => PoseTaken(path),
        _ => const PoseCancelled(),
      };
    } on MissingPluginException {
      return const PoseCancelled();
    }
  }

  /// Makes the video and saves it to Movies/FITNS; its link, or null if it
  /// failed. [onProgress] hears 0–1 as it goes.
  Future<String?> makeVideo(
    VideoSpec spec, {
    void Function(double done)? onProgress,
  }) async {
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'videoProgress' && call.arguments is num) {
        onProgress?.call((call.arguments as num).toDouble());
      }
    });
    try {
      return await _channel.invokeMethod<String>('makeVideo', {
        'frames': [
          for (final f in spec.frames)
            {
              'path': f.path,
              'top': f.top,
              'middle': f.middle,
              'bottom': f.bottom,
            },
        ],
        'title': spec.title,
        'subtitle': spec.subtitle,
        'endTitle': spec.endTitle,
        'endSubtitle': spec.endSubtitle,
        'secondsEach': spec.secondsEach,
      });
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    } finally {
      _channel.setMethodCallHandler(null);
    }
  }

  /// A PNG into Pictures/FITNS; its link.
  Future<String?> saveImage(Uint8List png) async {
    try {
      return await _channel.invokeMethod<String>('saveImage', {'bytes': png});
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  Future<bool> share(String link, String mime) => _bool('share', link, mime);

  Future<bool> open(String link, String mime) => _bool('open', link, mime);

  Future<bool> _bool(String method, String link, String mime) async {
    try {
      return await _channel.invokeMethod<bool>(method, {
            'uri': link,
            'mime': mime,
          }) ??
          false;
    } on MissingPluginException {
      return false;
    } on PlatformException {
      return false;
    }
  }
}

/// A photo saved into FITNS's storage, and when it was taken if known.
typedef PickedPhoto = ({String path, DateTime? takenAt});
