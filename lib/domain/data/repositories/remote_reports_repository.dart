import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/moderation_action.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/session_feedback.dart';
import 'package:venting_portal/domain/entities/session_rating.dart';
import 'package:venting_portal/domain/entities/session_report.dart';
import 'package:venting_portal/domain/enums/report_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/reports_repository.dart';

class RemoteReportsRepository implements ReportsRepository {
  RemoteReportsRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, PaginatedResult<SessionReport>> listReports({
    ReportStatus? status,
    int page = 1,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.reports,
        queryParameters: {
          if (status != null) 'status': status.apiValue,
          'page': page,
        },
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        SessionReport.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, SessionReport> getReport(String reportId) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.reportById(reportId),
      );
      return SessionReport.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, SessionReport> updateReport({
    required String reportId,
    String? assignedAdminId,
    bool clearAssignee = false,
    ReportStatus? status,
    String? resolutionNote,
  }) {
    return TaskEither.tryCatch(() async {
      final body = <String, dynamic>{};
      if (clearAssignee) {
        body['assigned_admin_id'] = null;
      } else if (assignedAdminId != null) {
        body['assigned_admin_id'] = assignedAdminId;
      }
      if (status != null) {
        body['status'] = status.apiValue;
      }
      if (resolutionNote != null) {
        body['resolution_note'] = resolutionNote;
      }
      if (body.isEmpty) {
        throw const PortalApiException(
          message: 'At least one field is required.',
          code: 'validation_error',
        );
      }

      final response = await _dio.patch<dynamic>(
        AdminApiEndpoints.reportById(reportId),
        data: body,
      );
      return SessionReport.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, ModerationAction> createModeration({
    required String userId,
    required ModerationActionType action,
    required String reason,
    DateTime? endsAt,
    String? relatedReportId,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.moderation,
        data: {
          'user_id': userId,
          'action': action.apiValue,
          'reason': reason,
          'ends_at': ?endsAt?.toUtc().toIso8601String(),
          'related_report_id': ?relatedReportId,
        },
      );
      return ModerationAction.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<ModerationAction>>
  listModeration({required String userId, int page = 1}) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.moderation,
        queryParameters: {'user_id': userId, 'page': page},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        ModerationAction.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<SessionRating>>
  listLowRatings({int page = 1}) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.ratings,
        queryParameters: {'page': page},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        SessionRating.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<SessionFeedback>>
  listFeedback({int page = 1}) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.feedback,
        queryParameters: {'page': page},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        SessionFeedback.fromJson,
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
