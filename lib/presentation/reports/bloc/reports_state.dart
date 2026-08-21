import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/moderation_action.dart';
import 'package:venting_portal/domain/entities/session_feedback.dart';
import 'package:venting_portal/domain/entities/session_rating.dart';
import 'package:venting_portal/domain/entities/session_report.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/report_enums.dart';

part 'reports_state.freezed.dart';

@freezed
abstract class ReportsState with _$ReportsState {
  const factory ReportsState({
    @Default(0) int tabIndex,
    ReportStatus? statusFilter,
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<SessionReport>[]) List<SessionReport> reports,
    @Default(1) int reportsPage,
    @Default(0) int reportsTotal,
    @Default(false) bool reportsHasMore,
    String? selectedReportId,
    SessionReport? selectedReport,
    @Default(<SessionRating>[]) List<SessionRating> ratings,
    @Default(<SessionFeedback>[]) List<SessionFeedback> feedback,
    @Default(<ModerationAction>[]) List<ModerationAction> moderationHistory,
    String? moderationUserId,
    String? errorMessage,
    String? actionErrorMessage,
    String? successMessage,
  }) = _ReportsState;
}
