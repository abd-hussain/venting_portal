import 'package:flutter/material.dart';
import 'package:venting_portal/domain/entities/promo_code.dart';
import 'package:venting_portal/domain/entities/promo_redemption.dart';
import 'package:venting_portal/theme/app_colors.dart';

/// Top codes + simple redemption activity bars next to create/edit.
class PromoImpactPanel extends StatelessWidget {
  const PromoImpactPanel({
    required this.codes,
    this.redemptions = const [],
    super.key,
  });

  final List<PromoCode> codes;
  final List<PromoRedemption> redemptions;

  @override
  Widget build(BuildContext context) {
    if (codes.isEmpty) {
      return const SizedBox.shrink();
    }

    final top = [...codes]
      ..sort((a, b) => b.redemptionCount.compareTo(a.redemptionCount));
    final topCodes = top.take(5).where((c) => c.redemptionCount > 0).toList();
    final totalRedeems = codes.fold<int>(
      0,
      (sum, c) => sum + c.redemptionCount,
    );
    final byDay = _bucketByDay(redemptions);
    final maxDay = byDay.values.fold<int>(0, (m, v) => v > m ? v : m);
    final maxTop = topCodes.isEmpty
        ? 1
        : topCodes
              .map((c) => c.redemptionCount)
              .reduce((a, b) => a > b ? a : b);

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
                '$totalRedeems total redemptions',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ],
          ),
          if (topCodes.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              'Top codes',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            for (final code in topCodes) ...[
              Row(
                children: [
                  SizedBox(
                    width: 88,
                    child: Text(
                      code.code,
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
                        value: code.redemptionCount / maxTop,
                        minHeight: 8,
                        backgroundColor: AppColors.border,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text('${code.redemptionCount}'),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ],
          if (byDay.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Recent redemptions (loaded code)',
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

  static Map<String, int> _bucketByDay(List<PromoRedemption> redemptions) {
    if (redemptions.isEmpty) {
      return const {};
    }
    final sorted = [...redemptions]
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    final map = <String, int>{};
    for (final r in sorted) {
      final local = r.createdAt.toLocal();
      final key =
          '${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')}';
      map[key] = (map[key] ?? 0) + 1;
    }
    // Keep last 14 day buckets if many.
    if (map.length <= 14) {
      return map;
    }
    final keys = map.keys.toList();
    final keep = keys.sublist(keys.length - 14);
    return {for (final k in keep) k: map[k]!};
  }
}
