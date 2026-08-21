import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_notification.freezed.dart';
part 'admin_notification.g.dart';

@freezed
abstract class AdminNotification with _$AdminNotification {
  const factory AdminNotification({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String type,
    required String title,
    required String body,
    @JsonKey(name: 'is_read') @Default(false) bool isRead,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _AdminNotification;

  factory AdminNotification.fromJson(Map<String, dynamic> json) =>
      _$AdminNotificationFromJson(json);
}

@freezed
abstract class BroadcastResult with _$BroadcastResult {
  const factory BroadcastResult({
    @JsonKey(name: 'created_count') @Default(0) int createdCount,
  }) = _BroadcastResult;

  factory BroadcastResult.fromJson(Map<String, dynamic> json) =>
      _$BroadcastResultFromJson(json);
}
