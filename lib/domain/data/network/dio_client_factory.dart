import 'package:dio/browser.dart';
import 'package:dio/dio.dart';
import 'package:venting_portal/config/app_config.dart';
import 'package:venting_portal/domain/data/network/auth_interceptor.dart';
import 'package:venting_portal/domain/services/session_service.dart';

/// Unauthenticated Dio (login / refresh). No auth interceptor.
Dio createPlainDioClient(AppConfig config) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: const {
        Headers.contentTypeHeader: Headers.jsonContentType,
        Headers.acceptHeader: Headers.jsonContentType,
      },
    ),
  );

  // JSON + Authorization always trigger a browser CORS preflight. The API
  // handles OPTIONS; silence Dio's per-request noise on web.
  dio.httpClientAdapter = BrowserHttpClientAdapter(enableCORSWarning: false);

  return dio;
}

/// Authenticated Dio for admin APIs. Attaches Bearer token and refreshes on 401.
Dio createAuthenticatedDioClient({
  required AppConfig config,
  required SessionService sessionService,
  required AuthTokenRefresher tokenRefresher,
  required void Function() onSessionExpired,
}) {
  final dio = createPlainDioClient(config);
  dio.interceptors.add(
    AuthInterceptor(
      sessionService: sessionService,
      tokenRefresher: tokenRefresher,
      onSessionExpired: onSessionExpired,
    ),
  );
  return dio;
}
