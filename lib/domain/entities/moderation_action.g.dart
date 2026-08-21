// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moderation_action.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ModerationAction _$ModerationActionFromJson(Map<String, dynamic> json) =>
    _ModerationAction(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      adminUserId: json['admin_user_id'] as String,
      action: json['action'] as String,
      reason: json['reason'] as String,
      startsAt: DateTime.parse(json['starts_at'] as String),
      endsAt: json['ends_at'] == null
          ? null
          : DateTime.parse(json['ends_at'] as String),
      relatedReportId: json['related_report_id'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ModerationActionToJson(_ModerationAction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'admin_user_id': instance.adminUserId,
      'action': instance.action,
      'reason': instance.reason,
      'starts_at': instance.startsAt.toIso8601String(),
      'ends_at': instance.endsAt?.toIso8601String(),
      'related_report_id': instance.relatedReportId,
      'created_at': instance.createdAt.toIso8601String(),
    };
