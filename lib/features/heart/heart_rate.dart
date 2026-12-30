import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/platform/heart_rate.dart';
import '../../core/theme/app_theme.dart';
import '../../data/database.dart';
import '../../data/providers.dart';

final heartBridgeProvider = Provider<HeartRateBridge>(
  (ref) => const HeartRateBridge(),
);

/// The strap: what it reads now, and what a scan has found.
typedef HeartView = ({HeartState state, List<FoundStrap> found, bool scanning});

class HeartRateController extends StateNotifier<HeartView> {
  HeartRateController(this._bridge, this._db)
    : super((
        state: (bpm: null, connected: false, name: null),
        found: const [],
        scanning: false,
      )) {
    _bridge.listen(
      onState: (s) {
        if (!mounted) return;
        state = (state: s, found: state.found, scanning: state.scanning);
      },
      onFound: (f) {
        if (!mounted || state.found.any((x) => x.address == f.address)) return;
        state = (
          state: state.state,
          found: [...state.found, f]..sort((a, b) => b.rssi.compareTo(a.rssi)),
          scanning: state.scanning,
        );
      },
    );
    _start();
  }

  final HeartRateBridge _bridge;
  final AppDatabase _db;

  Future<void> _start() async {
    await _bridge.connectSaved();
    final s = await _bridge.state();
    if (mounted) state = (state: s, found: state.found, scanning: false);
  }

  /// Asks for Bluetooth if needed, then looks for straps for 15 s. False
  /// when it can't.
  Future<bool> scan() async {
    if (!await _bridge.request()) return false;
    if (!await _bridge.enabled()) return false;
    state = (state: state.state, found: const [], scanning: true);
    final ok = await _bridge.scan();
    Future<void>.delayed(const Duration(seconds: 15), () {
      if (mounted) {
        state = (state: state.state, found: state.found, scanning: false);
      }
    });
    if (!ok && mounted) {
      state = (state: state.state, found: state.found, scanning: false);
    }
    return ok;
  }

  Future<void> connect(FoundStrap strap) async {
    await _bridge.stopScan();
    await _bridge.connect(strap.address, strap.name);
    await _db.updateSettings(
      SettingsCompanion(
        heartRateDevice: Value(strap.address),
        heartRateName: Value(strap.name),
      ),
    );
    state = (
      state: (bpm: null, connected: false, name: strap.name),
      found: state.found,
      scanning: false,
    );
  }

  Future<void> forget() async {
    await _bridge.forget();
    await _db.updateSettings(
      const SettingsCompanion(
        heartRateDevice: Value(null),
        heartRateName: Value(null),
      ),
    );
    state = (
      state: (bpm: null, connected: false, name: null),
      found: const [],
      scanning: false,
    );
  }
}

final heartRateProvider = StateNotifierProvider<HeartRateController, HeartView>(
  (ref) => HeartRateController(
    ref.watch(heartBridgeProvider),
    ref.watch(dbProvider),
  ),
);

/// Saves the strap's average and peak over [workout] onto it, if it read
/// enough. Called when the workout is finished.
Future<void> saveWorkoutHeart(
  AppDatabase db,
  HeartRateBridge bridge,
  WorkoutRow workout,
) async {
  final s = await bridge.summary(
    workout.startedAt,
    workout.endedAt ?? DateTime.now(),
  );
  if (s == null) return;
  await (db.update(db.workouts)..where((w) => w.id.equals(workout.id))).write(
    WorkoutsCompanion(avgHeartRate: Value(s.avg), maxHeartRate: Value(s.max)),
  );
}

/// The live heart rate, small, for a workout's bar; nothing without a strap.
class HeartRateChip extends ConsumerWidget {
  const HeartRateChip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(heartRateProvider.select((h) => h.state));
    if (!s.connected) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      key: const Key('heart-chip'),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.favorite, color: Color(0xFFE11D48), size: 18),
          const SizedBox(width: 3),
          Text(
            s.bpm == null ? '—' : '${s.bpm}',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

/// Pair a heart-rate strap: scan, tap one, see it read.
class HeartRateScreen extends ConsumerWidget {
  const HeartRateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final view = ref.watch(heartRateProvider);
    final player = ref.read(heartRateProvider.notifier);
    final s = view.state;
    final small = theme.textTheme.bodySmall?.copyWith(color: theme.muted);
    return Scaffold(
      appBar: AppBar(title: const Text('Heart-rate strap')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (s.name != null)
            Card(
              child: ListTile(
                leading: Icon(
                  Icons.favorite,
                  color: s.connected ? const Color(0xFFE11D48) : theme.muted,
                ),
                title: Text(s.name!),
                subtitle: Text(
                  s.connected
                      ? (s.bpm == null ? 'Connected' : '${s.bpm} bpm now')
                      : 'Connects by itself when it\'s on and near',
                ),
                trailing: TextButton(
                  key: const Key('heart-forget'),
                  onPressed: player.forget,
                  child: const Text('Forget'),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            'Any chest strap or watch that shares heart rate over Bluetooth '
            '(Polar, Garmin, Wahoo, Decathlon, Coospo…). Wear it, wet the '
            'pads, then look for it. Workouts and rides then keep their '
            'average and peak.',
            style: small,
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            key: const Key('heart-scan'),
            onPressed: view.scanning
                ? null
                : () async {
                    final messenger = ScaffoldMessenger.of(context);
                    if (!await player.scan()) {
                      messenger.showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Turn on Bluetooth and allow nearby devices',
                          ),
                        ),
                      );
                    }
                  },
            icon: view.scanning
                ? const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.bluetooth_searching),
            label: Text(view.scanning ? 'Looking…' : 'Look for straps'),
          ),
          for (final f in view.found)
            ListTile(
              key: ValueKey('strap-${f.address}'),
              leading: const Icon(Icons.monitor_heart_outlined),
              title: Text(f.name),
              subtitle: Text(
                f.rssi > -70 ? 'Close by' : 'Further away',
                style: small,
              ),
              onTap: () => player.connect(f),
            ),
          const SizedBox(height: 24),
          Text(
            'Smart scales aren\'t supported: almost every brand uses its own '
            'private connection instead of the standard one, so FITNS can\'t '
            'read them offline. Type your weight in Body instead.',
            style: small,
          ),
        ],
      ),
    );
  }
}
