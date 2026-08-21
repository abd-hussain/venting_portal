import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/domain/entities/app_feature_flag.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<
  ({
    String key,
    String? description,
    bool enabled,
    int rolloutPercent,
    String audience,
  })?
>
showFeatureFlagDialog({
  required BuildContext context,
  AppFeatureFlag? existing,
}) {
  return showDialog(
    context: context,
    builder: (context) => _FeatureFlagDialog(existing: existing),
  );
}

class _FeatureFlagDialog extends StatefulWidget {
  const _FeatureFlagDialog({this.existing});

  final AppFeatureFlag? existing;

  @override
  State<_FeatureFlagDialog> createState() => _FeatureFlagDialogState();
}

class _FeatureFlagDialogState extends State<_FeatureFlagDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _keyController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _audienceController;
  late final TextEditingController _rolloutController;
  late bool _enabled;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _keyController = TextEditingController(text: existing?.key ?? '');
    _descriptionController = TextEditingController(
      text: existing?.description ?? '',
    );
    _audienceController = TextEditingController(
      text: existing?.audience ?? 'all',
    );
    _rolloutController = TextEditingController(
      text: '${existing?.rolloutPercent ?? 100}',
    );
    _enabled = existing?.enabled ?? false;
  }

  @override
  void dispose() {
    _keyController.dispose();
    _descriptionController.dispose();
    _audienceController.dispose();
    _rolloutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;
    return AlertDialog(
      title: Text(editing ? 'Edit feature flag' : 'Add feature flag'),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _keyController,
                enabled: !editing,
                decoration: const InputDecoration(labelText: 'Key'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              TextFormField(
                controller: _audienceController,
                decoration: const InputDecoration(
                  labelText: 'Audience',
                  helperText: 'e.g. all, ventor, listener',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _rolloutController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Rollout %',
                  helperText: '0–100',
                ),
                validator: (value) {
                  final parsed = int.tryParse(value ?? '');
                  if (parsed == null || parsed < 0 || parsed > 100) {
                    return 'Enter 0–100';
                  }
                  return null;
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Enabled'),
                value: _enabled,
                onChanged: (value) => setState(() => _enabled = value),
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
            final description = _descriptionController.text.trim();
            Navigator.of(context).pop((
              key: _keyController.text.trim(),
              description: description.isEmpty ? null : description,
              enabled: _enabled,
              rolloutPercent: int.parse(_rolloutController.text.trim()),
              audience: _audienceController.text.trim(),
            ));
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

Future<({String key, Object? value})?> showConfigEntryDialog({
  required BuildContext context,
  AppConfigEntry? existing,
}) {
  return showDialog(
    context: context,
    builder: (context) => _ConfigEntryDialog(existing: existing),
  );
}

class _ConfigEntryDialog extends StatefulWidget {
  const _ConfigEntryDialog({this.existing});

  final AppConfigEntry? existing;

  @override
  State<_ConfigEntryDialog> createState() => _ConfigEntryDialogState();
}

class _ConfigEntryDialogState extends State<_ConfigEntryDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _keyController;
  late final TextEditingController _valueController;
  String? _error;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _keyController = TextEditingController(text: existing?.key ?? '');
    _valueController = TextEditingController(
      text: existing == null
          ? '{\n  \n}'
          : const JsonEncoder.withIndent('  ').convert(existing.value),
    );
  }

  @override
  void dispose() {
    _keyController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;
    return AlertDialog(
      title: Text(editing ? 'Edit config' : 'Add config key'),
      content: SizedBox(
        width: 520,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _keyController,
                enabled: !editing,
                decoration: const InputDecoration(labelText: 'Key'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _valueController,
                maxLines: 12,
                decoration: const InputDecoration(
                  labelText: 'JSON value',
                  alignLabelWithHint: true,
                  helperText: 'Any JSON: object, array, string, number, bool',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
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
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) {
              return;
            }
            try {
              final decoded = jsonDecode(_valueController.text.trim());
              setState(() => _error = null);
              Navigator.of(
                context,
              ).pop((key: _keyController.text.trim(), value: decoded));
            } on FormatException catch (error) {
              setState(() => _error = error.message);
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

Future<Map<String, dynamic>?> showEarningsTiersDialog({
  required BuildContext context,
  required Map<String, dynamic> initial,
}) {
  return showDialog<Map<String, dynamic>>(
    context: context,
    builder: (context) => _EarningsTiersDialog(initial: initial),
  );
}

class _EarningsTiersDialog extends StatefulWidget {
  const _EarningsTiersDialog({required this.initial});

  final Map<String, dynamic> initial;

  @override
  State<_EarningsTiersDialog> createState() => _EarningsTiersDialogState();
}

class _EarningsTiersDialogState extends State<_EarningsTiersDialog> {
  late final TextEditingController _controller;
  String? _error;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: const JsonEncoder.withIndent('  ').convert(widget.initial),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit earnings tiers'),
      content: SizedBox(
        width: 520,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _controller,
              maxLines: 16,
              decoration: const InputDecoration(
                labelText: 'Tiers JSON object',
                alignLabelWithHint: true,
                helperText:
                    'Example: {"bronze":{"rate_per_minute":0.5},"silver":{"rate_per_minute":0.75}}',
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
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
        FilledButton(
          onPressed: () {
            try {
              final decoded = jsonDecode(_controller.text.trim());
              if (decoded is! Map) {
                setState(() => _error = 'Root value must be a JSON object.');
                return;
              }
              Navigator.of(context).pop(Map<String, dynamic>.from(decoded));
            } on FormatException catch (error) {
              setState(() => _error = error.message);
            }
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
