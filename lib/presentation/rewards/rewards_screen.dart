import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/point_package.dart';
import 'package:venting_portal/domain/entities/reward_offer.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/reward_enums.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/rewards/bloc/rewards_bloc.dart';
import 'package:venting_portal/presentation/rewards/bloc/rewards_event.dart';
import 'package:venting_portal/presentation/rewards/bloc/rewards_state.dart';
import 'package:venting_portal/presentation/rewards/widgets/point_package_dialog.dart';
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

String _formatUsd(double value) {
  return '\$${value.toStringAsFixed(2)}';
}

String _formatDate(DateTime? value) {
  if (value == null) {
    return 'Any';
  }
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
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
        final tabIndex = state.tabIndex;
        final showImpact = tabIndex == 0 || tabIndex == 2;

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
                        'Manage reward offers and buy-points packages for the mobile app.',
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
                        onPressed: isBusy
                            ? null
                            : () => _createOrEditOffer(context),
                        icon: const Icon(Icons.add),
                        label: const Text('Create offer'),
                      ),
                    ],
                    if (canWrite && tabIndex == 1) ...[
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: isBusy
                            ? null
                            : () => _createOrEditPackage(context),
                        icon: const Icon(Icons.add),
                        label: const Text('Create package'),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 0, label: Text('Offers')),
                      ButtonSegment(value: 1, label: Text('Packages')),
                      ButtonSegment(value: 2, label: Text('Trades')),
                      ButtonSegment(value: 3, label: Text('Purchases')),
                    ],
                    selected: {tabIndex},
                    onSelectionChanged: (values) {
                      context.read<RewardsBloc>().add(
                        RewardsEvent.tabChanged(values.first),
                      );
                    },
                  ),
                ),
                if (showImpact) ...[
                  const SizedBox(height: 16),
                  RewardImpactPanel(offers: state.offers, trades: state.trades),
                ],
                const SizedBox(height: 16),
                Expanded(child: _buildTabBody(context, state, isBusy)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTabBody(BuildContext context, RewardsState state, bool isBusy) {
    return switch (state.tabIndex) {
      1 => _PackagesTable(
        state: state,
        canWrite: canWrite,
        isBusy: isBusy,
        onEdit: (pkg) => _createOrEditPackage(context, existing: pkg),
      ),
      2 => _TradesTable(state: state),
      3 => _PurchasesTable(state: state),
      _ => _OffersTable(
        state: state,
        canWrite: canWrite,
        isBusy: isBusy,
        onEdit: (offer) => _createOrEditOffer(context, existing: offer),
      ),
    };
  }

  Future<void> _createOrEditOffer(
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

  Future<void> _createOrEditPackage(
    BuildContext context, {
    PointPackage? existing,
  }) async {
    final result = await showPointPackageDialog(
      context: context,
      existing: existing,
    );
    if (result == null || !context.mounted) {
      return;
    }

    final bloc = context.read<RewardsBloc>();
    if (existing == null) {
      bloc.add(
        RewardsEvent.createPackageRequested(
          code: result.code,
          points: result.points,
          priceUsd: result.priceUsd,
          bonusPercent: result.bonusPercent,
          sortOrder: result.sortOrder,
          isActive: result.isActive,
        ),
      );
    } else {
      bloc.add(
        RewardsEvent.updatePackageRequested(
          packageId: existing.id,
          points: result.points,
          priceUsd: result.priceUsd,
          bonusPercent: result.bonusPercent,
          clearBonusPercent: result.clearBonusPercent,
          sortOrder: result.sortOrder,
          isActive: result.isActive,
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

class _PackagesTable extends StatelessWidget {
  const _PackagesTable({
    required this.state,
    required this.canWrite,
    required this.isBusy,
    required this.onEdit,
  });

  final RewardsState state;
  final bool canWrite;
  final bool isBusy;
  final ValueChanged<PointPackage> onEdit;

  @override
  Widget build(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.packages.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.packages.isEmpty) {
      return _ErrorBody(
        message: state.errorMessage ?? 'Failed to load packages.',
        onRetry: () => context.read<RewardsBloc>().add(
          const RewardsEvent.refreshRequested(),
        ),
      );
    }

    if (state.packages.isEmpty) {
      return Center(
        child: Text(
          'No point packages yet.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      );
    }

    final totalPages = (state.packagesTotal / state.packagesPageSize)
        .ceil()
        .clamp(1, 9999);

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
                        const DataColumn(label: Text('Points')),
                        const DataColumn(label: Text('Price')),
                        const DataColumn(label: Text('Bonus')),
                        const DataColumn(label: Text('Sort')),
                        const DataColumn(label: Text('Status')),
                        const DataColumn(label: Text('Updated')),
                        if (canWrite) const DataColumn(label: Text('Actions')),
                      ],
                      rows: [
                        for (final pkg in state.packages)
                          DataRow(
                            cells: [
                              DataCell(
                                SelectableText(
                                  pkg.code,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                  ),
                                ),
                              ),
                              DataCell(Text('${pkg.points}')),
                              DataCell(Text(_formatUsd(pkg.priceUsd))),
                              DataCell(
                                Text(
                                  pkg.bonusPercent == null
                                      ? '—'
                                      : '+${pkg.bonusPercent}%',
                                ),
                              ),
                              DataCell(Text('${pkg.sortOrder}')),
                              DataCell(_StatusChip(active: pkg.isActive)),
                              DataCell(Text(_formatDateTime(pkg.updatedAt))),
                              if (canWrite)
                                DataCell(
                                  IconButton(
                                    tooltip: 'Edit',
                                    onPressed: isBusy
                                        ? null
                                        : () => onEdit(pkg),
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
          page: state.packagesPage,
          totalPages: totalPages,
          total: state.packagesTotal,
          onChanged: (page) => context.read<RewardsBloc>().add(
            RewardsEvent.packagesPageChanged(page),
          ),
        ),
      ],
    );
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

class _PurchasesTable extends StatefulWidget {
  const _PurchasesTable({required this.state});

  final RewardsState state;

  @override
  State<_PurchasesTable> createState() => _PurchasesTableState();
}

class _PurchasesTableState extends State<_PurchasesTable> {
  late final TextEditingController _ventorController;

  @override
  void initState() {
    super.initState();
    _ventorController = TextEditingController(
      text: widget.state.purchasesVentorId ?? '',
    );
  }

  @override
  void didUpdateWidget(covariant _PurchasesTable oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = widget.state.purchasesVentorId ?? '';
    if (_ventorController.text != next &&
        widget.state.purchasesVentorId != oldWidget.state.purchasesVentorId) {
      _ventorController.text = next;
    }
  }

  @override
  void dispose() {
    _ventorController.dispose();
    super.dispose();
  }

  void _applyFilter({
    DateTime? from,
    DateTime? to,
    bool clearFrom = false,
    bool clearTo = false,
  }) {
    final state = widget.state;
    context.read<RewardsBloc>().add(
      RewardsEvent.purchasesFilterChanged(
        ventorId: _ventorController.text.trim().isEmpty
            ? null
            : _ventorController.text.trim(),
        from: clearFrom ? null : (from ?? state.purchasesFrom),
        to: clearTo ? null : (to ?? state.purchasesTo),
      ),
    );
  }

  Future<void> _pickFrom() async {
    final initial = widget.state.purchasesFrom ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) {
      return;
    }
    _applyFilter(from: DateTime(picked.year, picked.month, picked.day));
  }

  Future<void> _pickTo() async {
    final initial = widget.state.purchasesTo ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null || !mounted) {
      return;
    }
    _applyFilter(
      to: DateTime(picked.year, picked.month, picked.day, 23, 59, 59),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SizedBox(
              width: 280,
              child: TextField(
                controller: _ventorController,
                decoration: const InputDecoration(
                  labelText: 'Ventor ID',
                  hintText: 'Optional filter',
                  isDense: true,
                ),
                onSubmitted: (_) => _applyFilter(),
              ),
            ),
            OutlinedButton.icon(
              onPressed: _pickFrom,
              icon: const Icon(Icons.event_outlined, size: 18),
              label: Text('From: ${_formatDate(state.purchasesFrom)}'),
            ),
            if (state.purchasesFrom != null)
              IconButton(
                tooltip: 'Clear from',
                onPressed: () => _applyFilter(clearFrom: true),
                icon: const Icon(Icons.clear),
              ),
            OutlinedButton.icon(
              onPressed: _pickTo,
              icon: const Icon(Icons.event_outlined, size: 18),
              label: Text('To: ${_formatDate(state.purchasesTo)}'),
            ),
            if (state.purchasesTo != null)
              IconButton(
                tooltip: 'Clear to',
                onPressed: () => _applyFilter(clearTo: true),
                icon: const Icon(Icons.clear),
              ),
            FilledButton(
              onPressed: () => _applyFilter(),
              child: const Text('Apply'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(child: _PurchasesBody(state: state)),
      ],
    );
  }
}

class _PurchasesBody extends StatelessWidget {
  const _PurchasesBody({required this.state});

  final RewardsState state;

  @override
  Widget build(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.purchases.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.purchases.isEmpty) {
      return _ErrorBody(
        message: state.errorMessage ?? 'Failed to load purchases.',
        onRetry: () => context.read<RewardsBloc>().add(
          const RewardsEvent.refreshRequested(),
        ),
      );
    }

    if (state.purchases.isEmpty) {
      return Center(
        child: Text(
          'No point purchases found.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      );
    }

    final totalPages = (state.purchasesTotal / state.purchasesPageSize)
        .ceil()
        .clamp(1, 9999);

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
                        DataColumn(label: Text('Purchased')),
                        DataColumn(label: Text('Ventor')),
                        DataColumn(label: Text('Package')),
                        DataColumn(label: Text('Points')),
                        DataColumn(label: Text('Price')),
                        DataColumn(label: Text('Provider')),
                        DataColumn(label: Text('Reference')),
                        DataColumn(label: Text('Status')),
                      ],
                      rows: [
                        for (final purchase in state.purchases)
                          DataRow(
                            cells: [
                              DataCell(
                                Text(_formatDateTime(purchase.purchasedAt)),
                              ),
                              DataCell(
                                SelectableText(
                                  purchase.ventorId,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              DataCell(
                                SelectableText(
                                  purchase.packageCode,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                  ),
                                ),
                              ),
                              DataCell(Text('${purchase.pointsAdded}')),
                              DataCell(Text(_formatUsd(purchase.priceUsd))),
                              DataCell(Text(purchase.paymentProvider ?? '—')),
                              DataCell(
                                SelectableText(
                                  purchase.paymentReference ?? '—',
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              DataCell(Text(purchase.status)),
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
          page: state.purchasesPage,
          totalPages: totalPages,
          total: state.purchasesTotal,
          onChanged: (page) => context.read<RewardsBloc>().add(
            RewardsEvent.purchasesPageChanged(page),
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
