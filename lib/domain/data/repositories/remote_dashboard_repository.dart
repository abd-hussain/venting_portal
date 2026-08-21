import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/dashboard_stats.dart';
import 'package:venting_portal/domain/enums/stats_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/dashboard_repository.dart';

class RemoteDashboardRepository implements DashboardRepository {
  RemoteDashboardRepository(this._dio);

  final Dio _dio;

  String _dateOnly(DateTime value) {
    final y = value.year.toString().padLeft(4, '0');
    final m = value.month.toString().padLeft(2, '0');
    final d = value.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Map<String, dynamic> _rangeParams({
    DateTime? from,
    DateTime? to,
    StatsGranularity? granularity,
  }) {
    return {
      if (from != null) 'from': _dateOnly(from),
      if (to != null) 'to': _dateOnly(to),
      if (granularity != null) 'granularity': granularity.apiValue,
    };
  }

  @override
  TaskEither<PortalApiException, OverviewStats> getOverview() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.statsOverview);
      return OverviewStats.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, UsersStats> getUsersStats({
    DateTime? from,
    DateTime? to,
    StatsGranularity granularity = StatsGranularity.day,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.statsUsers,
        queryParameters: _rangeParams(
          from: from,
          to: to,
          granularity: granularity,
        ),
      );
      return UsersStats.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, SessionsStats> getSessionsStats({
    DateTime? from,
    DateTime? to,
    StatsGranularity granularity = StatsGranularity.day,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.statsSessions,
        queryParameters: _rangeParams(
          from: from,
          to: to,
          granularity: granularity,
        ),
      );
      return SessionsStats.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, RevenueStats> getRevenueStats({
    DateTime? from,
    DateTime? to,
    StatsGranularity granularity = StatsGranularity.day,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.statsRevenue,
        queryParameters: _rangeParams(
          from: from,
          to: to,
          granularity: granularity,
        ),
      );
      return RevenueStats.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, ListenerStats> getListenerStats() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.statsListeners,
      );
      return ListenerStats.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, WellnessStats> getWellnessStats({
    DateTime? from,
    DateTime? to,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.statsWellness,
        queryParameters: _rangeParams(from: from, to: to),
      );
      return WellnessStats.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, OverviewStats> getAnalyticsSummary() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.analyticsSummary,
      );
      return OverviewStats.fromJson(ApiEnvelope.requireData(response));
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
