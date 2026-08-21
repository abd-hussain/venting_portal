import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/moderation_action.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/session_feedback.dart';
import 'package:venting_portal/domain/entities/session_rating.dart';
import 'package:venting_portal/domain/entities/session_report.dart';
import 'package:venting_portal/domain/enums/report_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class ReportsRepository {
  TaskEither<PortalApiException, PaginatedResult<SessionReport>> listReports({
    ReportStatus? status,
    int page = 1,
  });

  TaskEither<PortalApiException, SessionReport> getReport(String reportId);

  TaskEither<PortalApiException, SessionReport> updateReport({
    required String reportId,
    String? assignedAdminId,
    bool clearAssignee = false,
    ReportStatus? status,
    String? resolutionNote,
  });

  TaskEither<PortalApiException, ModerationAction> createModeration({
    required String userId,
    required ModerationActionType action,
    required String reason,
    DateTime? endsAt,
    String? relatedReportId,
  });

  TaskEither<PortalApiException, PaginatedResult<ModerationAction>>
  listModeration({required String userId, int page = 1});

  TaskEither<PortalApiException, PaginatedResult<SessionRating>>
  listLowRatings({int page = 1});

  TaskEither<PortalApiException, PaginatedResult<SessionFeedback>>
  listFeedback({int page = 1});
}
