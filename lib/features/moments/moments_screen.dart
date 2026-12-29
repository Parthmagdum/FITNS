import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'moments.dart';

/// Every moment kept, as a timeline of photos by month. Tap one to see it
/// whole, with what was done and when.
class MomentsScreen extends ConsumerWidget {
  const MomentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final moments = ref.watch(momentsProvider).valueOrNull;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Moments'),
        actions: [
          IconButton(
            key: const Key('moments-add'),
            tooltip: 'Add a moment',
            icon: const Icon(Icons.add_a_photo_outlined),
            onPressed: () => captureMoment(context, ref, title: ''),
          ),
        ],
      ),
      body: moments == null
          ? const SizedBox.shrink()
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
              children: [
                if (moments.isEmpty)
                  const MomentsEmpty()
                else
                  for (final (label, inMonth) in momentsByMonth(
                    moments,
                    (m) => DateFormat.yMMMM().format(m),
                  )) ...[
                    SectionLabel(
                      label,
                      trailing: Text(
                        '${inMonth.length}',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.muted,
                        ),
                      ),
                    ),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 0.8,
                      children: [
                        for (final m in inMonth) _MomentTile(moment: m),
                      ],
                    ),
                  ],
              ],
            ),
    );
  }
}

class _MomentTile extends StatelessWidget {
  const _MomentTile({required this.moment});

  final MomentRow moment;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(AppLook.of(context).cardRadius),
    child: Material(
      child: InkWell(
        key: Key('moment-${moment.id}'),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => MomentViewer(moment: moment)),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            MomentImage(moment, thumbnailWidth: 220),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0xB3000000)],
                  stops: [0.5, 1],
                ),
              ),
            ),
            Positioned(
              left: 10,
              right: 10,
              bottom: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    moment.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    DateFormat.MMMd().add_jm().format(moment.takenAt),
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// One moment, whole: the photo, what was done and when.
class MomentViewer extends ConsumerWidget {
  const MomentViewer({super.key, required this.moment});

  final MomentRow moment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            key: const Key('moment-delete'),
            tooltip: 'Delete moment',
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final ok = await confirm(
                context,
                title: 'Delete this moment?',
                message: 'Its photo is removed from FITNS and this phone.',
                action: 'Delete',
                destructive: true,
              );
              if (!ok || !context.mounted) return;
              final messenger = ScaffoldMessenger.of(context);
              final db = ref.read(dbProvider);
              Navigator.of(context).pop();
              await deleteMoment(messenger, db, moment);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: InteractiveViewer(
              child: MomentImage(
                moment,
                fit: BoxFit.contain,
                // Decoded at twice the screen's width: sharp when zoomed,
                // not a 12-megapixel bitmap in memory.
                thumbnailWidth: MediaQuery.sizeOf(context).width * 2,
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      moment.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    if (moment.detail case final String d)
                      Text(
                        d,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    const SizedBox(height: 4),
                    Text(
                      DateFormat.yMMMMEEEEd().add_jm().format(moment.takenAt),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white60,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
