import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/analytics_insights.dart';
import 'package:venting_portal/domain/entities/dashboard_stats.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/analytics_repository.dart';

class RemoteAnalyticsRepository implements AnalyticsRepository {
  RemoteAnalyticsRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, OverviewStats> getSummary() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.analyticsSummary,
      );
      return OverviewStats.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, AnalyticsFunnels> getFunnels() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.analyticsFunnels,
      );
      return AnalyticsFunnels.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, GaEmbedConfig> getGaEmbedConfig() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.analyticsGaEmbedConfig,
      );
      return GaEmbedConfig.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, InviteStats> getInviteStats() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.inviteStats);
      return InviteStats.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  PortalApiException _mapError(Object error, StackTrace _) {
    if (error is PortalApiException) {
      return error;
    }
    if (error is DioException) {
      return ApiEnvelope.fromDio(error);
    }
    return PortalApiException(message: error.toString());
  }
}
