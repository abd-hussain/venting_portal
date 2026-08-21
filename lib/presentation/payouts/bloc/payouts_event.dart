import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/payout_enums.dart';

part 'payouts_event.freezed.dart';

@freezed
sealed class PayoutsEvent with _$PayoutsEvent {
  const factory PayoutsEvent.started() = _Started;

  const factory PayoutsEvent.refreshRequested() = _RefreshRequested;

  const factory PayoutsEvent.tabChanged(int index) = _TabChanged;

  const factory PayoutsEvent.statusFilterChanged(PayoutStatus status) =
      _StatusFilterChanged;

  const factory PayoutsEvent.pageChanged(int page) = _PageChanged;

  const factory PayoutsEvent.openPayoutRequested(String payoutId) =
      _OpenPayoutRequested;

  const factory PayoutsEvent.clearSelectedPayout() = _ClearSelectedPayout;

  const factory PayoutsEvent.approveRequested({
    required String payoutId,
    String? reference,
  }) = _ApproveRequested;

  const factory PayoutsEvent.rejectRequested({
    required String payoutId,
    required String reason,
  }) = _RejectRequested;

  const factory PayoutsEvent.listenerIdChanged(String listenerId) =
      _ListenerIdChanged;

  const factory PayoutsEvent.loadWalletRequested() = _LoadWalletRequested;

  const factory PayoutsEvent.walletPageChanged(int page) = _WalletPageChanged;

  const factory PayoutsEvent.adjustWalletRequested({
    required String amount,
    required String note,
  }) = _AdjustWalletRequested;

  const factory PayoutsEvent.clearMessages() = _ClearMessages;
}
