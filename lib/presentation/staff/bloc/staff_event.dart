import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/admin_account_status.dart';

part 'staff_event.freezed.dart';

@freezed
sealed class StaffEvent with _$StaffEvent {
  const factory StaffEvent.started() = _Started;

  const factory StaffEvent.refreshRequested() = _RefreshRequested;

  const factory StaffEvent.tabChanged(int index) = _TabChanged;

  const factory StaffEvent.inviteRequested({
    required String email,
    required String fullName,
    required List<String> roleKeys,
    String? temporaryPassword,
  }) = _InviteRequested;

  const factory StaffEvent.updateRequested({
    required String staffId,
    List<String>? roleKeys,
    AdminAccountStatus? status,
  }) = _UpdateRequested;

  const factory StaffEvent.resetPasswordRequested({
    required String staffId,
    required String newPassword,
  }) = _ResetPasswordRequested;

  const factory StaffEvent.rolePermissionsRequested({
    required String roleId,
    required List<String> permissionKeys,
  }) = _RolePermissionsRequested;

  const factory StaffEvent.clearMessages() = _ClearMessages;
}
