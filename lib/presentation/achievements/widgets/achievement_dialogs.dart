import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/domain/entities/achievement.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<
  ({
    String id,
    String titleKey,
    String subtitleKey,
    String descriptionKey,
    int sortOrder,
    bool isActive,
  })?
>
showAchievementDialog({
  required BuildContext context,
  Achievement? existing,
  int? suggestedSortOrder,
}) {
  return showDialog(
    context: context,
    builder: (context) => _AchievementDialog(
      existing: existing,
      suggestedSortOrder: suggestedSortOrder,
    ),
  );
}

class _AchievementDialog extends StatefulWidget {
  const _AchievementDialog({this.existing, this.suggestedSortOrder});

  final Achievement? existing;
  final int? suggestedSortOrder;

  @override
  State<_AchievementDialog> createState() => _AchievementDialogState();
}

class _AchievementDialogState extends State<_AchievementDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _idController;
  late final TextEditingController _titleController;
  late final TextEditingController _subtitleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _sortController;
  late bool _isActive;
  String? _formError;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _idController = TextEditingController(text: item?.id ?? '');
    _titleController = TextEditingController(text: item?.titleKey ?? '');
    _subtitleController = TextEditingController(text: item?.subtitleKey ?? '');
    _descriptionController = TextEditingController(
      text: item?.descriptionKey ?? '',
    );
    _sortController = TextEditingController(
      text: (item?.sortOrder ?? widget.suggestedSortOrder ?? 0).toString(),
    );
    _isActive = item?.isActive ?? true;
  }

  @override
  void dispose() {
    _idController.dispose();
    _titleController.dispose();
    _subtitleController.dispose();
    _descriptionController.dispose();
    _sortController.dispose();
    super.dispose();
  }

  String? _requiredKey(String? value, {int max = 128}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Required';
    }
    if (trimmed.length > max) {
      return 'Max $max characters';
    }
    return null;
  }

  void _submit() {
    setState(() => _formError = null);
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final sortOrder = int.tryParse(_sortController.text.trim());
    if (sortOrder == null) {
      setState(() => _formError = 'Sort order must be a number.');
      return;
    }

    Navigator.of(context).pop((
      id: _idController.text.trim(),
      titleKey: _titleController.text.trim(),
      subtitleKey: _subtitleController.text.trim(),
      descriptionKey: _descriptionController.text.trim(),
      sortOrder: sortOrder,
      isActive: _isActive,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEdit ? 'Edit achievement' : 'Add achievement'),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _idController,
                  enabled: !_isEdit,
                  decoration: const InputDecoration(
                    labelText: 'ID',
                    hintText: 'e.g. first_session',
                    helperText: 'Stable slug used by the mobile app',
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9_]')),
                  ],
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return 'Required';
                    }
                    if (trimmed.length > 64) {
                      return 'Max 64 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Title key',
                    hintText: 'e.g. achievements.first_session.title',
                  ),
                  validator: _requiredKey,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _subtitleController,
                  decoration: const InputDecoration(labelText: 'Subtitle key'),
                  validator: _requiredKey,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Description key',
                  ),
                  validator: _requiredKey,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _sortController,
                  decoration: const InputDecoration(labelText: 'Sort order'),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'-?\d')),
                  ],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Active'),
                  value: _isActive,
                  onChanged: (value) => setState(() => _isActive = value),
                ),
                if (_formError != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _formError!,
                    style: const TextStyle(color: AppColors.error),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(_isEdit ? 'Save' : 'Create'),
        ),
      ],
    );
  }
}

Future<String?> showGrantAchievementDialog({
  required BuildContext context,
  required Achievement achievement,
}) {
  return showDialog<String>(
    context: context,
    builder: (context) => _GrantAchievementDialog(achievement: achievement),
  );
}

class _GrantAchievementDialog extends StatefulWidget {
  const _GrantAchievementDialog({required this.achievement});

  final Achievement achievement;

  @override
  State<_GrantAchievementDialog> createState() =>
      _GrantAchievementDialogState();
}

class _GrantAchievementDialogState extends State<_GrantAchievementDialog> {
  final _formKey = GlobalKey<FormState>();
  final _ventorIdController = TextEditingController();

  @override
  void dispose() {
    _ventorIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Grant achievement'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Grant “${widget.achievement.id}” to a ventor.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ventorIdController,
                decoration: const InputDecoration(
                  labelText: 'Ventor ID',
                  hintText: 'UUID of the ventor profile',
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
            Navigator.of(context).pop(_ventorIdController.text.trim());
          },
          child: const Text('Grant'),
        ),
      ],
    );
  }
}
