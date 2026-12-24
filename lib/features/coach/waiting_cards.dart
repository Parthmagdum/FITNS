import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/conectr/conectr.dart';
import '../../core/conectr/fitns_ai.dart';
import '../../core/cycling/ride_math.dart' show formatRideDistance;
import '../../core/dates.dart';
import '../../core/theme/app_theme.dart';
import '../../core/training/notice_workouts.dart';
import '../../core/units.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import '../activities/activity_sheet.dart' show activityIcon, activityKcal;
import '../backup/backup_actions.dart';
import '../food/food_picker_screen.dart' show FoodPicture;
import '../food/nutrition.dart';
import 'coach_data.dart';

/// Everything that wants a yes or a no: what the user's AI apps suggested,
/// workouts FITNS noticed, a backup from another phone. Nothing is logged
/// until it's answered. Empty most of the time, and then it takes no room.
class WaitingCards extends ConsumerWidget {
  const WaitingCards({super.key, this.max, this.padding = EdgeInsets.zero});

  /// The most to show; the rest are a tap away on the Coach tab.
  final int? max;

  /// Around the cards, when there are any.
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final backup = ref.watch(pendingBackupProvider);
    final putOff = ref.watch(backupPutOffProvider);
    final all = <Widget>[
      if (backup != null && backup.sha != putOff)
        BackupCard(backup, key: ValueKey(backup.sha)),
      for (final s in ref.watch(aiSuggestionsProvider))
        SuggestionCard(s, key: ValueKey('ai-${s.id}')),
      for (final d in ref.watch(detectedProvider).valueOrNull ?? const [])
        NoticedCard(d, key: ValueKey('noticed-${d.id}')),
    ];
    if (all.isEmpty) return const SizedBox.shrink();
    final shown = max == null ? all : all.take(max!).toList();
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, card) in shown.indexed) ...[
            if (i > 0) const SizedBox(height: 12),
            card,
          ],
          if (shown.length < all.length)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () => context.go('/coach'),
                child: Text(
                  '${all.length - shown.length} more on Coach',
                  style: TextStyle(color: theme.colorScheme.onSurface),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// One question: what it's about, and two buttons.
class _AskCard extends StatelessWidget {
  const _AskCard({
    required this.lead,
    required this.who,
    required this.title,
    required this.yes,
    required this.onYes,
    this.detail,
    this.no,
    this.onNo,
  });

  final Widget lead;

  /// Who's asking: "Claude suggests".
  final String who;
  final String title;
  final String? detail;
  final String yes;
  final VoidCallback onYes;
  final String? no;
  final VoidCallback? onNo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Shorter than a page's own buttons: these cards sit above the day.
    const short = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(64, 44)),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 12)),
    );
    return SectionCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              lead,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      who,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.muted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (detail != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        detail!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.muted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              if (no != null) ...[
                Expanded(
                  child: OutlinedButton(
                    style: short,
                    onPressed: onNo,
                    child: Text(no!),
                  ),
                ),
                const SizedBox(width: 10),
              ],
              Expanded(
                child: FilledButton(
                  style: short,
                  onPressed: onYes,
                  child: Text(yes),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A round tinted icon, the size of a food's picture.
class _Lead extends StatelessWidget {
  const _Lead(this.icon);

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: theme.accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(icon, color: theme.accent),
    );
  }
}

int _weightGrams(WidgetRef ref) =>
    ref.read(weightHistoryProvider).firstOrNull?.value ?? 70000;

/// [date] in the middle of a sentence: "today", "yesterday", "Mon, 21 Dec".
String _dayWord(DateTime date, DateTime now) {
  final day = relativeDay(date, now: now);
  return day == 'Today' || day == 'Yesterday' ? day.toLowerCase() : day;
}

// ── From an AI app ──────────────────────────────────────────────────────────

/// What an AI app suggested through CONECTR. The card shows what FITNS will
/// really log, not only what the AI said about it.
class SuggestionCard extends ConsumerWidget {
  const SuggestionCard(this.suggestion, {super.key});

  final AiSuggestion suggestion;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercises = ref.watch(exercisesProvider).valueOrNull;
    if (exercises == null) return const SizedBox.shrink();
    final now = ref.watch(clockProvider)();
    final units = ref.watch(unitsProvider);
    final who = '${suggestion.from ?? 'Your AI app'} suggests';
    final at = suggestion.momentFor(now);

    final AiChange change;
    try {
      change = planSuggestion(suggestion, now: at, exercises: exercises);
    } on SuggestionException catch (e) {
      // Nothing FITNS can do with it: say why, and tell the AI app too.
      return _AskCard(
        lead: const _Lead(Icons.help_outline_rounded),
        who: who,
        title: suggestion.summary,
        detail: e.message,
        yes: 'Dismiss',
        onYes: () {
          ref.read(aiSuggestionsProvider.notifier).drop(suggestion.id);
          ref.read(conectrSyncProvider).fail(suggestion, e.message);
        },
      );
    }

    final shown = describeChange(change, units: units, now: now, at: at);
    return _AskCard(
      lead: change is AddFood ? FoodPicture(change.name) : _Lead(shown.icon),
      who: change is AddTip ? '${suggestion.from ?? 'Your AI app'} says' : who,
      title: shown.title,
      detail: shown.detail,
      yes: shown.action,
      onYes: () {
        HapticFeedback.mediumImpact();
        _add(ScaffoldMessenger.of(context), ref, suggestion, change, shown);
      },
      no: change is AddTip ? null : 'No',
      onNo: () {
        ref.read(aiSuggestionsProvider.notifier).drop(suggestion.id);
        ref.read(conectrSyncProvider).reject(suggestion);
      },
    );
  }
}

/// Logs [change] and tells the AI app, with an Undo.
Future<void> _add(
  ScaffoldMessengerState messenger,
  WidgetRef ref,
  AiSuggestion s,
  AiChange change,
  ChangeWords words,
) async {
  final weight = _weightGrams(ref);
  final waiting = ref.read(aiSuggestionsProvider.notifier);
  final undo = await ref
      .read(conectrSyncProvider)
      .accept(
        s,
        change,
        now: s.momentFor(ref.read(clockProvider)()),
        estimateKcal: (kind, minutes) => activityKcal(kind, minutes, weight),
      );
  waiting.drop(s.id);
  if (undo == null || change is AddTip) return;
  showUndo(messenger, 'Added ${words.title}', undo);
}

/// Adds [s] without asking again: its Accept was tapped on CONECTR's
/// notification. A tip stays on Today to be read, and so does one that can't
/// be done, whose card says why.
Future<void> addAccepted(
  BuildContext context,
  WidgetRef ref,
  AiSuggestion s,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final exercises = await ref.read(exercisesProvider.future);
  // FITNS may have only just started; calories depend on the user's weight.
  await ref.read(bodyEntriesProvider.future);
  final now = ref.read(clockProvider)();
  final at = s.momentFor(now);
  final AiChange change;
  try {
    change = planSuggestion(s, now: at, exercises: exercises);
  } on SuggestionException {
    return;
  }
  if (change is AddTip) return;
  final units = ref.read(unitsProvider);
  final words = describeChange(change, units: units, now: now, at: at);
  await _add(messenger, ref, s, change, words);
}

/// A change as its card shows it.
typedef ChangeWords = ({
  IconData icon,
  String title,
  String? detail,
  String action,
});

/// [change] in words: exactly what tapping yes puts in the log. It's logged
/// for [at], which is said when that isn't today.
ChangeWords describeChange(
  AiChange change, {
  required UnitSystem units,
  required DateTime now,
  required DateTime at,
}) => switch (change) {
  AddFood() => (
    icon: Icons.restaurant,
    title: change.serving == null
        ? change.name
        : '${change.name}, ${change.serving}',
    detail: [
      formatKcal(change.kcal),
      '${formatGrams(change.proteinTenths)} protein',
      'in ${change.meal.label.toLowerCase()}',
      if (!isSameDay(change.day, now)) _dayWord(change.day, now),
    ].join(', '),
    action: 'Add to log',
  ),
  AddWater() => (
    icon: Icons.water_drop_outlined,
    title: '${formatVolume(change.ml, units)} of water',
    detail: isSameDay(at, now) ? null : 'For ${_dayWord(at, now)}',
    action: 'Add to log',
  ),
  AddWeight() => (
    icon: Icons.monitor_weight_outlined,
    title: 'Weight ${formatMass(change.grams, units)}',
    detail:
        'As a weigh-in for ${isSameDay(at, now) ? 'now' : _dayWord(at, now)}',
    action: 'Add to log',
  ),
  AddActivity() => (
    icon: activityIcon(change.kind),
    title: '${change.kind.label}, ${change.minutes} min',
    detail: switch ((change.distanceMeters, isSameDay(at, now))) {
      (null, true) => null,
      (null, false) => 'For ${_dayWord(at, now)}',
      (final m?, true) => formatRideDistance(m, units),
      (final m?, false) =>
        '${formatRideDistance(m, units)}, ${_dayWord(at, now)}',
    },
    action: 'Add to log',
  ),
  AddTip() => (
    icon: Icons.lightbulb_outline_rounded,
    title: change.text,
    detail: null,
    action: 'Got it',
  ),
  AddRoutine() => (
    icon: Icons.fitness_center,
    title: 'Routine: ${change.name}',
    detail: [
      '${change.items.length} '
          '${change.items.length == 1 ? 'exercise' : 'exercises'}',
      if (change.missing.isNotEmpty)
        'Left out, not in FITNS: ${change.missing.join(', ')}',
    ].join('\n'),
    action: 'Save routine',
  ),
};

// ── Noticed by FITNS ────────────────────────────────────────────────────────

/// A walk, run or ride nobody logged.
class NoticedCard extends ConsumerWidget {
  const NoticedCard(this.found, {super.key});

  final DetectedWorkoutRow found;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final units = ref.watch(unitsProvider);
    final now = ref.watch(clockProvider)();
    final (title, yes) = switch (found.kind) {
      ActivityKind.running => ('Did you go for a run?', 'Add run'),
      ActivityKind.cycling => ('Did you go for a ride?', 'Add ride'),
      _ => ('Did you go for a walk?', 'Add walk'),
    };
    return _AskCard(
      lead: _Lead(activityIcon(found.kind)),
      who: found.steps == null ? 'From ExoMaps' : 'FITNS noticed',
      title: title,
      detail:
          '${switch ((found.distanceMeters, found.steps)) {
            (final m?, _) => '${formatRideDistance(m, units)} in ${found.minutes} min',
            (_, final s?) => '${NumberFormat('#,##0').format(s)} steps in ${found.minutes} min',
            _ => '${found.minutes} min',
          }}, ${_dayWord(found.startedAt, now)} '
          'at ${DateFormat.jm().format(found.startedAt)}',
      yes: yes,
      onYes: () => _add(context, ref),
      no: 'Not a workout',
      onNo: () {
        final db = ref.read(dbProvider);
        final messenger = ScaffoldMessenger.of(context);
        db.answerDetected(found.id, DetectedStatus.dismissed);
        showUndo(
          messenger,
          'Left out',
          () => db.answerDetected(found.id, DetectedStatus.waiting),
        );
      },
    );
  }

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    HapticFeedback.mediumImpact();
    final messenger = ScaffoldMessenger.of(context);
    final onFoot = found.kind != ActivityKind.cycling;
    final undo = await ref
        .read(dbProvider)
        .logDetected(
          found,
          kcal: noticedKcal(
            found,
            weightGrams: _weightGrams(ref),
            heightMm: ref.read(settingsProvider).valueOrNull?.heightMm,
          ),
          note: onFoot ? 'On top of your steps' : null,
        );
    if (undo != null) {
      showUndo(messenger, '${found.kind.label} added', undo);
    }
  }
}

// ── A backup from another phone ─────────────────────────────────────────────

/// Offers a backup CONECTR brought over. Never restored without asking:
/// it replaces everything here.
class BackupCard extends ConsumerWidget {
  const BackupCard(this.backup, {super.key});

  final PendingBackup backup;

  @override
  Widget build(BuildContext context, WidgetRef ref) => _AskCard(
    lead: const _Lead(Icons.settings_backup_restore),
    who: 'From CONECTR',
    title: 'Your backup from ${backup.device}',
    detail: 'Restoring it replaces everything in FITNS on this phone.',
    yes: 'Look at it',
    onYes: () => restorePending(context, ref, backup),
    no: 'Not now',
    onNo: () => ref.read(backupPutOffProvider.notifier).state = backup.sha,
  );
}

/// Shows what's in [backup] and, on a yes, restores it and tells CONECTR.
Future<void> restorePending(
  BuildContext context,
  WidgetRef ref,
  PendingBackup backup,
) async {
  final pending = ref.read(pendingBackupProvider.notifier);
  final conectr = ref.read(conectrProvider);
  if (await restoreFromText(context, ref, backup.json)) {
    await conectr.confirmImport(backup.sha);
    pending.state = null;
  }
}
