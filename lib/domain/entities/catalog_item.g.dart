// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CatalogItem _$CatalogItemFromJson(Map<String, dynamic> json) => _CatalogItem(
  id: json['id'] as String,
  nameEn: json['name_en'] as String,
  nameAr: json['name_ar'] as String,
  isActive: json['is_active'] as bool? ?? true,
  topicGroup: json['topic_group'] as String?,
  imageUrl: json['image_url'] as String?,
);

Map<String, dynamic> _$CatalogItemToJson(_CatalogItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'is_active': instance.isActive,
      'topic_group': instance.topicGroup,
      'image_url': instance.imageUrl,
    };
