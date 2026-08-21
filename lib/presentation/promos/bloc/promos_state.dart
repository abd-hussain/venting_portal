import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/promo_code.dart';
import 'package:venting_portal/domain/entities/promo_redemption.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'promos_state.freezed.dart';

@freezed
abstract class PromosState with _$PromosState {
  const factory PromosState({
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(ProcessStatus.idle) ProcessStatus redemptionsStatus,
    @Default(<PromoCode>[]) List<PromoCode> codes,
    @Default(0) int total,
    @Default(1) int page,
    @Default(20) int pageSize,
    PromoCode? selectedPromo,
    @Default(<PromoRedemption>[]) List<PromoRedemption> redemptions,
    @Default(0) int redemptionsTotal,
    @Default(1) int redemptionsPage,
    @Default(20) int redemptionsPageSize,
    String? errorMessage,
    String? actionErrorMessage,
    String? redemptionsErrorMessage,
    String? successMessage,
  }) = _PromosState;
}
