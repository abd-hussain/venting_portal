// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cms_banner.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CmsBanner _$CmsBannerFromJson(Map<String, dynamic> json) => _CmsBanner(
  id: json['id'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  ctaLabel: json['cta_label'] as String?,
  ctaUrl: json['cta_url'] as String?,
  placement: json['placement'] as String,
  audience: json['audience'] as String? ?? 'all',
  startsAt: DateTime.parse(json['starts_at'] as String),
  endsAt: json['ends_at'] == null
      ? null
      : DateTime.parse(json['ends_at'] as String),
  isActive: json['is_active'] as bool? ?? true,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$CmsBannerToJson(_CmsBanner instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'cta_label': instance.ctaLabel,
      'cta_url': instance.ctaUrl,
      'placement': instance.placement,
      'audience': instance.audience,
      'starts_at': instance.startsAt.toIso8601String(),
      'ends_at': instance.endsAt?.toIso8601String(),
      'is_active': instance.isActive,
      'created_at': instance.createdAt.toIso8601String(),
    };
