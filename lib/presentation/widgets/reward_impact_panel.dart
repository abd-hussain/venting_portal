import 'package:flutter/material.dart';
import 'package:venting_portal/domain/entities/reward_offer.dart';
import 'package:venting_portal/domain/entities/reward_trade.dart';
import 'package:venting_portal/theme/app_colors.dart';

/// Trade volume over time + top offers from loaded trades.
class RewardImpactPanel extends StatelessWidget {
  const RewardImpactPanel({
    required this.offers,
    required this.trades,
    super.key,
  });

  final List<RewardOffer> offers;
  final List<RewardTrade> trades;

  @override
  Widget build(BuildContext context) {
    if (offers.isEmpty && trades.isEmpty) {
      return const SizedBox.shrink();
    }

    final offerById = {for (final o in offers) o.id: o};
    final counts = <String, int>{};
    for (final t in trades) {
      counts[t.offerId] = (counts[t.offerId] ?? 0) + 1;
    }
    final ranked = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top = ranked.take(5).toList();
    final maxTop = top.isEmpty
        ? 1
        : top.map((e) => e.value).reduce((a, b) => a > b ? a : b);
    final byDay = _bucketByDay(trades);
    final maxDay = byDay.values.fold<int>(0, (m, v) => v > m ? v : m);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                'Impact',
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              Text(
                '${trades.length} trades loaded',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ],
          ),
          if (top.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Top offers (from trades)',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            for (final entry in top) ...[
              Row(
                children: [
                  SizedBox(
                    width: 88,
                    child: Text(
                      offerById[entry.key]?.code ?? entry.key,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: entry.value / maxTop,
                        minHeight: 8,
                        backgroundColor: AppColors.border,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('${entry.value}'),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ],
          if (byDay.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Trades over time',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 56,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (final entry in byDay.entries)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 1),
                        child: Tooltip(
                          message: '${entry.key}: ${entry.value}',
                          child: FractionallySizedBox(
                            heightFactor: maxDay == 0
                                ? 0
                                : (entry.value / maxDay).clamp(0.08, 1),
                            alignment: Alignment.bottomCenter,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(
                                  alpha: 0.75,
                                ),
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(3),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  static Map<String, int> _bucketByDay(List<RewardTrade> trades) {
    if (trades.isEmpty) {
      return const {};
    }
    final sorted = [...trades]
      ..sort((a, b) => a.tradedAt.compareTo(b.tradedAt));
    final map = <String, int>{};
    for (final t in sorted) {
      final local = t.tradedAt.toLocal();
      final key =
          '${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')}';
      map[key] = (map[key] ?? 0) + 1;
    }
    if (map.length <= 14) {
      return map;
    }
    final keys = map.keys.toList();
    final keep = keys.sublist(keys.length - 14);
    return {for (final k in keep) k: map[k]!};
  }
}
