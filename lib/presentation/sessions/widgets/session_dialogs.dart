import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<String?> showCancelSessionDialog({required BuildContext context}) {
  return showDialog<String>(
    context: context,
    builder: (context) => const _CancelSessionDialog(),
  );
}

class _CancelSessionDialog extends StatefulWidget {
  const _CancelSessionDialog();

  @override
  State<_CancelSessionDialog> createState() => _CancelSessionDialogState();
}

class _CancelSessionDialogState extends State<_CancelSessionDialog> {
  final _reasonController = TextEditingController();

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Cancel session'),
      content: SizedBox(
        width: 420,
        child: TextField(
          controller: _reasonController,
          maxLines: 4,
          maxLength: 1000,
          decoration: const InputDecoration(
            labelText: 'Reason',
            alignLabelWithHint: true,
            helperText: 'Optional note for audit trail',
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Back'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.error),
          onPressed: () =>
              Navigator.of(context).pop(_reasonController.text.trim()),
          child: const Text('Cancel session'),
        ),
      ],
    );
  }
}

Future<double?> showRefundSessionDialog({
  required BuildContext context,
  double? maxAmount,
}) {
  return showDialog<double>(
    context: context,
    builder: (context) => _RefundSessionDialog(maxAmount: maxAmount),
  );
}

class _RefundSessionDialog extends StatefulWidget {
  const _RefundSessionDialog({this.maxAmount});

  final double? maxAmount;

  @override
  State<_RefundSessionDialog> createState() => _RefundSessionDialogState();
}

class _RefundSessionDialogState extends State<_RefundSessionDialog> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  var _fullRefund = true;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final maxHint = widget.maxAmount == null
        ? null
        : 'Leave empty for full refund'
              '${widget.maxAmount! > 0 ? ' (paid ${widget.maxAmount!.toStringAsFixed(2)})' : ''}';

    return AlertDialog(
      title: const Text('Refund session'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Full refund'),
                value: _fullRefund,
                onChanged: (value) => setState(() => _fullRefund = value),
              ),
              if (!_fullRefund)
                TextFormField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Amount',
                    helperText: maxHint,
                  ),
                  validator: (value) {
                    final parsed = double.tryParse(value?.trim() ?? '');
                    if (parsed == null || parsed <= 0) {
                      return 'Enter an amount greater than 0';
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
            if (_fullRefund) {
              Navigator.of(context).pop(0);
              return;
            }
            if (!_formKey.currentState!.validate()) {
              return;
            }
            Navigator.of(
              context,
            ).pop(double.parse(_amountController.text.trim()));
          },
          child: const Text('Refund'),
        ),
      ],
    );
  }
}
