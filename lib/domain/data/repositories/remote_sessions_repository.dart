import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/booking_session.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/enums/session_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/sessions_repository.dart';

class RemoteSessionsRepository implements SessionsRepository {
  RemoteSessionsRepository(this._dio);

  final Dio _dio;

  String _dateOnly(DateTime value) {
    final y = value.year.toString().padLeft(4, '0');
    final m = value.month.toString().padLeft(2, '0');
    final d = value.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<BookingSession>> listSessions({
    BookingSessionStatus? status,
    String? ventorId,
    String? listenerId,
    DateTime? from,
    DateTime? to,
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.sessions,
        queryParameters: {
          if (status != null) 'status': status.apiValue,
          if (ventorId != null && ventorId.trim().isNotEmpty)
            'ventor_id': ventorId.trim(),
          if (listenerId != null && listenerId.trim().isNotEmpty)
            'listener_id': listenerId.trim(),
          if (from != null) 'from': _dateOnly(from),
          if (to != null) 'to': _dateOnly(to),
          'page': page,
          'page_size': pageSize,
        },
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        BookingSession.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, BookingSession> getSession(String sessionId) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.sessionById(sessionId),
      );
      return BookingSession.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, SessionTimeline> getTimeline(
    String sessionId,
  ) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.sessionTimeline(sessionId),
      );
      return SessionTimeline.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, SessionActionResult> cancelSession({
    required String sessionId,
    String? reason,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.sessionCancel(sessionId),
        data: {
          'reason': reason?.trim().isEmpty == true ? null : reason?.trim(),
        },
      );
      return SessionActionResult.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, SessionActionResult> refundSession({
    required String sessionId,
    double? amount,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.sessionRefund(sessionId),
        data: {'amount': amount},
      );
      return SessionActionResult.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<BookingSessionRequest>>
  listRequests({
    BookingSessionRequestStatus? status,
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.sessionRequests,
        queryParameters: {
          if (status != null) 'status': status.apiValue,
          'page': page,
          'page_size': pageSize,
        },
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        BookingSessionRequest.fromJson,
      );
    }, _mapError);
  }

  PortalApiException _mapError(Object error, StackTrace _) {
    if (error is PortalApiException) {
      return error;
    }
    if (error is DioException) {
      return ApiEnvelope.fromDio(error);
    }
    return PortalApiException(message: error.toString());
  }
}
