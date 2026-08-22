import 'package:flutter/material.dart';
import 'package:venting_portal/domain/enums/review_enums.dart';
import 'package:venting_portal/presentation/widgets/reason_template_chips.dart';
import 'package:venting_portal/presentation/widgets/reason_templates.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<({String reason, bool needsMoreInfo})?> showRejectListenerDialog({
  required BuildContext context,
}) {
  return showDialog(
    context: context,
    builder: (context) => const _RejectListenerDialog(),
  );
}

class _RejectListenerDialog extends StatefulWidget {
  const _RejectListenerDialog();

  @override
  State<_RejectListenerDialog> createState() => _RejectListenerDialogState();
}

class _RejectListenerDialogState extends State<_RejectListenerDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();
  var _needsMoreInfo = false;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Reject listener'),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ReasonTemplateChips(
                templates: ReasonTemplates.rejectListener,
                controller: _reasonController,
              ),
              TextFormField(
                controller: _reasonController,
                maxLines: 4,
                maxLength: 2000,
                decoration: const InputDecoration(
                  labelText: 'Reason',
                  alignLabelWithHint: true,
                  helperText: 'Pick a template, then refine if needed',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Required';
                  }
                  return null;
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Needs more info'),
                subtitle: const Text(
                  'Ask the listener to update and resubmit instead of a hard reject',
                ),
                value: _needsMoreInfo,
                onChanged: (value) => setState(() => _needsMoreInfo = value),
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
          style: FilledButton.styleFrom(backgroundColor: AppColors.error),
          onPressed: () {
            if (!_formKey.currentState!.validate()) {
              return;
            }
            Navigator.of(context).pop((
              reason: _reasonController.text.trim(),
              needsMoreInfo: _needsMoreInfo,
            ));
          },
          child: const Text('Reject'),
        ),
      ],
    );
  }
}

Future<({IdentityDecision decision, String? note})?>
showIdentityDecisionDialog({required BuildContext context}) {
  return showDialog(
    context: context,
    builder: (context) => const _IdentityDecisionDialog(),
  );
}

class _IdentityDecisionDialog extends StatefulWidget {
  const _IdentityDecisionDialog();

  @override
  State<_IdentityDecisionDialog> createState() =>
      _IdentityDecisionDialogState();
}

class _IdentityDecisionDialogState extends State<_IdentityDecisionDialog> {
  IdentityDecision _decision = IdentityDecision.approved;
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Decide identity'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<IdentityDecision>(
              segments: [
                for (final decision in IdentityDecision.values)
                  ButtonSegment(value: decision, label: Text(decision.label)),
              ],
              selected: {_decision},
              onSelectionChanged: (values) {
                setState(() => _decision = values.first);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _noteController,
              maxLines: 3,
              maxLength: 2000,
              decoration: const InputDecoration(
                labelText: 'Note',
                alignLabelWithHint: true,
                helperText: 'Optional reviewer note',
              ),
            ),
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
            final note = _noteController.text.trim();
            Navigator.of(
              context,
            ).pop((decision: _decision, note: note.isEmpty ? null : note));
          },
          child: const Text('Submit'),
        ),
      ],
    );
  }
}
