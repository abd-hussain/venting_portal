import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_user.freezed.dart';
part 'admin_user.g.dart';

@freezed
abstract class AdminUser with _$AdminUser {
  const AdminUser._();

  const factory AdminUser({
    required String id,
    required String email,
    @JsonKey(name: 'full_name') required String fullName,
    @Default(<String>[]) List<String> roles,
    @Default(<String>[]) List<String> permissions,
    @Default('active') String status,
    @JsonKey(name: 'mfa_enabled') @Default(false) bool mfaEnabled,
    @JsonKey(name: 'last_login_at') DateTime? lastLoginAt,
  }) = _AdminUser;

  bool get isActive => status == 'active';

  factory AdminUser.fromJson(Map<String, dynamic> json) =>
      _$AdminUserFromJson(_normalizeJson(json));

  /// Accepts API snake_case and older camelCase local storage.
  static Map<String, dynamic> _normalizeJson(Map<String, dynamic> json) {
    return {
      ...json,
      'full_name': json['full_name'] ?? json['fullName'],
      'mfa_enabled': json['mfa_enabled'] ?? json['mfaEnabled'],
      'last_login_at': json['last_login_at'] ?? json['lastLoginAt'],
      'status':
          json['status'] ??
          ((json['isActive'] == false) ? 'disabled' : 'active'),
    };
  }
}
