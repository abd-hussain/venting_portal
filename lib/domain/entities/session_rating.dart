import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_rating.freezed.dart';
part 'session_rating.g.dart';

@freezed
abstract class SessionRating with _$SessionRating {
  const factory SessionRating({
    required String id,
    @JsonKey(name: 'session_id') required String sessionId,
    @JsonKey(name: 'ventor_id') required String ventorId,
    @JsonKey(name: 'listener_id') required String listenerId,
    required int stars,
    String? review,
    @JsonKey(name: 'tip_amount') double? tipAmount,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _SessionRating;

  factory SessionRating.fromJson(Map<String, dynamic> json) =>
      _$SessionRatingFromJson(json);
}
