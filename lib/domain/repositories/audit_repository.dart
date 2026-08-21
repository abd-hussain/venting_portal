import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/audit_log.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class AuditRepository {
  TaskEither<PortalApiException, PaginatedResult<AuditLogEntry>> listLogs({
    String? adminUserId,
    String? entityType,
    String? entityId,
    DateTime? from,
    DateTime? to,
    int page = 1,
  });
}
