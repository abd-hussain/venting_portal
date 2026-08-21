import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/app_feature_flag.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/config/bloc/config_bloc.dart';
import 'package:venting_portal/presentation/config/bloc/config_event.dart';
import 'package:venting_portal/presentation/config/bloc/config_state.dart';
import 'package:venting_portal/presentation/config/widgets/config_dialogs.dart';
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

String _compactJson(Object? value) {
  try {
    return jsonEncode(value);
  } catch (_) {
    return value?.toString() ?? 'null';
  }
}

class ConfigScreen extends StatelessWidget {
  const ConfigScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final canWrite = diContainer<SessionService>().hasPermission(
      AdminPermissions.configWrite,
    );

    if (!canWrite) {
      return const Center(
        child: Text('You do not have permission to manage app config.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<ConfigBloc>()..add(const ConfigEvent.started()),
      child: const _ConfigView(),
    );
  }
}

class _ConfigView extends StatelessWidget {
  const _ConfigView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ConfigBloc, ConfigState>(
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
          context.read<ConfigBloc>().add(const ConfigEvent.clearMessages());
          return;
        }
        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<ConfigBloc>().add(const ConfigEvent.clearMessages());
        }
      },
      builder: (context, state) {
        final isBusy = state.actionStatus == ProcessStatus.loading;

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
                        'Feature flags, key/value config, and earnings tiers.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy
                          ? null
                          : () => context.read<ConfigBloc>().add(
                              const ConfigEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                if (state.errorMessage != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    state.errorMessage!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.primaryDark,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 0, label: Text('Feature flags')),
                      ButtonSegment(value: 1, label: Text('Config KV')),
                      ButtonSegment(value: 2, label: Text('Earnings tiers')),
                    ],
                    selected: {state.tabIndex},
                    onSelectionChanged: (values) {
                      context.read<ConfigBloc>().add(
                        ConfigEvent.tabChanged(values.first),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: switch (state.tabIndex) {
                    1 => _ConfigKvTab(state: state, isBusy: isBusy),
                    2 => _EarningsTab(state: state, isBusy: isBusy),
                    _ => _FlagsTab(state: state, isBusy: isBusy),
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FlagsTab extends StatelessWidget {
  const _FlagsTab({required this.state, required this.isBusy});

  final ConfigState state;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.icon(
            onPressed: isBusy ? null : () => _upsert(context),
            icon: const Icon(Icons.add),
            label: const Text('Add flag'),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(child: _buildTable(context)),
      ],
    );
  }

  Widget _buildTable(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.flags.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.status == ProcessStatus.error && state.flags.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load flags.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<ConfigBloc>().add(
                const ConfigEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    if (state.flags.isEmpty) {
      return const Center(child: Text('No feature flags yet.'));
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
                  DataColumn(label: Text('Key')),
                  DataColumn(label: Text('Enabled')),
                  DataColumn(label: Text('Rollout')),
                  DataColumn(label: Text('Audience')),
                  DataColumn(label: Text('Updated')),
                  DataColumn(label: Text('')),
                ],
                rows: [
                  for (final flag in state.flags)
                    DataRow(
                      cells: [
                        DataCell(
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                flag.key,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (flag.description != null)
                                Text(
                                  flag.description!,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                ),
                            ],
                          ),
                        ),
                        DataCell(
                          Icon(
                            flag.enabled ? Icons.check_circle : Icons.cancel,
                            color: flag.enabled
                                ? AppColors.success
                                : AppColors.textSecondary,
                            size: 18,
                          ),
                        ),
                        DataCell(Text('${flag.rolloutPercent}%')),
                        DataCell(Text(flag.audience)),
                        DataCell(Text(_formatDateTime(flag.updatedAt))),
                        DataCell(
                          IconButton(
                            tooltip: 'Edit',
                            onPressed: isBusy
                                ? null
                                : () => _upsert(context, existing: flag),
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

  Future<void> _upsert(BuildContext context, {AppFeatureFlag? existing}) async {
    final result = await showFeatureFlagDialog(
      context: context,
      existing: existing,
    );
    if (result == null || !context.mounted) {
      return;
    }
    context.read<ConfigBloc>().add(
      ConfigEvent.upsertFlagRequested(
        key: result.key,
        description: result.description,
        enabled: result.enabled,
        rolloutPercent: result.rolloutPercent,
        audience: result.audience,
      ),
    );
  }
}

class _ConfigKvTab extends StatelessWidget {
  const _ConfigKvTab({required this.state, required this.isBusy});

  final ConfigState state;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: FilledButton.icon(
            onPressed: isBusy ? null : () => _upsert(context),
            icon: const Icon(Icons.add),
            label: const Text('Add key'),
          ),
        ),
        const SizedBox(height: 12),
        Expanded(child: _buildTable(context)),
      ],
    );
  }

  Widget _buildTable(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.configEntries.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.configEntries.isEmpty) {
      return const Center(child: Text('No config keys yet.'));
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
                  DataColumn(label: Text('Key')),
                  DataColumn(label: Text('Value')),
                  DataColumn(label: Text('Updated')),
                  DataColumn(label: Text('')),
                ],
                rows: [
                  for (final entry in state.configEntries)
                    DataRow(
                      cells: [
                        DataCell(
                          Text(
                            entry.key,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        DataCell(
                          SizedBox(
                            width: 360,
                            child: Text(
                              _compactJson(entry.value),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        DataCell(Text(_formatDateTime(entry.updatedAt))),
                        DataCell(
                          IconButton(
                            tooltip: 'Edit',
                            onPressed: isBusy
                                ? null
                                : () => _upsert(context, existing: entry),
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

  Future<void> _upsert(BuildContext context, {AppConfigEntry? existing}) async {
    final result = await showConfigEntryDialog(
      context: context,
      existing: existing,
    );
    if (result == null || !context.mounted) {
      return;
    }
    context.read<ConfigBloc>().add(
      ConfigEvent.upsertConfigRequested(key: result.key, value: result.value),
    );
  }
}

class _EarningsTab extends StatelessWidget {
  const _EarningsTab({required this.state, required this.isBusy});

  final ConfigState state;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final tiers = state.earningsTiers.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Typed helper for the earnings_tiers config key.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            FilledButton.icon(
              onPressed: isBusy ? null : () => _edit(context),
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Edit JSON'),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: tiers.isEmpty
              ? const Center(child: Text('No earnings tiers configured.'))
              : Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: ListView.separated(
                    itemCount: tiers.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final tier = tiers[index];
                      final value = tier.value;
                      String rateLabel = _compactJson(value);
                      if (value is Map && value['rate_per_minute'] != null) {
                        rateLabel = '\$${value['rate_per_minute']}/min';
                      }
                      return ListTile(
                        title: Text(tier.key),
                        subtitle: Text(
                          rateLabel,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }

  Future<void> _edit(BuildContext context) async {
    final result = await showEarningsTiersDialog(
      context: context,
      initial: state.earningsTiers,
    );
    if (result == null || !context.mounted) {
      return;
    }
    context.read<ConfigBloc>().add(
      ConfigEvent.updateEarningsTiersRequested(result),
    );
  }
}
