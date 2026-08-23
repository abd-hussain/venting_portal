// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portal_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PortalUser _$PortalUserFromJson(Map<String, dynamic> json) => _PortalUser(
  id: json['id'] as String,
  email: json['email'] as String,
  role: json['role'] as String,
  isActive: json['is_active'] as bool,
  registrationComplete: json['registration_complete'] as bool? ?? false,
  suspendedUntil: json['suspended_until'] == null
      ? null
      : DateTime.parse(json['suspended_until'] as String),
  lastLoginAt: json['last_login_at'] == null
      ? null
      : DateTime.parse(json['last_login_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$PortalUserToJson(_PortalUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'role': instance.role,
      'is_active': instance.isActive,
      'registration_complete': instance.registrationComplete,
      'suspended_until': instance.suspendedUntil?.toIso8601String(),
      'last_login_at': instance.lastLoginAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };

_UserModerationEntry _$UserModerationEntryFromJson(Map<String, dynamic> json) =>
    _UserModerationEntry(
      id: json['id'] as String,
      action: json['action'] as String,
      reason: json['reason'] as String,
      startsAt: json['starts_at'] == null
          ? null
          : DateTime.parse(json['starts_at'] as String),
      endsAt: json['ends_at'] == null
          ? null
          : DateTime.parse(json['ends_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$UserModerationEntryToJson(
  _UserModerationEntry instance,
) => <String, dynamic>{
  'id': instance.id,
  'action': instance.action,
  'reason': instance.reason,
  'starts_at': instance.startsAt?.toIso8601String(),
  'ends_at': instance.endsAt?.toIso8601String(),
  'created_at': instance.createdAt.toIso8601String(),
};

_UserDossier _$UserDossierFromJson(Map<String, dynamic> json) => _UserDossier(
  id: json['id'] as String,
  email: json['email'] as String,
  role: json['role'] as String,
  isActive: json['is_active'] as bool,
  registrationComplete: json['registration_complete'] as bool? ?? false,
  suspendedUntil: json['suspended_until'] == null
      ? null
      : DateTime.parse(json['suspended_until'] as String),
  lastLoginAt: json['last_login_at'] == null
      ? null
      : DateTime.parse(json['last_login_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
  profile: _profileFromJson(json['profile']),
  sessionCount: (json['session_count'] as num?)?.toInt() ?? 0,
  refreshTokenCount: (json['refresh_token_count'] as num?)?.toInt() ?? 0,
  moderationActions:
      (json['moderation_actions'] as List<dynamic>?)
          ?.map((e) => UserModerationEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <UserModerationEntry>[],
);

Map<String, dynamic> _$UserDossierToJson(_UserDossier instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'role': instance.role,
      'is_active': instance.isActive,
      'registration_complete': instance.registrationComplete,
      'suspended_until': instance.suspendedUntil?.toIso8601String(),
      'last_login_at': instance.lastLoginAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'profile': _profileToJson(instance.profile),
      'session_count': instance.sessionCount,
      'refresh_token_count': instance.refreshTokenCount,
      'moderation_actions': instance.moderationActions,
    };

_UserActionResult _$UserActionResultFromJson(Map<String, dynamic> json) =>
    _UserActionResult(
      ok: json['ok'] as bool? ?? true,
      user: PortalUser.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserActionResultToJson(_UserActionResult instance) =>
    <String, dynamic>{'ok': instance.ok, 'user': instance.user};

_VentorSummary _$VentorSummaryFromJson(Map<String, dynamic> json) =>
    _VentorSummary(
      id: json['id'] as String,
      email: json['email'] as String,
      nickname: json['nickname'] as String,
      avatarUrl: json['avatar_url'] as String?,
      isActive: json['is_active'] as bool,
      pointsBalance: (json['points_balance'] as num?)?.toInt() ?? 0,
      completedSessionsCount:
          (json['completed_sessions_count'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$VentorSummaryToJson(_VentorSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'nickname': instance.nickname,
      'avatar_url': instance.avatarUrl,
      'is_active': instance.isActive,
      'points_balance': instance.pointsBalance,
      'completed_sessions_count': instance.completedSessionsCount,
      'created_at': instance.createdAt.toIso8601String(),
    };

_VentorDetail _$VentorDetailFromJson(Map<String, dynamic> json) =>
    _VentorDetail(
      id: json['id'] as String,
      email: json['email'] as String,
      nickname: json['nickname'] as String,
      avatarUrl: json['avatar_url'] as String?,
      isActive: json['is_active'] as bool,
      pointsBalance: (json['points_balance'] as num?)?.toInt() ?? 0,
      completedSessionsCount:
          (json['completed_sessions_count'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
      gender: json['gender'] as String,
      quote: json['quote'] as String?,
      isAnonymous: json['is_anonymous'] as bool? ?? false,
      moodStreakDays: (json['mood_streak_days'] as num?)?.toInt() ?? 0,
      lastMoodCheckinDate: json['last_mood_checkin_date'] as String?,
    );

Map<String, dynamic> _$VentorDetailToJson(_VentorDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'nickname': instance.nickname,
      'avatar_url': instance.avatarUrl,
      'is_active': instance.isActive,
      'points_balance': instance.pointsBalance,
      'completed_sessions_count': instance.completedSessionsCount,
      'created_at': instance.createdAt.toIso8601String(),
      'gender': instance.gender,
      'quote': instance.quote,
      'is_anonymous': instance.isAnonymous,
      'mood_streak_days': instance.moodStreakDays,
      'last_mood_checkin_date': instance.lastMoodCheckinDate,
    };

_ListenerSummary _$ListenerSummaryFromJson(Map<String, dynamic> json) =>
    _ListenerSummary(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['full_name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      isActive: json['is_active'] as bool,
      isOnline: json['is_online'] as bool? ?? false,
      isVerified: json['is_verified'] as bool? ?? false,
      profileStatus: json['profile_status'] as String,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      ratingCount: (json['rating_count'] as num?)?.toInt() ?? 0,
      ratePerMinute: (json['rate_per_minute'] as num?)?.toDouble() ?? 0,
      sessionCount: (json['session_count'] as num?)?.toInt() ?? 0,
      favoriteCount: (json['favorite_count'] as num?)?.toInt() ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ListenerSummaryToJson(_ListenerSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'full_name': instance.fullName,
      'avatar_url': instance.avatarUrl,
      'is_active': instance.isActive,
      'is_online': instance.isOnline,
      'is_verified': instance.isVerified,
      'profile_status': instance.profileStatus,
      'rating': instance.rating,
      'rating_count': instance.ratingCount,
      'rate_per_minute': instance.ratePerMinute,
      'session_count': instance.sessionCount,
      'favorite_count': instance.favoriteCount,
      'created_at': instance.createdAt.toIso8601String(),
    };

_ListenerDetail _$ListenerDetailFromJson(Map<String, dynamic> json) =>
    _ListenerDetail(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['full_name'] as String,
      avatarUrl: json['avatar_url'] as String?,
      isActive: json['is_active'] as bool,
      isOnline: json['is_online'] as bool? ?? false,
      isVerified: json['is_verified'] as bool? ?? false,
      profileStatus: json['profile_status'] as String,
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      ratingCount: (json['rating_count'] as num?)?.toInt() ?? 0,
      sessionCount: (json['session_count'] as num?)?.toInt() ?? 0,
      favoriteCount: (json['favorite_count'] as num?)?.toInt() ?? 0,
      ratePerMinute: (json['rate_per_minute'] as num?)?.toDouble() ?? 0,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$ListenerDetailToJson(_ListenerDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'full_name': instance.fullName,
      'avatar_url': instance.avatarUrl,
      'is_active': instance.isActive,
      'is_online': instance.isOnline,
      'is_verified': instance.isVerified,
      'profile_status': instance.profileStatus,
      'rating': instance.rating,
      'rating_count': instance.ratingCount,
      'session_count': instance.sessionCount,
      'favorite_count': instance.favoriteCount,
      'rate_per_minute': instance.ratePerMinute,
      'created_at': instance.createdAt.toIso8601String(),
    };

_AdminNote _$AdminNoteFromJson(Map<String, dynamic> json) => _AdminNote(
  id: json['id'] as String,
  adminUserId: json['admin_user_id'] as String,
  entityType: json['entity_type'] as String,
  entityId: json['entity_id'] as String,
  body: json['body'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  updatedAt: DateTime.parse(json['updated_at'] as String),
);

Map<String, dynamic> _$AdminNoteToJson(_AdminNote instance) =>
    <String, dynamic>{
      'id': instance.id,
      'admin_user_id': instance.adminUserId,
      'entity_type': instance.entityType,
      'entity_id': instance.entityId,
      'body': instance.body,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };
