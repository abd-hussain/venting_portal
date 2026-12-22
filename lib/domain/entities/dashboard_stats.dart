import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_stats.freezed.dart';
part 'dashboard_stats.g.dart';

@freezed
abstract class LifecycleCount with _$LifecycleCount {
  const factory LifecycleCount({
    @JsonKey(name: 'all_time') @Default(0) int allTime,
    @JsonKey(name: 'this_month') @Default(0) int thisMonth,
  }) = _LifecycleCount;

  factory LifecycleCount.fromJson(Map<String, dynamic> json) =>
      _$LifecycleCountFromJson(json);
}

@freezed
abstract class LifecycleByRole with _$LifecycleByRole {
  const factory LifecycleByRole({
    LifecycleCount? ventor,
    LifecycleCount? listener,
  }) = _LifecycleByRole;

  factory LifecycleByRole.fromJson(Map<String, dynamic> json) =>
      _$LifecycleByRoleFromJson(json);
}

@freezed
abstract class LifecycleMetric with _$LifecycleMetric {
  const factory LifecycleMetric({
    @JsonKey(name: 'all_time') @Default(0) int allTime,
    @JsonKey(name: 'this_month') @Default(0) int thisMonth,
    @JsonKey(name: 'by_role') LifecycleByRole? byRole,
  }) = _LifecycleMetric;

  factory LifecycleMetric.fromJson(Map<String, dynamic> json) =>
      _$LifecycleMetricFromJson(json);
}

@freezed
abstract class UserLifecycleStats with _$UserLifecycleStats {
  const factory UserLifecycleStats({
    required LifecycleMetric registrations,
    @JsonKey(name: 'account_deletions')
    required LifecycleMetric accountDeletions,
    @JsonKey(name: 'net_this_month') @Default(0) int netThisMonth,
  }) = _UserLifecycleStats;

  factory UserLifecycleStats.fromJson(Map<String, dynamic> json) =>
      _$UserLifecycleStatsFromJson(json);
}

@freezed
abstract class OverviewStats with _$OverviewStats {
  const factory OverviewStats({
    @Default(0) int users,
    @JsonKey(name: 'sessions_today') @Default(0) int sessionsToday,
    @Default(0) double gmv,
    @JsonKey(name: 'pending_reviews') @Default(0) int pendingReviews,
    @JsonKey(name: 'open_reports') @Default(0) int openReports,
    @JsonKey(name: 'user_lifecycle') UserLifecycleStats? userLifecycle,
  }) = _OverviewStats;

  factory OverviewStats.fromJson(Map<String, dynamic> json) =>
      _$OverviewStatsFromJson(json);
}

@freezed
abstract class StatNamedCount with _$StatNamedCount {
  const factory StatNamedCount({required String name, @Default(0) int count}) =
      _StatNamedCount;

  factory StatNamedCount.fromJson(Map<String, dynamic> json) =>
      _$StatNamedCountFromJson(json);
}

@freezed
abstract class UsersBucket with _$UsersBucket {
  const factory UsersBucket({
    required DateTime period,
    @Default(0) int ventors,
    @Default(0) int listeners,
    @Default(0) int total,
  }) = _UsersBucket;

  factory UsersBucket.fromJson(Map<String, dynamic> json) =>
      _$UsersBucketFromJson(json);
}

@freezed
abstract class UsersStats with _$UsersStats {
  const factory UsersStats({
    @Default(<UsersBucket>[]) List<UsersBucket> items,
    @Default(0) int active,
    @Default(0) int suspended,
  }) = _UsersStats;

  factory UsersStats.fromJson(Map<String, dynamic> json) =>
      _$UsersStatsFromJson(json);
}

@freezed
abstract class SessionsBucket with _$SessionsBucket {
  const factory SessionsBucket({
    required DateTime period,
    @Default(0) int upcoming,
    @Default(0) int live,
    @Default(0) int completed,
    @Default(0) int cancelled,
    @Default(0) int missed,
    @Default(0) int total,
  }) = _SessionsBucket;

  factory SessionsBucket.fromJson(Map<String, dynamic> json) =>
      _$SessionsBucketFromJson(json);
}

@freezed
abstract class SessionsStats with _$SessionsStats {
  const factory SessionsStats({
    @Default(<SessionsBucket>[]) List<SessionsBucket> items,
  }) = _SessionsStats;

  factory SessionsStats.fromJson(Map<String, dynamic> json) =>
      _$SessionsStatsFromJson(json);
}

@freezed
abstract class RevenueBucket with _$RevenueBucket {
  const factory RevenueBucket({
    required DateTime period,
    @Default(0) double payments,
    @Default(0) double tips,
    @Default(0) double refunds,
    @Default(0) double discounts,
  }) = _RevenueBucket;

  factory RevenueBucket.fromJson(Map<String, dynamic> json) =>
      _$RevenueBucketFromJson(json);
}

@freezed
abstract class RevenueStats with _$RevenueStats {
  const factory RevenueStats({
    @Default(<RevenueBucket>[]) List<RevenueBucket> items,
    @Default(0) double payments,
    @Default(0) double tips,
    @Default(0) double refunds,
    @Default(0) double discounts,
  }) = _RevenueStats;

  factory RevenueStats.fromJson(Map<String, dynamic> json) =>
      _$RevenueStatsFromJson(json);
}

@freezed
abstract class ListenerStats with _$ListenerStats {
  const factory ListenerStats({
    @Default(0) int online,
    @JsonKey(name: 'by_tier')
    @Default(<StatNamedCount>[])
    List<StatNamedCount> byTier,
    @JsonKey(name: 'by_country')
    @Default(<StatNamedCount>[])
    List<StatNamedCount> byCountry,
    @JsonKey(name: 'approval_funnel')
    @Default(<StatNamedCount>[])
    List<StatNamedCount> approvalFunnel,
  }) = _ListenerStats;

  factory ListenerStats.fromJson(Map<String, dynamic> json) =>
      _$ListenerStatsFromJson(json);
}

@freezed
abstract class WellnessStats with _$WellnessStats {
  const factory WellnessStats({
    @Default(0) int total,
    @Default(<StatNamedCount>[]) List<StatNamedCount> distribution,
  }) = _WellnessStats;

  factory WellnessStats.fromJson(Map<String, dynamic> json) =>
      _$WellnessStatsFromJson(json);
}
