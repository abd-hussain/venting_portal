import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/listener_training.dart';
import 'package:venting_portal/domain/entities/training_module.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/training_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/training/bloc/training_bloc.dart';
import 'package:venting_portal/presentation/training/bloc/training_event.dart';
import 'package:venting_portal/presentation/training/bloc/training_state.dart';
import 'package:venting_portal/presentation/training/widgets/training_module_dialog.dart';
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

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canReadModules = session.hasAnyPermission([
      AdminPermissions.catalogsWrite,
      AdminPermissions.usersRead,
    ]);
    final canWriteModules = session.hasPermission(
      AdminPermissions.catalogsWrite,
    );
    final canReadProgress = session.hasPermission(AdminPermissions.usersRead);
    final canForceComplete = session.hasPermission(AdminPermissions.usersWrite);

    if (!canReadModules && !canReadProgress) {
      return const Center(
        child: Text('You do not have permission to view training.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<TrainingBloc>()..add(const TrainingEvent.started()),
      child: _TrainingView(
        canWriteModules: canWriteModules,
        canReadProgress: canReadProgress,
        canForceComplete: canForceComplete,
        canReadModules: canReadModules,
      ),
    );
  }
}

class _TrainingView extends StatelessWidget {
  const _TrainingView({
    required this.canWriteModules,
    required this.canReadProgress,
    required this.canForceComplete,
    required this.canReadModules,
  });

  final bool canWriteModules;
  final bool canReadProgress;
  final bool canForceComplete;
  final bool canReadModules;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TrainingBloc, TrainingState>(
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
          context.read<TrainingBloc>().add(const TrainingEvent.clearMessages());
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<TrainingBloc>().add(const TrainingEvent.clearMessages());
        }
      },
      builder: (context, state) {
        final isBusy = state.actionStatus == ProcessStatus.loading;
        final showTabs = canReadModules && canReadProgress;
        final tabIndex = showTabs ? state.tabIndex : (canReadModules ? 0 : 1);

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
                        'Manage listener training curriculum and force-complete progress.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy
                          ? null
                          : () => context.read<TrainingBloc>().add(
                              const TrainingEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    if (canWriteModules && tabIndex == 0) ...[
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: isBusy
                            ? null
                            : () => _upsertModule(context, state.modules),
                        icon: const Icon(Icons.add),
                        label: const Text('Add module'),
                      ),
                    ],
                  ],
                ),
                if (showTabs) ...[
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SegmentedButton<int>(
                      segments: const [
                        ButtonSegment(value: 0, label: Text('Modules')),
                        ButtonSegment(
                          value: 1,
                          label: Text('Listener progress'),
                        ),
                      ],
                      selected: {tabIndex},
                      onSelectionChanged: (values) {
                        context.read<TrainingBloc>().add(
                          TrainingEvent.tabChanged(values.first),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Expanded(
                  child: tabIndex == 0
                      ? _ModulesTable(
                          state: state,
                          canWrite: canWriteModules,
                          isBusy: isBusy,
                          onEdit: (module) => _upsertModule(
                            context,
                            state.modules,
                            existing: module,
                          ),
                        )
                      : _ListenerProgressPanel(
                          canForceComplete: canForceComplete,
                          isBusy: isBusy,
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _upsertModule(
    BuildContext context,
    List<TrainingModule> modules, {
    TrainingModule? existing,
  }) async {
    final suggested = modules.isEmpty
        ? 0
        : modules.map((m) => m.sortOrder).reduce((a, b) => a > b ? a : b) + 1;
    final result = await showTrainingModuleDialog(
      context: context,
      existing: existing,
      suggestedSortOrder: suggested,
    );
    if (result == null || !context.mounted) {
      return;
    }

    context.read<TrainingBloc>().add(
      TrainingEvent.upsertModuleRequested(
        id: result.id,
        titleKey: result.titleKey,
        contentUrl: result.contentUrl,
        sortOrder: result.sortOrder,
        isActive: result.isActive,
      ),
    );
  }
}

class _ModulesTable extends StatelessWidget {
  const _ModulesTable({
    required this.state,
    required this.canWrite,
    required this.isBusy,
    required this.onEdit,
  });

  final TrainingState state;
  final bool canWrite;
  final bool isBusy;
  final ValueChanged<TrainingModule> onEdit;

  @override
  Widget build(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.modules.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.modules.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load modules.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<TrainingBloc>().add(
                const TrainingEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.modules.isEmpty) {
      return Center(
        child: Text(
          'No training modules yet.',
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
                columns: [
                  const DataColumn(label: Text('Order')),
                  const DataColumn(label: Text('ID')),
                  const DataColumn(label: Text('Title key')),
                  const DataColumn(label: Text('Content')),
                  const DataColumn(label: Text('Status')),
                  if (canWrite) const DataColumn(label: Text('Actions')),
                ],
                rows: [
                  for (final module in state.modules)
                    DataRow(
                      cells: [
                        DataCell(Text('${module.sortOrder}')),
                        DataCell(
                          SelectableText(
                            module.id,
                            style: const TextStyle(fontFamily: 'monospace'),
                          ),
                        ),
                        DataCell(Text(module.titleKey)),
                        DataCell(
                          SelectableText(
                            module.contentUrl,
                            style: const TextStyle(
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                        DataCell(_StatusChip(active: module.isActive)),
                        if (canWrite)
                          DataCell(
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: isBusy ? null : () => onEdit(module),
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
    );
  }
}

class _ListenerProgressPanel extends StatefulWidget {
  const _ListenerProgressPanel({
    required this.canForceComplete,
    required this.isBusy,
  });

  final bool canForceComplete;
  final bool isBusy;

  @override
  State<_ListenerProgressPanel> createState() => _ListenerProgressPanelState();
}

class _ListenerProgressPanelState extends State<_ListenerProgressPanel> {
  late final TextEditingController _listenerIdController;

  @override
  void initState() {
    super.initState();
    _listenerIdController = TextEditingController(
      text: context.read<TrainingBloc>().state.listenerIdInput,
    );
  }

  @override
  void dispose() {
    _listenerIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TrainingBloc, TrainingState>(
      builder: (context, state) {
        final training = state.listenerTraining;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
                    onChanged: (value) => context.read<TrainingBloc>().add(
                      TrainingEvent.listenerIdChanged(value),
                    ),
                    onSubmitted: (_) => context.read<TrainingBloc>().add(
                      const TrainingEvent.loadListenerTrainingRequested(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: state.listenerStatus == ProcessStatus.loading
                      ? null
                      : () => context.read<TrainingBloc>().add(
                          const TrainingEvent.loadListenerTrainingRequested(),
                        ),
                  child: const Text('Load progress'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (state.listenerStatus == ProcessStatus.loading &&
                training == null)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (state.listenerErrorMessage != null && training == null)
              Expanded(
                child: Center(
                  child: Text(
                    state.listenerErrorMessage!,
                    style: const TextStyle(color: AppColors.error),
                  ),
                ),
              )
            else if (training == null)
              Expanded(
                child: Center(
                  child: Text(
                    'Enter a listener ID to view training progress.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              )
            else ...[
              _ProgressSummary(training: training),
              const SizedBox(height: 12),
              Expanded(
                child: Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: ListView.separated(
                    itemCount: training.items.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = training.items[index];
                      final status = item.trainingStatus;
                      final canComplete =
                          widget.canForceComplete &&
                          status != TrainingStatus.completed;

                      return ListTile(
                        title: Text(item.module.titleKey),
                        subtitle: Text(
                          '${item.module.id}\n'
                          '${item.module.isActive ? 'Active' : 'Inactive'} · '
                          '${item.completedAt == null ? 'Not completed' : _formatDateTime(item.completedAt!)}',
                        ),
                        isThreeLine: true,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _TrainingStatusChip(status: status),
                            if (canComplete) ...[
                              const SizedBox(width: 8),
                              FilledButton.tonal(
                                onPressed: widget.isBusy
                                    ? null
                                    : () => context.read<TrainingBloc>().add(
                                        TrainingEvent.forceCompleteRequested(
                                          item.module.id,
                                        ),
                                      ),
                                child: const Text('Force complete'),
                              ),
                            ],
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _ProgressSummary extends StatelessWidget {
  const _ProgressSummary({required this.training});

  final ListenerTraining training;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Listener ${training.listenerId}',
              style: const TextStyle(
                fontFamily: 'monospace',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            '${training.completedCount} / ${training.totalCount} active modules',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(width: 12),
          Chip(
            label: Text(training.allCompleted ? 'All complete' : 'In progress'),
            visualDensity: VisualDensity.compact,
            side: BorderSide.none,
            backgroundColor: training.allCompleted
                ? AppColors.success.withValues(alpha: 0.15)
                : AppColors.primarySoft,
            labelStyle: TextStyle(
              color: training.allCompleted
                  ? AppColors.success
                  : AppColors.primaryDark,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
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

class _TrainingStatusChip extends StatelessWidget {
  const _TrainingStatusChip({required this.status});

  final TrainingStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      TrainingStatus.completed => AppColors.success,
      TrainingStatus.inProgress => AppColors.primaryDark,
      TrainingStatus.notStarted => AppColors.textSecondary,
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
