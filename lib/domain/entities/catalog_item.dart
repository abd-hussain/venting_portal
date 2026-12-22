import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_item.freezed.dart';
part 'catalog_item.g.dart';

@freezed
abstract class CatalogItem with _$CatalogItem {
  const CatalogItem._();

  const factory CatalogItem({
    required String id,
    @JsonKey(name: 'name_en') required String nameEn,
    @JsonKey(name: 'name_ar') required String nameAr,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'topic_group') String? topicGroup,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'name_native') String? nameNative,
    @JsonKey(name: 'flag_url') String? flagUrl,
    @JsonKey(name: 'flag_emoji') String? flagEmoji,
    @JsonKey(name: 'icon_emoji') String? iconEmoji,
    @JsonKey(name: 'icon_url') String? iconUrl,
    @JsonKey(name: 'sort_order') @Default(0) int sortOrder,
    @JsonKey(name: 'allows_custom_text') @Default(false) bool allowsCustomText,
    String? audience,
  }) = _CatalogItem;

  /// True when any image URL is present (languages: flag/image; comfort/boundaries: icon/image).
  bool get hasImage {
    bool nonEmpty(String? value) => value != null && value.trim().isNotEmpty;
    return nonEmpty(flagUrl) || nonEmpty(iconUrl) || nonEmpty(imageUrl);
  }

  /// Prefer type-specific URLs: `flag_url` (languages) → `icon_url` → `image_url`.
  String? get displayImageUrl {
    bool nonEmpty(String? value) => value != null && value.trim().isNotEmpty;
    if (nonEmpty(flagUrl)) {
      return flagUrl;
    }
    if (nonEmpty(iconUrl)) {
      return iconUrl;
    }
    if (nonEmpty(imageUrl)) {
      return imageUrl;
    }
    return null;
  }

  /// Emoji fallback for table/thumbnail when no image URL is set.
  String? get displayEmoji {
    bool nonEmpty(String? value) => value != null && value.trim().isNotEmpty;
    if (nonEmpty(flagEmoji)) {
      return flagEmoji;
    }
    if (nonEmpty(iconEmoji)) {
      return iconEmoji;
    }
    return null;
  }

  factory CatalogItem.fromJson(Map<String, dynamic> json) =>
      _$CatalogItemFromJson(json);
}
