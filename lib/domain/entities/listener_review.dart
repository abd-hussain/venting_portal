import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/user_enums.dart';

part 'listener_review.freezed.dart';
part 'listener_review.g.dart';

List<Map<String, dynamic>> _lifeExperiencesFromJson(Object? json) {
  if (json is! List) {
    return const [];
  }
  return [
    for (final item in json)
      if (item is Map<String, dynamic>)
        item
      else if (item is Map)
        Map<String, dynamic>.from(item),
  ];
}

@freezed
abstract class ListenerQueueItem with _$ListenerQueueItem {
  const ListenerQueueItem._();

  const factory ListenerQueueItem({
    required String id,
    required String email,
    @JsonKey(name: 'full_name') required String fullName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    String? country,
    @JsonKey(name: 'profile_status') required String profileStatus,
    @JsonKey(name: 'submitted_at') required DateTime submittedAt,
  }) = _ListenerQueueItem;

  ListenerProfileStatus? get status =>
      ListenerProfileStatus.fromApi(profileStatus);

  factory ListenerQueueItem.fromJson(Map<String, dynamic> json) =>
      _$ListenerQueueItemFromJson(json);
}

@freezed
abstract class ListenerReviewDetail with _$ListenerReviewDetail {
  const ListenerReviewDetail._();

  const factory ListenerReviewDetail({
    required String id,
    required String email,
    @JsonKey(name: 'full_name') required String fullName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    String? country,
    @JsonKey(name: 'profile_status') required String profileStatus,
    @JsonKey(name: 'submitted_at') required DateTime submittedAt,
    @JsonKey(name: 'phone_e164') String? phoneE164,
    @JsonKey(name: 'date_of_birth') String? dateOfBirth,
    String? city,
    String? gender,
    @JsonKey(name: 'about_me') String? aboutMe,
    String? bio,
    @JsonKey(name: 'voice_intro_url') String? voiceIntroUrl,
    @JsonKey(name: 'voice_intro_seconds') int? voiceIntroSeconds,
    @JsonKey(name: 'is_verified') @Default(false) bool isVerified,
    @JsonKey(name: 'rate_per_minute') @Default(0) double ratePerMinute,
    @Default(0) double rating,
    @JsonKey(name: 'rating_count') @Default(0) int ratingCount,
    @JsonKey(name: 'session_count') @Default(0) int sessionCount,
    @JsonKey(name: 'rejection_reason') String? rejectionReason,
    @JsonKey(name: 'steps_to_refill')
    @Default(<String>[])
    List<String> stepsToRefill,
    @JsonKey(name: 'reviewed_at') DateTime? reviewedAt,
    @Default(<String>[]) List<String> languages,
    @JsonKey(name: 'comfort_areas')
    @Default(<String>[])
    List<String> comfortAreas,
    @JsonKey(name: 'life_experiences', fromJson: _lifeExperiencesFromJson)
    @Default(<Map<String, dynamic>>[])
    List<Map<String, dynamic>> lifeExperiences,
    @Default(<String>[]) List<String> boundaries,
  }) = _ListenerReviewDetail;

  ListenerProfileStatus? get status =>
      ListenerProfileStatus.fromApi(profileStatus);

  factory ListenerReviewDetail.fromJson(Map<String, dynamic> json) =>
      _$ListenerReviewDetailFromJson(json);
}

@freezed
abstract class IdentityVerification with _$IdentityVerification {
  const IdentityVerification._();

  const factory IdentityVerification({
    required String id,
    @JsonKey(name: 'listener_id') required String listenerId,
    @JsonKey(name: 'identity_document_url') String? identityDocumentUrl,
    @JsonKey(name: 'document_front_url') String? documentFrontUrl,
    @JsonKey(name: 'document_back_url') String? documentBackUrl,
    @JsonKey(name: 'selfie_url') required String selfieUrl,
    required String status,
    @JsonKey(name: 'reviewer_note') String? reviewerNote,
    @JsonKey(name: 'reviewed_by_admin_id') String? reviewedByAdminId,
    @JsonKey(name: 'reviewed_at') DateTime? reviewedAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _IdentityVerification;

  /// Prefer single ID photo; fall back to deprecated front URL.
  String? get documentUrl =>
      (identityDocumentUrl != null && identityDocumentUrl!.isNotEmpty)
      ? identityDocumentUrl
      : documentFrontUrl;

  factory IdentityVerification.fromJson(Map<String, dynamic> json) =>
      _$IdentityVerificationFromJson(json);
}

@freezed
abstract class ListenerReviewActionResult with _$ListenerReviewActionResult {
  const factory ListenerReviewActionResult({
    required String id,
    @JsonKey(name: 'profile_status') required String profileStatus,
    @JsonKey(name: 'is_verified') @Default(false) bool isVerified,
    @JsonKey(name: 'reviewed_at') DateTime? reviewedAt,
  }) = _ListenerReviewActionResult;

  factory ListenerReviewActionResult.fromJson(Map<String, dynamic> json) =>
      _$ListenerReviewActionResultFromJson(json);
}
