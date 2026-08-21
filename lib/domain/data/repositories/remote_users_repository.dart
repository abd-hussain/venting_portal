import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/portal_user.dart';
import 'package:venting_portal/domain/enums/user_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/users_repository.dart';

class RemoteUsersRepository implements UsersRepository {
  RemoteUsersRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, PaginatedResult<PortalUser>> listUsers({
    PortalUserRole? role,
    bool? isActive,
    String? query,
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.users,
        queryParameters: {
          'role': ?role?.apiValue,
          'is_active': ?isActive,
          if (query != null && query.trim().isNotEmpty) 'q': query.trim(),
          'page': page,
          'page_size': pageSize,
        },
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        PortalUser.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, UserDossier> getUser(String userId) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.userById(userId),
      );
      return UserDossier.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PortalUser> updateUser({
    required String userId,
    String? email,
    bool? isActive,
    bool? registrationComplete,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.patch<dynamic>(
        AdminApiEndpoints.userById(userId),
        data: {
          'email': ?email,
          'is_active': ?isActive,
          'registration_complete': ?registrationComplete,
        },
      );
      return PortalUser.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, UserActionResult> suspendUser({
    required String userId,
    required String reason,
    DateTime? suspendedUntil,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.userSuspend(userId),
        data: {
          'reason': reason,
          'suspended_until': ?suspendedUntil?.toUtc().toIso8601String(),
        },
      );
      return UserActionResult.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, UserActionResult> unsuspendUser({
    required String userId,
    required String reason,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.userUnsuspend(userId),
        data: {'reason': reason},
      );
      return UserActionResult.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, UserActionResult> banUser({
    required String userId,
    required String reason,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.userBan(userId),
        data: {'reason': reason},
      );
      return UserActionResult.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, UserActionResult> forceLogout({
    required String userId,
    required String reason,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.userForceLogout(userId),
        data: {'reason': reason},
      );
      return UserActionResult.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<VentorSummary>> listVentors({
    String? query,
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.ventors,
        queryParameters: {
          if (query != null && query.trim().isNotEmpty) 'q': query.trim(),
          'page': page,
          'page_size': pageSize,
        },
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        VentorSummary.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, VentorDetail> getVentor(String ventorId) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.ventorById(ventorId),
      );
      return VentorDetail.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<ListenerSummary>>
  listListeners({
    ListenerProfileStatus? profileStatus,
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.listeners,
        queryParameters: {
          if (profileStatus != null) 'profile_status': profileStatus.apiValue,
          'page': page,
          'page_size': pageSize,
        },
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        ListenerSummary.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<AdminNote>> listNotes({
    required String entityType,
    required String entityId,
    int page = 1,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.notes,
        queryParameters: {
          'entity_type': entityType,
          'entity_id': entityId,
          'page': page,
        },
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        AdminNote.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, AdminNote> createNote({
    required String entityType,
    required String entityId,
    required String body,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.notes,
        data: {'entity_type': entityType, 'entity_id': entityId, 'body': body},
      );
      return AdminNote.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, AdminNote> updateNote({
    required String noteId,
    required String body,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.patch<dynamic>(
        AdminApiEndpoints.noteById(noteId),
        data: {'body': body},
      );
      return AdminNote.fromJson(ApiEnvelope.requireData(response));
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
