import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/analytics_insights.dart';
import 'package:venting_portal/domain/entities/dashboard_stats.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class AnalyticsRepository {
  TaskEither<PortalApiException, OverviewStats> getSummary();

  TaskEither<PortalApiException, AnalyticsFunnels> getFunnels();

  TaskEither<PortalApiException, GaEmbedConfig> getGaEmbedConfig();

  TaskEither<PortalApiException, InviteStats> getInviteStats();
}
