import 'package:flutter/material.dart';
import 'package:venting_portal/domain/entities/cms_page.dart';
import 'package:venting_portal/domain/enums/cms_page_status.dart';
import 'package:venting_portal/theme/app_colors.dart';

Future<
  ({
    String slug,
    String title,
    String locale,
    String bodyMarkdown,
    CmsPageStatus status,
  })?
>
showCmsPageDialog({required BuildContext context, CmsPage? existing}) {
  return showDialog(
    context: context,
    builder: (context) => _CmsPageDialog(existing: existing),
  );
}

class _CmsPageDialog extends StatefulWidget {
  const _CmsPageDialog({this.existing});

  final CmsPage? existing;

  @override
  State<_CmsPageDialog> createState() => _CmsPageDialogState();
}

class _CmsPageDialogState extends State<_CmsPageDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _slugController;
  late final TextEditingController _titleController;
  late final TextEditingController _localeController;
  late final TextEditingController _bodyController;
  late CmsPageStatus _status;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final page = widget.existing;
    _slugController = TextEditingController(text: page?.slug ?? '');
    _titleController = TextEditingController(text: page?.title ?? '');
    _localeController = TextEditingController(text: page?.locale ?? 'en');
    _bodyController = TextEditingController(text: page?.bodyMarkdown ?? '');
    _status = page?.pageStatus ?? CmsPageStatus.draft;
  }

  @override
  void dispose() {
    _slugController.dispose();
    _titleController.dispose();
    _localeController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEdit ? 'Edit CMS page' : 'Create CMS page'),
      content: SizedBox(
        width: 640,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _slugController,
                  decoration: const InputDecoration(
                    labelText: 'Slug',
                    hintText: 'e.g. terms, help/getting-started',
                    helperText: 'URL key; unique per locale',
                  ),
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
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: 'Title'),
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return 'Required';
                    }
                    if (trimmed.length > 200) {
                      return 'Max 200 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _localeController,
                        decoration: const InputDecoration(
                          labelText: 'Locale',
                          hintText: 'en',
                        ),
                        validator: (value) {
                          final trimmed = value?.trim() ?? '';
                          if (trimmed.length < 2 || trimmed.length > 8) {
                            return '2–8 characters';
                          }
                          return null;
                        },
                      ),
                    ),
                    if (_isEdit) ...[
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<CmsPageStatus>(
                          initialValue: _status,
                          decoration: const InputDecoration(
                            labelText: 'Status',
                          ),
                          items: [
                            for (final status in CmsPageStatus.values)
                              DropdownMenuItem(
                                value: status,
                                child: Text(status.label),
                              ),
                          ],
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _status = value);
                            }
                          },
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _bodyController,
                  minLines: 10,
                  maxLines: 18,
                  decoration: const InputDecoration(
                    labelText: 'Body (markdown)',
                    alignLabelWithHint: true,
                    hintText: '# Heading\n\nWrite page content…',
                  ),
                ),
                if (!_isEdit) ...[
                  const SizedBox(height: 8),
                  Text(
                    'New pages are created as drafts. Publish from the list when ready.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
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
          onPressed: () {
            if (!_formKey.currentState!.validate()) {
              return;
            }
            Navigator.of(context).pop((
              slug: _slugController.text.trim(),
              title: _titleController.text.trim(),
              locale: _localeController.text.trim().toLowerCase(),
              bodyMarkdown: _bodyController.text,
              status: _status,
            ));
          },
          child: Text(_isEdit ? 'Save' : 'Create'),
        ),
      ],
    );
  }
}
