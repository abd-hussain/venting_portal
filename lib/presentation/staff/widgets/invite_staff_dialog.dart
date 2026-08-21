import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/domain/entities/admin_role.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<
  ({
    String email,
    String fullName,
    List<String> roleKeys,
    String? temporaryPassword,
  })?
>
showInviteStaffDialog({
  required BuildContext context,
  required List<AdminRole> roles,
}) {
  return showDialog(
    context: context,
    builder: (context) => _InviteStaffDialog(roles: roles),
  );
}

class _InviteStaffDialog extends StatefulWidget {
  const _InviteStaffDialog({required this.roles});

  final List<AdminRole> roles;

  @override
  State<_InviteStaffDialog> createState() => _InviteStaffDialogState();
}

class _InviteStaffDialogState extends State<_InviteStaffDialog> {
  final _emailController = TextEditingController();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _selectedRoles = <String>{};
  String? _error;

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _emailController.text.trim();
    final name = _nameController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || name.isEmpty) {
      setState(() => _error = 'Email and full name are required.');
      return;
    }
    if (_selectedRoles.isEmpty) {
      setState(() => _error = 'Select at least one role.');
      return;
    }
    if (password.isNotEmpty && !_isStrongPassword(password)) {
      setState(
        () => _error =
            'Temporary password needs 8+ chars, 1 uppercase, and 1 number.',
      );
      return;
    }

    Navigator.of(context).pop((
      email: email,
      fullName: name,
      roleKeys: _selectedRoles.toList()..sort(),
      temporaryPassword: password.isEmpty ? null : password,
    ));
  }

  bool _isStrongPassword(String value) {
    return value.length >= 8 &&
        value.contains(RegExp('[A-Z]')) &&
        value.contains(RegExp('[0-9]'));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Invite staff'),
      content: SizedBox(
        width: 460,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Full name'),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _passwordController,
                decoration: const InputDecoration(
                  labelText: 'Temporary password (optional)',
                  helperText: 'Leave blank to auto-generate.',
                ),
                obscureText: true,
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
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Invite')),
      ],
    );
  }
}

Future<void> showTemporaryPasswordDialog({
  required BuildContext context,
  required String email,
  required String temporaryPassword,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Temporary password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Share this one-time password with $email:'),
            const SizedBox(height: 12),
            SelectableText(
              temporaryPassword,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: temporaryPassword));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Password copied')),
                );
              }
            },
            child: const Text('Copy'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Done'),
          ),
        ],
      );
    },
  );
}
