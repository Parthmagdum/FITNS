import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/conectr/conectr.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../coach/coach_data.dart';
import '../coach/waiting_cards.dart' show restorePending;
import 'settings_sections.dart' show SettingsSubpage;

/// Settings → CONECTR: what FITNS may hand to CONECTR, ExoSynk's online
/// companion app, and take from it. FITNS itself has no internet access, so
/// this page is the only way anything leaves the phone, and each switch
/// starts off.
class ConectrSettingsScreen extends ConsumerStatefulWidget {
  const ConectrSettingsScreen({super.key});

  @override
  ConsumerState<ConectrSettingsScreen> createState() =>
      _ConectrSettingsScreenState();
}

class _ConectrSettingsScreenState extends ConsumerState<ConectrSettingsScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Back from installing or updating CONECTR.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(conectrStatusProvider);
    }
  }

  void _say(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _save(SettingsCompanion change) =>
      ref.read(dbProvider).updateSettings(change);

  Future<void> _setAi(bool on) async {
    final waiting = ref.read(aiSuggestionsProvider.notifier);
    if (on) {
      await _save(const SettingsCompanion(conectrAi: Value(true)));
      return waiting.sync();
    }
    final told = await ref.read(conectrSyncProvider).stopAi();
    await _save(const SettingsCompanion(conectrAi: Value(false)));
    await waiting.sync();
    if (!told &&
        await ref.read(conectrProvider).status() == ConectrStatus.ok &&
        mounted) {
      _say(
        'Sharing is off, but CONECTR didn\'t answer. Open it to delete what '
        'it still has.',
      );
    }
  }

  Future<void> _setBackup(bool on) async {
    await _save(SettingsCompanion(conectrBackup: Value(on)));
    if (!on) return;
    final saved = await ref
        .read(conectrSyncProvider)
        .backup(ref.read(backupServiceProvider));
    if (!mounted || saved == null) return;
    if (saved) {
      _say('Backup saved for CONECTR');
      return;
    }
    // Android 9 and older have no Downloads folder an app can write to
    // without a permission FITNS doesn't ask for.
    await _save(const SettingsCompanion(conectrBackup: Value(false)));
    if (mounted) _say('This needs Android 10 or newer.');
  }

  Future<void> _setTrips(bool on) async {
    await _save(SettingsCompanion(conectrTrips: Value(on)));
    if (!on) return;
    final came = await bringTrips(
      ref.read(dbProvider),
      ref.read(conectrSyncProvider),
      now: ref.read(clockProvider)(),
    );
    if (!mounted) return;
    _say(
      came == 0
          ? 'On. Nothing new in ExoMaps yet.'
          : came == 1
          ? 'One trip brought over'
          : '$came trips brought over',
    );
  }

  Future<void> _deleteTrips() async {
    final sure = await confirm(
      context,
      title: 'Delete these trips?',
      message:
          'Where you went and how fast is removed from FITNS, and no more '
          'trips come over until you switch it on again. The walks and rides '
          'stay in your log, without the way. ExoMaps keeps its own.',
      action: 'Delete',
      destructive: true,
    );
    if (!sure) return;
    // Left on, they'd all be back the next time FITNS opens.
    await _save(const SettingsCompanion(conectrTrips: Value(false)));
    await ref.read(dbProvider).deleteTrips();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = ref.watch(settingsProvider).valueOrNull;
    if (settings == null) return const Scaffold();
    final status = ref.watch(conectrStatusProvider).valueOrNull;
    final backup = ref.watch(pendingBackupProvider);
    final trips = ref.watch(tripsProvider).valueOrNull ?? const [];
    final conectr = ref.read(conectrProvider);
    return SettingsSubpage(
      title: 'CONECTR',
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
          child: Text(
            'FITNS has no internet access. CONECTR, ExoSynk\'s companion '
            'app, goes online for it, and only with what you switch on here.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.muted),
          ),
        ),
        Card(
          child: ListTile(
            key: const Key('conectr-status'),
            leading: Icon(
              status == ConectrStatus.ok
                  ? Icons.check_circle_outline_rounded
                  : Icons.download_rounded,
            ),
            title: Text(switch (status) {
              null => 'Looking for CONECTR…',
              ConectrStatus.ok => 'CONECTR is installed',
              ConectrStatus.outdated => 'CONECTR needs an update',
              ConectrStatus.notInstalled => 'CONECTR isn\'t installed',
            }),
            subtitle: switch (status) {
              null || ConectrStatus.ok => null,
              ConectrStatus.outdated => const Text(
                'This version doesn\'t know FITNS yet.',
              ),
              ConectrStatus.notInstalled => const Text(
                'Get it first, then switch things on below.',
              ),
            },
            trailing: status == null
                ? null
                : TextButton(
                    onPressed: conectr.open,
                    child: Text(switch (status) {
                      ConectrStatus.ok => 'Open',
                      ConectrStatus.outdated => 'Update',
                      ConectrStatus.notInstalled => 'Get it',
                    }),
                  ),
          ),
        ),
        const SectionLabel('AI apps'),
        Card(
          child: SwitchListTile(
            key: const Key('conectr-ai'),
            secondary: const Icon(Icons.auto_awesome_outlined),
            title: const Text('AI suggestions'),
            subtitle: const Text(
              'Claude, ChatGPT or Gemini can suggest things to log.',
            ),
            value: settings.conectrAi,
            onChanged: _setAi,
          ),
        ),
        const _Note(
          'Once connected to CONECTR, they can read your goals and the last '
          'weeks of food, water, workouts, steps, sleep and weight. Nothing '
          'is logged until you say yes. Photos, period dates and where you '
          'went are never shared with them.',
        ),
        const SectionLabel('Backups'),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                key: const Key('conectr-backup'),
                secondary: const Icon(Icons.cloud_upload_outlined),
                title: const Text('Back up online'),
                subtitle: const Text(
                  'A fresh backup each time you leave FITNS.',
                ),
                value: settings.conectrBackup,
                onChanged: _setBackup,
              ),
              if (backup != null)
                ListTile(
                  key: const Key('conectr-restore'),
                  leading: const Icon(Icons.settings_backup_restore),
                  title: Text('Restore from ${backup.device}'),
                  subtitle: const Text('CONECTR has a newer backup.'),
                  onTap: () => restorePending(context, ref, backup),
                ),
            ],
          ),
        ),
        const _Note(
          'Saved to Download/BACKUP FITNS, where CONECTR picks it up and '
          'uploads it. It holds everything in FITNS except your photos, so '
          'routes and period dates too.',
        ),
        const SectionLabel('ExoMaps'),
        Card(
          child: Column(
            children: [
              SwitchListTile(
                key: const Key('conectr-trips'),
                secondary: const Icon(Icons.route_outlined),
                title: const Text('Routes from ExoMaps'),
                subtitle: const Text(
                  'Walks and rides you record there log themselves here, '
                  'with how fast you went in each area.',
                ),
                value: settings.conectrTrips,
                onChanged: _setTrips,
              ),
              if (trips.isNotEmpty) ...[
                ListTile(
                  leading: const Icon(Icons.map_outlined),
                  title: const Text('See where you went'),
                  subtitle: Text(
                    trips.length == 1 ? 'One trip' : '${trips.length} trips',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/trips'),
                ),
                ListTile(
                  leading: Icon(
                    Icons.delete_outline,
                    color: theme.colorScheme.error,
                  ),
                  title: Text(
                    'Delete these trips from FITNS',
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                  onTap: _deleteTrips,
                ),
              ],
            ],
          ),
        ),
        const _Note(
          'ExoMaps records the way with GPS. FITNS only reads it: the routes '
          'stay on this phone, and in your backups.',
        ),
      ],
    );
  }
}

/// The small print under a card.
class _Note extends StatelessWidget {
  const _Note(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 10, 4, 0),
      child: Text(
        text,
        style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
      ),
    );
  }
}
