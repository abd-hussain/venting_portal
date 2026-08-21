// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'staff_member.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StaffMember _$StaffMemberFromJson(Map<String, dynamic> json) => _StaffMember(
  id: json['id'] as String,
  email: json['email'] as String,
  fullName: json['full_name'] as String,
  status: json['status'] as String,
  roleKeys:
      (json['role_keys'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  mfaEnabled: json['mfa_enabled'] as bool? ?? false,
  lastLoginAt: json['last_login_at'] == null
      ? null
      : DateTime.parse(json['last_login_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$StaffMemberToJson(_StaffMember instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'full_name': instance.fullName,
      'status': instance.status,
      'role_keys': instance.roleKeys,
      'mfa_enabled': instance.mfaEnabled,
      'last_login_at': instance.lastLoginAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };
