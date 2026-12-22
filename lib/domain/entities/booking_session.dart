import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/session_enums.dart';

part 'booking_session.freezed.dart';
part 'booking_session.g.dart';

@freezed
abstract class SessionPaymentDetail with _$SessionPaymentDetail {
  const factory SessionPaymentDetail({
    required String id,
    required String status,
    required String currency,
    @JsonKey(name: 'session_price') @Default(0) double sessionPrice,
    @JsonKey(name: 'voice_change_fee') @Default(0) double voiceChangeFee,
    @JsonKey(name: 'discount_amount') @Default(0) double discountAmount,
    @JsonKey(name: 'tip_amount') @Default(0) double tipAmount,
    @JsonKey(name: 'amount_paid') @Default(0) double amountPaid,
    @JsonKey(name: 'refunded_amount') @Default(0) double refundedAmount,
    String? provider,
    @JsonKey(name: 'provider_payment_id') String? providerPaymentId,
  }) = _SessionPaymentDetail;

  factory SessionPaymentDetail.fromJson(Map<String, dynamic> json) =>
      _$SessionPaymentDetailFromJson(json);
}

@freezed
abstract class SessionRatingDetail with _$SessionRatingDetail {
  const factory SessionRatingDetail({
    required int stars,
    String? review,
    @JsonKey(name: 'tip_amount') double? tipAmount,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SessionRatingDetail;

  factory SessionRatingDetail.fromJson(Map<String, dynamic> json) =>
      _$SessionRatingDetailFromJson(json);
}

@freezed
abstract class SessionListenerFeedbackDetail
    with _$SessionListenerFeedbackDetail {
  const factory SessionListenerFeedbackDetail({
    required int stars,
    @JsonKey(name: 'felt_heard') @Default(false) bool feltHeard,
    @JsonKey(name: 'talk_again') @Default(false) bool talkAgain,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SessionListenerFeedbackDetail;

  factory SessionListenerFeedbackDetail.fromJson(Map<String, dynamic> json) =>
      _$SessionListenerFeedbackDetailFromJson(json);
}

@freezed
abstract class BookingSession with _$BookingSession {
  const BookingSession._();

  const factory BookingSession({
    required String id,
    @JsonKey(name: 'request_id') String? requestId,
    @JsonKey(name: 'ventor_id') required String ventorId,
    @JsonKey(name: 'listener_id') required String listenerId,
    required String status,
    @JsonKey(name: 'duration_minutes') required int durationMinutes,
    @JsonKey(name: 'actual_duration_seconds') int? actualDurationSeconds,
    @JsonKey(name: 'scheduled_at') DateTime? scheduledAt,
    @JsonKey(name: 'started_at') DateTime? startedAt,
    @JsonKey(name: 'ended_at') DateTime? endedAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'amount_paid') double? amountPaid,
    String? currency,
    @JsonKey(name: 'time_mode') String? timeMode,
    @JsonKey(name: 'call_mode') String? callMode,
    @JsonKey(name: 'speech_language') String? speechLanguage,
    @JsonKey(name: 'voice_change_enabled') bool? voiceChangeEnabled,
    @JsonKey(name: 'ended_by') String? endedBy,
    @JsonKey(name: 'call_channel_id') String? callChannelId,
    String? message,
    @JsonKey(name: 'chosen_reason') String? chosenReason,
    List<String>? tags,
    @JsonKey(name: 'cancelled_at') DateTime? cancelledAt,
    @JsonKey(name: 'cancel_reason') String? cancelReason,
    SessionPaymentDetail? payment,
    SessionRatingDetail? rating,
    @JsonKey(name: 'listener_feedback')
    SessionListenerFeedbackDetail? listenerFeedback,
  }) = _BookingSession;

  BookingSessionStatus? get sessionStatus =>
      BookingSessionStatus.fromApi(status);

  factory BookingSession.fromJson(Map<String, dynamic> json) =>
      _$BookingSessionFromJson(json);
}

@freezed
abstract class SessionActionResult with _$SessionActionResult {
  const factory SessionActionResult({
    required String id,
    required String status,
    @JsonKey(name: 'refunded_amount') double? refundedAmount,
  }) = _SessionActionResult;

  factory SessionActionResult.fromJson(Map<String, dynamic> json) =>
      _$SessionActionResultFromJson(json);
}

@freezed
abstract class SessionTimelineEvent with _$SessionTimelineEvent {
  const factory SessionTimelineEvent({
    required String key,
    required DateTime at,
  }) = _SessionTimelineEvent;

  factory SessionTimelineEvent.fromJson(Map<String, dynamic> json) =>
      _$SessionTimelineEventFromJson(json);
}

@freezed
abstract class SessionTimeline with _$SessionTimeline {
  const factory SessionTimeline({
    @JsonKey(name: 'session_id') required String sessionId,
    @Default(<SessionTimelineEvent>[]) List<SessionTimelineEvent> items,
  }) = _SessionTimeline;

  factory SessionTimeline.fromJson(Map<String, dynamic> json) =>
      _$SessionTimelineFromJson(json);
}

@freezed
abstract class BookingSessionRequest with _$BookingSessionRequest {
  const BookingSessionRequest._();

  const factory BookingSessionRequest({
    required String id,
    @JsonKey(name: 'ventor_id') required String ventorId,
    @JsonKey(name: 'listener_id') String? listenerId,
    @JsonKey(name: 'session_id') String? sessionId,
    required String status,
    @JsonKey(name: 'duration_minutes') required int durationMinutes,
    @JsonKey(name: 'scheduled_at') DateTime? scheduledAt,
    @JsonKey(name: 'time_mode') String? timeMode,
    @JsonKey(name: 'quoted_amount') @Default(0) double quotedAmount,
    @JsonKey(name: 'expires_at') DateTime? expiresAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _BookingSessionRequest;

  BookingSessionRequestStatus? get requestStatus =>
      BookingSessionRequestStatus.fromApi(status);

  factory BookingSessionRequest.fromJson(Map<String, dynamic> json) =>
      _$BookingSessionRequestFromJson(json);
}
