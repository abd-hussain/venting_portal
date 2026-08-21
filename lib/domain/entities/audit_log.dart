import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_log.freezed.dart';
part 'audit_log.g.dart';

Map<String, dynamic>? _jsonMapFromJson(Object? json) {
  if (json is Map<String, dynamic>) {
    return json;
  }
  if (json is Map) {
    return Map<String, dynamic>.from(json);
  }
  return null;
}

Object? _jsonMapToJson(Map<String, dynamic>? value) => value;

@freezed
abstract class AuditLogEntry with _$AuditLogEntry {
  const factory AuditLogEntry({
    required String id,
    @JsonKey(name: 'admin_user_id') required String adminUserId,
    required String action,
    @JsonKey(name: 'entity_type') required String entityType,
    @JsonKey(name: 'entity_id') required String entityId,
    @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson)
    Map<String, dynamic>? before,
    @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson)
    Map<String, dynamic>? after,
    String? ip,
    @JsonKey(name: 'user_agent') String? userAgent,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _AuditLogEntry;

  factory AuditLogEntry.fromJson(Map<String, dynamic> json) =>
      _$AuditLogEntryFromJson(json);
}
