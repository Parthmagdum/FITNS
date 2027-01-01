import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/food/micros.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_page.dart';
import '../../data/database.dart';
import '../../data/providers.dart';
import 'nutrition.dart';

/// The 7 days up to [day], for the week's average.
final weekFoodLogsProvider = StreamProvider.family<List<FoodLogRow>, DateTime>(
  (ref, day) => ref
      .watch(dbProvider)
      .watchFoodLogsBetween(day.subtract(const Duration(days: 6)), day),
);

/// Fibre to reach, sugar and sodium to stay under: the day's bars against
/// the daily guides, with the week's average beside each.
class NutrientsCard extends ConsumerWidget {
  const NutrientsCard({super.key, required this.day});

  final DateTime day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final logs = ref.watch(foodLogsProvider(day)).valueOrNull ?? const [];
    final week = ref.watch(weekFoodLogsProvider(day)).valueOrNull ?? const [];
    final today = microTotals(logs);
    final avg = microAverage(week);
    if (today.items == 0 && avg.known == 0) return const SizedBox.shrink();
    final small = theme.textTheme.bodySmall?.copyWith(color: theme.muted);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: SectionCard(
        key: const Key('nutrients-card'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Fibre, sugar & salt',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                Text('7-day avg', style: small),
              ],
            ),
            const SizedBox(height: 12),
            _Bar(
              label: 'Fibre',
              value: formatGrams(today.fiberTenths),
              average: formatGrams(avg.fiberTenths),
              guide: 'aim ${formatGrams(fiberGoalTenths)}',
              fraction: today.fiberTenths / fiberGoalTenths,
              good: true,
              color: const Color(0xFF22C55E),
            ),
            _Bar(
              label: 'Sugar',
              value: formatGrams(today.sugarTenths),
              average: formatGrams(avg.sugarTenths),
              guide: 'under ${formatGrams(sugarLimitTenths)}',
              fraction: today.sugarTenths / sugarLimitTenths,
              good: false,
              color: const Color(0xFFF59E0B),
            ),
            _Bar(
              label: 'Sodium',
              value: _mg(today.sodiumMg),
              average: _mg(avg.sodiumMg),
              guide: 'under ${_mg(sodiumLimitMg)}',
              fraction: today.sodiumMg / sodiumLimitMg,
              good: false,
              color: const Color(0xFF3B82F6),
            ),
            if (today.items > today.known)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '${today.items - today.known} of ${today.items} foods today '
                  "don't say — edit a food to add its numbers.",
                  style: small,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

String _mg(int mg) =>
    mg >= 1000 ? '${(mg / 1000).toStringAsFixed(1)} g' : '$mg mg';

class _Bar extends StatelessWidget {
  const _Bar({
    required this.label,
    required this.value,
    required this.average,
    required this.guide,
    required this.fraction,
    required this.good,
    required this.color,
  });

  final String label;
  final String value;
  final String average;
  final String guide;
  final double fraction;

  /// More is better (fibre); else less is (sugar, sodium).
  final bool good;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final over = !good && fraction > 1;
    final barColor = over ? theme.colorScheme.error : color;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(label, style: theme.textTheme.labelLarge),
              const SizedBox(width: 8),
              Text(
                value,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: over ? theme.colorScheme.error : null,
                ),
              ),
              Expanded(
                child: Text(
                  '  $guide',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.muted,
                  ),
                ),
              ),
              Text(
                average,
                style: theme.textTheme.bodySmall?.copyWith(color: theme.muted),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: fraction.clamp(0.0, 1.0),
              minHeight: 6,
              color: barColor,
              backgroundColor: theme.track,
            ),
          ),
        ],
      ),
    );
  }
}
