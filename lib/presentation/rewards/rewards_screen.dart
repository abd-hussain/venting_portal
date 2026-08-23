import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/reward_offer.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/reward_enums.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/rewards/bloc/rewards_bloc.dart';
import 'package:venting_portal/presentation/rewards/bloc/rewards_event.dart';
import 'package:venting_portal/presentation/rewards/bloc/rewards_state.dart';
import 'package:venting_portal/presentation/rewards/widgets/reward_offer_dialog.dart';
import 'package:venting_portal/presentation/widgets/reward_impact_panel.dart';
import 'package:venting_portal/theme/app_colors.dart';

String _formatDateTime(DateTime value) {
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  return '$y-$m-$d $hh:$mm';
}

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canRead = session.hasAnyPermission([
      AdminPermissions.rewardsWrite,
      AdminPermissions.usersRead,
    ]);
    final canWrite = session.hasPermission(AdminPermissions.rewardsWrite);

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view rewards.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<RewardsBloc>()..add(const RewardsEvent.started()),
      child: _RewardsView(canWrite: canWrite),
    );
  }
}

class _RewardsView extends StatelessWidget {
  const _RewardsView({required this.canWrite});

  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RewardsBloc, RewardsState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.actionErrorMessage != current.actionErrorMessage,
      listener: (context, state) {
        if (state.actionErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.actionErrorMessage!),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<RewardsBloc>().add(const RewardsEvent.clearMessages());
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<RewardsBloc>().add(const RewardsEvent.clearMessages());
        }
      },
      builder: (context, state) {
        final isBusy = state.actionStatus == ProcessStatus.loading;
        final isLoading = state.status == ProcessStatus.loading;
        final tabIndex = canWrite ? state.tabIndex : 0;

        return ColoredBox(
          color: AppColors.background,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Manage point-based offers shown in the mobile rewards tab.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy || isLoading
                          ? null
                          : () => context.read<RewardsBloc>().add(
                              const RewardsEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    if (canWrite && tabIndex == 0) ...[
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: isBusy ? null : () => _createOrEdit(context),
                        icon: const Icon(Icons.add),
                        label: const Text('Create offer'),
                      ),
                    ],
                  ],
                ),
                if (canWrite) ...[
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SegmentedButton<int>(
                      segments: const [
                        ButtonSegment(value: 0, label: Text('Offers')),
                        ButtonSegment(value: 1, label: Text('Trades')),
                      ],
                      selected: {tabIndex},
                      onSelectionChanged: (values) {
                        context.read<RewardsBloc>().add(
                          RewardsEvent.tabChanged(values.first),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                RewardImpactPanel(offers: state.offers, trades: state.trades),
                const SizedBox(height: 16),
                Expanded(
                  child: tabIndex == 0
                      ? _OffersTable(
                          state: state,
                          canWrite: canWrite,
                          isBusy: isBusy,
                          onEdit: (offer) =>
                              _createOrEdit(context, existing: offer),
                        )
                      : _TradesTable(state: state),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _createOrEdit(
    BuildContext context, {
    RewardOffer? existing,
  }) async {
    final result = await showRewardOfferDialog(
      context: context,
      existing: existing,
    );
    if (result == null || !context.mounted) {
      return;
    }

    final bloc = context.read<RewardsBloc>();
    if (existing == null) {
      bloc.add(
        RewardsEvent.createOfferRequested(
          code: result.code,
          kind: result.kind,
          pointsCost: result.pointsCost,
          percentOff: result.percentOff,
          freeMinutes: result.freeMinutes,
          minTier: result.minTier,
          maxTier: result.maxTier,
          isWelcomeGift: result.isWelcomeGift,
          isActive: result.isActive,
          expiresAt: result.expiresAt,
        ),
      );
    } else {
      bloc.add(
        RewardsEvent.updateOfferRequested(
          offerId: existing.id,
          code: result.code,
          kind: result.kind,
          pointsCost: result.pointsCost,
          percentOff: result.percentOff,
          freeMinutes: result.freeMinutes,
          minTier: result.minTier,
          maxTier: result.maxTier,
          isWelcomeGift: result.isWelcomeGift,
          isActive: result.isActive,
          expiresAt: result.expiresAt,
          clearExpiresAt: result.clearExpiresAt,
        ),
      );
    }
  }
}

class _OffersTable extends StatelessWidget {
  const _OffersTable({
    required this.state,
    required this.canWrite,
    required this.isBusy,
    required this.onEdit,
  });

  final RewardsState state;
  final bool canWrite;
  final bool isBusy;
  final ValueChanged<RewardOffer> onEdit;

  @override
  Widget build(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.offers.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.offers.isEmpty) {
      return _ErrorBody(
        message: state.errorMessage ?? 'Failed to load offers.',
        onRetry: () => context.read<RewardsBloc>().add(
          const RewardsEvent.refreshRequested(),
        ),
      );
    }

    if (state.offers.isEmpty) {
      return Center(
        child: Text(
          'No reward offers yet.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      );
    }

    final totalPages = (state.offersTotal / state.offersPageSize).ceil().clamp(
      1,
      9999,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: constraints.maxWidth),
                    child: DataTable(
                      headingRowColor: WidgetStatePropertyAll(
                        AppColors.primarySoft.withValues(alpha: 0.4),
                      ),
                      columns: [
                        const DataColumn(label: Text('Code')),
                        const DataColumn(label: Text('Kind')),
                        const DataColumn(label: Text('Points')),
                        const DataColumn(label: Text('Benefit')),
                        const DataColumn(label: Text('Tier')),
                        const DataColumn(label: Text('Flags')),
                        const DataColumn(label: Text('Expires')),
                        const DataColumn(label: Text('Created')),
                        if (canWrite) const DataColumn(label: Text('Actions')),
                      ],
                      rows: [
                        for (final offer in state.offers)
                          DataRow(
                            cells: [
                              DataCell(
                                SelectableText(
                                  offer.code,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                  ),
                                ),
                              ),
                              DataCell(Text(offer.offerKind.label)),
                              DataCell(Text('${offer.pointsCost}')),
                              DataCell(Text(_benefitLabel(offer))),
                              DataCell(Text(_tierLabel(offer))),
                              DataCell(_FlagsCell(offer: offer)),
                              DataCell(Text(_expiresLabel(offer))),
                              DataCell(Text(_formatDateTime(offer.createdAt))),
                              if (canWrite)
                                DataCell(
                                  IconButton(
                                    tooltip: 'Edit',
                                    onPressed: isBusy
                                        ? null
                                        : () => onEdit(offer),
                                    icon: const Icon(Icons.edit_outlined),
                                  ),
                                ),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        _Pager(
          page: state.offersPage,
          totalPages: totalPages,
          total: state.offersTotal,
          onChanged: (page) => context.read<RewardsBloc>().add(
            RewardsEvent.offersPageChanged(page),
          ),
        ),
      ],
    );
  }

  String _benefitLabel(RewardOffer offer) {
    return switch (offer.offerKind) {
      RewardOfferKind.percentOff =>
        offer.percentOff == null ? '—' : '${offer.percentOff}% off',
      RewardOfferKind.freeMinutes =>
        offer.freeMinutes == null ? '—' : '${offer.freeMinutes} min',
      RewardOfferKind.priorityMatch => 'Priority match',
    };
  }

  String _tierLabel(RewardOffer offer) {
    final min = offer.minEarningsTier?.label;
    final max = offer.maxEarningsTier?.label;
    if (min == null && max == null) {
      return 'Any';
    }
    if (min != null && max != null) {
      return '$min – $max';
    }
    if (min != null) {
      return 'From $min';
    }
    return 'Up to $max';
  }

  String _expiresLabel(RewardOffer offer) {
    if (offer.expiresAt == null) {
      return 'Never';
    }
    return _formatDateTime(offer.expiresAt!.toLocal());
  }
}

class _TradesTable extends StatelessWidget {
  const _TradesTable({required this.state});

  final RewardsState state;

  @override
  Widget build(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.trades.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.trades.isEmpty) {
      return _ErrorBody(
        message: state.errorMessage ?? 'Failed to load trades.',
        onRetry: () => context.read<RewardsBloc>().add(
          const RewardsEvent.refreshRequested(),
        ),
      );
    }

    if (state.trades.isEmpty) {
      return Center(
        child: Text(
          'No redemptions yet.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      );
    }

    final totalPages = (state.tradesTotal / state.tradesPageSize).ceil().clamp(
      1,
      9999,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: constraints.maxWidth),
                    child: DataTable(
                      headingRowColor: WidgetStatePropertyAll(
                        AppColors.primarySoft.withValues(alpha: 0.4),
                      ),
                      columns: const [
                        DataColumn(label: Text('Traded at')),
                        DataColumn(label: Text('Ventor')),
                        DataColumn(label: Text('Offer')),
                        DataColumn(label: Text('Points')),
                        DataColumn(label: Text('Welcome')),
                      ],
                      rows: [
                        for (final trade in state.trades)
                          DataRow(
                            cells: [
                              DataCell(Text(_formatDateTime(trade.tradedAt))),
                              DataCell(
                                SelectableText(
                                  trade.ventorId,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              DataCell(
                                SelectableText(
                                  trade.offerId,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              DataCell(Text('${trade.pointsSpent}')),
                              DataCell(
                                Text(trade.isWelcomeGift ? 'Yes' : 'No'),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        _Pager(
          page: state.tradesPage,
          totalPages: totalPages,
          total: state.tradesTotal,
          onChanged: (page) => context.read<RewardsBloc>().add(
            RewardsEvent.tradesPageChanged(page),
          ),
        ),
      ],
    );
  }
}

class _FlagsCell extends StatelessWidget {
  const _FlagsCell({required this.offer});

  final RewardOffer offer;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 4,
      children: [
        _StatusChip(active: offer.isActive),
        if (offer.isExpired)
          Chip(
            label: const Text('Expired'),
            visualDensity: VisualDensity.compact,
            side: BorderSide.none,
            backgroundColor: AppColors.error.withValues(alpha: 0.15),
            labelStyle: const TextStyle(
              color: AppColors.error,
              fontWeight: FontWeight.w600,
            ),
          ),
        if (offer.isWelcomeGift)
          Chip(
            label: const Text('Welcome'),
            visualDensity: VisualDensity.compact,
            side: BorderSide.none,
            backgroundColor: AppColors.primarySoft,
            labelStyle: const TextStyle(
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(active ? 'Active' : 'Inactive'),
      visualDensity: VisualDensity.compact,
      side: BorderSide.none,
      backgroundColor: active
          ? AppColors.success.withValues(alpha: 0.15)
          : AppColors.border,
      labelStyle: TextStyle(
        color: active ? AppColors.success : AppColors.textSecondary,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _Pager extends StatelessWidget {
  const _Pager({
    required this.page,
    required this.totalPages,
    required this.total,
    required this.onChanged,
  });

  final int page;
  final int totalPages;
  final int total;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$total total · page $page of $totalPages',
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
        const Spacer(),
        IconButton(
          tooltip: 'Previous page',
          onPressed: page > 1 ? () => onChanged(page - 1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        IconButton(
          tooltip: 'Next page',
          onPressed: page < totalPages ? () => onChanged(page + 1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          const SizedBox(height: 12),
          FilledButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
