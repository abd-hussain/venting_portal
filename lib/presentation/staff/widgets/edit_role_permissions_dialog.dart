import 'package:flutter/material.dart';
import 'package:venting_portal/domain/entities/admin_role.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<List<String>?> showEditRolePermissionsDialog({
  required BuildContext context,
  required AdminRole role,
  required List<AdminPermissionItem> permissions,
}) {
  return showDialog<List<String>>(
    context: context,
    builder: (context) =>
        _EditRolePermissionsDialog(role: role, permissions: permissions),
  );
}

class _EditRolePermissionsDialog extends StatefulWidget {
  const _EditRolePermissionsDialog({
    required this.role,
    required this.permissions,
  });

  final AdminRole role;
  final List<AdminPermissionItem> permissions;

  @override
  State<_EditRolePermissionsDialog> createState() =>
      _EditRolePermissionsDialogState();
}

class _EditRolePermissionsDialogState
    extends State<_EditRolePermissionsDialog> {
  late final Set<String> _selected = {...widget.role.permissionKeys};

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('${widget.role.name} permissions'),
      content: SizedBox(
        width: 520,
        height: 420,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.role.description ?? widget.role.key,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: widget.permissions.length,
                itemBuilder: (context, index) {
                  final permission = widget.permissions[index];
                  final selected = _selected.contains(permission.key);
                  return CheckboxListTile(
                    value: selected,
                    dense: true,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(permission.key),
                    subtitle: permission.description == null
                        ? null
                        : Text(permission.description!),
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          _selected.add(permission.key);
                        } else {
                          _selected.remove(permission.key);
                        }
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.of(context).pop(_selected.toList()..sort()),
          child: const Text('Save'),
        ),
      ],
    );
  }
}
