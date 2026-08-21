import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:venting_portal/presentation/notifications/bloc/notifications_event.dart';
import 'package:venting_portal/presentation/notifications/bloc/notifications_state.dart';
import 'package:venting_portal/presentation/notifications/widgets/notification_dialogs.dart';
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

String _shortId(String id) {
  if (id.length <= 12) {
    return id;
  }
  return '${id.substring(0, 8)}…';
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canRead = session.hasAnyPermission([
      AdminPermissions.usersRead,
      AdminPermissions.usersWrite,
    ]);
    final canWrite = session.hasPermission(AdminPermissions.usersWrite);

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view notifications.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<NotificationsBloc>()
            ..add(const NotificationsEvent.started()),
      child: _NotificationsView(canWrite: canWrite),
    );
  }
}

class _NotificationsView extends StatelessWidget {
  const _NotificationsView({required this.canWrite});

  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NotificationsBloc, NotificationsState>(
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
          context.read<NotificationsBloc>().add(
            const NotificationsEvent.clearMessages(),
          );
          return;
        }
        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<NotificationsBloc>().add(
            const NotificationsEvent.clearMessages(),
          );
        }
      },
      builder: (context, state) {
        final isBusy = state.actionStatus == ProcessStatus.loading;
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
                        'System notification history. Broadcast or send to a single user.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy
                          ? null
                          : () => context.read<NotificationsBloc>().add(
                              const NotificationsEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    if (canWrite) ...[
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: isBusy ? null : () => _sendToUser(context),
                        icon: const Icon(Icons.person_outline),
                        label: const Text('Send to user'),
                      ),
                      const SizedBox(width: 8),
                      FilledButton.icon(
                        onPressed: isBusy ? null : () => _broadcast(context),
                        icon: const Icon(Icons.campaign_outlined),
                        label: const Text('Broadcast'),
                      ),
                    ],
                  ],
                ),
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
                          ? () => context.read<NotificationsBloc>().add(
                              NotificationsEvent.pageChanged(state.page - 1),
                            )
                          : null,
                      icon: const Icon(Icons.chevron_left),
                    ),
                    IconButton(
                      onPressed: state.page < totalPages
                          ? () => context.read<NotificationsBloc>().add(
                              NotificationsEvent.pageChanged(state.page + 1),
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

  Widget _buildTable(BuildContext context, NotificationsState state) {
    if (state.status == ProcessStatus.loading && state.notifications.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.status == ProcessStatus.error && state.notifications.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load notifications.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<NotificationsBloc>().add(
                const NotificationsEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    if (state.notifications.isEmpty) {
      return Center(
        child: Text(
          'No system notifications yet.',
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
                  DataColumn(label: Text('Sent')),
                  DataColumn(label: Text('User')),
                  DataColumn(label: Text('Title')),
                  DataColumn(label: Text('Body')),
                  DataColumn(label: Text('Read')),
                ],
                rows: [
                  for (final item in state.notifications)
                    DataRow(
                      cells: [
                        DataCell(Text(_formatDateTime(item.createdAt))),
                        DataCell(
                          InkWell(
                            onTap: () async {
                              await Clipboard.setData(
                                ClipboardData(text: item.userId),
                              );
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('User ID copied'),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              _shortId(item.userId),
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          SizedBox(
                            width: 180,
                            child: Text(
                              item.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          SizedBox(
                            width: 280,
                            child: Text(
                              item.body,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        DataCell(
                          Icon(
                            item.isRead
                                ? Icons.mark_email_read_outlined
                                : Icons.mark_email_unread_outlined,
                            size: 18,
                            color: item.isRead
                                ? AppColors.textSecondary
                                : AppColors.primary,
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

  Future<void> _broadcast(BuildContext context) async {
    final result = await showBroadcastDialog(context: context);
    if (result == null || !context.mounted) {
      return;
    }
    context.read<NotificationsBloc>().add(
      NotificationsEvent.broadcastRequested(
        title: result.title,
        body: result.body,
        audience: result.audience,
        userIds: result.userIds,
      ),
    );
  }

  Future<void> _sendToUser(BuildContext context) async {
    final result = await showSendToUserDialog(context: context);
    if (result == null || !context.mounted) {
      return;
    }
    context.read<NotificationsBloc>().add(
      NotificationsEvent.sendToUserRequested(
        userId: result.userId,
        title: result.title,
        body: result.body,
      ),
    );
  }
}
