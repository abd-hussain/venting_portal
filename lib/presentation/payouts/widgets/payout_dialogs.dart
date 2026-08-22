import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/presentation/widgets/reason_template_chips.dart';
import 'package:venting_portal/presentation/widgets/reason_templates.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<String?> showApprovePayoutDialog({required BuildContext context}) {
  return showDialog<String>(
    context: context,
    builder: (context) => const _ApprovePayoutDialog(),
  );
}

class _ApprovePayoutDialog extends StatefulWidget {
  const _ApprovePayoutDialog();

  @override
  State<_ApprovePayoutDialog> createState() => _ApprovePayoutDialogState();
}

class _ApprovePayoutDialogState extends State<_ApprovePayoutDialog> {
  final _referenceController = TextEditingController();

  @override
  void dispose() {
    _referenceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Approve payout'),
      content: SizedBox(
        width: 420,
        child: TextField(
          controller: _referenceController,
          decoration: const InputDecoration(
            labelText: 'Payment reference',
            hintText: 'Optional bank / PayPal reference',
          ),
          maxLength: 64,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () =>
              Navigator.of(context).pop(_referenceController.text.trim()),
          child: const Text('Approve'),
        ),
      ],
    );
  }
}

Future<String?> showRejectPayoutDialog({required BuildContext context}) {
  return showDialog<String>(
    context: context,
    builder: (context) => const _RejectPayoutDialog(),
  );
}

class _RejectPayoutDialog extends StatefulWidget {
  const _RejectPayoutDialog();

  @override
  State<_RejectPayoutDialog> createState() => _RejectPayoutDialogState();
}

class _RejectPayoutDialogState extends State<_RejectPayoutDialog> {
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
      title: const Text('Reject payout'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ReasonTemplateChips(
                templates: ReasonTemplates.rejectPayout,
                controller: _reasonController,
              ),
              TextFormField(
                controller: _reasonController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Reason',
                  alignLabelWithHint: true,
                  helperText: 'Balance will be restored to available',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  if (value.trim().length > 2000) {
                    return 'Max 2000 characters';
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
            Navigator.of(context).pop(_reasonController.text.trim());
          },
          child: const Text('Reject'),
        ),
      ],
    );
  }
}

Future<({String amount, String note})?> showAdjustWalletDialog({
  required BuildContext context,
}) {
  return showDialog(
    context: context,
    builder: (context) => const _AdjustWalletDialog(),
  );
}

class _AdjustWalletDialog extends StatefulWidget {
  const _AdjustWalletDialog();

  @override
  State<_AdjustWalletDialog> createState() => _AdjustWalletDialogState();
}

class _AdjustWalletDialogState extends State<_AdjustWalletDialog> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  String? _formError;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Adjust wallet'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Positive amounts credit available balance; negative amounts debit.',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _amountController,
                decoration: const InputDecoration(
                  labelText: 'Amount',
                  hintText: 'e.g. 10.00 or -5.00',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^-?\d*\.?\d{0,2}'),
                  ),
                ],
                validator: (value) {
                  final trimmed = value?.trim() ?? '';
                  if (trimmed.isEmpty) {
                    return 'Required';
                  }
                  final amount = double.tryParse(trimmed);
                  if (amount == null) {
                    return 'Invalid amount';
                  }
                  if (amount == 0) {
                    return 'Amount must not be zero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _noteController,
                maxLines: 3,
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
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            setState(() => _formError = null);
            if (!_formKey.currentState!.validate()) {
              return;
            }
            Navigator.of(context).pop((
              amount: _amountController.text.trim(),
              note: _noteController.text.trim(),
            ));
          },
          child: const Text('Apply'),
        ),
      ],
    );
  }
}
