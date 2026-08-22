import 'package:flutter/material.dart';
import 'package:venting_portal/domain/entities/session_report.dart';
import 'package:venting_portal/domain/enums/report_enums.dart';
import 'package:venting_portal/presentation/widgets/reason_template_chips.dart';
import 'package:venting_portal/presentation/widgets/reason_templates.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<({ReportStatus status, String? resolutionNote, bool assignToMe})?>
showUpdateReportDialog({
  required BuildContext context,
  required SessionReport report,
}) {
  return showDialog(
    context: context,
    builder: (context) => _UpdateReportDialog(report: report),
  );
}

class _UpdateReportDialog extends StatefulWidget {
  const _UpdateReportDialog({required this.report});

  final SessionReport report;

  @override
  State<_UpdateReportDialog> createState() => _UpdateReportDialogState();
}

class _UpdateReportDialogState extends State<_UpdateReportDialog> {
  late ReportStatus _status;
  late final TextEditingController _noteController;
  late bool _assignToMe;

  @override
  void initState() {
    super.initState();
    _status = widget.report.reportStatus;
    _noteController = TextEditingController(
      text: widget.report.resolutionNote ?? '',
    );
    _assignToMe = widget.report.assignedAdminId == null;
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Update report'),
      content: SizedBox(
        width: 460,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<ReportStatus>(
              initialValue: _status,
              decoration: const InputDecoration(labelText: 'Status'),
              items: [
                for (final status in ReportStatus.values)
                  DropdownMenuItem(value: status, child: Text(status.label)),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => _status = value);
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _noteController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Resolution note',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: _assignToMe,
              title: const Text('Assign to me'),
              controlAffinity: ListTileControlAffinity.leading,
              onChanged: (value) =>
                  setState(() => _assignToMe = value ?? false),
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
            Navigator.of(context).pop((
              status: _status,
              resolutionNote: _noteController.text.trim().isEmpty
                  ? null
                  : _noteController.text.trim(),
              assignToMe: _assignToMe,
            ));
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

Future<
  ({
    String userId,
    ModerationActionType action,
    String reason,
    DateTime? endsAt,
  })?
>
showModerationDialog({
  required BuildContext context,
  String? relatedReportId,
  String? suggestedUserId,
  String? contextLabel,
}) {
  return showDialog(
    context: context,
    builder: (context) => _ModerationDialog(
      relatedReportId: relatedReportId,
      suggestedUserId: suggestedUserId,
      contextLabel: contextLabel,
    ),
  );
}

class _ModerationDialog extends StatefulWidget {
  const _ModerationDialog({
    this.relatedReportId,
    this.suggestedUserId,
    this.contextLabel,
  });

  final String? relatedReportId;
  final String? suggestedUserId;
  final String? contextLabel;

  @override
  State<_ModerationDialog> createState() => _ModerationDialogState();
}

class _ModerationDialogState extends State<_ModerationDialog> {
  late final TextEditingController _userController = TextEditingController(
    text: widget.suggestedUserId ?? '',
  );
  final _reasonController = TextEditingController();
  ModerationActionType _action = ModerationActionType.warn;
  DateTime? _endsAt;
  String? _error;

  @override
  void dispose() {
    _userController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _pickEndsAt() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );
    if (date == null || !mounted) {
      return;
    }
    final time = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 12, minute: 0),
    );
    if (time == null || !mounted) {
      return;
    }
    setState(() {
      _endsAt = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  void _submit() {
    final userId = _userController.text.trim();
    final reason = _reasonController.text.trim();
    if (userId.isEmpty || reason.isEmpty) {
      setState(() => _error = 'User ID and reason are required.');
      return;
    }
    if (_action == ModerationActionType.suspend && _endsAt == null) {
      setState(() => _error = 'Suspend requires an end date.');
      return;
    }

    Navigator.of(context).pop((
      userId: userId,
      action: _action,
      reason: reason,
      endsAt: _action == ModerationActionType.suspend ? _endsAt : null,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Moderation action'),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.contextLabel != null) ...[
                Text(
                  widget.contextLabel!,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              TextField(
                controller: _userController,
                decoration: const InputDecoration(
                  labelText: 'Target user ID',
                  helperText: 'UUID of the user to warn / suspend / ban',
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<ModerationActionType>(
                initialValue: _action,
                decoration: const InputDecoration(labelText: 'Action'),
                items: [
                  for (final action in ModerationActionType.values)
                    DropdownMenuItem(value: action, child: Text(action.label)),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _action = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              ReasonTemplateChips(
                templates: ReasonTemplates.forModeration(_action),
                controller: _reasonController,
              ),
              TextField(
                controller: _reasonController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Reason',
                  alignLabelWithHint: true,
                ),
              ),
              if (_action == ModerationActionType.suspend) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _pickEndsAt,
                  icon: const Icon(Icons.event),
                  label: Text(
                    _endsAt == null
                        ? 'Pick suspension end'
                        : 'Ends ${_endsAt!.toLocal()}',
                  ),
                ),
              ],
              if (_error != null) ...[
                const SizedBox(height: 12),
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
        FilledButton(onPressed: _submit, child: const Text('Apply')),
      ],
    );
  }
}
