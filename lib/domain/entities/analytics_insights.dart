import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_insights.freezed.dart';
part 'analytics_insights.g.dart';

@freezed
abstract class FunnelStage with _$FunnelStage {
  const factory FunnelStage({
    required String key,
    @Default(0) int count,
    @JsonKey(name: 'conversion_from_previous') double? conversionFromPrevious,
  }) = _FunnelStage;

  factory FunnelStage.fromJson(Map<String, dynamic> json) =>
      _$FunnelStageFromJson(json);
}

@freezed
abstract class AnalyticsFunnels with _$AnalyticsFunnels {
  const factory AnalyticsFunnels({
    @Default(<FunnelStage>[]) List<FunnelStage> stages,
  }) = _AnalyticsFunnels;

  factory AnalyticsFunnels.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsFunnelsFromJson(json);
}

@freezed
abstract class GaEmbedConfig with _$GaEmbedConfig {
  const factory GaEmbedConfig({
    @JsonKey(name: 'measurement_id') @Default('') String measurementId,

    /// Looker Studio / GA dashboard embed URL (optional; also via app config).
    @JsonKey(name: 'looker_studio_url') @Default('') String lookerStudioUrl,
  }) = _GaEmbedConfig;

  factory GaEmbedConfig.fromJson(Map<String, dynamic> json) =>
      _$GaEmbedConfigFromJson(json);
}

@freezed
abstract class InviteStats with _$InviteStats {
  const factory InviteStats({
    @JsonKey(name: 'invite_codes') @Default(0) int inviteCodes,
    @JsonKey(name: 'total_invites') @Default(0) int totalInvites,
    @Default(0) int pending,
    @Default(0) int joined,
    @JsonKey(name: 'first_session') @Default(0) int firstSession,
    @JsonKey(name: 'booked_call') @Default(0) int bookedCall,
    @JsonKey(name: 'points_earned') @Default(0) int pointsEarned,
    @JsonKey(name: 'converted_invites') @Default(0) int convertedInvites,
    @JsonKey(name: 'conversion_rate') @Default(0) double conversionRate,
  }) = _InviteStats;

  factory InviteStats.fromJson(Map<String, dynamic> json) =>
      _$InviteStatsFromJson(json);
}
