import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/payout.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/payout_enums.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/payouts/bloc/payouts_bloc.dart';
import 'package:venting_portal/presentation/payouts/bloc/payouts_event.dart';
import 'package:venting_portal/presentation/payouts/bloc/payouts_state.dart';
import 'package:venting_portal/presentation/payouts/payout_csv.dart';
import 'package:venting_portal/presentation/payouts/widgets/payout_dialogs.dart';
import 'package:venting_portal/presentation/widgets/role_empty_state.dart';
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

String _money(String value) {
  final parsed = double.tryParse(value);
  if (parsed == null) {
    return value;
  }
  return '\$${parsed.toStringAsFixed(2)}';
}

class PayoutsScreen extends StatelessWidget {
  const PayoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canApprove = session.hasPermission(AdminPermissions.payoutsApprove);
    final canAdjust = session.hasPermission(AdminPermissions.walletAdjust);
    final canReadWallet = session.hasAnyPermission([
      AdminPermissions.walletAdjust,
      AdminPermissions.payoutsApprove,
    ]);

    if (!canApprove && !canReadWallet) {
      return const Center(
        child: Text('You do not have permission to view payouts.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<PayoutsBloc>()..add(const PayoutsEvent.started()),
      child: _PayoutsView(
        canApprove: canApprove,
        canAdjust: canAdjust,
        canReadWallet: canReadWallet,
      ),
    );
  }
}

class _PayoutsView extends StatelessWidget {
  const _PayoutsView({
    required this.canApprove,
    required this.canAdjust,
    required this.canReadWallet,
  });

  final bool canApprove;
  final bool canAdjust;
  final bool canReadWallet;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PayoutsBloc, PayoutsState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.actionErrorMessage != current.actionErrorMessage ||
          (previous.selectedPayout == null && current.selectedPayout != null),
      listener: (context, state) async {
        if (state.actionErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.actionErrorMessage!),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<PayoutsBloc>().add(const PayoutsEvent.clearMessages());
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<PayoutsBloc>().add(const PayoutsEvent.clearMessages());
        }

        if (state.selectedPayout != null && canApprove) {
          final payout = state.selectedPayout!;
          context.read<PayoutsBloc>().add(
            PayoutsEvent.listenerIdChanged(payout.listenerId),
          );
          context.read<PayoutsBloc>().add(
            const PayoutsEvent.loadWalletRequested(),
          );
          await showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            backgroundColor: AppColors.surface,
            builder: (sheetContext) {
              return BlocProvider.value(
                value: context.read<PayoutsBloc>(),
                child: _PayoutDetailSheet(canApprove: canApprove),
              );
            },
          );
          if (context.mounted) {
            context.read<PayoutsBloc>().add(
              const PayoutsEvent.clearSelectedPayout(),
            );
          }
        }
      },
      builder: (context, state) {
        final isBusy = state.actionStatus == ProcessStatus.loading;
        final showTabs = canApprove && canReadWallet;
        final tabIndex = showTabs ? state.tabIndex : (canApprove ? 0 : 1);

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
                        'Approve payout requests and inspect listener wallets.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Export CSV',
                      onPressed: isBusy || state.payouts.isEmpty
                          ? null
                          : () async {
                              await copyPayoutsCsv(state.payouts);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Copied ${state.payouts.length} payouts as CSV',
                                    ),
                                  ),
                                );
                              }
                            },
                      icon: const Icon(Icons.download_outlined),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy
                          ? null
                          : () => context.read<PayoutsBloc>().add(
                              const PayoutsEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                if (showTabs) ...[
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SegmentedButton<int>(
                      segments: const [
                        ButtonSegment(value: 0, label: Text('Payouts')),
                        ButtonSegment(value: 1, label: Text('Wallets')),
                      ],
                      selected: {tabIndex},
                      onSelectionChanged: (values) {
                        context.read<PayoutsBloc>().add(
                          PayoutsEvent.tabChanged(values.first),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Expanded(
                  child: tabIndex == 0 && canApprove
                      ? _PayoutsQueue(state: state, isBusy: isBusy)
                      : _WalletPanel(canAdjust: canAdjust, isBusy: isBusy),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PayoutsQueue extends StatelessWidget {
  const _PayoutsQueue({required this.state, required this.isBusy});

  final PayoutsState state;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final totalPages = (state.total / state.pageSize).ceil().clamp(1, 9999);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: SegmentedButton<PayoutStatus>(
            segments: [
              for (final status in PayoutStatus.values)
                ButtonSegment(value: status, label: Text(status.label)),
            ],
            selected: {state.statusFilter},
            onSelectionChanged: (values) {
              context.read<PayoutsBloc>().add(
                PayoutsEvent.statusFilterChanged(values.first),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        Expanded(child: _buildTable(context)),
        const SizedBox(height: 12),
        Row(
          children: [
            Text(
              '${state.total} total · page ${state.page} of $totalPages',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            const Spacer(),
            IconButton(
              onPressed: state.page > 1
                  ? () => context.read<PayoutsBloc>().add(
                      PayoutsEvent.pageChanged(state.page - 1),
                    )
                  : null,
              icon: const Icon(Icons.chevron_left),
            ),
            IconButton(
              onPressed: state.page < totalPages
                  ? () => context.read<PayoutsBloc>().add(
                      PayoutsEvent.pageChanged(state.page + 1),
                    )
                  : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.payouts.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.payouts.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load payouts.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<PayoutsBloc>().add(
                const PayoutsEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.payouts.isEmpty) {
      return RoleEmptyState(
        module: 'payouts',
        message: 'No ${state.statusFilter.label.toLowerCase()} payouts.',
        icon: Icons.account_balance_wallet_outlined,
      );
    }

    return Card(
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
                  DataColumn(label: Text('Requested')),
                  DataColumn(label: Text('Listener')),
                  DataColumn(label: Text('Amount')),
                  DataColumn(label: Text('Method')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Actions')),
                ],
                rows: [
                  for (final payout in state.payouts)
                    DataRow(
                      cells: [
                        DataCell(Text(_formatDateTime(payout.requestedAt))),
                        DataCell(
                          SelectableText(
                            payout.listenerId,
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ),
                        DataCell(
                          Text(
                            _money(payout.amount),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        DataCell(Text(payout.methodLabel)),
                        DataCell(_StatusChip(status: payout.payoutStatus)),
                        DataCell(
                          IconButton(
                            tooltip: 'Open',
                            onPressed: isBusy
                                ? null
                                : () => context.read<PayoutsBloc>().add(
                                    PayoutsEvent.openPayoutRequested(payout.id),
                                  ),
                            icon: const Icon(Icons.open_in_new),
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
    );
  }
}

class _PayoutDetailSheet extends StatelessWidget {
  const _PayoutDetailSheet({required this.canApprove});

  final bool canApprove;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PayoutsBloc, PayoutsState>(
      builder: (context, state) {
        final payout = state.selectedPayout;
        final isBusy = state.actionStatus == ProcessStatus.loading;

        return SafeArea(
          child: SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.88,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Payout workbench',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Wallet ledger · payout detail · approve with reference',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (state.detailStatus == ProcessStatus.loading &&
                      payout == null)
                    const Expanded(
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else if (state.detailErrorMessage != null && payout == null)
                    Expanded(
                      child: Center(child: Text(state.detailErrorMessage!)),
                    )
                  else if (payout == null)
                    const Expanded(
                      child: Center(child: Text('No payout selected.')),
                    )
                  else ...[
                    Expanded(
                      child: ListView(
                        children: [
                          if (state.walletStatus == ProcessStatus.loading &&
                              state.wallet == null)
                            const Padding(
                              padding: EdgeInsets.only(bottom: 16),
                              child: LinearProgressIndicator(),
                            )
                          else if (state.wallet != null) ...[
                            Text(
                              'Wallet',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            _DetailRow(
                              label: 'Available',
                              value: _money(state.wallet!.availableBalance),
                            ),
                            _DetailRow(
                              label: 'Pending',
                              value: _money(state.wallet!.pendingBalance),
                            ),
                            _DetailRow(
                              label: 'Lifetime',
                              value: _money(state.wallet!.lifetimeEarned),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Recent ledger',
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            const SizedBox(height: 4),
                            for (final entry in state.wallet!.ledger.items.take(
                              8,
                            ))
                              ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text(entry.entryType.label),
                                subtitle: Text(
                                  _formatDateTime(entry.createdAt),
                                ),
                                trailing: Text(_money(entry.amount)),
                              ),
                            const Divider(height: 24),
                          ],
                          Text(
                            'Payout',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          _DetailRow(label: 'ID', value: payout.id),
                          _DetailRow(
                            label: 'Listener',
                            value: payout.listenerId,
                          ),
                          _DetailRow(
                            label: 'Amount',
                            value: _money(payout.amount),
                          ),
                          _DetailRow(
                            label: 'Status',
                            value: payout.payoutStatus.label,
                          ),
                          _DetailRow(
                            label: 'Method',
                            value: payout.methodLabel,
                          ),
                          _DetailRow(
                            label: 'Requested',
                            value: _formatDateTime(payout.requestedAt),
                          ),
                          if (payout.processedAt != null)
                            _DetailRow(
                              label: 'Processed',
                              value: _formatDateTime(payout.processedAt!),
                            ),
                          if (payout.reference != null)
                            _DetailRow(
                              label: 'Reference',
                              value: payout.reference!,
                            ),
                          if (payout.failureReason != null)
                            _DetailRow(
                              label: 'Failure reason',
                              value: payout.failureReason!,
                            ),
                          if (payout.method != null) ...[
                            const SizedBox(height: 16),
                            Text(
                              'Payout method',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            _DetailRow(
                              label: 'Type',
                              value: payout.method!.methodType.label,
                            ),
                            _DetailRow(
                              label: 'Label',
                              value: payout.method!.label,
                            ),
                            if (payout.method!.accountHolderName != null)
                              _DetailRow(
                                label: 'Account holder',
                                value: payout.method!.accountHolderName!,
                              ),
                            if (payout.method!.bankName != null)
                              _DetailRow(
                                label: 'Bank',
                                value: payout.method!.bankName!,
                              ),
                            if (payout.method!.ibanOrAccount != null)
                              _DetailRow(
                                label: 'Account',
                                value: payout.method!.ibanOrAccount!,
                              ),
                            if (payout.method!.paypalEmail != null)
                              _DetailRow(
                                label: 'PayPal',
                                value: payout.method!.paypalEmail!,
                              ),
                          ],
                        ],
                      ),
                    ),
                    if (canApprove &&
                        payout.payoutStatus == PayoutStatus.pending) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: isBusy
                                  ? null
                                  : () => _reject(context, payout),
                              child: const Text('Reject'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: FilledButton(
                              onPressed: isBusy
                                  ? null
                                  : () => _approve(context, payout),
                              child: const Text('Approve with reference'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _approve(BuildContext context, Payout payout) async {
    final reference = await showApprovePayoutDialog(context: context);
    if (reference == null || !context.mounted) {
      return;
    }
    context.read<PayoutsBloc>().add(
      PayoutsEvent.approveRequested(
        payoutId: payout.id,
        reference: reference.isEmpty ? null : reference,
      ),
    );
  }

  Future<void> _reject(BuildContext context, Payout payout) async {
    final reason = await showRejectPayoutDialog(context: context);
    if (reason == null || !context.mounted) {
      return;
    }
    context.read<PayoutsBloc>().add(
      PayoutsEvent.rejectRequested(payoutId: payout.id, reason: reason),
    );
  }
}

class _WalletPanel extends StatefulWidget {
  const _WalletPanel({required this.canAdjust, required this.isBusy});

  final bool canAdjust;
  final bool isBusy;

  @override
  State<_WalletPanel> createState() => _WalletPanelState();
}

class _WalletPanelState extends State<_WalletPanel> {
  late final TextEditingController _listenerIdController;

  @override
  void initState() {
    super.initState();
    _listenerIdController = TextEditingController(
      text: context.read<PayoutsBloc>().state.listenerIdInput,
    );
  }

  @override
  void dispose() {
    _listenerIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PayoutsBloc, PayoutsState>(
      builder: (context, state) {
        final wallet = state.wallet;
        final tiers = state.earningsTiers.entries.toList()
          ..sort((a, b) => a.key.compareTo(b.key));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (tiers.isNotEmpty) ...[
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final tier in tiers)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: Chip(
                          label: Text(
                            '${tier.key}: \$${(tier.value['rate_per_minute'] ?? 0).toString()}/min',
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _listenerIdController,
                    decoration: const InputDecoration(
                      labelText: 'Listener ID',
                      hintText: 'UUID of the listener profile',
                      isDense: true,
                    ),
                    onChanged: (value) => context.read<PayoutsBloc>().add(
                      PayoutsEvent.listenerIdChanged(value),
                    ),
                    onSubmitted: (_) => context.read<PayoutsBloc>().add(
                      const PayoutsEvent.loadWalletRequested(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: state.walletStatus == ProcessStatus.loading
                      ? null
                      : () => context.read<PayoutsBloc>().add(
                          const PayoutsEvent.loadWalletRequested(),
                        ),
                  child: const Text('Load wallet'),
                ),
                if (widget.canAdjust && wallet != null) ...[
                  const SizedBox(width: 8),
                  FilledButton.tonal(
                    onPressed: widget.isBusy ? null : () => _adjust(context),
                    child: const Text('Adjust'),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 16),
            if (state.walletStatus == ProcessStatus.loading && wallet == null)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (state.walletErrorMessage != null && wallet == null)
              Expanded(
                child: Center(
                  child: Text(
                    state.walletErrorMessage!,
                    style: const TextStyle(color: AppColors.error),
                  ),
                ),
              )
            else if (wallet == null)
              Expanded(
                child: Center(
                  child: Text(
                    'Enter a listener ID to inspect balances and ledger.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              )
            else ...[
              Row(
                children: [
                  Expanded(
                    child: _BalanceCard(
                      label: 'Available',
                      value: _money(wallet.availableBalance),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _BalanceCard(
                      label: 'Pending',
                      value: _money(wallet.pendingBalance),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _BalanceCard(
                      label: 'Lifetime earned',
                      value: _money(wallet.lifetimeEarned),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: ListView.separated(
                    itemCount: wallet.ledger.items.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final entry = wallet.ledger.items[index];
                      return ListTile(
                        title: Text(
                          '${entry.entryType.label} · ${_money(entry.amount)}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          'Balance after ${_money(entry.balanceAfter)}\n'
                          '${entry.note ?? 'No note'} · ${_formatDateTime(entry.createdAt)}',
                        ),
                        isThreeLine: true,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(
                    '${wallet.ledger.total} ledger entries · page ${wallet.ledger.page}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: wallet.ledger.page > 1
                        ? () => context.read<PayoutsBloc>().add(
                            PayoutsEvent.walletPageChanged(
                              wallet.ledger.page - 1,
                            ),
                          )
                        : null,
                    icon: const Icon(Icons.chevron_left),
                  ),
                  IconButton(
                    onPressed: wallet.ledger.hasMore
                        ? () => context.read<PayoutsBloc>().add(
                            PayoutsEvent.walletPageChanged(
                              wallet.ledger.page + 1,
                            ),
                          )
                        : null,
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }

  Future<void> _adjust(BuildContext context) async {
    final result = await showAdjustWalletDialog(context: context);
    if (result == null || !context.mounted) {
      return;
    }
    context.read<PayoutsBloc>().add(
      PayoutsEvent.adjustWalletRequested(
        amount: result.amount,
        note: result.note,
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final PayoutStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      PayoutStatus.pending => AppColors.primaryDark,
      PayoutStatus.completed => AppColors.success,
      PayoutStatus.failed => AppColors.error,
    };

    return Chip(
      label: Text(status.label),
      visualDensity: VisualDensity.compact,
      side: BorderSide.none,
      backgroundColor: color.withValues(alpha: 0.12),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.w600),
    );
  }
}
