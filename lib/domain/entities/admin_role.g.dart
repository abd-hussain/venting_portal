// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_role.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminRole _$AdminRoleFromJson(Map<String, dynamic> json) => _AdminRole(
  id: json['id'] as String,
  key: json['key'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  permissionKeys:
      (json['permission_keys'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$AdminRoleToJson(_AdminRole instance) =>
    <String, dynamic>{
      'id': instance.id,
      'key': instance.key,
      'name': instance.name,
      'description': instance.description,
      'permission_keys': instance.permissionKeys,
    };

_AdminPermissionItem _$AdminPermissionItemFromJson(Map<String, dynamic> json) =>
    _AdminPermissionItem(
      id: json['id'] as String,
      key: json['key'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$AdminPermissionItemToJson(
  _AdminPermissionItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'key': instance.key,
  'description': instance.description,
};
