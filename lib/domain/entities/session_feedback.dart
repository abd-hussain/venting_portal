import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_feedback.freezed.dart';
part 'session_feedback.g.dart';

@freezed
abstract class SessionFeedback with _$SessionFeedback {
  const factory SessionFeedback({
    required String id,
    @JsonKey(name: 'session_id') required String sessionId,
    @JsonKey(name: 'listener_id') required String listenerId,
    @JsonKey(name: 'ventor_id') required String ventorId,
    required int stars,
    @JsonKey(name: 'felt_heard') required bool feltHeard,
    @JsonKey(name: 'talk_again') required bool talkAgain,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SessionFeedback;

  factory SessionFeedback.fromJson(Map<String, dynamic> json) =>
      _$SessionFeedbackFromJson(json);
}
