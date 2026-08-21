import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/cms_banner.dart';
import 'package:venting_portal/domain/enums/banner_placement.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'cms_banners_state.freezed.dart';

@freezed
abstract class CmsBannersState with _$CmsBannersState {
  const CmsBannersState._();

  const factory CmsBannersState({
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<CmsBanner>[]) List<CmsBanner> banners,
    BannerPlacement? placementFilter,
    @Default(true) bool showInactive,
    @Default('') String searchQuery,
    String? errorMessage,
    String? actionErrorMessage,
    String? successMessage,
  }) = _CmsBannersState;

  List<CmsBanner> get visibleBanners {
    final query = searchQuery.trim().toLowerCase();
    return banners.where((banner) {
      if (!showInactive && !banner.isActive) {
        return false;
      }
      if (placementFilter != null &&
          banner.bannerPlacement != placementFilter) {
        return false;
      }
      if (query.isEmpty) {
        return true;
      }
      return banner.title.toLowerCase().contains(query) ||
          banner.body.toLowerCase().contains(query) ||
          banner.audience.toLowerCase().contains(query) ||
          (banner.ctaLabel?.toLowerCase().contains(query) ?? false);
    }).toList();
  }
}
