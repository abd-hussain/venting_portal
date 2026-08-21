import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/admin_role.dart';
import 'package:venting_portal/domain/entities/staff_member.dart';
import 'package:venting_portal/domain/enums/admin_account_status.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class StaffRepository {
  TaskEither<PortalApiException, List<StaffMember>> listStaff();

  TaskEither<PortalApiException, StaffInviteResult> inviteStaff({
    required String email,
    required String fullName,
    required List<String> roleKeys,
    String? temporaryPassword,
  });

  TaskEither<PortalApiException, StaffMember> updateStaff({
    required String staffId,
    List<String>? roleKeys,
    AdminAccountStatus? status,
  });

  TaskEither<PortalApiException, Unit> resetPassword({
    required String staffId,
    required String newPassword,
  });

  TaskEither<PortalApiException, List<AdminRole>> listRoles();

  TaskEither<PortalApiException, List<AdminPermissionItem>> listPermissions();

  TaskEither<PortalApiException, AdminRole> replaceRolePermissions({
    required String roleId,
    required List<String> permissionKeys,
  });
}
