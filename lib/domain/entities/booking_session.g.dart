// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionPaymentDetail _$SessionPaymentDetailFromJson(
  Map<String, dynamic> json,
) => _SessionPaymentDetail(
  id: json['id'] as String,
  status: json['status'] as String,
  currency: json['currency'] as String,
  sessionPrice: (json['session_price'] as num?)?.toDouble() ?? 0,
  voiceChangeFee: (json['voice_change_fee'] as num?)?.toDouble() ?? 0,
  discountAmount: (json['discount_amount'] as num?)?.toDouble() ?? 0,
  tipAmount: (json['tip_amount'] as num?)?.toDouble() ?? 0,
  amountPaid: (json['amount_paid'] as num?)?.toDouble() ?? 0,
  refundedAmount: (json['refunded_amount'] as num?)?.toDouble() ?? 0,
  provider: json['provider'] as String?,
  providerPaymentId: json['provider_payment_id'] as String?,
);

Map<String, dynamic> _$SessionPaymentDetailToJson(
  _SessionPaymentDetail instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'currency': instance.currency,
  'session_price': instance.sessionPrice,
  'voice_change_fee': instance.voiceChangeFee,
  'discount_amount': instance.discountAmount,
  'tip_amount': instance.tipAmount,
  'amount_paid': instance.amountPaid,
  'refunded_amount': instance.refundedAmount,
  'provider': instance.provider,
  'provider_payment_id': instance.providerPaymentId,
};

_SessionRatingDetail _$SessionRatingDetailFromJson(Map<String, dynamic> json) =>
    _SessionRatingDetail(
      stars: (json['stars'] as num).toInt(),
      review: json['review'] as String?,
      tipAmount: (json['tip_amount'] as num?)?.toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$SessionRatingDetailToJson(
  _SessionRatingDetail instance,
) => <String, dynamic>{
  'stars': instance.stars,
  'review': instance.review,
  'tip_amount': instance.tipAmount,
  'created_at': instance.createdAt.toIso8601String(),
};

_SessionListenerFeedbackDetail _$SessionListenerFeedbackDetailFromJson(
  Map<String, dynamic> json,
) => _SessionListenerFeedbackDetail(
  stars: (json['stars'] as num).toInt(),
  feltHeard: json['felt_heard'] as bool? ?? false,
  talkAgain: json['talk_again'] as bool? ?? false,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$SessionListenerFeedbackDetailToJson(
  _SessionListenerFeedbackDetail instance,
) => <String, dynamic>{
  'stars': instance.stars,
  'felt_heard': instance.feltHeard,
  'talk_again': instance.talkAgain,
  'created_at': instance.createdAt.toIso8601String(),
};

_BookingSession _$BookingSessionFromJson(
  Map<String, dynamic> json,
) => _BookingSession(
  id: json['id'] as String,
  requestId: json['request_id'] as String?,
  ventorId: json['ventor_id'] as String,
  listenerId: json['listener_id'] as String,
  status: json['status'] as String,
  durationMinutes: (json['duration_minutes'] as num).toInt(),
  actualDurationSeconds: (json['actual_duration_seconds'] as num?)?.toInt(),
  scheduledAt: json['scheduled_at'] == null
      ? null
      : DateTime.parse(json['scheduled_at'] as String),
  startedAt: json['started_at'] == null
      ? null
      : DateTime.parse(json['started_at'] as String),
  endedAt: json['ended_at'] == null
      ? null
      : DateTime.parse(json['ended_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
  amountPaid: (json['amount_paid'] as num?)?.toDouble(),
  currency: json['currency'] as String?,
  timeMode: json['time_mode'] as String?,
  callMode: json['call_mode'] as String?,
  speechLanguage: json['speech_language'] as String?,
  voiceChangeEnabled: json['voice_change_enabled'] as bool?,
  endedBy: json['ended_by'] as String?,
  callChannelId: json['call_channel_id'] as String?,
  message: json['message'] as String?,
  chosenReason: json['chosen_reason'] as String?,
  tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
  cancelledAt: json['cancelled_at'] == null
      ? null
      : DateTime.parse(json['cancelled_at'] as String),
  cancelReason: json['cancel_reason'] as String?,
  payment: json['payment'] == null
      ? null
      : SessionPaymentDetail.fromJson(json['payment'] as Map<String, dynamic>),
  rating: json['rating'] == null
      ? null
      : SessionRatingDetail.fromJson(json['rating'] as Map<String, dynamic>),
  listenerFeedback: json['listener_feedback'] == null
      ? null
      : SessionListenerFeedbackDetail.fromJson(
          json['listener_feedback'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$BookingSessionToJson(_BookingSession instance) =>
    <String, dynamic>{
      'id': instance.id,
      'request_id': instance.requestId,
      'ventor_id': instance.ventorId,
      'listener_id': instance.listenerId,
      'status': instance.status,
      'duration_minutes': instance.durationMinutes,
      'actual_duration_seconds': instance.actualDurationSeconds,
      'scheduled_at': instance.scheduledAt?.toIso8601String(),
      'started_at': instance.startedAt?.toIso8601String(),
      'ended_at': instance.endedAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'amount_paid': instance.amountPaid,
      'currency': instance.currency,
      'time_mode': instance.timeMode,
      'call_mode': instance.callMode,
      'speech_language': instance.speechLanguage,
      'voice_change_enabled': instance.voiceChangeEnabled,
      'ended_by': instance.endedBy,
      'call_channel_id': instance.callChannelId,
      'message': instance.message,
      'chosen_reason': instance.chosenReason,
      'tags': instance.tags,
      'cancelled_at': instance.cancelledAt?.toIso8601String(),
      'cancel_reason': instance.cancelReason,
      'payment': instance.payment,
      'rating': instance.rating,
      'listener_feedback': instance.listenerFeedback,
    };

_SessionActionResult _$SessionActionResultFromJson(Map<String, dynamic> json) =>
    _SessionActionResult(
      id: json['id'] as String,
      status: json['status'] as String,
      refundedAmount: (json['refunded_amount'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$SessionActionResultToJson(
  _SessionActionResult instance,
) => <String, dynamic>{
  'id': instance.id,
  'status': instance.status,
  'refunded_amount': instance.refundedAmount,
};

_SessionTimelineEvent _$SessionTimelineEventFromJson(
  Map<String, dynamic> json,
) => _SessionTimelineEvent(
  key: json['key'] as String,
  at: DateTime.parse(json['at'] as String),
);

Map<String, dynamic> _$SessionTimelineEventToJson(
  _SessionTimelineEvent instance,
) => <String, dynamic>{
  'key': instance.key,
  'at': instance.at.toIso8601String(),
};

_SessionTimeline _$SessionTimelineFromJson(Map<String, dynamic> json) =>
    _SessionTimeline(
      sessionId: json['session_id'] as String,
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) => SessionTimelineEvent.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <SessionTimelineEvent>[],
    );

Map<String, dynamic> _$SessionTimelineToJson(_SessionTimeline instance) =>
    <String, dynamic>{
      'session_id': instance.sessionId,
      'items': instance.items,
    };

_BookingSessionRequest _$BookingSessionRequestFromJson(
  Map<String, dynamic> json,
) => _BookingSessionRequest(
  id: json['id'] as String,
  ventorId: json['ventor_id'] as String,
  listenerId: json['listener_id'] as String?,
  sessionId: json['session_id'] as String?,
  status: json['status'] as String,
  durationMinutes: (json['duration_minutes'] as num).toInt(),
  scheduledAt: json['scheduled_at'] == null
      ? null
      : DateTime.parse(json['scheduled_at'] as String),
  timeMode: json['time_mode'] as String?,
  quotedAmount: (json['quoted_amount'] as num?)?.toDouble() ?? 0,
  expiresAt: json['expires_at'] == null
      ? null
      : DateTime.parse(json['expires_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$BookingSessionRequestToJson(
  _BookingSessionRequest instance,
) => <String, dynamic>{
  'id': instance.id,
  'ventor_id': instance.ventorId,
  'listener_id': instance.listenerId,
  'session_id': instance.sessionId,
  'status': instance.status,
  'duration_minutes': instance.durationMinutes,
  'scheduled_at': instance.scheduledAt?.toIso8601String(),
  'time_mode': instance.timeMode,
  'quoted_amount': instance.quotedAmount,
  'expires_at': instance.expiresAt?.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
};
