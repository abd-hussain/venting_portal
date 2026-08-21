import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/notification_enums.dart';

part 'notifications_event.freezed.dart';

@freezed
sealed class NotificationsEvent with _$NotificationsEvent {
  const factory NotificationsEvent.started() = _Started;

  const factory NotificationsEvent.refreshRequested() = _RefreshRequested;

  const factory NotificationsEvent.pageChanged(int page) = _PageChanged;

  const factory NotificationsEvent.broadcastRequested({
    required String title,
    required String body,
    required BroadcastAudience audience,
    List<String>? userIds,
  }) = _BroadcastRequested;

  const factory NotificationsEvent.sendToUserRequested({
    required String userId,
    required String title,
    required String body,
  }) = _SendToUserRequested;

  const factory NotificationsEvent.clearMessages() = _ClearMessages;
}
