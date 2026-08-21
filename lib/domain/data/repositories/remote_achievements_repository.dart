import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/achievement.dart';
import 'package:venting_portal/domain/entities/ventor_achievement.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/achievements_repository.dart';

class RemoteAchievementsRepository implements AchievementsRepository {
  RemoteAchievementsRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, List<Achievement>> list() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.achievements);
      return ApiEnvelope.requireDataList(
        response,
      ).map(Achievement.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, List<Achievement>> upsert({
    required String id,
    required String titleKey,
    required String subtitleKey,
    required String descriptionKey,
    required int sortOrder,
    required bool isActive,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.put<dynamic>(
        AdminApiEndpoints.achievements,
        data: {
          'id': id.trim(),
          'title_key': titleKey.trim(),
          'subtitle_key': subtitleKey.trim(),
          'description_key': descriptionKey.trim(),
          'sort_order': sortOrder,
          'is_active': isActive,
        },
      );
      return ApiEnvelope.requireDataList(
        response,
      ).map(Achievement.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, VentorAchievement> grant({
    required String ventorId,
    required String achievementId,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.ventorAchievement(
          ventorId.trim(),
          achievementId.trim(),
        ),
      );
      return VentorAchievement.fromJson(ApiEnvelope.requireData(response));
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
