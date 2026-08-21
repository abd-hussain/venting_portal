import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/audit_log.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/audit_repository.dart';

class RemoteAuditRepository implements AuditRepository {
  RemoteAuditRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, PaginatedResult<AuditLogEntry>> listLogs({
    String? adminUserId,
    String? entityType,
    String? entityId,
    DateTime? from,
    DateTime? to,
    int page = 1,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.auditLogs,
        queryParameters: {
          if (adminUserId != null && adminUserId.trim().isNotEmpty)
            'admin_user_id': adminUserId.trim(),
          if (entityType != null && entityType.trim().isNotEmpty)
            'entity_type': entityType.trim(),
          if (entityId != null && entityId.trim().isNotEmpty)
            'entity_id': entityId.trim(),
          if (from != null) 'from': from.toUtc().toIso8601String(),
          if (to != null) 'to': to.toUtc().toIso8601String(),
          'page': page,
        },
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        AuditLogEntry.fromJson,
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
