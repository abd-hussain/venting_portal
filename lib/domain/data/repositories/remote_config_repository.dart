import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/app_feature_flag.dart';
import 'package:venting_portal/domain/entities/earnings_tier_config.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/config_repository.dart';

class RemoteConfigRepository implements ConfigRepository {
  RemoteConfigRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, List<AppFeatureFlag>> listFeatureFlags() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.featureFlags);
      return ApiEnvelope.requireDataList(
        response,
      ).map(AppFeatureFlag.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, AppFeatureFlag> upsertFeatureFlag({
    required String key,
    String? description,
    required bool enabled,
    required int rolloutPercent,
    required String audience,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.put<dynamic>(
        AdminApiEndpoints.featureFlagByKey(key),
        data: {
          'description': description,
          'enabled': enabled,
          'rollout_percent': rolloutPercent,
          'audience': audience,
        },
      );
      return AppFeatureFlag.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, List<AppConfigEntry>> listConfig() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.appConfig);
      return ApiEnvelope.requireDataList(
        response,
      ).map(AppConfigEntry.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, AppConfigEntry> upsertConfig({
    required String key,
    required Object? value,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.put<dynamic>(
        AdminApiEndpoints.appConfigByKey(key),
        data: {'value': value},
      );
      return AppConfigEntry.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, List<EarningsTierConfig>> listEarningsTiers() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.earningsTiers);
      return EarningsTierConfig.listFromResponse(
        ApiEnvelope.requireData(response),
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, List<EarningsTierConfig>> saveEarningsTiers(
    List<EarningsTierConfig> tiers,
  ) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.put<dynamic>(
        AdminApiEndpoints.configEarningsTiers,
        data: EarningsTierConfig.mapFromList(tiers),
      );
      final saved = EarningsTierConfig.listFromResponse(
        ApiEnvelope.rawData(response),
      );
      if (saved.isNotEmpty) {
        return saved;
      }
      return tiers;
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
