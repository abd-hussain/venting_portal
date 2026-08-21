import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/achievement.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/achievements/bloc/achievements_bloc.dart';
import 'package:venting_portal/presentation/achievements/bloc/achievements_event.dart';
import 'package:venting_portal/presentation/achievements/bloc/achievements_state.dart';
import 'package:venting_portal/presentation/achievements/widgets/achievement_dialogs.dart';
import 'package:venting_portal/theme/app_colors.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canList = session.hasPermission(AdminPermissions.usersRead);
    final canWrite = session.hasPermission(AdminPermissions.catalogsWrite);
    final canGrant = session.hasPermission(AdminPermissions.usersWrite);

    if (!canList && !canWrite) {
      return const Center(
        child: Text('You do not have permission to view achievements.'),
      );
    }

    return BlocProvider(
      create: (_) {
        final bloc = diContainer<AchievementsBloc>();
        if (canList) {
          bloc.add(const AchievementsEvent.started());
        }
        return bloc;
      },
      child: _AchievementsView(
        canList: canList,
        canWrite: canWrite,
        canGrant: canGrant,
      ),
    );
  }
}

class _AchievementsView extends StatelessWidget {
  const _AchievementsView({
    required this.canList,
    required this.canWrite,
    required this.canGrant,
  });

  final bool canList;
  final bool canWrite;
  final bool canGrant;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AchievementsBloc, AchievementsState>(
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
          context.read<AchievementsBloc>().add(
            const AchievementsEvent.clearMessages(),
          );
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<AchievementsBloc>().add(
            const AchievementsEvent.clearMessages(),
          );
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
                        'Manage the ventor achievement catalog and grant unlocks.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    if (canList)
                      IconButton(
                        tooltip: 'Refresh',
                        onPressed: isBusy || isLoading
                            ? null
                            : () => context.read<AchievementsBloc>().add(
                                const AchievementsEvent.refreshRequested(),
                              ),
                        icon: const Icon(Icons.refresh),
                      ),
                    if (canWrite) ...[
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: isBusy
                            ? null
                            : () => _upsert(context, state.achievements),
                        icon: const Icon(Icons.add),
                        label: const Text('Add achievement'),
                      ),
                    ],
                  ],
                ),
                if (!canList) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Listing requires users:read. You can still create or update achievements with catalogs:write.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                Expanded(child: _buildBody(context, state, isBusy)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    AchievementsState state,
    bool isBusy,
  ) {
    if (!canList) {
      return Center(
        child: Text(
          canWrite
              ? 'Use “Add achievement” to upsert by ID. Listing is unavailable without users:read.'
              : 'No achievements to show.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
          textAlign: TextAlign.center,
        ),
      );
    }

    if (state.status == ProcessStatus.loading && state.achievements.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.achievements.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load achievements.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<AchievementsBloc>().add(
                const AchievementsEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.achievements.isEmpty) {
      return Center(
        child: Text(
          'No achievements yet.',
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
                  const DataColumn(label: Text('Subtitle key')),
                  const DataColumn(label: Text('Description key')),
                  const DataColumn(label: Text('Status')),
                  if (canWrite || canGrant)
                    const DataColumn(label: Text('Actions')),
                ],
                rows: [
                  for (final item in state.achievements)
                    DataRow(
                      cells: [
                        DataCell(Text('${item.sortOrder}')),
                        DataCell(
                          SelectableText(
                            item.id,
                            style: const TextStyle(fontFamily: 'monospace'),
                          ),
                        ),
                        DataCell(Text(item.titleKey)),
                        DataCell(Text(item.subtitleKey)),
                        DataCell(Text(item.descriptionKey)),
                        DataCell(_StatusChip(active: item.isActive)),
                        if (canWrite || canGrant)
                          DataCell(
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (canGrant)
                                  IconButton(
                                    tooltip: 'Grant to ventor',
                                    onPressed: isBusy
                                        ? null
                                        : () => _grant(context, item),
                                    icon: const Icon(
                                      Icons.card_giftcard_outlined,
                                    ),
                                  ),
                                if (canWrite)
                                  IconButton(
                                    tooltip: 'Edit',
                                    onPressed: isBusy
                                        ? null
                                        : () => _upsert(
                                            context,
                                            state.achievements,
                                            existing: item,
                                          ),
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
    );
  }

  Future<void> _upsert(
    BuildContext context,
    List<Achievement> achievements, {
    Achievement? existing,
  }) async {
    final suggested = achievements.isEmpty
        ? 0
        : achievements.map((a) => a.sortOrder).reduce((a, b) => a > b ? a : b) +
              1;
    final result = await showAchievementDialog(
      context: context,
      existing: existing,
      suggestedSortOrder: suggested,
    );
    if (result == null || !context.mounted) {
      return;
    }

    context.read<AchievementsBloc>().add(
      AchievementsEvent.upsertRequested(
        id: result.id,
        titleKey: result.titleKey,
        subtitleKey: result.subtitleKey,
        descriptionKey: result.descriptionKey,
        sortOrder: result.sortOrder,
        isActive: result.isActive,
      ),
    );
  }

  Future<void> _grant(BuildContext context, Achievement achievement) async {
    final ventorId = await showGrantAchievementDialog(
      context: context,
      achievement: achievement,
    );
    if (ventorId == null || !context.mounted) {
      return;
    }

    context.read<AchievementsBloc>().add(
      AchievementsEvent.grantRequested(
        ventorId: ventorId,
        achievementId: achievement.id,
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
