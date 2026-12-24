import 'package:flutter/services.dart';

/// Whether CONECTR is on this phone and knows FITNS.
enum ConectrStatus { ok, notInstalled, outdated }

/// A backup CONECTR brought over from the cloud, waiting to be restored.
typedef PendingBackup = ({String sha, String device, String json});

/// FITNS's way to CONECTR, ExoSynk's online companion app. FITNS has no
/// internet access; it only talks to CONECTR's content provider, app to app
/// on this phone, and `ConectrBridge.kt` checks it really is CONECTR's
/// before handing it anything. Channel names must match that file.
///
/// Every call is quiet when CONECTR isn't there: null, or false.
class Conectr {
  const Conectr();

  static const _channel = MethodChannel('fitns/conectr');

  /// Calls [onChanged] when CONECTR has new suggestions.
  void listen(void Function() onChanged) =>
      _channel.setMethodCallHandler((call) async {
        if (call.method == 'changed') onChanged();
      });

  Future<ConectrStatus> status() async =>
      switch (await _invoke<String>('status')) {
        'ok' => ConectrStatus.ok,
        'outdated' => ConectrStatus.outdated,
        _ => ConectrStatus.notInstalled,
      };

  /// Opens CONECTR, or its download page.
  Future<void> open() => _invoke<void>('open');

  /// Hands over the summary for AI apps. Null stops sharing, and CONECTR
  /// deletes its copies.
  Future<bool> sendSnapshot(String? json) async =>
      await _invoke<bool>('aiSnapshot', json) ?? false;

  Future<String?> requests() => _invoke<String>('aiRequests');

  /// Asks CONECTR to look for new suggestions now.
  Future<void> syncAi() => _invoke<bool>('aiSync');

  /// Tells the AI app what came of its suggestion: `applied`, `rejected` or
  /// `failed`.
  Future<bool> answer(String id, String status, {String? result}) async =>
      await _invoke<bool>('aiAnswer', {
        'id': id,
        'status': status,
        'result': ?result,
      }) ??
      false;

  /// The suggestion whose Accept was tapped on CONECTR's notification, once
  /// CONECTR has confirmed that it was. Read once.
  Future<String?> takeAccepted() => _invoke<String>('takeAccepted');

  /// ExoMaps' walks and rides, as an `exomaps-trips` file.
  Future<String?> trips() => _invoke<String>('trips');

  /// Writes the day's backup into Download/BACKUP FITNS, where CONECTR
  /// finds it. False on Android 9 and older, which have no such folder
  /// without a storage permission.
  Future<bool> writeBackup(String name, String json) async =>
      await _invoke<bool>('writeBackup', {'name': name, 'json': json}) ?? false;

  Future<PendingBackup?> pendingBackup() async {
    final m = await _invoke<Map<Object?, Object?>>('pendingBackup');
    final sha = m?['sha'], device = m?['device'], json = m?['json'];
    if (sha is! String || json is! String) return null;
    return (
      sha: sha,
      device: device is String && device.isNotEmpty ? device : 'another phone',
      json: json,
    );
  }

  /// Tells CONECTR its backup was restored, so uploads from here go on.
  Future<void> confirmImport(String sha) => _invoke<bool>('confirmImport', sha);

  Future<T?> _invoke<T>(String method, [Object? arg]) async {
    try {
      return await _channel.invokeMethod<T>(method, arg);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}

/// CONECTR's name for a day's backup: `241226FITNSBACKUP.json`.
String conectrBackupName(DateTime day) {
  String two(int n) => (n % 100).toString().padLeft(2, '0');
  return '${two(day.day)}${two(day.month)}${two(day.year)}FITNSBACKUP.json';
}
