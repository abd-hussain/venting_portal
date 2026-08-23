import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/domain/entities/app_feature_flag.dart';
import 'package:venting_portal/domain/entities/earnings_tier_config.dart';
import 'package:venting_portal/domain/enums/reward_enums.dart';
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

Future<({String id, double ratePerMinute, String? label, bool isNew})?>
showEarningsTierDialog({
  required BuildContext context,
  EarningsTierConfig? existing,
  required Set<String> reservedIds,
}) {
  return showDialog(
    context: context,
    builder: (context) =>
        _EarningsTierDialog(existing: existing, reservedIds: reservedIds),
  );
}

class _EarningsTierDialog extends StatefulWidget {
  const _EarningsTierDialog({this.existing, required this.reservedIds});

  final EarningsTierConfig? existing;
  final Set<String> reservedIds;

  @override
  State<_EarningsTierDialog> createState() => _EarningsTierDialogState();
}

class _EarningsTierDialogState extends State<_EarningsTierDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _idController;
  late final TextEditingController _rateController;
  late final TextEditingController _labelController;
  EarningsTier? _presetTier;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    _idController = TextEditingController(text: existing?.id ?? '');
    _rateController = TextEditingController(
      text: existing == null ? '' : existing.ratePerMinute.toStringAsFixed(2),
    );
    _labelController = TextEditingController(text: existing?.label ?? '');
    _presetTier = EarningsTier.fromApi(existing?.id);
  }

  @override
  void dispose() {
    _idController.dispose();
    _rateController.dispose();
    _labelController.dispose();
    super.dispose();
  }

  Iterable<EarningsTier> get _availablePresets {
    return EarningsTier.values.where(
      (tier) =>
          widget.existing?.id == tier.apiValue ||
          !widget.reservedIds.contains(tier.apiValue),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.existing != null;
    return AlertDialog(
      title: Text(
        editing ? 'Edit session price tier' : 'Add session price tier',
      ),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!editing) ...[
                DropdownButtonFormField<EarningsTier?>(
                  initialValue: _presetTier,
                  decoration: const InputDecoration(
                    labelText: 'Preset tier',
                    helperText: 'Optional — pick a standard tier id',
                  ),
                  items: [
                    const DropdownMenuItem<EarningsTier?>(
                      value: null,
                      child: Text('Custom ID'),
                    ),
                    for (final tier in _availablePresets)
                      DropdownMenuItem(value: tier, child: Text(tier.label)),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _presetTier = value;
                      if (value != null) {
                        _idController.text = value.apiValue;
                        if (_labelController.text.trim().isEmpty) {
                          _labelController.text = value.label;
                        }
                      }
                    });
                  },
                ),
                const SizedBox(height: 12),
              ],
              TextFormField(
                controller: _idController,
                enabled: !editing,
                decoration: const InputDecoration(
                  labelText: 'Tier ID',
                  helperText: 'Lowercase slug, e.g. starter',
                ),
                validator: (value) {
                  final trimmed = value?.trim().toLowerCase() ?? '';
                  if (trimmed.isEmpty) {
                    return 'Required';
                  }
                  if (!RegExp(r'^[a-z][a-z0-9_]*$').hasMatch(trimmed)) {
                    return 'Use lowercase letters, numbers, underscores';
                  }
                  if (!editing && widget.reservedIds.contains(trimmed)) {
                    return 'This tier ID already exists';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _labelController,
                decoration: const InputDecoration(
                  labelText: 'Display label',
                  helperText: 'Optional — shown in admin UI',
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _rateController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                ],
                decoration: const InputDecoration(
                  labelText: 'Rate per minute',
                  prefixText: '\$ ',
                  helperText:
                      'Drives session pricing for listeners on this tier',
                ),
                validator: (value) {
                  final parsed = double.tryParse(value?.trim() ?? '');
                  if (parsed == null || parsed <= 0) {
                    return 'Enter a price greater than 0';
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
            final label = _labelController.text.trim();
            Navigator.of(context).pop((
              id: _idController.text.trim().toLowerCase(),
              ratePerMinute: double.parse(_rateController.text.trim()),
              label: label.isEmpty ? null : label,
              isNew: !editing,
            ));
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

Future<bool> confirmDeleteEarningsTier({
  required BuildContext context,
  required EarningsTierConfig tier,
}) {
  if (tier.listenerCount > 0) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cannot delete tier'),
        content: Text(
          '${tier.listenerCount} listener${tier.listenerCount == 1 ? '' : 's'} '
          'are assigned to "${tier.displayLabel}". '
          'Reassign them to another tier before deleting.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('OK'),
          ),
        ],
      ),
    ).then((_) => false);
  }

  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Delete session price tier'),
      content: Text(
        'Delete "${tier.displayLabel}" (\$${tier.ratePerMinute.toStringAsFixed(2)}/min)? '
        'This cannot be undone.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.error),
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Delete'),
        ),
      ],
    ),
  ).then((value) => value ?? false);
}
