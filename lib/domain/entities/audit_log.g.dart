// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_log.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuditLogEntry _$AuditLogEntryFromJson(Map<String, dynamic> json) =>
    _AuditLogEntry(
      id: json['id'] as String,
      adminUserId: json['admin_user_id'] as String,
      action: json['action'] as String,
      entityType: json['entity_type'] as String,
      entityId: json['entity_id'] as String,
      before: _jsonMapFromJson(json['before']),
      after: _jsonMapFromJson(json['after']),
      ip: json['ip'] as String?,
      userAgent: json['user_agent'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$AuditLogEntryToJson(_AuditLogEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'admin_user_id': instance.adminUserId,
      'action': instance.action,
      'entity_type': instance.entityType,
      'entity_id': instance.entityId,
      'before': _jsonMapToJson(instance.before),
      'after': _jsonMapToJson(instance.after),
      'ip': instance.ip,
      'user_agent': instance.userAgent,
      'created_at': instance.createdAt.toIso8601String(),
    };
