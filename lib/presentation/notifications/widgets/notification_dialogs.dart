import 'package:flutter/material.dart';
import 'package:venting_portal/domain/enums/notification_enums.dart';

Future<
  ({
    String title,
    String body,
    BroadcastAudience audience,
    List<String>? userIds,
  })?
>
showBroadcastDialog({required BuildContext context}) {
  return showDialog(
    context: context,
    builder: (context) => const _BroadcastDialog(),
  );
}

class _BroadcastDialog extends StatefulWidget {
  const _BroadcastDialog();

  @override
  State<_BroadcastDialog> createState() => _BroadcastDialogState();
}

class _BroadcastDialogState extends State<_BroadcastDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _userIdsController = TextEditingController();
  BroadcastAudience _audience = BroadcastAudience.all;

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _userIdsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Broadcast notification'),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _titleController,
                maxLength: 200,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _bodyController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Body',
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<BroadcastAudience>(
                initialValue: _audience,
                decoration: const InputDecoration(labelText: 'Audience'),
                items: [
                  for (final audience in BroadcastAudience.values)
                    DropdownMenuItem(
                      value: audience,
                      child: Text(audience.label),
                    ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _audience = value);
                  }
                },
              ),
              if (_audience == BroadcastAudience.userIds) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _userIdsController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'User IDs',
                    alignLabelWithHint: true,
                    helperText: 'Comma or newline separated UUIDs',
                  ),
                  validator: (value) {
                    if (_audience != BroadcastAudience.userIds) {
                      return null;
                    }
                    final ids = _parseIds(value);
                    if (ids.isEmpty) {
                      return 'At least one user ID is required';
                    }
                    return null;
                  },
                ),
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
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) {
              return;
            }
            final ids = _audience == BroadcastAudience.userIds
                ? _parseIds(_userIdsController.text)
                : null;
            Navigator.of(context).pop((
              title: _titleController.text.trim(),
              body: _bodyController.text.trim(),
              audience: _audience,
              userIds: ids,
            ));
          },
          child: const Text('Send'),
        ),
      ],
    );
  }

  List<String> _parseIds(String? value) {
    if (value == null || value.trim().isEmpty) {
      return const [];
    }
    return value
        .split(RegExp(r'[\s,]+'))
        .map((part) => part.trim())
        .where((part) => part.isNotEmpty)
        .toList();
  }
}

Future<({String userId, String title, String body})?> showSendToUserDialog({
  required BuildContext context,
}) {
  return showDialog(
    context: context,
    builder: (context) => const _SendToUserDialog(),
  );
}

class _SendToUserDialog extends StatefulWidget {
  const _SendToUserDialog();

  @override
  State<_SendToUserDialog> createState() => _SendToUserDialogState();
}

class _SendToUserDialogState extends State<_SendToUserDialog> {
  final _formKey = GlobalKey<FormState>();
  final _userIdController = TextEditingController();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  @override
  void dispose() {
    _userIdController.dispose();
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Send to user'),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _userIdController,
                decoration: const InputDecoration(labelText: 'User ID'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _titleController,
                maxLength: 200,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _bodyController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Body',
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) {
              return;
            }
            Navigator.of(context).pop((
              userId: _userIdController.text.trim(),
              title: _titleController.text.trim(),
              body: _bodyController.text.trim(),
            ));
          },
          child: const Text('Send'),
        ),
      ],
    );
  }
}
