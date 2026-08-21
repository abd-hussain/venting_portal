import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_role.freezed.dart';
part 'admin_role.g.dart';

@freezed
abstract class AdminRole with _$AdminRole {
  const factory AdminRole({
    required String id,
    required String key,
    required String name,
    String? description,
    @JsonKey(name: 'permission_keys')
    @Default(<String>[])
    List<String> permissionKeys,
  }) = _AdminRole;

  factory AdminRole.fromJson(Map<String, dynamic> json) =>
      _$AdminRoleFromJson(json);
}

@freezed
abstract class AdminPermissionItem with _$AdminPermissionItem {
  const factory AdminPermissionItem({
    required String id,
    required String key,
    String? description,
  }) = _AdminPermissionItem;

  factory AdminPermissionItem.fromJson(Map<String, dynamic> json) =>
      _$AdminPermissionItemFromJson(json);
}
