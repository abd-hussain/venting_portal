import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/listener_wallet.dart';
import 'package:venting_portal/domain/entities/payout.dart';
import 'package:venting_portal/domain/enums/payout_enums.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'payouts_state.freezed.dart';

@freezed
abstract class PayoutsState with _$PayoutsState {
  const factory PayoutsState({
    @Default(0) int tabIndex,
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(ProcessStatus.idle) ProcessStatus detailStatus,
    @Default(ProcessStatus.idle) ProcessStatus walletStatus,
    @Default(PayoutStatus.pending) PayoutStatus statusFilter,
    @Default(<Payout>[]) List<Payout> payouts,
    @Default(0) int total,
    @Default(1) int page,
    @Default(20) int pageSize,
    Payout? selectedPayout,
    @Default('') String listenerIdInput,
    ListenerWallet? wallet,
    @Default(<String, Map<String, num>>{})
    Map<String, Map<String, num>> earningsTiers,
    String? errorMessage,
    String? actionErrorMessage,
    String? detailErrorMessage,
    String? walletErrorMessage,
    String? successMessage,
  }) = _PayoutsState;
}
