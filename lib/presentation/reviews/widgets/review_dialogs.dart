import 'package:flutter/material.dart';
import 'package:venting_portal/domain/enums/review_enums.dart';
import 'package:venting_portal/presentation/widgets/reason_template_chips.dart';
import 'package:venting_portal/presentation/widgets/reason_templates.dart';
import 'package:venting_portal/theme/app_colors.dart';

/// Setup step ids the listener must fix after a whole-profile reject (A26 / #29).
const listenerSetupSteps = <({String id, String label})>[
  (id: 'identity_verification', label: 'Identity verification'),
  (id: 'about_you', label: 'About you'),
  (id: 'voice_intro', label: 'Voice intro'),
  (id: 'comfort_areas', label: 'Comfort areas'),
  (id: 'life_experiences', label: 'Life experiences'),
  (id: 'boundaries', label: 'Boundaries'),
  (id: 'availability', label: 'Availability'),
  (id: 'languages', label: 'Languages'),
];

Future<({String reason, List<String> stepsToRefill})?>
showRejectListenerDialog({required BuildContext context}) {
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
  final _selectedSteps = <String>{};
  String? _stepsError;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Reject listener profile'),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Select which setup steps the listener must refill. '
                  'They cannot go online until the profile is approved again.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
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
                    helperText: 'Shown to the listener',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                Text(
                  'Steps to refill',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final step in listenerSetupSteps)
                      FilterChip(
                        label: Text(step.label),
                        selected: _selectedSteps.contains(step.id),
                        onSelected: (selected) {
                          setState(() {
                            if (selected) {
                              _selectedSteps.add(step.id);
                            } else {
                              _selectedSteps.remove(step.id);
                            }
                            _stepsError = null;
                          });
                        },
                      ),
                  ],
                ),
                if (_stepsError != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _stepsError!,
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
          style: FilledButton.styleFrom(backgroundColor: AppColors.error),
          onPressed: () {
            if (!_formKey.currentState!.validate()) {
              return;
            }
            if (_selectedSteps.isEmpty) {
              setState(
                () => _stepsError = 'Select at least one step to refill',
              );
              return;
            }
            Navigator.of(context).pop((
              reason: _reasonController.text.trim(),
              stepsToRefill: _selectedSteps.toList()..sort(),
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
            Text(
              'Deprecated — prefer whole-profile approve/reject. '
              'Kept for audit on a verification attempt.',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 12),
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
