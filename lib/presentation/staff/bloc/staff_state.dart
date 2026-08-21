import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/admin_role.dart';
import 'package:venting_portal/domain/entities/staff_member.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'staff_state.freezed.dart';

@freezed
abstract class StaffState with _$StaffState {
  const factory StaffState({
    @Default(0) int tabIndex,
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<StaffMember>[]) List<StaffMember> staff,
    @Default(<AdminRole>[]) List<AdminRole> roles,
    @Default(<AdminPermissionItem>[]) List<AdminPermissionItem> permissions,
    String? errorMessage,
    String? actionErrorMessage,
    String? successMessage,
    String? lastTemporaryPassword,
    String? lastInvitedEmail,
  }) = _StaffState;
}
