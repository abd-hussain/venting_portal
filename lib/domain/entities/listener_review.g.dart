// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listener_review.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListenerQueueItem _$ListenerQueueItemFromJson(Map<String, dynamic> json) =>
    _ListenerQueueItem(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['full_name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      country: json['country'] as String?,
      profileStatus: json['profile_status'] as String,
      submittedAt: DateTime.parse(json['submitted_at'] as String),
    );

Map<String, dynamic> _$ListenerQueueItemToJson(_ListenerQueueItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'full_name': instance.fullName,
      'avatar_url': instance.avatarUrl,
      'country': instance.country,
      'profile_status': instance.profileStatus,
      'submitted_at': instance.submittedAt.toIso8601String(),
    };

_ListenerReviewDetail _$ListenerReviewDetailFromJson(
  Map<String, dynamic> json,
) => _ListenerReviewDetail(
  id: json['id'] as String,
  email: json['email'] as String,
  fullName: json['full_name'] as String,
  avatarUrl: json['avatar_url'] as String?,
  country: json['country'] as String?,
  profileStatus: json['profile_status'] as String,
  submittedAt: DateTime.parse(json['submitted_at'] as String),
  phoneE164: json['phone_e164'] as String?,
  dateOfBirth: json['date_of_birth'] as String?,
  city: json['city'] as String?,
  gender: json['gender'] as String?,
  aboutMe: json['about_me'] as String?,
  bio: json['bio'] as String?,
  voiceIntroUrl: json['voice_intro_url'] as String?,
  voiceIntroSeconds: (json['voice_intro_seconds'] as num?)?.toInt(),
  isVerified: json['is_verified'] as bool? ?? false,
  ratePerMinute: (json['rate_per_minute'] as num?)?.toDouble() ?? 0,
  rating: (json['rating'] as num?)?.toDouble() ?? 0,
  ratingCount: (json['rating_count'] as num?)?.toInt() ?? 0,
  sessionCount: (json['session_count'] as num?)?.toInt() ?? 0,
  rejectionReason: json['rejection_reason'] as String?,
  stepsToRefill:
      (json['steps_to_refill'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  reviewedAt: json['reviewed_at'] == null
      ? null
      : DateTime.parse(json['reviewed_at'] as String),
  languages:
      (json['languages'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  comfortAreas:
      (json['comfort_areas'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  lifeExperiences: json['life_experiences'] == null
      ? const <Map<String, dynamic>>[]
      : _lifeExperiencesFromJson(json['life_experiences']),
  boundaries:
      (json['boundaries'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$ListenerReviewDetailToJson(
  _ListenerReviewDetail instance,
) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'full_name': instance.fullName,
  'avatar_url': instance.avatarUrl,
  'country': instance.country,
  'profile_status': instance.profileStatus,
  'submitted_at': instance.submittedAt.toIso8601String(),
  'phone_e164': instance.phoneE164,
  'date_of_birth': instance.dateOfBirth,
  'city': instance.city,
  'gender': instance.gender,
  'about_me': instance.aboutMe,
  'bio': instance.bio,
  'voice_intro_url': instance.voiceIntroUrl,
  'voice_intro_seconds': instance.voiceIntroSeconds,
  'is_verified': instance.isVerified,
  'rate_per_minute': instance.ratePerMinute,
  'rating': instance.rating,
  'rating_count': instance.ratingCount,
  'session_count': instance.sessionCount,
  'rejection_reason': instance.rejectionReason,
  'steps_to_refill': instance.stepsToRefill,
  'reviewed_at': instance.reviewedAt?.toIso8601String(),
  'languages': instance.languages,
  'comfort_areas': instance.comfortAreas,
  'life_experiences': instance.lifeExperiences,
  'boundaries': instance.boundaries,
};

_IdentityVerification _$IdentityVerificationFromJson(
  Map<String, dynamic> json,
) => _IdentityVerification(
  id: json['id'] as String,
  listenerId: json['listener_id'] as String,
  identityDocumentUrl: json['identity_document_url'] as String?,
  documentFrontUrl: json['document_front_url'] as String?,
  documentBackUrl: json['document_back_url'] as String?,
  selfieUrl: json['selfie_url'] as String,
  status: json['status'] as String,
  reviewerNote: json['reviewer_note'] as String?,
  reviewedByAdminId: json['reviewed_by_admin_id'] as String?,
  reviewedAt: json['reviewed_at'] == null
      ? null
      : DateTime.parse(json['reviewed_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$IdentityVerificationToJson(
  _IdentityVerification instance,
) => <String, dynamic>{
  'id': instance.id,
  'listener_id': instance.listenerId,
  'identity_document_url': instance.identityDocumentUrl,
  'document_front_url': instance.documentFrontUrl,
  'document_back_url': instance.documentBackUrl,
  'selfie_url': instance.selfieUrl,
  'status': instance.status,
  'reviewer_note': instance.reviewerNote,
  'reviewed_by_admin_id': instance.reviewedByAdminId,
  'reviewed_at': instance.reviewedAt?.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
};

_ListenerReviewActionResult _$ListenerReviewActionResultFromJson(
  Map<String, dynamic> json,
) => _ListenerReviewActionResult(
  id: json['id'] as String,
  profileStatus: json['profile_status'] as String,
  isVerified: json['is_verified'] as bool? ?? false,
  reviewedAt: json['reviewed_at'] == null
      ? null
      : DateTime.parse(json['reviewed_at'] as String),
);

Map<String, dynamic> _$ListenerReviewActionResultToJson(
  _ListenerReviewActionResult instance,
) => <String, dynamic>{
  'id': instance.id,
  'profile_status': instance.profileStatus,
  'is_verified': instance.isVerified,
  'reviewed_at': instance.reviewedAt?.toIso8601String(),
};
