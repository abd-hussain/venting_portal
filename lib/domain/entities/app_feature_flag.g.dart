// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_feature_flag.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppFeatureFlag _$AppFeatureFlagFromJson(Map<String, dynamic> json) =>
    _AppFeatureFlag(
      key: json['key'] as String,
      description: json['description'] as String?,
      enabled: json['enabled'] as bool? ?? false,
      rolloutPercent: (json['rollout_percent'] as num?)?.toInt() ?? 100,
      audience: json['audience'] as String? ?? 'all',
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$AppFeatureFlagToJson(_AppFeatureFlag instance) =>
    <String, dynamic>{
      'key': instance.key,
      'description': instance.description,
      'enabled': instance.enabled,
      'rollout_percent': instance.rolloutPercent,
      'audience': instance.audience,
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_AppConfigEntry _$AppConfigEntryFromJson(Map<String, dynamic> json) =>
    _AppConfigEntry(
      key: json['key'] as String,
      value: _valueFromJson(json['value']),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$AppConfigEntryToJson(_AppConfigEntry instance) =>
    <String, dynamic>{
      'key': instance.key,
      'value': _valueToJson(instance.value),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
