// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdminNotification _$AdminNotificationFromJson(Map<String, dynamic> json) =>
    _AdminNotification(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      type: json['type'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      isRead: json['is_read'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$AdminNotificationToJson(_AdminNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'type': instance.type,
      'title': instance.title,
      'body': instance.body,
      'is_read': instance.isRead,
      'created_at': instance.createdAt.toIso8601String(),
    };

_BroadcastResult _$BroadcastResultFromJson(Map<String, dynamic> json) =>
    _BroadcastResult(
      createdCount: (json['created_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$BroadcastResultToJson(_BroadcastResult instance) =>
    <String, dynamic>{'created_count': instance.createdCount};
