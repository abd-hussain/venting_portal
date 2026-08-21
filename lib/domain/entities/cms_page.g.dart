// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cms_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CmsPage _$CmsPageFromJson(Map<String, dynamic> json) => _CmsPage(
  id: json['id'] as String,
  slug: json['slug'] as String,
  title: json['title'] as String,
  locale: json['locale'] as String? ?? 'en',
  bodyMarkdown: json['body_markdown'] as String? ?? '',
  status: json['status'] as String,
  publishedAt: json['published_at'] == null
      ? null
      : DateTime.parse(json['published_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$CmsPageToJson(_CmsPage instance) => <String, dynamic>{
  'id': instance.id,
  'slug': instance.slug,
  'title': instance.title,
  'locale': instance.locale,
  'body_markdown': instance.bodyMarkdown,
  'status': instance.status,
  'published_at': instance.publishedAt?.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
  'updated_at': instance.updatedAt.toIso8601String(),
};
