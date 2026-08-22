import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/presentation/widgets/reason_template_chips.dart';
import 'package:venting_portal/presentation/widgets/reason_templates.dart';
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ReasonTemplateChips(
              templates: ReasonTemplates.cancelSession,
              controller: _reasonController,
            ),
            TextField(
              controller: _reasonController,
              maxLines: 4,
              maxLength: 1000,
              decoration: const InputDecoration(
                labelText: 'Reason',
                alignLabelWithHint: true,
                helperText: 'Optional note for audit trail',
              ),
            ),
          ],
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

class RefundPreview {
  const RefundPreview({
    required this.amountPaid,
    required this.alreadyRefunded,
    required this.refundable,
    required this.currency,
    this.ventorId,
    this.listenerId,
  });

  final double amountPaid;
  final double alreadyRefunded;
  final double refundable;
  final String currency;
  final String? ventorId;
  final String? listenerId;

  bool get isFullyRefunded => refundable <= 0.0001;
}

/// Returns refund amount (`0` = full remaining), or null if cancelled.
/// Returns a sentinel `-1` when soft-blocked (caller should no-op).
Future<double?> showRefundSessionDialog({
  required BuildContext context,
  required RefundPreview preview,
}) {
  if (preview.isFullyRefunded) {
    return showDialog<double>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Already refunded'),
        content: Text(
          'This session is fully refunded '
          '(paid ${preview.amountPaid.toStringAsFixed(2)} ${preview.currency}, '
          'refunded ${preview.alreadyRefunded.toStringAsFixed(2)}). '
          'Double refunds are blocked.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    ).then((_) => -1);
  }

  return showDialog<double>(
    context: context,
    builder: (context) => _RefundSessionDialog(preview: preview),
  );
}

class _RefundSessionDialog extends StatefulWidget {
  const _RefundSessionDialog({required this.preview});

  final RefundPreview preview;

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

  double get _selectedAmount {
    if (_fullRefund) {
      return widget.preview.refundable;
    }
    return double.tryParse(_amountController.text.trim()) ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.preview;
    final amount = _selectedAmount;
    final remainingAfter = (p.refundable - amount).clamp(0, p.refundable);

    return AlertDialog(
      title: const Text('Refund session'),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.primarySoft.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Refund preview',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Paid: ${p.amountPaid.toStringAsFixed(2)} ${p.currency}',
                      ),
                      Text(
                        'Already refunded: ${p.alreadyRefunded.toStringAsFixed(2)} ${p.currency}',
                      ),
                      Text(
                        'Refundable now: ${p.refundable.toStringAsFixed(2)} ${p.currency}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      if (p.ventorId != null)
                        Text(
                          'Ventor: ${p.ventorId}',
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                      if (p.listenerId != null)
                        Text(
                          'Listener: ${p.listenerId}',
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                      const SizedBox(height: 8),
                      Text(
                        'This action sends ${amount.toStringAsFixed(2)} ${p.currency} back to the ventor. '
                        'Remaining refundable after: ${remainingAfter.toStringAsFixed(2)} ${p.currency}.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Full remaining refund'),
                value: _fullRefund,
                onChanged: (value) => setState(() => _fullRefund = value),
              ),
              if (!_fullRefund)
                TextFormField(
                  controller: _amountController,
                  onChanged: (_) => setState(() {}),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Amount',
                    helperText:
                        'Max ${p.refundable.toStringAsFixed(2)} ${p.currency}',
                  ),
                  validator: (value) {
                    final parsed = double.tryParse(value?.trim() ?? '');
                    if (parsed == null || parsed <= 0) {
                      return 'Enter an amount greater than 0';
                    }
                    if (parsed > p.refundable + 0.0001) {
                      return 'Cannot exceed refundable amount';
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
              // Sentinel 0 = full remaining (existing API contract).
              Navigator.of(context).pop(0.0);
              return;
            }
            if (!_formKey.currentState!.validate()) {
              return;
            }
            Navigator.of(
              context,
            ).pop(double.parse(_amountController.text.trim()));
          },
          child: Text(
            'Confirm refund (${amount.toStringAsFixed(2)} ${p.currency})',
          ),
        ),
      ],
    );
  }
}
