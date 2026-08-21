import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/domain/entities/promo_code.dart';
import 'package:venting_portal/theme/app_colors.dart';

enum _DiscountType { percent, fixed }

Future<
  ({
    String code,
    int? percentOff,
    double? fixedAmount,
    int? maxRedemptions,
    DateTime? validFrom,
    DateTime? validTo,
    bool isActive,
  })?
>
showPromoCodeDialog({required BuildContext context, PromoCode? existing}) {
  return showDialog(
    context: context,
    builder: (context) => _PromoCodeDialog(existing: existing),
  );
}

class _PromoCodeDialog extends StatefulWidget {
  const _PromoCodeDialog({this.existing});

  final PromoCode? existing;

  @override
  State<_PromoCodeDialog> createState() => _PromoCodeDialogState();
}

class _PromoCodeDialogState extends State<_PromoCodeDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _codeController;
  late final TextEditingController _percentController;
  late final TextEditingController _fixedController;
  late final TextEditingController _maxRedemptionsController;
  late _DiscountType _discountType;
  DateTime? _validFrom;
  DateTime? _validTo;
  late bool _isActive;
  String? _formError;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final promo = widget.existing;
    _codeController = TextEditingController(text: promo?.code ?? '');
    _percentController = TextEditingController(
      text: promo?.percentOff?.toString() ?? '',
    );
    _fixedController = TextEditingController(
      text: promo?.fixedAmount?.toStringAsFixed(2) ?? '',
    );
    _maxRedemptionsController = TextEditingController(
      text: promo?.maxRedemptions?.toString() ?? '',
    );
    _discountType = promo?.fixedAmount != null && promo?.percentOff == null
        ? _DiscountType.fixed
        : _DiscountType.percent;
    _validFrom = promo?.validFrom?.toLocal();
    _validTo = promo?.validTo?.toLocal();
    _isActive = promo?.isActive ?? true;
  }

  @override
  void dispose() {
    _codeController.dispose();
    _percentController.dispose();
    _fixedController.dispose();
    _maxRedemptionsController.dispose();
    super.dispose();
  }

  Future<void> _pickDate({required bool isFrom}) async {
    final initial = (isFrom ? _validFrom : _validTo) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) {
      return;
    }
    setState(() {
      if (isFrom) {
        _validFrom = DateTime(picked.year, picked.month, picked.day);
      } else {
        _validTo = DateTime(picked.year, picked.month, picked.day, 23, 59, 59);
      }
    });
  }

  String _dateLabel(DateTime? value) {
    if (value == null) {
      return 'Not set';
    }
    final y = value.year.toString().padLeft(4, '0');
    final m = value.month.toString().padLeft(2, '0');
    final d = value.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  void _submit() {
    setState(() => _formError = null);
    if (!_formKey.currentState!.validate()) {
      return;
    }

    int? percentOff;
    double? fixedAmount;

    if (_discountType == _DiscountType.percent) {
      percentOff = int.tryParse(_percentController.text.trim());
      if (percentOff == null || percentOff < 1 || percentOff > 100) {
        setState(() => _formError = 'Percent off must be between 1 and 100.');
        return;
      }
    } else {
      fixedAmount = double.tryParse(_fixedController.text.trim());
      if (fixedAmount == null || fixedAmount <= 0) {
        setState(() => _formError = 'Fixed amount must be greater than 0.');
        return;
      }
    }

    final maxRaw = _maxRedemptionsController.text.trim();
    int? maxRedemptions;
    if (maxRaw.isNotEmpty) {
      maxRedemptions = int.tryParse(maxRaw);
      if (maxRedemptions == null || maxRedemptions < 1) {
        setState(() => _formError = 'Max redemptions must be at least 1.');
        return;
      }
    }

    if (_validFrom != null &&
        _validTo != null &&
        !_validTo!.isAfter(_validFrom!)) {
      setState(() => _formError = 'Valid to must be after valid from.');
      return;
    }

    Navigator.of(context).pop((
      code: _codeController.text.trim().toUpperCase(),
      percentOff: percentOff,
      fixedAmount: fixedAmount,
      maxRedemptions: maxRedemptions,
      validFrom: _validFrom,
      validTo: _validTo,
      isActive: _isActive,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEdit ? 'Edit promo code' : 'Create promo code'),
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
                  controller: _codeController,
                  decoration: const InputDecoration(
                    labelText: 'Code',
                    hintText: 'e.g. WELCOME10',
                    helperText: 'Stored uppercase; max 32 characters',
                  ),
                  textCapitalization: TextCapitalization.characters,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9_]')),
                  ],
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return 'Required';
                    }
                    if (trimmed.length > 32) {
                      return 'Max 32 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                SegmentedButton<_DiscountType>(
                  segments: const [
                    ButtonSegment(
                      value: _DiscountType.percent,
                      label: Text('Percent off'),
                    ),
                    ButtonSegment(
                      value: _DiscountType.fixed,
                      label: Text('Fixed amount'),
                    ),
                  ],
                  selected: {_discountType},
                  onSelectionChanged: (values) {
                    setState(() => _discountType = values.first);
                  },
                ),
                const SizedBox(height: 12),
                if (_discountType == _DiscountType.percent)
                  TextFormField(
                    controller: _percentController,
                    decoration: const InputDecoration(
                      labelText: 'Percent off',
                      hintText: '1–100',
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  )
                else
                  TextFormField(
                    controller: _fixedController,
                    decoration: const InputDecoration(
                      labelText: 'Fixed amount',
                      hintText: 'e.g. 5.00',
                      prefixText: '\$ ',
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _maxRedemptionsController,
                  decoration: const InputDecoration(
                    labelText: 'Max redemptions',
                    hintText: 'Optional',
                    helperText: 'Leave empty for unlimited',
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
                const SizedBox(height: 12),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Valid from'),
                  subtitle: Text(_dateLabel(_validFrom)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_validFrom != null)
                        IconButton(
                          tooltip: 'Clear',
                          onPressed: () => setState(() => _validFrom = null),
                          icon: const Icon(Icons.clear),
                        ),
                      IconButton(
                        tooltip: 'Pick date',
                        onPressed: () => _pickDate(isFrom: true),
                        icon: const Icon(Icons.calendar_today_outlined),
                      ),
                    ],
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Valid to'),
                  subtitle: Text(_dateLabel(_validTo)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_validTo != null)
                        IconButton(
                          tooltip: 'Clear',
                          onPressed: () => setState(() => _validTo = null),
                          icon: const Icon(Icons.clear),
                        ),
                      IconButton(
                        tooltip: 'Pick date',
                        onPressed: () => _pickDate(isFrom: false),
                        icon: const Icon(Icons.calendar_today_outlined),
                      ),
                    ],
                  ),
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
