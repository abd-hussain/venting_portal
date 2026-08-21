import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/session_enums.dart';

part 'sessions_event.freezed.dart';

@freezed
sealed class SessionsEvent with _$SessionsEvent {
  const factory SessionsEvent.started() = _Started;

  const factory SessionsEvent.refreshRequested() = _RefreshRequested;

  const factory SessionsEvent.tabChanged(int index) = _TabChanged;

  const factory SessionsEvent.statusFilterChanged(
    BookingSessionStatus? status,
  ) = _StatusFilterChanged;

  const factory SessionsEvent.ventorIdChanged(String ventorId) =
      _VentorIdChanged;

  const factory SessionsEvent.listenerIdChanged(String listenerId) =
      _ListenerIdChanged;

  const factory SessionsEvent.applyFiltersRequested() = _ApplyFiltersRequested;

  const factory SessionsEvent.pageChanged(int page) = _PageChanged;

  const factory SessionsEvent.openSessionRequested(String sessionId) =
      _OpenSessionRequested;

  const factory SessionsEvent.clearSelectedSession() = _ClearSelectedSession;

  const factory SessionsEvent.cancelRequested({
    required String sessionId,
    String? reason,
  }) = _CancelRequested;

  const factory SessionsEvent.refundRequested({
    required String sessionId,
    double? amount,
  }) = _RefundRequested;

  const factory SessionsEvent.requestStatusFilterChanged(
    BookingSessionRequestStatus? status,
  ) = _RequestStatusFilterChanged;

  const factory SessionsEvent.requestsPageChanged(int page) =
      _RequestsPageChanged;

  const factory SessionsEvent.clearMessages() = _ClearMessages;
}
