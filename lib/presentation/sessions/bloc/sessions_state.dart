import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/booking_session.dart';
import 'package:venting_portal/domain/entities/portal_user.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/session_enums.dart';

part 'sessions_state.freezed.dart';

@freezed
abstract class SessionsState with _$SessionsState {
  const factory SessionsState({
    @Default(0) int tabIndex,
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(ProcessStatus.idle) ProcessStatus detailStatus,
    @Default(ProcessStatus.idle) ProcessStatus requestsStatus,
    BookingSessionStatus? statusFilter,
    @Default('') String ventorIdInput,
    @Default('') String listenerIdInput,
    @Default(<BookingSession>[]) List<BookingSession> sessions,
    @Default(0) int total,
    @Default(1) int page,
    @Default(20) int pageSize,
    BookingSession? selectedSession,
    VentorDetail? sessionVentor,
    ListenerDetail? sessionListener,
    @Default(ProcessStatus.idle) ProcessStatus participantsStatus,
    SessionTimeline? timeline,
    BookingSessionRequestStatus? requestStatusFilter,
    @Default(<BookingSessionRequest>[]) List<BookingSessionRequest> requests,
    @Default(0) int requestsTotal,
    @Default(1) int requestsPage,
    @Default(20) int requestsPageSize,
    String? errorMessage,
    String? actionErrorMessage,
    String? detailErrorMessage,
    String? requestsErrorMessage,
    String? successMessage,
  }) = _SessionsState;
}
