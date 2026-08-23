import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/domain/entities/reward_offer.dart';
import 'package:venting_portal/domain/enums/reward_enums.dart';

Future<
  ({
    String code,
    RewardOfferKind kind,
    int pointsCost,
    int? percentOff,
    int? freeMinutes,
    EarningsTier? minTier,
    EarningsTier? maxTier,
    bool isWelcomeGift,
    bool isActive,
    DateTime? expiresAt,
    bool clearExpiresAt,
  })?
>
showRewardOfferDialog({required BuildContext context, RewardOffer? existing}) {
  return showDialog(
    context: context,
    builder: (context) => _RewardOfferDialog(existing: existing),
  );
}

class _RewardOfferDialog extends StatefulWidget {
  const _RewardOfferDialog({this.existing});

  final RewardOffer? existing;

  @override
  State<_RewardOfferDialog> createState() => _RewardOfferDialogState();
}

class _RewardOfferDialogState extends State<_RewardOfferDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _codeController;
  late final TextEditingController _pointsController;
  late final TextEditingController _percentController;
  late final TextEditingController _minutesController;
  late RewardOfferKind _kind;
  EarningsTier? _minTier;
  EarningsTier? _maxTier;
  late bool _isWelcomeGift;
  late bool _isActive;
  DateTime? _expiresAt;
  String? _formError;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final offer = widget.existing;
    _codeController = TextEditingController(text: offer?.code ?? '');
    _pointsController = TextEditingController(
      text: (offer?.pointsCost ?? 0).toString(),
    );
    _percentController = TextEditingController(
      text: offer?.percentOff?.toString() ?? '',
    );
    _minutesController = TextEditingController(
      text: offer?.freeMinutes?.toString() ?? '',
    );
    _kind = offer?.offerKind ?? RewardOfferKind.percentOff;
    _minTier = offer?.minEarningsTier;
    _maxTier = offer?.maxEarningsTier;
    _isWelcomeGift = offer?.isWelcomeGift ?? false;
    _isActive = offer?.isActive ?? true;
    _expiresAt = offer?.expiresAt?.toLocal();
  }

  @override
  void dispose() {
    _codeController.dispose();
    _pointsController.dispose();
    _percentController.dispose();
    _minutesController.dispose();
    super.dispose();
  }

  Future<void> _pickExpirationDate() async {
    final initial = _expiresAt ?? DateTime.now().add(const Duration(days: 30));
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
      _expiresAt = DateTime(picked.year, picked.month, picked.day, 23, 59, 59);
    });
  }

  String _dateLabel(DateTime? value) {
    if (value == null) {
      return 'No expiration';
    }
    final y = value.year.toString().padLeft(4, '0');
    final m = value.month.toString().padLeft(2, '0');
    final d = value.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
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
    if (points == null || points < 0) {
      setState(() => _formError = 'Points cost must be 0 or greater.');
      return;
    }

    int? percentOff;
    int? freeMinutes;

    if (_kind == RewardOfferKind.percentOff) {
      percentOff = _parseOptionalInt(_percentController.text);
      if (percentOff == null || percentOff < 1 || percentOff > 100) {
        setState(() => _formError = 'Percent off must be between 1 and 100.');
        return;
      }
    } else if (_kind == RewardOfferKind.freeMinutes) {
      freeMinutes = _parseOptionalInt(_minutesController.text);
      if (freeMinutes == null || freeMinutes < 1) {
        setState(() => _formError = 'Free minutes must be at least 1.');
        return;
      }
    }

    if (_minTier != null &&
        _maxTier != null &&
        _minTier!.index > _maxTier!.index) {
      setState(() => _formError = 'Min tier cannot be above max tier.');
      return;
    }

    Navigator.of(context).pop((
      code: _codeController.text.trim().toLowerCase(),
      kind: _kind,
      pointsCost: points,
      percentOff: percentOff,
      freeMinutes: freeMinutes,
      minTier: _minTier,
      maxTier: _maxTier,
      isWelcomeGift: _isWelcomeGift,
      isActive: _isActive,
      expiresAt: _expiresAt,
      clearExpiresAt:
          _isEdit && _expiresAt == null && widget.existing?.expiresAt != null,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEdit ? 'Edit reward offer' : 'Create reward offer'),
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
                    hintText: 'e.g. welcome_10',
                    helperText: 'Stored lowercase; must be unique',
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
                DropdownButtonFormField<RewardOfferKind>(
                  initialValue: _kind,
                  decoration: const InputDecoration(labelText: 'Kind'),
                  items: [
                    for (final kind in RewardOfferKind.values)
                      DropdownMenuItem(value: kind, child: Text(kind.label)),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _kind = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _pointsController,
                  decoration: const InputDecoration(labelText: 'Points cost'),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                ),
                if (_kind == RewardOfferKind.percentOff) ...[
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _percentController,
                    decoration: const InputDecoration(
                      labelText: 'Percent off',
                      hintText: '1–100',
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ],
                if (_kind == RewardOfferKind.freeMinutes) ...[
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _minutesController,
                    decoration: const InputDecoration(
                      labelText: 'Free minutes',
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<EarningsTier?>(
                        initialValue: _minTier,
                        decoration: const InputDecoration(
                          labelText: 'Min tier',
                        ),
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('Any'),
                          ),
                          for (final tier in EarningsTier.values)
                            DropdownMenuItem(
                              value: tier,
                              child: Text(tier.label),
                            ),
                        ],
                        onChanged: (value) => setState(() => _minTier = value),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<EarningsTier?>(
                        initialValue: _maxTier,
                        decoration: const InputDecoration(
                          labelText: 'Max tier',
                        ),
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('Any'),
                          ),
                          for (final tier in EarningsTier.values)
                            DropdownMenuItem(
                              value: tier,
                              child: Text(tier.label),
                            ),
                        ],
                        onChanged: (value) => setState(() => _maxTier = value),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Welcome gift'),
                  value: _isWelcomeGift,
                  onChanged: (value) => setState(() => _isWelcomeGift = value),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Active'),
                  value: _isActive,
                  onChanged: (value) => setState(() => _isActive = value),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _pickExpirationDate,
                        icon: const Icon(Icons.event_outlined, size: 18),
                        label: Text('Expires: ${_dateLabel(_expiresAt)}'),
                      ),
                    ),
                    if (_expiresAt != null) ...[
                      const SizedBox(width: 8),
                      IconButton(
                        tooltip: 'Clear expiration',
                        onPressed: () => setState(() => _expiresAt = null),
                        icon: const Icon(Icons.clear),
                      ),
                    ],
                  ],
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
