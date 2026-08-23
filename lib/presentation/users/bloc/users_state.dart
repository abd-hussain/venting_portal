import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/portal_user.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/user_enums.dart';

part 'users_state.freezed.dart';

@freezed
abstract class UsersState with _$UsersState {
  const factory UsersState({
    @Default(0) int tabIndex,
    @Default(ProcessStatus.idle) ProcessStatus usersStatus,
    @Default(ProcessStatus.idle) ProcessStatus ventorsStatus,
    @Default(ProcessStatus.idle) ProcessStatus listenersStatus,
    @Default('') String query,
    PortalUserRole? roleFilter,
    bool? activeFilter,
    @Default(<PortalUser>[]) List<PortalUser> users,
    @Default(0) int usersTotal,
    @Default(1) int usersPage,
    @Default(20) int usersPageSize,
    @Default('') String ventorQuery,
    @Default('') String listenerQuery,
    @Default(<VentorSummary>[]) List<VentorSummary> ventors,
    @Default(0) int ventorsTotal,
    @Default(1) int ventorsPage,
    @Default(20) int ventorsPageSize,
    ListenerProfileStatus? listenerStatusFilter,
    @Default(<ListenerSummary>[]) List<ListenerSummary> listeners,
    @Default(0) int listenersTotal,
    @Default(1) int listenersPage,
    @Default(20) int listenersPageSize,
    String? usersErrorMessage,
    String? ventorsErrorMessage,
    String? listenersErrorMessage,
  }) = _UsersState;
}
