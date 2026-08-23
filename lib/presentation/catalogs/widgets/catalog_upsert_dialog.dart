import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:venting_portal/domain/catalog_image_formats.dart';
import 'package:venting_portal/domain/entities/catalog_item.dart';
import 'package:venting_portal/domain/enums/catalog_type.dart';
import 'package:venting_portal/theme/app_colors.dart';
import 'package:venting_portal/utils/catalog_id_generator.dart';
import 'package:venting_portal/utils/catalog_image_picker.dart';

Future<
  ({
    String id,
    String nameEn,
    String nameAr,
    bool isActive,
    String? topicGroup,
    List<int>? imageBytes,
    String? imageFileName,
  })?
>
showCatalogUpsertDialog({
  required BuildContext context,
  required CatalogType type,
  required Set<String> existingIds,
  CatalogItem? existing,
}) {
  return showDialog(
    context: context,
    builder: (context) => _CatalogUpsertDialog(
      type: type,
      existing: existing,
      existingIds: existingIds,
    ),
  );
}

class _CatalogUpsertDialog extends StatefulWidget {
  const _CatalogUpsertDialog({
    required this.type,
    required this.existingIds,
    this.existing,
  });

  final CatalogType type;
  final Set<String> existingIds;
  final CatalogItem? existing;

  @override
  State<_CatalogUpsertDialog> createState() => _CatalogUpsertDialogState();
}

class _CatalogUpsertDialogState extends State<_CatalogUpsertDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameEnController;
  late final TextEditingController _nameArController;
  late final TextEditingController _topicGroupController;
  late bool _isActive;
  Uint8List? _pickedImageBytes;
  String? _pickedImageFileName;
  String? _imageError;
  bool _isPickingImage = false;
  String _generatedId = 'item';

  bool get _isEdit => widget.existing != null;
  bool get _needsTopicGroup => widget.type == CatalogType.comfortAreas;
  bool get _hasImage =>
      _pickedImageBytes != null || (widget.existing?.hasImage ?? false);

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _nameEnController = TextEditingController(text: item?.nameEn ?? '');
    _nameArController = TextEditingController(text: item?.nameAr ?? '');
    _topicGroupController = TextEditingController(text: item?.topicGroup ?? '');
    _isActive = item?.isActive ?? true;
    _nameEnController.addListener(_updateGeneratedId);
    _updateGeneratedId();
  }

  @override
  void dispose() {
    _nameEnController.removeListener(_updateGeneratedId);
    _nameEnController.dispose();
    _nameArController.dispose();
    _topicGroupController.dispose();
    super.dispose();
  }

  void _updateGeneratedId() {
    if (_isEdit) {
      return;
    }
    setState(() {
      _generatedId = CatalogIdGenerator.generateUniqueId(
        nameEn: _nameEnController.text,
        existingIds: widget.existingIds,
      );
    });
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

  Future<void> _pickImage() async {
    setState(() {
      _isPickingImage = true;
      _imageError = null;
    });

    try {
      final picked = await pickCatalogImageFile();
      if (!mounted) {
        return;
      }
      if (picked == null) {
        return;
      }

      setState(() {
        _pickedImageBytes = picked.bytes;
        _pickedImageFileName = picked.fileName;
        _imageError = null;
      });
    } on CatalogImagePickException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() => _imageError = error.message);
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() => _imageError = 'Could not pick image: $error');
    } finally {
      if (mounted) {
        setState(() => _isPickingImage = false);
      }
    }
  }

  Widget _buildImagePreview() {
    if (_pickedImageBytes != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.memory(
          _pickedImageBytes!,
          width: 96,
          height: 96,
          fit: BoxFit.cover,
        ),
      );
    }

    final url = widget.existing?.imageUrl;
    if (url != null && url.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          url,
          width: 96,
          height: 96,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _missingImageBox(),
        ),
      );
    }

    return _missingImageBox();
  }

  Widget _missingImageBox() {
    return Container(
      width: 96,
      height: 96,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.border.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: const Icon(Icons.image_not_supported_outlined),
    );
  }

  Widget _buildIdField() {
    if (_isEdit) {
      return InputDecorator(
        decoration: const InputDecoration(
          labelText: 'ID',
          helperText: 'Stable slug used by the mobile app — cannot be changed',
        ),
        child: SelectableText(
          widget.existing!.id,
          style: const TextStyle(fontFamily: 'monospace'),
        ),
      );
    }

    return InputDecorator(
      decoration: const InputDecoration(
        labelText: 'ID (auto-generated)',
        helperText: 'Derived from the English name; used by the mobile app',
      ),
      child: SelectableText(
        _generatedId,
        style: const TextStyle(fontFamily: 'monospace'),
      ),
    );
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
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Image (required)',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildImagePreview(),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          OutlinedButton.icon(
                            onPressed: _isPickingImage ? null : _pickImage,
                            icon: _isPickingImage
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.upload_file, size: 18),
                            label: Text(
                              _hasImage ? 'Replace image' : 'Choose image',
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Accepted formats: ${CatalogImageFormats.allowedLabel}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (_imageError != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _imageError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nameEnController,
                  decoration: const InputDecoration(
                    labelText: 'Name (English)',
                  ),
                  validator: _required,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _nameArController,
                  decoration: const InputDecoration(labelText: 'Name (Arabic)'),
                  textDirection: TextDirection.rtl,
                  validator: _required,
                ),
                const SizedBox(height: 12),
                _buildIdField(),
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
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            setState(() => _imageError = null);
            if (!_formKey.currentState!.validate()) {
              return;
            }
            if (!_hasImage) {
              setState(() {
                _imageError =
                    'Image is required (${CatalogImageFormats.allowedLabel}).';
              });
              return;
            }

            final nameEn = _nameEnController.text.trim();
            final topic = _topicGroupController.text.trim();
            final id = _isEdit
                ? widget.existing!.id
                : CatalogIdGenerator.generateUniqueId(
                    nameEn: nameEn,
                    existingIds: widget.existingIds,
                  );

            Navigator.of(context).pop((
              id: id,
              nameEn: nameEn,
              nameAr: _nameArController.text.trim(),
              isActive: _isActive,
              topicGroup: _needsTopicGroup
                  ? (topic.isEmpty ? null : topic)
                  : null,
              imageBytes: _pickedImageBytes?.toList(),
              imageFileName: _pickedImageFileName,
            ));
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}
