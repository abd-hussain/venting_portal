// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_feedback.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionFeedback _$SessionFeedbackFromJson(Map<String, dynamic> json) =>
    _SessionFeedback(
      id: json['id'] as String,
      sessionId: json['session_id'] as String,
      listenerId: json['listener_id'] as String,
      ventorId: json['ventor_id'] as String,
      stars: (json['stars'] as num).toInt(),
      feltHeard: json['felt_heard'] as bool,
      talkAgain: json['talk_again'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$SessionFeedbackToJson(_SessionFeedback instance) =>
    <String, dynamic>{
      'id': instance.id,
      'session_id': instance.sessionId,
      'listener_id': instance.listenerId,
      'ventor_id': instance.ventorId,
      'stars': instance.stars,
      'felt_heard': instance.feltHeard,
      'talk_again': instance.talkAgain,
      'created_at': instance.createdAt.toIso8601String(),
    };
