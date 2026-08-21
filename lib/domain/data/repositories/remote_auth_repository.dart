import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/admin_session.dart';
import 'package:venting_portal/domain/entities/admin_user.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/auth_repository.dart';

/// Real admin auth against `/v1/admin/auth/*` (A1–A4).
class RemoteAuthRepository implements AuthRepository {
  RemoteAuthRepository({required Dio plainDio, required Dio authenticatedDio})
    : _plainDio = plainDio,
      _authenticatedDio = authenticatedDio;

  final Dio _plainDio;
  final Dio _authenticatedDio;

  @override
  TaskEither<PortalApiException, AdminSession> login({
    required String email,
    required String password,
  }) {
    return TaskEither.tryCatch(() async {
      final trimmedEmail = email.trim();
      final trimmedPassword = password.trim();

      if (trimmedEmail.isEmpty || trimmedPassword.isEmpty) {
        throw const PortalApiException(
          message: 'Email and password are required.',
          code: 'validation_error',
        );
      }

      final response = await _plainDio.post<dynamic>(
        AdminApiEndpoints.login,
        data: {
          'email': trimmedEmail.toLowerCase(),
          'password': trimmedPassword,
        },
      );

      return _sessionFromLoginData(ApiEnvelope.requireData(response));
    }, (error, _) => _mapError(error));
  }

  @override
  TaskEither<PortalApiException, AdminSession> refresh({
    required String refreshToken,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _plainDio.post<dynamic>(
        AdminApiEndpoints.refresh,
        data: {'refresh_token': refreshToken},
      );
      return _sessionFromLoginData(ApiEnvelope.requireData(response));
    }, (error, _) => _mapError(error));
  }

  @override
  TaskEither<PortalApiException, AdminUser> me() {
    return TaskEither.tryCatch(() async {
      final response = await _authenticatedDio.get<dynamic>(
        AdminApiEndpoints.me,
      );
      return AdminUser.fromJson(ApiEnvelope.requireData(response));
    }, (error, _) => _mapError(error));
  }

  @override
  TaskEither<PortalApiException, Unit> logout({String? refreshToken}) {
    return TaskEither.tryCatch(() async {
      await _authenticatedDio.post<dynamic>(
        AdminApiEndpoints.logout,
        data: {
          if (refreshToken != null && refreshToken.isNotEmpty)
            'refresh_token': refreshToken,
        },
      );
      return unit;
    }, (error, _) => _mapError(error));
  }

  @override
  TaskEither<PortalApiException, Unit> changePassword({
    required String currentPassword,
    required String newPassword,
  }) {
    return TaskEither.tryCatch(() async {
      await _authenticatedDio.post<dynamic>(
        AdminApiEndpoints.changePassword,
        data: {
          'current_password': currentPassword,
          'new_password': newPassword,
        },
      );
      return unit;
    }, (error, _) => _mapError(error));
  }

  AdminSession _sessionFromLoginData(Map<String, dynamic> data) {
    final accessToken = data['access_token']?.toString();
    final refreshToken = data['refresh_token']?.toString();
    final adminRaw = data['admin'];

    if (accessToken == null ||
        accessToken.isEmpty ||
        refreshToken == null ||
        refreshToken.isEmpty ||
        adminRaw is! Map) {
      throw const PortalApiException(
        message: 'Unexpected login response from server.',
        code: 'invalid_response',
      );
    }

    return AdminSession(
      accessToken: accessToken,
      refreshToken: refreshToken,
      user: AdminUser.fromJson(Map<String, dynamic>.from(adminRaw)),
    );
  }

  PortalApiException _mapError(Object error) {
    if (error is PortalApiException) {
      return error;
    }
    if (error is DioException) {
      return ApiEnvelope.fromDio(error);
    }
    return PortalApiException(message: error.toString());
  }
}
