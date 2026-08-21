import 'package:freezed_annotation/freezed_annotation.dart';

part 'promos_event.freezed.dart';

@freezed
sealed class PromosEvent with _$PromosEvent {
  const factory PromosEvent.started() = _Started;

  const factory PromosEvent.refreshRequested() = _RefreshRequested;

  const factory PromosEvent.pageChanged(int page) = _PageChanged;

  const factory PromosEvent.createRequested({
    required String code,
    int? percentOff,
    double? fixedAmount,
    int? maxRedemptions,
    DateTime? validFrom,
    DateTime? validTo,
    required bool isActive,
  }) = _CreateRequested;

  const factory PromosEvent.updateRequested({
    required String promoId,
    required String code,
    int? percentOff,
    double? fixedAmount,
    int? maxRedemptions,
    DateTime? validFrom,
    DateTime? validTo,
    required bool isActive,
  }) = _UpdateRequested;

  const factory PromosEvent.redemptionsRequested(String promoId) =
      _RedemptionsRequested;

  const factory PromosEvent.redemptionsPageChanged(int page) =
      _RedemptionsPageChanged;

  const factory PromosEvent.clearSelectedPromo() = _ClearSelectedPromo;

  const factory PromosEvent.clearMessages() = _ClearMessages;
}
