// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_rating.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionRating _$SessionRatingFromJson(Map<String, dynamic> json) =>
    _SessionRating(
      id: json['id'] as String,
      sessionId: json['session_id'] as String,
      ventorId: json['ventor_id'] as String,
      listenerId: json['listener_id'] as String,
      stars: (json['stars'] as num).toInt(),
      review: json['review'] as String?,
      tipAmount: (json['tip_amount'] as num?)?.toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$SessionRatingToJson(_SessionRating instance) =>
    <String, dynamic>{
      'id': instance.id,
      'session_id': instance.sessionId,
      'ventor_id': instance.ventorId,
      'listener_id': instance.listenerId,
      'stars': instance.stars,
      'review': instance.review,
      'tip_amount': instance.tipAmount,
      'created_at': instance.createdAt.toIso8601String(),
    };
