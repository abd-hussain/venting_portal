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
  nameNative: json['name_native'] as String?,
  flagUrl: json['flag_url'] as String?,
  flagEmoji: json['flag_emoji'] as String?,
  iconEmoji: json['icon_emoji'] as String?,
  iconUrl: json['icon_url'] as String?,
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  allowsCustomText: json['allows_custom_text'] as bool? ?? false,
  audience: json['audience'] as String?,
);

Map<String, dynamic> _$CatalogItemToJson(_CatalogItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'is_active': instance.isActive,
      'topic_group': instance.topicGroup,
      'image_url': instance.imageUrl,
      'name_native': instance.nameNative,
      'flag_url': instance.flagUrl,
      'flag_emoji': instance.flagEmoji,
      'icon_emoji': instance.iconEmoji,
      'icon_url': instance.iconUrl,
      'sort_order': instance.sortOrder,
      'allows_custom_text': instance.allowsCustomText,
      'audience': instance.audience,
    };
