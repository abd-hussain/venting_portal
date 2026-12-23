import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/listener_review.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/enums/review_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/reviews_repository.dart';

class RemoteReviewsRepository implements ReviewsRepository {
  RemoteReviewsRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, PaginatedResult<ListenerQueueItem>> listQueue({
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.listenersQueue,
        queryParameters: {'page': page, 'page_size': pageSize},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        ListenerQueueItem.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, ListenerReviewDetail> getListener(
    String listenerId,
  ) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.listenerById(listenerId),
      );
      return ListenerReviewDetail.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, IdentityVerification> getIdentity(
    String listenerId,
  ) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.listenerIdentity(listenerId),
      );
      return IdentityVerification.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, Uint8List> getIdentityImage(String path) {
    return TaskEither.tryCatch(() async {
      // The admin token must never leave our own API.
      if (!path.startsWith('/v1/')) {
        throw const PortalApiException(
          message: 'Unsupported photo address.',
          code: 'invalid_image_path',
        );
      }
      final response = await _dio.get<List<int>>(
        path,
        options: Options(
          responseType: ResponseType.bytes,
          headers: {Headers.acceptHeader: 'image/*'},
        ),
      );
      return Uint8List.fromList(response.data ?? const []);
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, ListenerReviewActionResult> approve(
    String listenerId,
  ) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.listenerApprove(listenerId),
      );
      return ListenerReviewActionResult.fromJson(
        ApiEnvelope.requireData(response),
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, ListenerReviewActionResult> reject({
    required String listenerId,
    required String reason,
    required List<String> stepsToRefill,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.listenerReject(listenerId),
        data: {'reason': reason, 'steps_to_refill': stepsToRefill},
      );
      return ListenerReviewActionResult.fromJson(
        ApiEnvelope.requireData(response),
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, IdentityVerification> decideIdentity({
    required String verificationId,
    required IdentityDecision decision,
    String? note,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.identityDecide(verificationId),
        data: {
          'decision': decision.apiValue,
          'note': note?.trim().isEmpty == true ? null : note?.trim(),
        },
      );
      return IdentityVerification.fromJson(ApiEnvelope.requireData(response));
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
