import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/admin_account_status.dart';

part 'staff_member.freezed.dart';
part 'staff_member.g.dart';

@freezed
abstract class StaffMember with _$StaffMember {
  const StaffMember._();

  const factory StaffMember({
    required String id,
    required String email,
    @JsonKey(name: 'full_name') required String fullName,
    required String status,
    @JsonKey(name: 'role_keys') @Default(<String>[]) List<String> roleKeys,
    @JsonKey(name: 'mfa_enabled') @Default(false) bool mfaEnabled,
    @JsonKey(name: 'last_login_at') DateTime? lastLoginAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _StaffMember;

  AdminAccountStatus get accountStatus => AdminAccountStatus.fromApi(status);

  factory StaffMember.fromJson(Map<String, dynamic> json) =>
      _$StaffMemberFromJson(json);
}

@freezed
abstract class StaffInviteResult with _$StaffInviteResult {
  const factory StaffInviteResult({
    required StaffMember staff,
    @JsonKey(name: 'temporary_password') required String temporaryPassword,
  }) = _StaffInviteResult;
}
