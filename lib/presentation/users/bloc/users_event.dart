import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/user_enums.dart';

part 'users_event.freezed.dart';

@freezed
sealed class UsersEvent with _$UsersEvent {
  const factory UsersEvent.started() = _Started;

  const factory UsersEvent.refreshRequested() = _RefreshRequested;

  const factory UsersEvent.tabChanged(int index) = _TabChanged;

  const factory UsersEvent.queryChanged(String query) = _QueryChanged;

  const factory UsersEvent.roleFilterChanged(PortalUserRole? role) =
      _RoleFilterChanged;

  const factory UsersEvent.activeFilterChanged(bool? isActive) =
      _ActiveFilterChanged;

  const factory UsersEvent.applyUserFiltersRequested() =
      _ApplyUserFiltersRequested;

  const factory UsersEvent.usersPageChanged(int page) = _UsersPageChanged;

  const factory UsersEvent.ventorQueryChanged(String query) =
      _VentorQueryChanged;

  const factory UsersEvent.applyVentorFiltersRequested() =
      _ApplyVentorFiltersRequested;

  const factory UsersEvent.ventorsPageChanged(int page) = _VentorsPageChanged;

  const factory UsersEvent.listenerStatusFilterChanged(
    ListenerProfileStatus? status,
  ) = _ListenerStatusFilterChanged;

  const factory UsersEvent.listenerQueryChanged(String query) =
      _ListenerQueryChanged;

  const factory UsersEvent.applyListenerFiltersRequested() =
      _ApplyListenerFiltersRequested;

  const factory UsersEvent.listenersPageChanged(int page) =
      _ListenersPageChanged;
}
