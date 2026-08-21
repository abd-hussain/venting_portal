import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/report_enums.dart';

part 'session_report.freezed.dart';
part 'session_report.g.dart';

@freezed
abstract class SessionReport with _$SessionReport {
  const SessionReport._();

  const factory SessionReport({
    required String id,
    @JsonKey(name: 'session_id') required String sessionId,
    @JsonKey(name: 'reporter_user_id') required String reporterUserId,
    @JsonKey(name: 'reported_role') required String reportedRole,
    required String reason,
    String? details,
    required String status,
    @JsonKey(name: 'assigned_admin_id') String? assignedAdminId,
    @JsonKey(name: 'resolved_at') DateTime? resolvedAt,
    @JsonKey(name: 'resolution_note') String? resolutionNote,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SessionReport;

  ReportStatus get reportStatus => ReportStatus.fromApi(status);

  factory SessionReport.fromJson(Map<String, dynamic> json) =>
      _$SessionReportFromJson(json);
}
