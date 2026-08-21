import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/admin_notification.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/enums/notification_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/notifications_repository.dart';

class RemoteNotificationsRepository implements NotificationsRepository {
  RemoteNotificationsRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, PaginatedResult<AdminNotification>>
  listNotifications({int page = 1, int pageSize = 20}) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.notifications,
        queryParameters: {'page': page, 'page_size': pageSize},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        AdminNotification.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, BroadcastResult> broadcast({
    required String title,
    required String body,
    required BroadcastAudience audience,
    List<String>? userIds,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.notificationsBroadcast,
        data: {
          'title': title,
          'body': body,
          'audience': audience.apiValue,
          'user_ids': audience == BroadcastAudience.userIds ? userIds : null,
        },
      );
      return BroadcastResult.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, AdminNotification> sendToUser({
    required String userId,
    required String title,
    required String body,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.notificationToUser(userId),
        data: {'title': title, 'body': body},
      );
      return AdminNotification.fromJson(ApiEnvelope.requireData(response));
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
