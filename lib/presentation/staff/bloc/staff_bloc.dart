import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/domain/enums/admin_account_status.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/staff_repository.dart';
import 'package:venting_portal/presentation/staff/bloc/staff_event.dart';
import 'package:venting_portal/presentation/staff/bloc/staff_state.dart';

class StaffBloc extends Bloc<StaffEvent, StaffState> {
  StaffBloc(this._repository) : super(const StaffState()) {
    on<StaffEvent>((event, emit) async {
      await event.map(
        started: (_) => _load(emit),
        refreshRequested: (_) => _load(emit),
        tabChanged: (e) async => emit(state.copyWith(tabIndex: e.index)),
        inviteRequested: (e) => _invite(
          emit,
          email: e.email,
          fullName: e.fullName,
          roleKeys: e.roleKeys,
          temporaryPassword: e.temporaryPassword,
        ),
        updateRequested: (e) => _update(
          emit,
          staffId: e.staffId,
          roleKeys: e.roleKeys,
          status: e.status,
        ),
        resetPasswordRequested: (e) => _resetPassword(
          emit,
          staffId: e.staffId,
          newPassword: e.newPassword,
        ),
        rolePermissionsRequested: (e) => _replacePermissions(
          emit,
          roleId: e.roleId,
          permissionKeys: e.permissionKeys,
        ),
        clearMessages: (_) async => emit(
          state.copyWith(
            successMessage: null,
            actionErrorMessage: null,
            lastTemporaryPassword: null,
            lastInvitedEmail: null,
          ),
        ),
      );
    });
  }

  final StaffRepository _repository;

  Future<void> _load(Emitter<StaffState> emit) async {
    emit(
      state.copyWith(
        status: ProcessStatus.loading,
        errorMessage: null,
        successMessage: null,
        actionErrorMessage: null,
      ),
    );

    final staffResult = await _repository.listStaff().run();
    final rolesResult = await _repository.listRoles().run();
    final permissionsResult = await _repository.listPermissions().run();

    final error =
        staffResult.fold<String?>((e) => e.message, (_) => null) ??
        rolesResult.fold<String?>((e) => e.message, (_) => null) ??
        permissionsResult.fold<String?>((e) => e.message, (_) => null);

    if (error != null) {
      emit(state.copyWith(status: ProcessStatus.error, errorMessage: error));
      return;
    }

    emit(
      state.copyWith(
        status: ProcessStatus.success,
        staff: staffResult.getOrElse((_) => const []),
        roles: rolesResult.getOrElse((_) => const []),
        permissions: permissionsResult.getOrElse((_) => const []),
        errorMessage: null,
      ),
    );
  }

  Future<void> _invite(
    Emitter<StaffState> emit, {
    required String email,
    required String fullName,
    required List<String> roleKeys,
    String? temporaryPassword,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
        lastTemporaryPassword: null,
        lastInvitedEmail: null,
      ),
    );

    final result = await _repository
        .inviteStaff(
          email: email,
          fullName: fullName,
          roleKeys: roleKeys,
          temporaryPassword: temporaryPassword,
        )
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (invite) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            staff: [invite.staff, ...state.staff],
            successMessage: 'Staff member invited.',
            lastTemporaryPassword: invite.temporaryPassword,
            lastInvitedEmail: invite.staff.email,
          ),
        );
      },
    );
  }

  Future<void> _update(
    Emitter<StaffState> emit, {
    required String staffId,
    List<String>? roleKeys,
    AdminAccountStatus? status,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .updateStaff(staffId: staffId, roleKeys: roleKeys, status: status)
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (member) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            staff: state.staff
                .map((item) => item.id == member.id ? member : item)
                .toList(),
            successMessage: 'Staff member updated.',
          ),
        );
      },
    );
  }

  Future<void> _resetPassword(
    Emitter<StaffState> emit, {
    required String staffId,
    required String newPassword,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .resetPassword(staffId: staffId, newPassword: newPassword)
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (_) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            successMessage: 'Password reset. Existing sessions were revoked.',
          ),
        );
      },
    );
  }

  Future<void> _replacePermissions(
    Emitter<StaffState> emit, {
    required String roleId,
    required List<String> permissionKeys,
  }) async {
    emit(
      state.copyWith(
        actionStatus: ProcessStatus.loading,
        actionErrorMessage: null,
        successMessage: null,
      ),
    );

    final result = await _repository
        .replaceRolePermissions(roleId: roleId, permissionKeys: permissionKeys)
        .run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.error,
            actionErrorMessage: error.message,
          ),
        );
      },
      (role) {
        emit(
          state.copyWith(
            actionStatus: ProcessStatus.success,
            roles: state.roles
                .map((item) => item.id == role.id ? role : item)
                .toList(),
            successMessage: 'Role permissions updated.',
          ),
        );
      },
    );
  }
}
