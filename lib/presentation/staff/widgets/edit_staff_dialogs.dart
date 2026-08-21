import 'package:flutter/material.dart';
import 'package:venting_portal/domain/entities/admin_role.dart';
import 'package:venting_portal/domain/entities/staff_member.dart';
import 'package:venting_portal/domain/enums/admin_account_status.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<({List<String> roleKeys, AdminAccountStatus status})?>
showEditStaffDialog({
  required BuildContext context,
  required StaffMember staff,
  required List<AdminRole> roles,
}) {
  return showDialog(
    context: context,
    builder: (context) => _EditStaffDialog(staff: staff, roles: roles),
  );
}

class _EditStaffDialog extends StatefulWidget {
  const _EditStaffDialog({required this.staff, required this.roles});

  final StaffMember staff;
  final List<AdminRole> roles;

  @override
  State<_EditStaffDialog> createState() => _EditStaffDialogState();
}

class _EditStaffDialogState extends State<_EditStaffDialog> {
  late final Set<String> _selectedRoles = {...widget.staff.roleKeys};
  late AdminAccountStatus _status = widget.staff.accountStatus;
  String? _error;

  void _submit() {
    if (_selectedRoles.isEmpty) {
      setState(() => _error = 'Select at least one role.');
      return;
    }
    Navigator.of(
      context,
    ).pop((roleKeys: _selectedRoles.toList()..sort(), status: _status));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit ${widget.staff.fullName}'),
      content: SizedBox(
        width: 460,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.staff.email,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<AdminAccountStatus>(
              initialValue: _status,
              decoration: const InputDecoration(labelText: 'Status'),
              items: [
                for (final status in AdminAccountStatus.values)
                  DropdownMenuItem(value: status, child: Text(status.label)),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _status = value);
                }
              },
            ),
            const SizedBox(height: 16),
            Text(
              'Roles',
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final role in widget.roles)
                  FilterChip(
                    label: Text(role.name),
                    selected: _selectedRoles.contains(role.key),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedRoles.add(role.key);
                        } else {
                          _selectedRoles.remove(role.key);
                        }
                      });
                    },
                  ),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: AppColors.error)),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Save')),
      ],
    );
  }
}

Future<String?> showResetPasswordDialog({
  required BuildContext context,
  required StaffMember staff,
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _ResetPasswordDialog(staff: staff),
  );
}

class _ResetPasswordDialog extends StatefulWidget {
  const _ResetPasswordDialog({required this.staff});

  final StaffMember staff;

  @override
  State<_ResetPasswordDialog> createState() => _ResetPasswordDialogState();
}

class _ResetPasswordDialogState extends State<_ResetPasswordDialog> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final password = _controller.text.trim();
    if (password.length < 8 ||
        !password.contains(RegExp('[A-Z]')) ||
        !password.contains(RegExp('[0-9]'))) {
      setState(
        () => _error =
            'Password needs 8+ chars, 1 uppercase letter, and 1 number.',
      );
      return;
    }
    Navigator.of(context).pop(password);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Reset password'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Set a new password for ${widget.staff.email}.'),
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'New password'),
              onSubmitted: (_) => _submit(),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: AppColors.error)),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Reset')),
      ],
    );
  }
}
