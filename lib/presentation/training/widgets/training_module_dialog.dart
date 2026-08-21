import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/domain/entities/training_module.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<
  ({
    String id,
    String titleKey,
    String contentUrl,
    int sortOrder,
    bool isActive,
  })?
>
showTrainingModuleDialog({
  required BuildContext context,
  TrainingModule? existing,
  int? suggestedSortOrder,
}) {
  return showDialog(
    context: context,
    builder: (context) => _TrainingModuleDialog(
      existing: existing,
      suggestedSortOrder: suggestedSortOrder,
    ),
  );
}

class _TrainingModuleDialog extends StatefulWidget {
  const _TrainingModuleDialog({this.existing, this.suggestedSortOrder});

  final TrainingModule? existing;
  final int? suggestedSortOrder;

  @override
  State<_TrainingModuleDialog> createState() => _TrainingModuleDialogState();
}

class _TrainingModuleDialogState extends State<_TrainingModuleDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _idController;
  late final TextEditingController _titleController;
  late final TextEditingController _urlController;
  late final TextEditingController _sortController;
  late bool _isActive;
  String? _formError;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final module = widget.existing;
    _idController = TextEditingController(text: module?.id ?? '');
    _titleController = TextEditingController(text: module?.titleKey ?? '');
    _urlController = TextEditingController(text: module?.contentUrl ?? '');
    _sortController = TextEditingController(
      text: (module?.sortOrder ?? widget.suggestedSortOrder ?? 0).toString(),
    );
    _isActive = module?.isActive ?? true;
  }

  @override
  void dispose() {
    _idController.dispose();
    _titleController.dispose();
    _urlController.dispose();
    _sortController.dispose();
    super.dispose();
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

    final url = _urlController.text.trim();
    final uri = Uri.tryParse(url);
    if (uri == null || !(uri.isScheme('http') || uri.isScheme('https'))) {
      setState(() => _formError = 'Content URL must be http or https.');
      return;
    }

    Navigator.of(context).pop((
      id: _idController.text.trim(),
      titleKey: _titleController.text.trim(),
      contentUrl: url,
      sortOrder: sortOrder,
      isActive: _isActive,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEdit ? 'Edit training module' : 'Add training module'),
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
                    hintText: 'e.g. intro_safety',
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
                    hintText: 'e.g. training.intro_safety.title',
                    helperText: 'Localization / CMS key for the module title',
                  ),
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return 'Required';
                    }
                    if (trimmed.length > 128) {
                      return 'Max 128 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _urlController,
                  decoration: const InputDecoration(
                    labelText: 'Content URL',
                    hintText: 'https://…',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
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
                  subtitle: const Text(
                    'Inactive modules stay in history but are excluded from completion totals',
                  ),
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
