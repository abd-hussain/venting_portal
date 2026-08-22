import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/promo_code.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/promos/bloc/promos_bloc.dart';
import 'package:venting_portal/presentation/promos/bloc/promos_event.dart';
import 'package:venting_portal/presentation/promos/bloc/promos_state.dart';
import 'package:venting_portal/presentation/promos/widgets/promo_code_dialog.dart';
import 'package:venting_portal/presentation/widgets/promo_impact_panel.dart';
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

String _formatDate(DateTime? value) {
  if (value == null) {
    return '—';
  }
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

class PromosScreen extends StatelessWidget {
  const PromosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canRead = session.hasAnyPermission([
      AdminPermissions.promoWrite,
      AdminPermissions.usersRead,
    ]);
    final canWrite = session.hasPermission(AdminPermissions.promoWrite);

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view promo codes.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<PromosBloc>()..add(const PromosEvent.started()),
      child: _PromosView(canWrite: canWrite),
    );
  }
}

class _PromosView extends StatelessWidget {
  const _PromosView({required this.canWrite});

  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PromosBloc, PromosState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.actionErrorMessage != current.actionErrorMessage ||
          (previous.selectedPromo == null && current.selectedPromo != null),
      listener: (context, state) async {
        if (state.actionErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.actionErrorMessage!),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<PromosBloc>().add(const PromosEvent.clearMessages());
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<PromosBloc>().add(const PromosEvent.clearMessages());
        }

        if (state.selectedPromo != null) {
          await showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            backgroundColor: AppColors.surface,
            builder: (sheetContext) {
              return BlocProvider.value(
                value: context.read<PromosBloc>(),
                child: const _RedemptionsSheet(),
              );
            },
          );
          if (context.mounted) {
            context.read<PromosBloc>().add(
              const PromosEvent.clearSelectedPromo(),
            );
          }
        }
      },
      builder: (context, state) {
        final isBusy = state.actionStatus == ProcessStatus.loading;
        final isLoading = state.status == ProcessStatus.loading;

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
                        'Create and manage checkout promo codes.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy || isLoading
                          ? null
                          : () => context.read<PromosBloc>().add(
                              const PromosEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    if (canWrite) ...[
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: isBusy ? null : () => _createOrEdit(context),
                        icon: const Icon(Icons.add),
                        label: const Text('Create promo'),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                PromoImpactPanel(
                  codes: state.codes,
                  redemptions: state.redemptions,
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: _CodesTable(
                    state: state,
                    canWrite: canWrite,
                    isBusy: isBusy,
                    onEdit: (promo) => _createOrEdit(context, existing: promo),
                    onViewRedemptions: canWrite
                        ? (promo) => context.read<PromosBloc>().add(
                            PromosEvent.redemptionsRequested(promo.id),
                          )
                        : null,
                  ),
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
    PromoCode? existing,
  }) async {
    final result = await showPromoCodeDialog(
      context: context,
      existing: existing,
    );
    if (result == null || !context.mounted) {
      return;
    }

    final bloc = context.read<PromosBloc>();
    if (existing == null) {
      bloc.add(
        PromosEvent.createRequested(
          code: result.code,
          percentOff: result.percentOff,
          fixedAmount: result.fixedAmount,
          maxRedemptions: result.maxRedemptions,
          validFrom: result.validFrom,
          validTo: result.validTo,
          isActive: result.isActive,
        ),
      );
    } else {
      bloc.add(
        PromosEvent.updateRequested(
          promoId: existing.id,
          code: result.code,
          percentOff: result.percentOff,
          fixedAmount: result.fixedAmount,
          maxRedemptions: result.maxRedemptions,
          validFrom: result.validFrom,
          validTo: result.validTo,
          isActive: result.isActive,
        ),
      );
    }
  }
}

class _CodesTable extends StatelessWidget {
  const _CodesTable({
    required this.state,
    required this.canWrite,
    required this.isBusy,
    required this.onEdit,
    required this.onViewRedemptions,
  });

  final PromosState state;
  final bool canWrite;
  final bool isBusy;
  final ValueChanged<PromoCode> onEdit;
  final ValueChanged<PromoCode>? onViewRedemptions;

  @override
  Widget build(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.codes.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.codes.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load promo codes.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<PromosBloc>().add(
                const PromosEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.codes.isEmpty) {
      return Center(
        child: Text(
          'No promo codes yet.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      );
    }

    final totalPages = (state.total / state.pageSize).ceil().clamp(1, 9999);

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
                        const DataColumn(label: Text('Discount')),
                        const DataColumn(label: Text('Redemptions')),
                        const DataColumn(label: Text('Valid')),
                        const DataColumn(label: Text('Status')),
                        const DataColumn(label: Text('Created')),
                        if (canWrite) const DataColumn(label: Text('Actions')),
                      ],
                      rows: [
                        for (final promo in state.codes)
                          DataRow(
                            cells: [
                              DataCell(
                                SelectableText(
                                  promo.code,
                                  style: const TextStyle(
                                    fontFamily: 'monospace',
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              DataCell(Text(promo.discountLabel)),
                              DataCell(
                                Text(
                                  promo.maxRedemptions == null
                                      ? '${promo.redemptionCount} / ∞'
                                      : '${promo.redemptionCount} / ${promo.maxRedemptions}',
                                ),
                              ),
                              DataCell(
                                Text(
                                  '${_formatDate(promo.validFrom)} → ${_formatDate(promo.validTo)}',
                                ),
                              ),
                              DataCell(_StatusChip(active: promo.isActive)),
                              DataCell(Text(_formatDateTime(promo.createdAt))),
                              if (canWrite)
                                DataCell(
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        tooltip: 'Redemptions',
                                        onPressed: isBusy
                                            ? null
                                            : () => onViewRedemptions?.call(
                                                promo,
                                              ),
                                        icon: const Icon(
                                          Icons.receipt_long_outlined,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Edit',
                                        onPressed: isBusy
                                            ? null
                                            : () => onEdit(promo),
                                        icon: const Icon(Icons.edit_outlined),
                                      ),
                                    ],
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
              tooltip: 'Previous page',
              onPressed: state.page > 1
                  ? () => context.read<PromosBloc>().add(
                      PromosEvent.pageChanged(state.page - 1),
                    )
                  : null,
              icon: const Icon(Icons.chevron_left),
            ),
            IconButton(
              tooltip: 'Next page',
              onPressed: state.page < totalPages
                  ? () => context.read<PromosBloc>().add(
                      PromosEvent.pageChanged(state.page + 1),
                    )
                  : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }
}

class _RedemptionsSheet extends StatelessWidget {
  const _RedemptionsSheet();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PromosBloc, PromosState>(
      builder: (context, state) {
        final promo = state.selectedPromo;
        final totalPages = (state.redemptionsTotal / state.redemptionsPageSize)
            .ceil()
            .clamp(1, 9999);

        return SafeArea(
          child: SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.7,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          promo == null
                              ? 'Redemptions'
                              : 'Redemptions · ${promo.code}',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(child: _buildBody(context, state)),
                  if (state.redemptions.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          '${state.redemptionsTotal} total · page ${state.redemptionsPage} of $totalPages',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppColors.textSecondary),
                        ),
                        const Spacer(),
                        IconButton(
                          onPressed: state.redemptionsPage > 1
                              ? () => context.read<PromosBloc>().add(
                                  PromosEvent.redemptionsPageChanged(
                                    state.redemptionsPage - 1,
                                  ),
                                )
                              : null,
                          icon: const Icon(Icons.chevron_left),
                        ),
                        IconButton(
                          onPressed: state.redemptionsPage < totalPages
                              ? () => context.read<PromosBloc>().add(
                                  PromosEvent.redemptionsPageChanged(
                                    state.redemptionsPage + 1,
                                  ),
                                )
                              : null,
                          icon: const Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, PromosState state) {
    if (state.redemptionsStatus == ProcessStatus.loading &&
        state.redemptions.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.redemptionsStatus == ProcessStatus.error) {
      return Center(
        child: Text(
          state.redemptionsErrorMessage ?? 'Failed to load redemptions.',
        ),
      );
    }

    if (state.redemptions.isEmpty) {
      return Center(
        child: Text(
          'No redemptions yet.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
      );
    }

    return ListView.separated(
      itemCount: state.redemptions.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final row = state.redemptions[index];
        return ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            '\$${row.discountAmount.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            'Ventor ${row.ventorId}\n'
            '${row.sessionId == null ? 'No session' : 'Session ${row.sessionId}'}\n'
            '${_formatDateTime(row.createdAt)}',
          ),
          isThreeLine: true,
        );
      },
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
