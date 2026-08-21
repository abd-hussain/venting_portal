import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/admin_notification.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'notifications_state.freezed.dart';

@freezed
abstract class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<AdminNotification>[]) List<AdminNotification> notifications,
    @Default(0) int total,
    @Default(1) int page,
    @Default(20) int pageSize,
    String? errorMessage,
    String? actionErrorMessage,
    String? successMessage,
  }) = _NotificationsState;
}
