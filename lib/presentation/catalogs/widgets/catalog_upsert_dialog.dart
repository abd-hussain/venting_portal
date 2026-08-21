import 'package:flutter/material.dart';
import 'package:venting_portal/domain/entities/catalog_item.dart';
import 'package:venting_portal/domain/enums/catalog_type.dart';

Future<
  ({
    String id,
    String nameEn,
    String nameAr,
    bool isActive,
    String? topicGroup,
  })?
>
showCatalogUpsertDialog({
  required BuildContext context,
  required CatalogType type,
  CatalogItem? existing,
}) {
  return showDialog(
    context: context,
    builder: (context) => _CatalogUpsertDialog(type: type, existing: existing),
  );
}

class _CatalogUpsertDialog extends StatefulWidget {
  const _CatalogUpsertDialog({required this.type, this.existing});

  final CatalogType type;
  final CatalogItem? existing;

  @override
  State<_CatalogUpsertDialog> createState() => _CatalogUpsertDialogState();
}

class _CatalogUpsertDialogState extends State<_CatalogUpsertDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _idController;
  late final TextEditingController _nameEnController;
  late final TextEditingController _nameArController;
  late final TextEditingController _topicGroupController;
  late bool _isActive;

  bool get _isEdit => widget.existing != null;
  bool get _needsTopicGroup => widget.type == CatalogType.comfortAreas;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _idController = TextEditingController(text: item?.id ?? '');
    _nameEnController = TextEditingController(text: item?.nameEn ?? '');
    _nameArController = TextEditingController(text: item?.nameAr ?? '');
    _topicGroupController = TextEditingController(text: item?.topicGroup ?? '');
    _isActive = item?.isActive ?? true;
  }

  @override
  void dispose() {
    _idController.dispose();
    _nameEnController.dispose();
    _nameArController.dispose();
    _topicGroupController.dispose();
    super.dispose();
  }

  String? _required(String? value, {int max = 120}) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Required';
    }
    if (trimmed.length > max) {
      return 'Max $max characters';
    }
    return null;
  }

  String? _validateId(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Required';
    }
    if (!RegExp(r'^[a-z0-9_]+$').hasMatch(trimmed)) {
      return 'Use lowercase letters, numbers, and underscores';
    }
    if (trimmed.length > 64) {
      return 'Max 64 characters';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        _isEdit ? 'Edit ${widget.type.label}' : 'Add ${widget.type.label}',
      ),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _idController,
                enabled: !_isEdit,
                decoration: const InputDecoration(
                  labelText: 'ID',
                  hintText: 'e.g. en, career_work',
                  helperText: 'Stable slug used by the mobile app',
                ),
                validator: _validateId,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nameEnController,
                decoration: const InputDecoration(labelText: 'Name (English)'),
                validator: _required,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nameArController,
                decoration: const InputDecoration(labelText: 'Name (Arabic)'),
                textDirection: TextDirection.rtl,
                validator: _required,
              ),
              if (_needsTopicGroup) ...[
                const SizedBox(height: 12),
                TextFormField(
                  controller: _topicGroupController,
                  decoration: const InputDecoration(
                    labelText: 'Topic group',
                    hintText: 'e.g. mental, relationships',
                    helperText: 'Optional grouping for comfort areas',
                  ),
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.length > 64) {
                      return 'Max 64 characters';
                    }
                    return null;
                  },
                ),
              ],
              const SizedBox(height: 8),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Active'),
                subtitle: const Text(
                  'Inactive items stay in history but hide from picks',
                ),
                value: _isActive,
                onChanged: (value) => setState(() => _isActive = value),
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
            final topic = _topicGroupController.text.trim();
            Navigator.of(context).pop((
              id: _idController.text.trim(),
              nameEn: _nameEnController.text.trim(),
              nameAr: _nameArController.text.trim(),
              isActive: _isActive,
              topicGroup: _needsTopicGroup
                  ? (topic.isEmpty ? null : topic)
                  : null,
            ));
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
