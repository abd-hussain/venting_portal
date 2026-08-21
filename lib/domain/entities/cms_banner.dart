import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/banner_placement.dart';

part 'cms_banner.freezed.dart';
part 'cms_banner.g.dart';

@freezed
abstract class CmsBanner with _$CmsBanner {
  const CmsBanner._();

  const factory CmsBanner({
    required String id,
    required String title,
    required String body,
    @JsonKey(name: 'cta_label') String? ctaLabel,
    @JsonKey(name: 'cta_url') String? ctaUrl,
    required String placement,
    @Default('all') String audience,
    @JsonKey(name: 'starts_at') required DateTime startsAt,
    @JsonKey(name: 'ends_at') DateTime? endsAt,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _CmsBanner;

  BannerPlacement get bannerPlacement => BannerPlacement.fromApi(placement);

  factory CmsBanner.fromJson(Map<String, dynamic> json) =>
      _$CmsBannerFromJson(json);
}
