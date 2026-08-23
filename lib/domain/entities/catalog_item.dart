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
  }) = _CatalogItem;

  bool get hasImage => imageUrl != null && imageUrl!.trim().isNotEmpty;

  factory CatalogItem.fromJson(Map<String, dynamic> json) =>
      _$CatalogItemFromJson(json);
}
