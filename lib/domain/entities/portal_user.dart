import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/user_enums.dart';

part 'portal_user.freezed.dart';
part 'portal_user.g.dart';

Map<String, dynamic>? _profileFromJson(Object? json) {
  if (json is Map<String, dynamic>) {
    return json;
  }
  if (json is Map) {
    return Map<String, dynamic>.from(json);
  }
  return null;
}

Object? _profileToJson(Map<String, dynamic>? profile) => profile;

@freezed
abstract class PortalUser with _$PortalUser {
  const PortalUser._();

  const factory PortalUser({
    required String id,
    required String email,
    required String role,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'registration_complete')
    @Default(false)
    bool registrationComplete,
    @JsonKey(name: 'suspended_until') DateTime? suspendedUntil,
    @JsonKey(name: 'last_login_at') DateTime? lastLoginAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _PortalUser;

  PortalUserRole? get userRole => PortalUserRole.fromApi(role);

  bool get isSuspended {
    final until = suspendedUntil;
    if (until == null) {
      return !isActive;
    }
    return until.isAfter(DateTime.now().toUtc());
  }

  factory PortalUser.fromJson(Map<String, dynamic> json) =>
      _$PortalUserFromJson(json);
}

@freezed
abstract class UserModerationEntry with _$UserModerationEntry {
  const factory UserModerationEntry({
    required String id,
    required String action,
    required String reason,
    @JsonKey(name: 'starts_at') DateTime? startsAt,
    @JsonKey(name: 'ends_at') DateTime? endsAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _UserModerationEntry;

  factory UserModerationEntry.fromJson(Map<String, dynamic> json) =>
      _$UserModerationEntryFromJson(json);
}

@freezed
abstract class UserDossier with _$UserDossier {
  const UserDossier._();

  const factory UserDossier({
    required String id,
    required String email,
    required String role,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'registration_complete')
    @Default(false)
    bool registrationComplete,
    @JsonKey(name: 'suspended_until') DateTime? suspendedUntil,
    @JsonKey(name: 'last_login_at') DateTime? lastLoginAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(fromJson: _profileFromJson, toJson: _profileToJson)
    Map<String, dynamic>? profile,
    @JsonKey(name: 'session_count') @Default(0) int sessionCount,
    @JsonKey(name: 'refresh_token_count') @Default(0) int refreshTokenCount,
    @JsonKey(name: 'moderation_actions')
    @Default(<UserModerationEntry>[])
    List<UserModerationEntry> moderationActions,
  }) = _UserDossier;

  PortalUserRole? get userRole => PortalUserRole.fromApi(role);

  PortalUser get asUser => PortalUser(
    id: id,
    email: email,
    role: role,
    isActive: isActive,
    registrationComplete: registrationComplete,
    suspendedUntil: suspendedUntil,
    lastLoginAt: lastLoginAt,
    createdAt: createdAt,
  );

  factory UserDossier.fromJson(Map<String, dynamic> json) =>
      _$UserDossierFromJson(json);
}

@freezed
abstract class UserActionResult with _$UserActionResult {
  const factory UserActionResult({
    @Default(true) bool ok,
    required PortalUser user,
  }) = _UserActionResult;

  factory UserActionResult.fromJson(Map<String, dynamic> json) =>
      _$UserActionResultFromJson(json);
}

@freezed
abstract class VentorSummary with _$VentorSummary {
  const factory VentorSummary({
    required String id,
    required String email,
    required String nickname,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'points_balance') @Default(0) int pointsBalance,
    @JsonKey(name: 'completed_sessions_count')
    @Default(0)
    int completedSessionsCount,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _VentorSummary;

  factory VentorSummary.fromJson(Map<String, dynamic> json) =>
      _$VentorSummaryFromJson(json);
}

@freezed
abstract class VentorDetail with _$VentorDetail {
  const factory VentorDetail({
    required String id,
    required String email,
    required String nickname,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'points_balance') @Default(0) int pointsBalance,
    @JsonKey(name: 'completed_sessions_count')
    @Default(0)
    int completedSessionsCount,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    required String gender,
    String? quote,
    @JsonKey(name: 'is_anonymous') @Default(false) bool isAnonymous,
    @JsonKey(name: 'mood_streak_days') @Default(0) int moodStreakDays,
    @JsonKey(name: 'last_mood_checkin_date') String? lastMoodCheckinDate,
  }) = _VentorDetail;

  factory VentorDetail.fromJson(Map<String, dynamic> json) =>
      _$VentorDetailFromJson(json);
}

@freezed
abstract class ListenerSummary with _$ListenerSummary {
  const ListenerSummary._();

  const factory ListenerSummary({
    required String id,
    required String email,
    @JsonKey(name: 'full_name') required String fullName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'is_online') @Default(false) bool isOnline,
    @JsonKey(name: 'is_verified') @Default(false) bool isVerified,
    @JsonKey(name: 'profile_status') required String profileStatus,
    @Default(0) double rating,
    @JsonKey(name: 'rating_count') @Default(0) int ratingCount,
    @JsonKey(name: 'rate_per_minute') @Default(0) double ratePerMinute,
    @JsonKey(name: 'session_count') @Default(0) int sessionCount,
    @JsonKey(name: 'favorite_count') @Default(0) int favoriteCount,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ListenerSummary;

  ListenerProfileStatus? get status =>
      ListenerProfileStatus.fromApi(profileStatus);

  factory ListenerSummary.fromJson(Map<String, dynamic> json) =>
      _$ListenerSummaryFromJson(json);
}

@freezed
abstract class ListenerDetail with _$ListenerDetail {
  const ListenerDetail._();

  const factory ListenerDetail({
    required String id,
    required String email,
    @JsonKey(name: 'full_name') required String fullName,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'is_online') @Default(false) bool isOnline,
    @JsonKey(name: 'is_verified') @Default(false) bool isVerified,
    @JsonKey(name: 'profile_status') required String profileStatus,
    @Default(0) double rating,
    @JsonKey(name: 'rating_count') @Default(0) int ratingCount,
    @JsonKey(name: 'session_count') @Default(0) int sessionCount,
    @JsonKey(name: 'favorite_count') @Default(0) int favoriteCount,
    @JsonKey(name: 'rate_per_minute') @Default(0) double ratePerMinute,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ListenerDetail;

  ListenerProfileStatus? get status =>
      ListenerProfileStatus.fromApi(profileStatus);

  factory ListenerDetail.fromJson(Map<String, dynamic> json) =>
      _$ListenerDetailFromJson(json);
}

@freezed
abstract class AdminNote with _$AdminNote {
  const factory AdminNote({
    required String id,
    @JsonKey(name: 'admin_user_id') required String adminUserId,
    @JsonKey(name: 'entity_type') required String entityType,
    @JsonKey(name: 'entity_id') required String entityId,
    required String body,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _AdminNote;

  factory AdminNote.fromJson(Map<String, dynamic> json) =>
      _$AdminNoteFromJson(json);
}
