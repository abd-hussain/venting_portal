// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'training_module.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrainingModule _$TrainingModuleFromJson(Map<String, dynamic> json) =>
    _TrainingModule(
      id: json['id'] as String,
      titleKey: json['title_key'] as String,
      contentUrl: json['content_url'] as String,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      isActive: json['is_active'] as bool? ?? true,
    );

Map<String, dynamic> _$TrainingModuleToJson(_TrainingModule instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title_key': instance.titleKey,
      'content_url': instance.contentUrl,
      'sort_order': instance.sortOrder,
      'is_active': instance.isActive,
    };
