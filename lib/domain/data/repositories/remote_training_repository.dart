import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/listener_training.dart';
import 'package:venting_portal/domain/entities/training_module.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/training_repository.dart';

class RemoteTrainingRepository implements TrainingRepository {
  RemoteTrainingRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, List<TrainingModule>> listModules() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.trainingModules,
      );
      return ApiEnvelope.requireDataList(
        response,
      ).map(TrainingModule.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, List<TrainingModule>> upsertModule({
    required String id,
    required String titleKey,
    required String contentUrl,
    required int sortOrder,
    required bool isActive,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.put<dynamic>(
        AdminApiEndpoints.trainingModules,
        data: {
          'id': id.trim(),
          'title_key': titleKey.trim(),
          'content_url': contentUrl.trim(),
          'sort_order': sortOrder,
          'is_active': isActive,
        },
      );
      return ApiEnvelope.requireDataList(
        response,
      ).map(TrainingModule.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, ListenerTraining> getListenerTraining(
    String listenerId,
  ) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.listenerTraining(listenerId.trim()),
      );
      return ListenerTraining.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, ListenerTraining> forceComplete({
    required String listenerId,
    required String moduleId,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.listenerTrainingComplete(
          listenerId.trim(),
          moduleId.trim(),
        ),
      );
      return ListenerTraining.fromJson(ApiEnvelope.requireData(response));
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
