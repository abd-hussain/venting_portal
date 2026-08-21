import 'package:dio/dio.dart';
import 'package:venting_portal/domain/entities/admin_session.dart';
import 'package:venting_portal/domain/services/session_service.dart';

typedef AuthTokenRefresher = Future<AdminSession?> Function();

/// Attaches `Authorization: Bearer` and retries once after a silent refresh.
class AuthInterceptor extends QueuedInterceptorsWrapper {
  AuthInterceptor({
    required SessionService sessionService,
    required AuthTokenRefresher tokenRefresher,
    required void Function() onSessionExpired,
  }) : _sessionService = sessionService,
       _tokenRefresher = tokenRefresher,
       _onSessionExpired = onSessionExpired;

  final SessionService _sessionService;
  final AuthTokenRefresher _tokenRefresher;
  final void Function() _onSessionExpired;

  static const _retryExtraKey = 'auth_retried';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _sessionService.session?.accessToken;
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final alreadyRetried = err.requestOptions.extra[_retryExtraKey] == true;
    final path = err.requestOptions.path;

    final isAuthEndpoint =
        path.contains('/admin/auth/login') ||
        path.contains('/admin/auth/refresh');

    if (statusCode != 401 || alreadyRetried || isAuthEndpoint) {
      handler.next(err);
      return;
    }

    final refreshed = await _tokenRefresher();
    if (refreshed == null) {
      _onSessionExpired();
      handler.next(err);
      return;
    }

    final request = err.requestOptions;
    request.headers['Authorization'] = 'Bearer ${refreshed.accessToken}';
    request.extra[_retryExtraKey] = true;

    try {
      final response = await Dio(
        BaseOptions(
          baseUrl: request.baseUrl,
          connectTimeout: request.connectTimeout,
          receiveTimeout: request.receiveTimeout,
        ),
      ).fetch(request);
      handler.resolve(response);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }
}
