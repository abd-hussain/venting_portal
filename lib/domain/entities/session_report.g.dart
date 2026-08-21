// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionReport _$SessionReportFromJson(Map<String, dynamic> json) =>
    _SessionReport(
      id: json['id'] as String,
      sessionId: json['session_id'] as String,
      reporterUserId: json['reporter_user_id'] as String,
      reportedRole: json['reported_role'] as String,
      reason: json['reason'] as String,
      details: json['details'] as String?,
      status: json['status'] as String,
      assignedAdminId: json['assigned_admin_id'] as String?,
      resolvedAt: json['resolved_at'] == null
          ? null
          : DateTime.parse(json['resolved_at'] as String),
      resolutionNote: json['resolution_note'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$SessionReportToJson(_SessionReport instance) =>
    <String, dynamic>{
      'id': instance.id,
      'session_id': instance.sessionId,
      'reporter_user_id': instance.reporterUserId,
      'reported_role': instance.reportedRole,
      'reason': instance.reason,
      'details': instance.details,
      'status': instance.status,
      'assigned_admin_id': instance.assignedAdminId,
      'resolved_at': instance.resolvedAt?.toIso8601String(),
      'resolution_note': instance.resolutionNote,
      'created_at': instance.createdAt.toIso8601String(),
    };
