// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_insights.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FunnelStage _$FunnelStageFromJson(Map<String, dynamic> json) => _FunnelStage(
  key: json['key'] as String,
  count: (json['count'] as num?)?.toInt() ?? 0,
  conversionFromPrevious: (json['conversion_from_previous'] as num?)
      ?.toDouble(),
);

Map<String, dynamic> _$FunnelStageToJson(_FunnelStage instance) =>
    <String, dynamic>{
      'key': instance.key,
      'count': instance.count,
      'conversion_from_previous': instance.conversionFromPrevious,
    };

_AnalyticsFunnels _$AnalyticsFunnelsFromJson(Map<String, dynamic> json) =>
    _AnalyticsFunnels(
      stages:
          (json['stages'] as List<dynamic>?)
              ?.map((e) => FunnelStage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <FunnelStage>[],
    );

Map<String, dynamic> _$AnalyticsFunnelsToJson(_AnalyticsFunnels instance) =>
    <String, dynamic>{'stages': instance.stages};

_GaEmbedConfig _$GaEmbedConfigFromJson(Map<String, dynamic> json) =>
    _GaEmbedConfig(
      measurementId: json['measurement_id'] as String? ?? '',
      lookerStudioUrl: json['looker_studio_url'] as String? ?? '',
    );

Map<String, dynamic> _$GaEmbedConfigToJson(_GaEmbedConfig instance) =>
    <String, dynamic>{
      'measurement_id': instance.measurementId,
      'looker_studio_url': instance.lookerStudioUrl,
    };

_InviteStats _$InviteStatsFromJson(Map<String, dynamic> json) => _InviteStats(
  inviteCodes: (json['invite_codes'] as num?)?.toInt() ?? 0,
  totalInvites: (json['total_invites'] as num?)?.toInt() ?? 0,
  pending: (json['pending'] as num?)?.toInt() ?? 0,
  joined: (json['joined'] as num?)?.toInt() ?? 0,
  firstSession: (json['first_session'] as num?)?.toInt() ?? 0,
  bookedCall: (json['booked_call'] as num?)?.toInt() ?? 0,
  pointsEarned: (json['points_earned'] as num?)?.toInt() ?? 0,
  convertedInvites: (json['converted_invites'] as num?)?.toInt() ?? 0,
  conversionRate: (json['conversion_rate'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$InviteStatsToJson(_InviteStats instance) =>
    <String, dynamic>{
      'invite_codes': instance.inviteCodes,
      'total_invites': instance.totalInvites,
      'pending': instance.pending,
      'joined': instance.joined,
      'first_session': instance.firstSession,
      'booked_call': instance.bookedCall,
      'points_earned': instance.pointsEarned,
      'converted_invites': instance.convertedInvites,
      'conversion_rate': instance.conversionRate,
    };
