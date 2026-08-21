import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/banner_placement.dart';

part 'cms_banners_event.freezed.dart';

@freezed
sealed class CmsBannersEvent with _$CmsBannersEvent {
  const factory CmsBannersEvent.started() = _Started;

  const factory CmsBannersEvent.refreshRequested() = _RefreshRequested;

  const factory CmsBannersEvent.placementFilterChanged(
    BannerPlacement? placement,
  ) = _PlacementFilterChanged;

  const factory CmsBannersEvent.showInactiveChanged(bool showInactive) =
      _ShowInactiveChanged;

  const factory CmsBannersEvent.searchChanged(String query) = _SearchChanged;

  const factory CmsBannersEvent.createRequested({
    required String title,
    required String body,
    String? ctaLabel,
    String? ctaUrl,
    required BannerPlacement placement,
    required String audience,
    required DateTime startsAt,
    DateTime? endsAt,
    required bool isActive,
  }) = _CreateRequested;

  const factory CmsBannersEvent.updateRequested({
    required String bannerId,
    required String title,
    required String body,
    String? ctaLabel,
    String? ctaUrl,
    required BannerPlacement placement,
    required String audience,
    required DateTime startsAt,
    DateTime? endsAt,
    required bool isActive,
  }) = _UpdateRequested;

  const factory CmsBannersEvent.deactivateRequested(String bannerId) =
      _DeactivateRequested;

  const factory CmsBannersEvent.clearMessages() = _ClearMessages;
}
