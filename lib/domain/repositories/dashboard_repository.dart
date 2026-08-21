import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/dashboard_stats.dart';
import 'package:venting_portal/domain/enums/stats_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class DashboardRepository {
  TaskEither<PortalApiException, OverviewStats> getOverview();

  TaskEither<PortalApiException, UsersStats> getUsersStats({
    DateTime? from,
    DateTime? to,
    StatsGranularity granularity = StatsGranularity.day,
  });

  TaskEither<PortalApiException, SessionsStats> getSessionsStats({
    DateTime? from,
    DateTime? to,
    StatsGranularity granularity = StatsGranularity.day,
  });

  TaskEither<PortalApiException, RevenueStats> getRevenueStats({
    DateTime? from,
    DateTime? to,
    StatsGranularity granularity = StatsGranularity.day,
  });

  TaskEither<PortalApiException, ListenerStats> getListenerStats();

  TaskEither<PortalApiException, WellnessStats> getWellnessStats({
    DateTime? from,
    DateTime? to,
  });

  TaskEither<PortalApiException, OverviewStats> getAnalyticsSummary();
}
