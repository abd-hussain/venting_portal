import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/booking_session.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/enums/session_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class SessionsRepository {
  TaskEither<PortalApiException, PaginatedResult<BookingSession>> listSessions({
    BookingSessionStatus? status,
    String? ventorId,
    String? listenerId,
    DateTime? from,
    DateTime? to,
    int page = 1,
    int pageSize = 20,
  });

  TaskEither<PortalApiException, BookingSession> getSession(String sessionId);

  TaskEither<PortalApiException, SessionTimeline> getTimeline(String sessionId);

  TaskEither<PortalApiException, SessionActionResult> cancelSession({
    required String sessionId,
    String? reason,
  });

  TaskEither<PortalApiException, SessionActionResult> refundSession({
    required String sessionId,
    double? amount,
  });

  TaskEither<PortalApiException, PaginatedResult<BookingSessionRequest>>
  listRequests({
    BookingSessionRequestStatus? status,
    int page = 1,
    int pageSize = 20,
  });
}
