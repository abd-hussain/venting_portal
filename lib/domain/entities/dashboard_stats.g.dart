// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LifecycleCount _$LifecycleCountFromJson(Map<String, dynamic> json) =>
    _LifecycleCount(
      allTime: (json['all_time'] as num?)?.toInt() ?? 0,
      thisMonth: (json['this_month'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$LifecycleCountToJson(_LifecycleCount instance) =>
    <String, dynamic>{
      'all_time': instance.allTime,
      'this_month': instance.thisMonth,
    };

_LifecycleByRole _$LifecycleByRoleFromJson(Map<String, dynamic> json) =>
    _LifecycleByRole(
      ventor: json['ventor'] == null
          ? null
          : LifecycleCount.fromJson(json['ventor'] as Map<String, dynamic>),
      listener: json['listener'] == null
          ? null
          : LifecycleCount.fromJson(json['listener'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LifecycleByRoleToJson(_LifecycleByRole instance) =>
    <String, dynamic>{'ventor': instance.ventor, 'listener': instance.listener};

_LifecycleMetric _$LifecycleMetricFromJson(Map<String, dynamic> json) =>
    _LifecycleMetric(
      allTime: (json['all_time'] as num?)?.toInt() ?? 0,
      thisMonth: (json['this_month'] as num?)?.toInt() ?? 0,
      byRole: json['by_role'] == null
          ? null
          : LifecycleByRole.fromJson(json['by_role'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LifecycleMetricToJson(_LifecycleMetric instance) =>
    <String, dynamic>{
      'all_time': instance.allTime,
      'this_month': instance.thisMonth,
      'by_role': instance.byRole,
    };

_UserLifecycleStats _$UserLifecycleStatsFromJson(Map<String, dynamic> json) =>
    _UserLifecycleStats(
      registrations: LifecycleMetric.fromJson(
        json['registrations'] as Map<String, dynamic>,
      ),
      accountDeletions: LifecycleMetric.fromJson(
        json['account_deletions'] as Map<String, dynamic>,
      ),
      netThisMonth: (json['net_this_month'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$UserLifecycleStatsToJson(_UserLifecycleStats instance) =>
    <String, dynamic>{
      'registrations': instance.registrations,
      'account_deletions': instance.accountDeletions,
      'net_this_month': instance.netThisMonth,
    };

_OverviewStats _$OverviewStatsFromJson(Map<String, dynamic> json) =>
    _OverviewStats(
      users: (json['users'] as num?)?.toInt() ?? 0,
      sessionsToday: (json['sessions_today'] as num?)?.toInt() ?? 0,
      gmv: (json['gmv'] as num?)?.toDouble() ?? 0,
      pendingReviews: (json['pending_reviews'] as num?)?.toInt() ?? 0,
      openReports: (json['open_reports'] as num?)?.toInt() ?? 0,
      userLifecycle: json['user_lifecycle'] == null
          ? null
          : UserLifecycleStats.fromJson(
              json['user_lifecycle'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$OverviewStatsToJson(_OverviewStats instance) =>
    <String, dynamic>{
      'users': instance.users,
      'sessions_today': instance.sessionsToday,
      'gmv': instance.gmv,
      'pending_reviews': instance.pendingReviews,
      'open_reports': instance.openReports,
      'user_lifecycle': instance.userLifecycle,
    };

_StatNamedCount _$StatNamedCountFromJson(Map<String, dynamic> json) =>
    _StatNamedCount(
      name: json['name'] as String,
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$StatNamedCountToJson(_StatNamedCount instance) =>
    <String, dynamic>{'name': instance.name, 'count': instance.count};

_UsersBucket _$UsersBucketFromJson(Map<String, dynamic> json) => _UsersBucket(
  period: DateTime.parse(json['period'] as String),
  ventors: (json['ventors'] as num?)?.toInt() ?? 0,
  listeners: (json['listeners'] as num?)?.toInt() ?? 0,
  total: (json['total'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$UsersBucketToJson(_UsersBucket instance) =>
    <String, dynamic>{
      'period': instance.period.toIso8601String(),
      'ventors': instance.ventors,
      'listeners': instance.listeners,
      'total': instance.total,
    };

_UsersStats _$UsersStatsFromJson(Map<String, dynamic> json) => _UsersStats(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => UsersBucket.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <UsersBucket>[],
  active: (json['active'] as num?)?.toInt() ?? 0,
  suspended: (json['suspended'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$UsersStatsToJson(_UsersStats instance) =>
    <String, dynamic>{
      'items': instance.items,
      'active': instance.active,
      'suspended': instance.suspended,
    };

_SessionsBucket _$SessionsBucketFromJson(Map<String, dynamic> json) =>
    _SessionsBucket(
      period: DateTime.parse(json['period'] as String),
      upcoming: (json['upcoming'] as num?)?.toInt() ?? 0,
      live: (json['live'] as num?)?.toInt() ?? 0,
      completed: (json['completed'] as num?)?.toInt() ?? 0,
      cancelled: (json['cancelled'] as num?)?.toInt() ?? 0,
      missed: (json['missed'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SessionsBucketToJson(_SessionsBucket instance) =>
    <String, dynamic>{
      'period': instance.period.toIso8601String(),
      'upcoming': instance.upcoming,
      'live': instance.live,
      'completed': instance.completed,
      'cancelled': instance.cancelled,
      'missed': instance.missed,
      'total': instance.total,
    };

_SessionsStats _$SessionsStatsFromJson(Map<String, dynamic> json) =>
    _SessionsStats(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => SessionsBucket.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SessionsBucket>[],
    );

Map<String, dynamic> _$SessionsStatsToJson(_SessionsStats instance) =>
    <String, dynamic>{'items': instance.items};

_RevenueBucket _$RevenueBucketFromJson(Map<String, dynamic> json) =>
    _RevenueBucket(
      period: DateTime.parse(json['period'] as String),
      payments: (json['payments'] as num?)?.toDouble() ?? 0,
      tips: (json['tips'] as num?)?.toDouble() ?? 0,
      refunds: (json['refunds'] as num?)?.toDouble() ?? 0,
      discounts: (json['discounts'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$RevenueBucketToJson(_RevenueBucket instance) =>
    <String, dynamic>{
      'period': instance.period.toIso8601String(),
      'payments': instance.payments,
      'tips': instance.tips,
      'refunds': instance.refunds,
      'discounts': instance.discounts,
    };

_RevenueStats _$RevenueStatsFromJson(Map<String, dynamic> json) =>
    _RevenueStats(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => RevenueBucket.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <RevenueBucket>[],
      payments: (json['payments'] as num?)?.toDouble() ?? 0,
      tips: (json['tips'] as num?)?.toDouble() ?? 0,
      refunds: (json['refunds'] as num?)?.toDouble() ?? 0,
      discounts: (json['discounts'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$RevenueStatsToJson(_RevenueStats instance) =>
    <String, dynamic>{
      'items': instance.items,
      'payments': instance.payments,
      'tips': instance.tips,
      'refunds': instance.refunds,
      'discounts': instance.discounts,
    };

_ListenerStats _$ListenerStatsFromJson(Map<String, dynamic> json) =>
    _ListenerStats(
      online: (json['online'] as num?)?.toInt() ?? 0,
      byTier:
          (json['by_tier'] as List<dynamic>?)
              ?.map((e) => StatNamedCount.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StatNamedCount>[],
      byCountry:
          (json['by_country'] as List<dynamic>?)
              ?.map((e) => StatNamedCount.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StatNamedCount>[],
      approvalFunnel:
          (json['approval_funnel'] as List<dynamic>?)
              ?.map((e) => StatNamedCount.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StatNamedCount>[],
    );

Map<String, dynamic> _$ListenerStatsToJson(_ListenerStats instance) =>
    <String, dynamic>{
      'online': instance.online,
      'by_tier': instance.byTier,
      'by_country': instance.byCountry,
      'approval_funnel': instance.approvalFunnel,
    };

_WellnessStats _$WellnessStatsFromJson(Map<String, dynamic> json) =>
    _WellnessStats(
      total: (json['total'] as num?)?.toInt() ?? 0,
      distribution:
          (json['distribution'] as List<dynamic>?)
              ?.map((e) => StatNamedCount.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StatNamedCount>[],
    );

Map<String, dynamic> _$WellnessStatsToJson(_WellnessStats instance) =>
    <String, dynamic>{
      'total': instance.total,
      'distribution': instance.distribution,
    };
