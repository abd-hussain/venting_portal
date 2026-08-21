import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/admin_role.dart';
import 'package:venting_portal/domain/entities/staff_member.dart';
import 'package:venting_portal/domain/enums/admin_account_status.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/staff/bloc/staff_bloc.dart';
import 'package:venting_portal/presentation/staff/bloc/staff_event.dart';
import 'package:venting_portal/presentation/staff/bloc/staff_state.dart';
import 'package:venting_portal/presentation/staff/widgets/edit_role_permissions_dialog.dart';
import 'package:venting_portal/presentation/staff/widgets/edit_staff_dialogs.dart';
import 'package:venting_portal/presentation/staff/widgets/invite_staff_dialog.dart';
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

class StaffScreen extends StatelessWidget {
  const StaffScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final canManage = diContainer<SessionService>().hasPermission(
      AdminPermissions.adminsManage,
    );

    if (!canManage) {
      return const Center(
        child: Text('You do not have permission to manage staff.'),
      );
    }

    return BlocProvider(
      create: (_) => diContainer<StaffBloc>()..add(const StaffEvent.started()),
      child: const _StaffView(),
    );
  }
}

class _StaffView extends StatelessWidget {
  const _StaffView();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<StaffBloc, StaffState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.actionErrorMessage != current.actionErrorMessage ||
          previous.lastTemporaryPassword != current.lastTemporaryPassword,
      listener: (context, state) async {
        if (state.actionErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.actionErrorMessage!),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<StaffBloc>().add(const StaffEvent.clearMessages());
          return;
        }

        if (state.lastTemporaryPassword != null &&
            state.lastInvitedEmail != null) {
          await showTemporaryPasswordDialog(
            context: context,
            email: state.lastInvitedEmail!,
            temporaryPassword: state.lastTemporaryPassword!,
          );
          if (context.mounted) {
            context.read<StaffBloc>().add(const StaffEvent.clearMessages());
          }
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<StaffBloc>().add(const StaffEvent.clearMessages());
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
                        'Invite teammates and manage RBAC roles.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy
                          ? null
                          : () => context.read<StaffBloc>().add(
                              const StaffEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: isBusy
                          ? null
                          : () => _invite(context, state.roles),
                      icon: const Icon(Icons.person_add_outlined),
                      label: const Text('Invite staff'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 0, label: Text('Staff')),
                      ButtonSegment(value: 1, label: Text('Roles')),
                    ],
                    selected: {state.tabIndex},
                    onSelectionChanged: (values) {
                      context.read<StaffBloc>().add(
                        StaffEvent.tabChanged(values.first),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(child: _buildBody(context, state, isBusy)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, StaffState state, bool isBusy) {
    if (state.status == ProcessStatus.loading &&
        state.staff.isEmpty &&
        state.roles.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              state.errorMessage ?? 'Failed to load staff.',
              style: const TextStyle(color: AppColors.error),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<StaffBloc>().add(
                const StaffEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.tabIndex == 0) {
      return _StaffList(staff: state.staff, roles: state.roles, isBusy: isBusy);
    }

    return _RolesList(
      roles: state.roles,
      permissions: state.permissions,
      isBusy: isBusy,
    );
  }

  Future<void> _invite(BuildContext context, List<AdminRole> roles) async {
    final result = await showInviteStaffDialog(context: context, roles: roles);
    if (result == null || !context.mounted) {
      return;
    }

    context.read<StaffBloc>().add(
      StaffEvent.inviteRequested(
        email: result.email,
        fullName: result.fullName,
        roleKeys: result.roleKeys,
        temporaryPassword: result.temporaryPassword,
      ),
    );
  }
}

class _StaffList extends StatelessWidget {
  const _StaffList({
    required this.staff,
    required this.roles,
    required this.isBusy,
  });

  final List<StaffMember> staff;
  final List<AdminRole> roles;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    if (staff.isEmpty) {
      return const Center(child: Text('No staff members yet.'));
    }

    final currentUserId = diContainer<SessionService>().user?.id;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: ListView.separated(
        itemCount: staff.length,
        separatorBuilder: (_, _) =>
            const Divider(height: 1, color: AppColors.border),
        itemBuilder: (context, index) {
          final member = staff[index];
          final isSelf = member.id == currentUserId;

          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    member.fullName,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                _StatusChip(status: member.accountStatus),
              ],
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(member.email),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final role in member.roleKeys)
                        Chip(
                          label: Text(role),
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Created ${_formatDateTime(member.createdAt)}'
                    '${member.lastLoginAt == null ? '' : ' · Last login ${_formatDateTime(member.lastLoginAt!)}'}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            isThreeLine: true,
            trailing: PopupMenuButton<String>(
              enabled: !isBusy,
              onSelected: (value) => _onAction(context, member, value, isSelf),
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'edit',
                  child: Text('Edit roles / status'),
                ),
                const PopupMenuItem(
                  value: 'reset',
                  child: Text('Reset password'),
                ),
                if (!isSelf &&
                    member.accountStatus != AdminAccountStatus.disabled)
                  const PopupMenuItem(value: 'disable', child: Text('Disable')),
                if (member.accountStatus == AdminAccountStatus.disabled)
                  const PopupMenuItem(
                    value: 'activate',
                    child: Text('Activate'),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _onAction(
    BuildContext context,
    StaffMember member,
    String action,
    bool isSelf,
  ) async {
    final bloc = context.read<StaffBloc>();

    switch (action) {
      case 'edit':
        final result = await showEditStaffDialog(
          context: context,
          staff: member,
          roles: roles,
        );
        if (result == null || !context.mounted) {
          return;
        }
        bloc.add(
          StaffEvent.updateRequested(
            staffId: member.id,
            roleKeys: result.roleKeys,
            status: result.status,
          ),
        );
      case 'reset':
        final password = await showResetPasswordDialog(
          context: context,
          staff: member,
        );
        if (password == null || !context.mounted) {
          return;
        }
        bloc.add(
          StaffEvent.resetPasswordRequested(
            staffId: member.id,
            newPassword: password,
          ),
        );
      case 'disable':
        if (isSelf) {
          return;
        }
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Disable staff member?'),
            content: Text('This revokes active sessions for ${member.email}.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Disable'),
              ),
            ],
          ),
        );
        if (confirmed != true || !context.mounted) {
          return;
        }
        bloc.add(
          StaffEvent.updateRequested(
            staffId: member.id,
            status: AdminAccountStatus.disabled,
          ),
        );
      case 'activate':
        bloc.add(
          StaffEvent.updateRequested(
            staffId: member.id,
            status: AdminAccountStatus.active,
          ),
        );
    }
  }
}

class _RolesList extends StatelessWidget {
  const _RolesList({
    required this.roles,
    required this.permissions,
    required this.isBusy,
  });

  final List<AdminRole> roles;
  final List<AdminPermissionItem> permissions;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    if (roles.isEmpty) {
      return const Center(child: Text('No roles configured.'));
    }

    return ListView.separated(
      itemCount: roles.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final role = roles[index];
        return DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            role.name,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            role.description ?? role.key,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: isBusy
                          ? null
                          : () => _editPermissions(context, role),
                      icon: const Icon(Icons.tune, size: 18),
                      label: const Text('Edit permissions'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final key in role.permissionKeys)
                      Chip(
                        label: Text(key),
                        visualDensity: VisualDensity.compact,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    if (role.permissionKeys.isEmpty)
                      Text(
                        'No permissions assigned',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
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

  Future<void> _editPermissions(BuildContext context, AdminRole role) async {
    final result = await showEditRolePermissionsDialog(
      context: context,
      role: role,
      permissions: permissions,
    );
    if (result == null || !context.mounted) {
      return;
    }

    context.read<StaffBloc>().add(
      StaffEvent.rolePermissionsRequested(
        roleId: role.id,
        permissionKeys: result,
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final AdminAccountStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      AdminAccountStatus.active => AppColors.success,
      AdminAccountStatus.invited => AppColors.primaryDark,
      AdminAccountStatus.disabled => AppColors.error,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
