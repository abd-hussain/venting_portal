import 'package:flutter/material.dart';
import 'package:venting_portal/presentation/widgets/reason_template_chips.dart';
import 'package:venting_portal/presentation/widgets/reason_templates.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<({String reason, DateTime? suspendedUntil})?> showSuspendUserDialog({
  required BuildContext context,
}) {
  return showDialog(
    context: context,
    builder: (context) => const _SuspendUserDialog(),
  );
}

class _SuspendUserDialog extends StatefulWidget {
  const _SuspendUserDialog();

  @override
  State<_SuspendUserDialog> createState() => _SuspendUserDialogState();
}

class _SuspendUserDialogState extends State<_SuspendUserDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();
  DateTime? _until;
  var _indefinite = true;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _pickUntil() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );
    if (date == null || !mounted) {
      return;
    }
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 12, minute: 0),
    );
    if (time == null || !mounted) {
      return;
    }
    setState(() {
      _until = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Suspend user'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ReasonTemplateChips(
                templates: ReasonTemplates.suspendUser,
                controller: _reasonController,
              ),
              TextFormField(
                controller: _reasonController,
                maxLines: 3,
                maxLength: 2000,
                decoration: const InputDecoration(
                  labelText: 'Reason',
                  alignLabelWithHint: true,
                  helperText: 'Template + free text required for audit',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Indefinite'),
                value: _indefinite,
                onChanged: (value) => setState(() {
                  _indefinite = value;
                  if (value) {
                    _until = null;
                  }
                }),
              ),
              if (!_indefinite)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    _until == null
                        ? 'Pick end date'
                        : _until!.toLocal().toString().substring(0, 16),
                  ),
                  trailing: const Icon(Icons.event),
                  onTap: _pickUntil,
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
            if (!_indefinite && _until == null) {
              return;
            }
            Navigator.of(context).pop((
              reason: _reasonController.text.trim(),
              suspendedUntil: _indefinite ? null : _until,
            ));
          },
          child: const Text('Suspend'),
        ),
      ],
    );
  }
}

Future<String?> showReasonDialog({
  required BuildContext context,
  required String title,
  required String confirmLabel,
  Color? confirmColor,
  List<String> templates = const [],
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _ReasonDialog(
      title: title,
      confirmLabel: confirmLabel,
      confirmColor: confirmColor,
      templates: templates,
    ),
  );
}

class _ReasonDialog extends StatefulWidget {
  const _ReasonDialog({
    required this.title,
    required this.confirmLabel,
    this.confirmColor,
    this.templates = const [],
  });

  final String title;
  final String confirmLabel;
  final Color? confirmColor;
  final List<String> templates;

  @override
  State<_ReasonDialog> createState() => _ReasonDialogState();
}

class _ReasonDialogState extends State<_ReasonDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.templates.isNotEmpty)
                ReasonTemplateChips(
                  templates: widget.templates,
                  controller: _reasonController,
                ),
              TextFormField(
                controller: _reasonController,
                maxLines: 4,
                maxLength: 2000,
                decoration: const InputDecoration(
                  labelText: 'Reason',
                  alignLabelWithHint: true,
                  helperText: 'Required for audit quality',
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
          style: widget.confirmColor == null
              ? null
              : FilledButton.styleFrom(backgroundColor: widget.confirmColor),
          onPressed: () {
            if (!_formKey.currentState!.validate()) {
              return;
            }
            Navigator.of(context).pop(_reasonController.text.trim());
          },
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}

Future<({String? email, bool? isActive, bool? registrationComplete})?>
showEditUserDialog({
  required BuildContext context,
  required String email,
  required bool isActive,
  required bool registrationComplete,
}) {
  return showDialog(
    context: context,
    builder: (context) => _EditUserDialog(
      email: email,
      isActive: isActive,
      registrationComplete: registrationComplete,
    ),
  );
}

class _EditUserDialog extends StatefulWidget {
  const _EditUserDialog({
    required this.email,
    required this.isActive,
    required this.registrationComplete,
  });

  final String email;
  final bool isActive;
  final bool registrationComplete;

  @override
  State<_EditUserDialog> createState() => _EditUserDialogState();
}

class _EditUserDialogState extends State<_EditUserDialog> {
  late final TextEditingController _emailController;
  late bool _isActive;
  late bool _registrationComplete;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.email);
    _isActive = widget.isActive;
    _registrationComplete = widget.registrationComplete;
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit user'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Active'),
              value: _isActive,
              onChanged: (value) => setState(() => _isActive = value),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Registration complete'),
              value: _registrationComplete,
              onChanged: (value) =>
                  setState(() => _registrationComplete = value),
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
          onPressed: () {
            final nextEmail = _emailController.text.trim();
            Navigator.of(context).pop((
              email: nextEmail == widget.email ? null : nextEmail,
              isActive: _isActive == widget.isActive ? null : _isActive,
              registrationComplete:
                  _registrationComplete == widget.registrationComplete
                  ? null
                  : _registrationComplete,
            ));
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

Future<String?> showNoteDialog({
  required BuildContext context,
  String? initialBody,
  String title = 'Add note',
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _NoteDialog(initialBody: initialBody, title: title),
  );
}

class _NoteDialog extends StatefulWidget {
  const _NoteDialog({required this.title, this.initialBody});

  final String title;
  final String? initialBody;

  @override
  State<_NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<_NoteDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _bodyController;

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController(text: widget.initialBody ?? '');
  }

  @override
  void dispose() {
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: TextFormField(
            controller: _bodyController,
            maxLines: 6,
            maxLength: 10000,
            decoration: const InputDecoration(
              labelText: 'Note',
              alignLabelWithHint: true,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Required';
              }
              return null;
            },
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
            Navigator.of(context).pop(_bodyController.text.trim());
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

Future<String?> showBanUserDialog({required BuildContext context}) {
  return showReasonDialog(
    context: context,
    title: 'Ban user',
    confirmLabel: 'Ban',
    confirmColor: AppColors.error,
    templates: ReasonTemplates.banUser,
  );
}

Future<String?> showUnsuspendUserDialog({required BuildContext context}) {
  return showReasonDialog(
    context: context,
    title: 'Unsuspend user',
    confirmLabel: 'Unsuspend',
  );
}

Future<String?> showForceLogoutDialog({required BuildContext context}) {
  return showReasonDialog(
    context: context,
    title: 'Force logout',
    confirmLabel: 'Revoke sessions',
    templates: ReasonTemplates.forceLogout,
  );
}
