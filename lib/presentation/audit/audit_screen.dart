import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/audit/bloc/audit_bloc.dart';
import 'package:venting_portal/presentation/audit/bloc/audit_event.dart';
import 'package:venting_portal/presentation/audit/bloc/audit_state.dart';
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

String _formatDate(DateTime value) {
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

String _shortId(String id) {
  if (id.length <= 12) {
    return id;
  }
  return '${id.substring(0, 8)}…';
}

String _prettyJson(Map<String, dynamic>? value) {
  if (value == null || value.isEmpty) {
    return '—';
  }
  return const JsonEncoder.withIndent('  ').convert(value);
}

class AuditScreen extends StatelessWidget {
  const AuditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final canRead = diContainer<SessionService>().hasPermission(
      AdminPermissions.auditRead,
    );

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view audit logs.'),
      );
    }

    return BlocProvider(
      create: (_) => diContainer<AuditBloc>()..add(const AuditEvent.started()),
      child: const _AuditView(),
    );
  }
}

class _AuditView extends StatelessWidget {
  const _AuditView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuditBloc, AuditState>(
      listenWhen: (previous, current) =>
          previous.selectedEntry == null && current.selectedEntry != null,
      listener: (context, state) async {
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          backgroundColor: AppColors.surface,
          builder: (sheetContext) {
            return BlocProvider.value(
              value: context.read<AuditBloc>(),
              child: const _AuditDetailSheet(),
            );
          },
        );
        if (context.mounted) {
          context.read<AuditBloc>().add(const AuditEvent.clearSelectedEntry());
        }
      },
      builder: (context, state) {
        final totalPages = (state.total / state.pageSize).ceil().clamp(1, 9999);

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
                        'Immutable history of admin actions.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: () => context.read<AuditBloc>().add(
                        const AuditEvent.refreshRequested(),
                      ),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const _AuditFilters(),
                const SizedBox(height: 16),
                Expanded(child: _buildTable(context, state)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      '${state.total} total · page ${state.page} of $totalPages',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: state.page > 1
                          ? () => context.read<AuditBloc>().add(
                              AuditEvent.pageChanged(state.page - 1),
                            )
                          : null,
                      icon: const Icon(Icons.chevron_left),
                    ),
                    IconButton(
                      onPressed: state.page < totalPages
                          ? () => context.read<AuditBloc>().add(
                              AuditEvent.pageChanged(state.page + 1),
                            )
                          : null,
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTable(BuildContext context, AuditState state) {
    if (state.status == ProcessStatus.loading && state.entries.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.status == ProcessStatus.error && state.entries.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load audit logs.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<AuditBloc>().add(
                const AuditEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    if (state.entries.isEmpty) {
      return Center(
        child: Text(
          'No audit entries found.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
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
                  DataColumn(label: Text('When')),
                  DataColumn(label: Text('Action')),
                  DataColumn(label: Text('Entity')),
                  DataColumn(label: Text('Entity ID')),
                  DataColumn(label: Text('Admin')),
                  DataColumn(label: Text('IP')),
                  DataColumn(label: Text('')),
                ],
                rows: [
                  for (final entry in state.entries)
                    DataRow(
                      cells: [
                        DataCell(Text(_formatDateTime(entry.createdAt))),
                        DataCell(
                          Text(
                            entry.action,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        DataCell(Text(entry.entityType)),
                        DataCell(
                          SelectableText(
                            _shortId(entry.entityId),
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ),
                        DataCell(
                          SelectableText(
                            _shortId(entry.adminUserId),
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ),
                        DataCell(Text(entry.ip ?? '—')),
                        DataCell(
                          IconButton(
                            tooltip: 'Details',
                            onPressed: () => context.read<AuditBloc>().add(
                              AuditEvent.openEntryRequested(entry.id),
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

class _AuditFilters extends StatefulWidget {
  const _AuditFilters();

  @override
  State<_AuditFilters> createState() => _AuditFiltersState();
}

class _AuditFiltersState extends State<_AuditFilters> {
  late final TextEditingController _adminController;
  late final TextEditingController _typeController;
  late final TextEditingController _entityController;

  @override
  void initState() {
    super.initState();
    final state = context.read<AuditBloc>().state;
    _adminController = TextEditingController(text: state.adminUserIdInput);
    _typeController = TextEditingController(text: state.entityTypeInput);
    _entityController = TextEditingController(text: state.entityIdInput);
  }

  @override
  void dispose() {
    _adminController.dispose();
    _typeController.dispose();
    _entityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuditBloc, AuditState>(
      buildWhen: (previous, current) =>
          previous.from != current.from || previous.to != current.to,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _adminController,
                    decoration: const InputDecoration(
                      labelText: 'Admin user ID',
                      isDense: true,
                    ),
                    onChanged: (value) => context.read<AuditBloc>().add(
                      AuditEvent.adminUserIdChanged(value),
                    ),
                    onSubmitted: (_) => _apply(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _typeController,
                    decoration: const InputDecoration(
                      labelText: 'Entity type',
                      hintText: 'user, session, payout…',
                      isDense: true,
                    ),
                    onChanged: (value) => context.read<AuditBloc>().add(
                      AuditEvent.entityTypeChanged(value),
                    ),
                    onSubmitted: (_) => _apply(context),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _entityController,
                    decoration: const InputDecoration(
                      labelText: 'Entity ID',
                      isDense: true,
                    ),
                    onChanged: (value) => context.read<AuditBloc>().add(
                      AuditEvent.entityIdChanged(value),
                    ),
                    onSubmitted: (_) => _apply(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _pickRange(context, state),
                  icon: const Icon(Icons.date_range),
                  label: Text(
                    state.from == null && state.to == null
                        ? 'Any date'
                        : '${state.from == null ? '…' : _formatDate(state.from!)} → ${state.to == null ? '…' : _formatDate(state.to!)}',
                  ),
                ),
                if (state.from != null || state.to != null)
                  TextButton(
                    onPressed: () {
                      context.read<AuditBloc>().add(
                        const AuditEvent.rangeChanged(),
                      );
                    },
                    child: const Text('Clear dates'),
                  ),
                FilledButton(
                  onPressed: () => _apply(context),
                  child: const Text('Apply filters'),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  void _apply(BuildContext context) {
    context.read<AuditBloc>().add(const AuditEvent.applyFiltersRequested());
  }

  Future<void> _pickRange(BuildContext context, AuditState state) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      initialDateRange: state.from != null && state.to != null
          ? DateTimeRange(start: state.from!, end: state.to!)
          : null,
    );
    if (picked == null || !context.mounted) {
      return;
    }
    final from = DateTime(
      picked.start.year,
      picked.start.month,
      picked.start.day,
    );
    final to = DateTime(
      picked.end.year,
      picked.end.month,
      picked.end.day,
      23,
      59,
      59,
    );
    context.read<AuditBloc>().add(AuditEvent.rangeChanged(from: from, to: to));
  }
}

class _AuditDetailSheet extends StatelessWidget {
  const _AuditDetailSheet();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuditBloc, AuditState>(
      builder: (context, state) {
        final entry = state.selectedEntry;
        if (entry == null) {
          return const SizedBox.shrink();
        }

        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: 16,
              bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.88,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          entry.action,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView(
                      children: [
                        _DetailRow(
                          label: 'When',
                          value: _formatDateTime(entry.createdAt),
                        ),
                        _DetailRow(
                          label: 'Audit ID',
                          value: entry.id,
                          mono: true,
                          copyable: true,
                        ),
                        _DetailRow(
                          label: 'Admin',
                          value: entry.adminUserId,
                          mono: true,
                          copyable: true,
                        ),
                        _DetailRow(
                          label: 'Entity type',
                          value: entry.entityType,
                        ),
                        _DetailRow(
                          label: 'Entity ID',
                          value: entry.entityId,
                          mono: true,
                          copyable: true,
                        ),
                        if (entry.ip != null)
                          _DetailRow(label: 'IP', value: entry.ip!),
                        if (entry.userAgent != null)
                          _DetailRow(
                            label: 'User agent',
                            value: entry.userAgent!,
                          ),
                        const SizedBox(height: 12),
                        Text(
                          'Before',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        _JsonBlock(json: entry.before),
                        const SizedBox(height: 16),
                        Text(
                          'After',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        _JsonBlock(json: entry.after),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _JsonBlock extends StatelessWidget {
  const _JsonBlock({required this.json});

  final Map<String, dynamic>? json;

  @override
  Widget build(BuildContext context) {
    final text = _prettyJson(json);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primarySoft.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 40, 12),
            child: SelectableText(
              text,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
          if (json != null && json!.isNotEmpty)
            Positioned(
              top: 4,
              right: 4,
              child: IconButton(
                tooltip: 'Copy JSON',
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: text));
                  if (context.mounted) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('Copied')));
                  }
                },
                icon: const Icon(Icons.copy, size: 16),
              ),
            ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.mono = false,
    this.copyable = false,
  });

  final String label;
  final String value;
  final bool mono;
  final bool copyable;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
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
              style: TextStyle(
                fontFamily: mono ? 'monospace' : null,
                fontSize: mono ? 12 : null,
              ),
            ),
          ),
          if (copyable)
            IconButton(
              tooltip: 'Copy',
              visualDensity: VisualDensity.compact,
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: value));
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Copied')));
                }
              },
              icon: const Icon(Icons.copy, size: 16),
            ),
        ],
      ),
    );
  }
}
