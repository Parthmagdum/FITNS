import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/export/csv_export.dart';
import '../../core/widgets/app_page.dart';
import '../../data/backup.dart';
import '../../data/providers.dart';
import '../coach/coach_data.dart';
import '../steps/steps_card.dart';
import '../workouts/rest_timer.dart';

void _say(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Saves everything to a file the user places — Downloads, Drive, anywhere.
Future<void> exportBackup(BuildContext context, WidgetRef ref) async {
  final now = DateTime.now();
  final json = await ref.read(backupServiceProvider).export(now: now);
  try {
    final saved = await ref
        .read(documentFilesProvider)
        .saveText(name: BackupService.fileName(now), content: json);
    if (saved && context.mounted) _say(context, 'Backup saved');
  } on PlatformException catch (e) {
    if (context.mounted) {
      _say(context, "Couldn't save the backup: ${e.message}");
    }
  }
}

/// Picks a backup, shows what's in it, and only then replaces everything.
Future<void> restoreBackup(BuildContext context, WidgetRef ref) async {
  final String? text;
  try {
    text = await ref.read(documentFilesProvider).openText();
  } on PlatformException catch (e) {
    if (context.mounted) _say(context, "Couldn't read that file: ${e.message}");
    return;
  }
  if (text == null || !context.mounted) return;
  await restoreFromText(context, ref, text);
}

/// Shows what's in the backup [text] and, on a yes, replaces everything with
/// it. True if it was restored.
Future<bool> restoreFromText(
  BuildContext context,
  WidgetRef ref,
  String text,
) async {
  final service = ref.read(backupServiceProvider);
  final BackupPreview backup;
  try {
    backup = service.parse(text);
  } on BackupException catch (e) {
    _say(context, e.message);
    return false;
  }

  final ok = await confirm(
    context,
    title: 'Restore this backup?',
    message:
        'Made ${DateFormat('d MMM yyyy, h:mm a').format(backup.exportedAt)}: '
        '${backup.workouts} workouts, ${backup.routines} routines, '
        '${backup.bodyEntries} body entries, ${backup.foodLogs} foods '
        'logged, ${backup.stepDays} days of steps.\n\nEverything in FITNS now — including a workout in '
        'progress — is replaced by it.',
    action: 'Restore',
    destructive: true,
  );
  if (!ok || !context.mounted) return false;

  try {
    await service.restore(backup);
  } on BackupException catch (e) {
    if (context.mounted) _say(context, e.message);
    return false;
  }
  ref.read(restTimerProvider.notifier).stop();
  // The backup brings its own all-day-steps setting.
  await syncStepTracking(ref);
  if (context.mounted) _say(context, 'Backup restored');
  return true;
}

/// Erases everything after two confirmations — the second names what's
/// lost — leaving FITNS as it was on install.
Future<void> deleteAllData(BuildContext context, WidgetRef ref) async {
  final sure = await confirm(
    context,
    title: 'Delete all data?',
    message:
        'Every workout, routine, body entry, photo, food and water log, '
        'sleep log, step count and setting is erased from this phone. '
        'Back up first if you might want any of it.',
    action: 'Continue',
    destructive: true,
  );
  if (!sure || !context.mounted) return;
  final really = await confirm(
    context,
    title: "This can't be undone",
    message: 'FITNS will start over as if just installed.',
    action: 'Delete everything',
    destructive: true,
  );
  if (!really || !context.mounted) return;

  ref.read(restTimerProvider.notifier).stop();
  final db = ref.read(dbProvider);
  final waiting = ref.read(aiSuggestionsProvider.notifier);
  final pending = ref.read(pendingBackupProvider.notifier);
  // The summary for AI apps is with CONECTR, and online: that goes too.
  if ((await db.getSettings()).conectrAi) {
    await ref.read(conectrSyncProvider).stopAi();
  }
  final photos = await db.deleteAllData();
  // Off now, like every setting: what CONECTR brought isn't shown either.
  await waiting.reload();
  pending.state = null;
  for (final path in photos) {
    try {
      await File(path).delete();
    } on FileSystemException {
      // Already gone.
    }
  }
  // Settings are back to their defaults, all-day steps included.
  await syncStepTracking(ref);
  if (context.mounted) _say(context, 'All data deleted');
}

/// Pick a table; it's saved as a CSV wherever the user chooses.
Future<void> showCsvExport(BuildContext context, WidgetRef ref) =>
    showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheet) => SafeArea(
        child: Material(
          type: MaterialType.transparency,
          child: ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 4),
                child: Text(
                  'Export as spreadsheet',
                  style: Theme.of(sheet).textTheme.titleLarge,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
                child: Text(
                  'One CSV file each. Opens in Excel, Google Sheets or any '
                  'spreadsheet app. Not a backup: use Back up for that.',
                  style: Theme.of(sheet).textTheme.bodySmall,
                ),
              ),
              for (final t in CsvTable.values)
                ListTile(
                  key: Key('csv-${t.name}'),
                  leading: const Icon(Icons.description_outlined),
                  title: Text(t.label),
                  subtitle: Text(t.detail),
                  onTap: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    Navigator.pop(sheet);
                    final csv = await exportCsv(ref.read(dbProvider), t);
                    try {
                      final saved = await ref
                          .read(documentFilesProvider)
                          .saveText(
                            name: t.fileName(DateTime.now()),
                            content: csv,
                            mime: 'text/csv',
                          );
                      if (saved) {
                        messenger.showSnackBar(
                          SnackBar(content: Text('${t.label} saved')),
                        );
                      }
                    } on PlatformException {
                      messenger.showSnackBar(
                        const SnackBar(content: Text("Couldn't save the file")),
                      );
                    }
                  },
                ),
            ],
          ),
        ),
      ),
    );
