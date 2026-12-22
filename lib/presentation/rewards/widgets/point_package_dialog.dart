import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/domain/entities/point_package.dart';

Future<
  ({
    String code,
    int points,
    double priceUsd,
    int? bonusPercent,
    bool clearBonusPercent,
    int sortOrder,
    bool isActive,
  })?
>
showPointPackageDialog({
  required BuildContext context,
  PointPackage? existing,
}) {
  return showDialog(
    context: context,
    builder: (context) => _PointPackageDialog(existing: existing),
  );
}

class _PointPackageDialog extends StatefulWidget {
  const _PointPackageDialog({this.existing});

  final PointPackage? existing;

  @override
  State<_PointPackageDialog> createState() => _PointPackageDialogState();
}

class _PointPackageDialogState extends State<_PointPackageDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _codeController;
  late final TextEditingController _pointsController;
  late final TextEditingController _priceController;
  late final TextEditingController _bonusController;
  late final TextEditingController _sortController;
  late bool _isActive;
  String? _formError;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final pkg = widget.existing;
    _codeController = TextEditingController(text: pkg?.code ?? '');
    _pointsController = TextEditingController(
      text: (pkg?.points ?? 0).toString(),
    );
    _priceController = TextEditingController(
      text: pkg == null ? '' : _formatPrice(pkg.priceUsd),
    );
    _bonusController = TextEditingController(
      text: pkg?.bonusPercent?.toString() ?? '',
    );
    _sortController = TextEditingController(
      text: (pkg?.sortOrder ?? 0).toString(),
    );
    _isActive = pkg?.isActive ?? true;
  }

  @override
  void dispose() {
    _codeController.dispose();
    _pointsController.dispose();
    _priceController.dispose();
    _bonusController.dispose();
    _sortController.dispose();
    super.dispose();
  }

  String _formatPrice(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  int? _parseOptionalInt(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return int.tryParse(trimmed);
  }

  void _submit() {
    setState(() => _formError = null);
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final points = int.tryParse(_pointsController.text.trim());
    if (points == null || points < 1) {
      setState(() => _formError = 'Points must be at least 1.');
      return;
    }

    final price = double.tryParse(_priceController.text.trim());
    if (price == null || price < 0) {
      setState(() => _formError = 'Price must be 0 or greater.');
      return;
    }

    final bonus = _parseOptionalInt(_bonusController.text);
    if (bonus != null && (bonus < 0 || bonus > 100)) {
      setState(() => _formError = 'Bonus percent must be between 0 and 100.');
      return;
    }

    final sortOrder = int.tryParse(_sortController.text.trim());
    if (sortOrder == null || sortOrder < 0) {
      setState(() => _formError = 'Sort order must be 0 or greater.');
      return;
    }

    Navigator.of(context).pop((
      code: _codeController.text.trim().toLowerCase(),
      points: points,
      priceUsd: price,
      bonusPercent: bonus,
      clearBonusPercent:
          _isEdit && bonus == null && widget.existing?.bonusPercent != null,
      sortOrder: sortOrder,
      isActive: _isActive,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEdit ? 'Edit point package' : 'Create point package'),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _codeController,
                  enabled: !_isEdit,
                  decoration: InputDecoration(
                    labelText: 'Code',
                    hintText: 'e.g. pkg_500',
                    helperText: _isEdit
                        ? 'Code cannot be changed after create'
                        : 'Stable id exposed to mobile; stored lowercase',
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9_]')),
                  ],
                  validator: (value) {
                    if (_isEdit) {
                      return null;
                    }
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
                  controller: _pointsController,
                  decoration: const InputDecoration(
                    labelText: 'Points',
                    helperText: 'Points credited on purchase',
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _priceController,
                  decoration: const InputDecoration(
                    labelText: 'Price (USD)',
                    hintText: 'e.g. 4.99',
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Required';
                    }
                    if (double.tryParse(value.trim()) == null) {
                      return 'Invalid number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _bonusController,
                  decoration: const InputDecoration(
                    labelText: 'Bonus percent',
                    hintText: 'Optional, e.g. 20',
                    helperText: 'Shown as "+N% bonus" in the app',
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _sortController,
                  decoration: const InputDecoration(
                    labelText: 'Sort order',
                    helperText: 'Lower numbers appear first',
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Active'),
                  subtitle: const Text(
                    'Inactive packages are hidden from mobile buy-points',
                  ),
                  value: _isActive,
                  onChanged: (value) => setState(() => _isActive = value),
                ),
                if (_formError != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _formError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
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
