import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/domain/catalog_image_formats.dart';
import 'package:venting_portal/domain/entities/catalog_item.dart';
import 'package:venting_portal/domain/enums/catalog_type.dart';
import 'package:venting_portal/theme/app_colors.dart';
import 'package:venting_portal/utils/catalog_id_generator.dart';
import 'package:venting_portal/utils/catalog_image_picker.dart';

const _audienceOptions = <String>['all', 'ventor', 'listener'];

Future<
  ({
    String id,
    String nameEn,
    String nameAr,
    bool isActive,
    int sortOrder,
    String? topicGroup,
    String? nameNative,
    String? flagEmoji,
    String? flagUrl,
    String? iconEmoji,
    String? iconUrl,
    bool? allowsCustomText,
    String? audience,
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
  late final TextEditingController _nameNativeController;
  late final TextEditingController _flagEmojiController;
  late final TextEditingController _iconEmojiController;
  late final TextEditingController _topicGroupController;
  late final TextEditingController _sortOrderController;
  late bool _isActive;
  late bool _allowsCustomText;
  late String _audience;
  Uint8List? _pickedImageBytes;
  String? _pickedImageFileName;
  String? _imageError;
  String? _iconEmojiError;
  bool _isPickingImage = false;
  String _generatedId = 'item';

  bool get _isEdit => widget.existing != null;
  bool get _isLanguages => widget.type == CatalogType.languages;
  bool get _isComfort => widget.type == CatalogType.comfortAreas;
  bool get _isBoundaries => widget.type == CatalogType.boundaries;
  bool get _needsTopicGroup => _isComfort;
  bool get _showsImagePicker => _isLanguages || _isComfort || _isBoundaries;
  bool get _showsIconEmoji => _isComfort || _isBoundaries;
  bool get _showsAllowsCustomText => _isComfort || _isBoundaries;
  bool get _hasImage =>
      _pickedImageBytes != null || (widget.existing?.hasImage ?? false);

  String get _imageSectionTitle {
    if (_isLanguages) {
      return 'Flag image';
    }
    return 'Icon image (optional)';
  }

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _nameEnController = TextEditingController(text: item?.nameEn ?? '');
    _nameArController = TextEditingController(text: item?.nameAr ?? '');
    _nameNativeController = TextEditingController(text: item?.nameNative ?? '');
    _flagEmojiController = TextEditingController(text: item?.flagEmoji ?? '');
    _iconEmojiController = TextEditingController(text: item?.iconEmoji ?? '');
    _topicGroupController = TextEditingController(text: item?.topicGroup ?? '');
    _sortOrderController = TextEditingController(
      text: '${item?.sortOrder ?? 0}',
    );
    _isActive = item?.isActive ?? true;
    _allowsCustomText = item?.allowsCustomText ?? false;
    final audience = item?.audience?.trim();
    _audience = _audienceOptions.contains(audience) ? audience! : 'all';
    _nameEnController.addListener(_updateGeneratedId);
    _updateGeneratedId();
  }

  @override
  void dispose() {
    _nameEnController.removeListener(_updateGeneratedId);
    _nameEnController.dispose();
    _nameArController.dispose();
    _nameNativeController.dispose();
    _flagEmojiController.dispose();
    _iconEmojiController.dispose();
    _topicGroupController.dispose();
    _sortOrderController.dispose();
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

  String? _optionalMax(String? value, {int max = 64}) {
    final trimmed = value?.trim() ?? '';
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

    final url = widget.existing?.displayImageUrl;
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

    final emoji = widget.existing?.displayEmoji;
    if (emoji != null) {
      return Container(
        width: 96,
        height: 96,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.border.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.border),
        ),
        child: Text(emoji, style: const TextStyle(fontSize: 36)),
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

  Widget _buildImageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          _isLanguages && _isActive
              ? '$_imageSectionTitle (required when active)'
              : _imageSectionTitle,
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
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.upload_file, size: 18),
                    label: Text(_hasImage ? 'Replace image' : 'Choose image'),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Accepted formats: ${CatalogImageFormats.allowedLabel}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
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
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        const SizedBox(height: 16),
      ],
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
                if (_showsImagePicker) _buildImageSection(),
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
                if (_isLanguages) ...[
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _nameNativeController,
                    decoration: const InputDecoration(
                      labelText: 'Name (native script)',
                      hintText: 'e.g. العربية, हिन्दी',
                      helperText: 'Optional native-script label',
                    ),
                    validator: (value) => _optionalMax(value, max: 64),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _flagEmojiController,
                    decoration: const InputDecoration(
                      labelText: 'Flag emoji',
                      hintText: 'e.g. 🇺🇸',
                      helperText: 'Optional fallback when no flag image',
                    ),
                    validator: (value) => _optionalMax(value, max: 16),
                  ),
                ],
                if (_showsIconEmoji) ...[
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _iconEmojiController,
                    decoration: InputDecoration(
                      labelText: _isActive
                          ? 'Icon emoji (required when active)'
                          : 'Icon emoji',
                      hintText: 'e.g. ❤️, 💼',
                      errorText: _iconEmojiError,
                    ),
                    validator: (value) => _optionalMax(value, max: 16),
                  ),
                ],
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
                    validator: (value) => _optionalMax(value, max: 64),
                  ),
                ],
                if (_isComfort) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _audience,
                    decoration: const InputDecoration(
                      labelText: 'Audience',
                      helperText: 'Admin metadata; mobile shows the full list',
                    ),
                    items: [
                      for (final value in _audienceOptions)
                        DropdownMenuItem(value: value, child: Text(value)),
                    ],
                    onChanged: (value) {
                      if (value == null) {
                        return;
                      }
                      setState(() => _audience = value);
                    },
                  ),
                ],
                const SizedBox(height: 12),
                TextFormField(
                  controller: _sortOrderController,
                  decoration: const InputDecoration(
                    labelText: 'Sort order',
                    helperText: 'Ascending display order (default 0)',
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'-?\d*')),
                  ],
                  validator: (value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return 'Required';
                    }
                    if (int.tryParse(trimmed) == null) {
                      return 'Enter a whole number';
                    }
                    return null;
                  },
                ),
                if (_showsAllowsCustomText) ...[
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Allows custom text'),
                    subtitle: const Text(
                      'When on, mobile can show a free-text field (e.g. Other)',
                    ),
                    value: _allowsCustomText,
                    onChanged: (value) =>
                        setState(() => _allowsCustomText = value),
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
            setState(() {
              _imageError = null;
              _iconEmojiError = null;
            });
            if (!_formKey.currentState!.validate()) {
              return;
            }

            if (_isActive && _isLanguages && !_hasImage) {
              setState(() {
                _imageError =
                    'Flag image is required when active (${CatalogImageFormats.allowedLabel}).';
              });
              return;
            }

            if (_isActive && _showsIconEmoji) {
              final emoji = _iconEmojiController.text.trim();
              if (emoji.isEmpty) {
                setState(() {
                  _iconEmojiError = 'Icon emoji is required when active';
                });
                return;
              }
            }

            final nameEn = _nameEnController.text.trim();
            final topic = _topicGroupController.text.trim();
            final nameNative = _nameNativeController.text.trim();
            final flagEmoji = _flagEmojiController.text.trim();
            final iconEmoji = _iconEmojiController.text.trim();
            final sortOrder = int.parse(_sortOrderController.text.trim());
            final id = _isEdit
                ? widget.existing!.id
                : CatalogIdGenerator.generateUniqueId(
                    nameEn: nameEn,
                    existingIds: widget.existingIds,
                  );

            final existing = widget.existing;
            final flagUrl = _isLanguages && _pickedImageBytes == null
                ? (existing?.flagUrl ?? existing?.imageUrl)
                : null;
            final iconUrl =
                (_isComfort || _isBoundaries) && _pickedImageBytes == null
                ? (existing?.iconUrl ?? existing?.imageUrl)
                : null;

            Navigator.of(context).pop((
              id: id,
              nameEn: nameEn,
              nameAr: _nameArController.text.trim(),
              isActive: _isActive,
              sortOrder: sortOrder,
              topicGroup: _needsTopicGroup
                  ? (topic.isEmpty ? null : topic)
                  : null,
              nameNative: _isLanguages
                  ? (nameNative.isEmpty ? null : nameNative)
                  : null,
              flagEmoji: _isLanguages
                  ? (flagEmoji.isEmpty ? null : flagEmoji)
                  : null,
              flagUrl: flagUrl,
              iconEmoji: _showsIconEmoji
                  ? (iconEmoji.isEmpty ? null : iconEmoji)
                  : null,
              iconUrl: iconUrl,
              allowsCustomText: _showsAllowsCustomText
                  ? _allowsCustomText
                  : null,
              audience: _isComfort ? _audience : null,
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
