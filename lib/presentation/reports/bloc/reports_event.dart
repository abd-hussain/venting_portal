import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/report_enums.dart';

part 'reports_event.freezed.dart';

@freezed
sealed class ReportsEvent with _$ReportsEvent {
  const factory ReportsEvent.started() = _Started;

  const factory ReportsEvent.refreshRequested() = _RefreshRequested;

  const factory ReportsEvent.tabChanged(int index) = _TabChanged;

  const factory ReportsEvent.statusFilterChanged(ReportStatus? status) =
      _StatusFilterChanged;

  const factory ReportsEvent.reportSelected(String? reportId) = _ReportSelected;

  const factory ReportsEvent.loadMoreReports() = _LoadMoreReports;

  const factory ReportsEvent.updateReportRequested({
    required String reportId,
    String? assignedAdminId,
    @Default(false) bool clearAssignee,
    ReportStatus? status,
    String? resolutionNote,
  }) = _UpdateReportRequested;

  const factory ReportsEvent.moderateRequested({
    required String userId,
    required ModerationActionType action,
    required String reason,
    DateTime? endsAt,
    String? relatedReportId,
  }) = _ModerateRequested;

  const factory ReportsEvent.loadModerationHistory(String userId) =
      _LoadModerationHistory;

  const factory ReportsEvent.clearMessages() = _ClearMessages;
}
