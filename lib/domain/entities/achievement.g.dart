// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'achievement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Achievement _$AchievementFromJson(Map<String, dynamic> json) => _Achievement(
  id: json['id'] as String,
  titleKey: json['title_key'] as String,
  subtitleKey: json['subtitle_key'] as String,
  descriptionKey: json['description_key'] as String,
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  isActive: json['is_active'] as bool? ?? true,
);

Map<String, dynamic> _$AchievementToJson(_Achievement instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title_key': instance.titleKey,
      'subtitle_key': instance.subtitleKey,
      'description_key': instance.descriptionKey,
      'sort_order': instance.sortOrder,
      'is_active': instance.isActive,
    };
