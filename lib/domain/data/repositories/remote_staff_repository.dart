import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/admin_role.dart';
import 'package:venting_portal/domain/entities/staff_member.dart';
import 'package:venting_portal/domain/enums/admin_account_status.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/staff_repository.dart';

class RemoteStaffRepository implements StaffRepository {
  RemoteStaffRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, List<StaffMember>> listStaff() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.staff);
      return ApiEnvelope.requireDataList(
        response,
      ).map(StaffMember.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, StaffInviteResult> inviteStaff({
    required String email,
    required String fullName,
    required List<String> roleKeys,
    String? temporaryPassword,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.staff,
        data: {
          'email': email.trim().toLowerCase(),
          'full_name': fullName.trim(),
          'role_keys': roleKeys,
          if (temporaryPassword != null && temporaryPassword.isNotEmpty)
            'temporary_password': temporaryPassword,
        },
      );
      final data = ApiEnvelope.requireData(response);
      final temporary = data['temporary_password']?.toString();
      if (temporary == null || temporary.isEmpty) {
        throw const PortalApiException(
          message: 'Invite succeeded but no temporary password was returned.',
          code: 'invalid_response',
        );
      }
      return StaffInviteResult(
        staff: StaffMember.fromJson(data),
        temporaryPassword: temporary,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, StaffMember> updateStaff({
    required String staffId,
    List<String>? roleKeys,
    AdminAccountStatus? status,
  }) {
    return TaskEither.tryCatch(() async {
      final body = <String, dynamic>{};
      if (roleKeys != null) {
        body['role_keys'] = roleKeys;
      }
      if (status != null) {
        body['status'] = status.apiValue;
      }
      if (body.isEmpty) {
        throw const PortalApiException(
          message: 'At least one field is required.',
          code: 'validation_error',
        );
      }

      final response = await _dio.patch<dynamic>(
        AdminApiEndpoints.staffById(staffId),
        data: body,
      );
      return StaffMember.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, Unit> resetPassword({
    required String staffId,
    required String newPassword,
  }) {
    return TaskEither.tryCatch(() async {
      await _dio.post<dynamic>(
        AdminApiEndpoints.staffResetPassword(staffId),
        data: {'new_password': newPassword},
      );
      return unit;
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, List<AdminRole>> listRoles() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.roles);
      return ApiEnvelope.requireDataList(
        response,
      ).map(AdminRole.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, List<AdminPermissionItem>> listPermissions() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.permissions);
      return ApiEnvelope.requireDataList(
        response,
      ).map(AdminPermissionItem.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, AdminRole> replaceRolePermissions({
    required String roleId,
    required List<String> permissionKeys,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.put<dynamic>(
        AdminApiEndpoints.rolePermissions(roleId),
        data: {'permission_keys': permissionKeys},
      );
      return AdminRole.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  PortalApiException _mapError(Object error, StackTrace _) {
    if (error is PortalApiException) {
      return error;
    }
    if (error is DioException) {
      return ApiEnvelope.fromDio(error);
    }
    return PortalApiException(message: error.toString());
  }
}
