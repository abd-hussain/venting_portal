import 'package:flutter/material.dart';
import 'package:venting_portal/domain/entities/cms_banner.dart';
import 'package:venting_portal/domain/enums/banner_placement.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<
  ({
    String title,
    String body,
    String? ctaLabel,
    String? ctaUrl,
    BannerPlacement placement,
    String audience,
    DateTime startsAt,
    DateTime? endsAt,
    bool isActive,
  })?
>
showCmsBannerDialog({required BuildContext context, CmsBanner? existing}) {
  return showDialog(
    context: context,
    builder: (context) => _CmsBannerDialog(existing: existing),
  );
}

class _CmsBannerDialog extends StatefulWidget {
  const _CmsBannerDialog({this.existing});

  final CmsBanner? existing;

  @override
  State<_CmsBannerDialog> createState() => _CmsBannerDialogState();
}

class _CmsBannerDialogState extends State<_CmsBannerDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  late final TextEditingController _ctaLabelController;
  late final TextEditingController _ctaUrlController;
  late final TextEditingController _audienceController;
  late BannerPlacement _placement;
  late DateTime _startsAt;
  DateTime? _endsAt;
  late bool _isActive;
  String? _formError;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final banner = widget.existing;
    final now = DateTime.now();
    _titleController = TextEditingController(text: banner?.title ?? '');
    _bodyController = TextEditingController(text: banner?.body ?? '');
    _ctaLabelController = TextEditingController(text: banner?.ctaLabel ?? '');
    _ctaUrlController = TextEditingController(text: banner?.ctaUrl ?? '');
    _audienceController = TextEditingController(
      text: banner?.audience ?? 'all',
    );
    _placement = banner?.bannerPlacement ?? BannerPlacement.global;
    _startsAt =
        banner?.startsAt.toLocal() ?? DateTime(now.year, now.month, now.day);
    _endsAt = banner?.endsAt?.toLocal();
    _isActive = banner?.isActive ?? true;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _ctaLabelController.dispose();
    _ctaUrlController.dispose();
    _audienceController.dispose();
    super.dispose();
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

  Future<void> _pickStartsAt() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _startsAt,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) {
      return;
    }
    setState(() {
      _startsAt = DateTime(picked.year, picked.month, picked.day);
    });
  }

  Future<void> _pickEndsAt() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _endsAt ?? _startsAt,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) {
      return;
    }
    setState(() {
      _endsAt = DateTime(picked.year, picked.month, picked.day, 23, 59, 59);
    });
  }

  void _submit() {
    setState(() => _formError = null);
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_endsAt != null && !_endsAt!.isAfter(_startsAt)) {
      setState(() => _formError = 'End date must be after start date.');
      return;
    }

    final ctaLabel = _ctaLabelController.text.trim();
    final ctaUrl = _ctaUrlController.text.trim();

    Navigator.of(context).pop((
      title: _titleController.text.trim(),
      body: _bodyController.text.trim(),
      ctaLabel: ctaLabel.isEmpty ? null : ctaLabel,
      ctaUrl: ctaUrl.isEmpty ? null : ctaUrl,
      placement: _placement,
      audience: _audienceController.text.trim(),
      startsAt: _startsAt,
      endsAt: _endsAt,
      isActive: _isActive,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEdit ? 'Edit banner' : 'Create banner'),
      content: SizedBox(
        width: 560,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return 'Required';
                    }
                    if (trimmed.length > 120) {
                      return 'Max 120 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _bodyController,
                  minLines: 3,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    labelText: 'Body',
                    alignLabelWithHint: true,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<BannerPlacement>(
                  initialValue: _placement,
                  decoration: const InputDecoration(labelText: 'Placement'),
                  items: [
                    for (final placement in BannerPlacement.values)
                      DropdownMenuItem(
                        value: placement,
                        child: Text(placement.label),
                      ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _placement = value);
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _audienceController,
                  decoration: const InputDecoration(
                    labelText: 'Audience',
                    hintText: 'all',
                    helperText: 'e.g. all, ventor, listener',
                  ),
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
                TextFormField(
                  controller: _ctaLabelController,
                  decoration: const InputDecoration(
                    labelText: 'CTA label',
                    hintText: 'Optional',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _ctaUrlController,
                  decoration: const InputDecoration(
                    labelText: 'CTA URL',
                    hintText: 'Optional',
                  ),
                ),
                const SizedBox(height: 8),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Starts at'),
                  subtitle: Text(_dateLabel(_startsAt)),
                  trailing: IconButton(
                    tooltip: 'Pick date',
                    onPressed: _pickStartsAt,
                    icon: const Icon(Icons.calendar_today_outlined),
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Ends at'),
                  subtitle: Text(_dateLabel(_endsAt)),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_endsAt != null)
                        IconButton(
                          tooltip: 'Clear',
                          onPressed: () => setState(() => _endsAt = null),
                          icon: const Icon(Icons.clear),
                        ),
                      IconButton(
                        tooltip: 'Pick date',
                        onPressed: _pickEndsAt,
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
