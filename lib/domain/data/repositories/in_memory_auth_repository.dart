import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/store/in_memory_portal_data_store.dart';
import 'package:venting_portal/domain/entities/admin_session.dart';
import 'package:venting_portal/domain/entities/admin_user.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/auth_repository.dart';

/// Local stub for unit tests. Production uses [RemoteAuthRepository].
class InMemoryAuthRepository implements AuthRepository {
  InMemoryAuthRepository(this._dataStore);

  final InMemoryPortalDataStore _dataStore;

  @override
  TaskEither<PortalApiException, AdminSession> login({
    required String email,
    required String password,
  }) {
    return TaskEither.tryCatch(
      () async {
        final trimmedEmail = email.trim();
        final trimmedPassword = password.trim();

        if (trimmedEmail.isEmpty || trimmedPassword.isEmpty) {
          throw const PortalApiException(
            message: 'Email and password are required.',
            code: 'validation_error',
          );
        }

        final user = _dataStore.findUserByEmail(trimmedEmail);
        if (user == null ||
            !_dataStore.verifyPassword(
              email: trimmedEmail,
              password: trimmedPassword,
            )) {
          throw const PortalApiException(
            message: 'Invalid credentials',
            code: 'invalid_credentials',
            statusCode: 401,
          );
        }

        if (!user.isActive) {
          throw const PortalApiException(
            message: 'Invalid credentials',
            code: 'account_inactive',
            statusCode: 401,
          );
        }

        return AdminSession(
          accessToken: 'dev-token',
          refreshToken: 'dev-refresh-token',
          user: user,
        );
      },
      (error, _) => error is PortalApiException
          ? error
          : PortalApiException(message: error.toString()),
    );
  }

  @override
  TaskEither<PortalApiException, AdminSession> refresh({
    required String refreshToken,
  }) {
    return TaskEither.tryCatch(
      () async {
        if (refreshToken.isEmpty) {
          throw const PortalApiException(
            message: 'Unauthorized',
            code: 'unauthorized',
            statusCode: 401,
          );
        }
        final user = _dataStore.users.firstWhere(
          (u) => u.isActive,
          orElse: () => throw const PortalApiException(
            message: 'Unauthorized',
            code: 'unauthorized',
            statusCode: 401,
          ),
        );
        return AdminSession(
          accessToken: 'dev-token-refreshed',
          refreshToken: 'dev-refresh-token-refreshed',
          user: user,
        );
      },
      (error, _) => error is PortalApiException
          ? error
          : PortalApiException(message: error.toString()),
    );
  }

  @override
  TaskEither<PortalApiException, AdminUser> me() {
    return TaskEither.tryCatch(
      () async {
        final user = _dataStore.users.firstWhere(
          (u) => u.isActive,
          orElse: () => throw const PortalApiException(
            message: 'Unauthorized',
            code: 'unauthorized',
            statusCode: 401,
          ),
        );
        return user;
      },
      (error, _) => error is PortalApiException
          ? error
          : PortalApiException(message: error.toString()),
    );
  }

  @override
  TaskEither<PortalApiException, Unit> logout({String? refreshToken}) {
    return TaskEither.tryCatch(() async {
      return unit;
    }, (error, _) => PortalApiException(message: error.toString()));
  }

  @override
  TaskEither<PortalApiException, Unit> changePassword({
    required String currentPassword,
    required String newPassword,
  }) {
    return TaskEither.tryCatch(
      () async {
        if (currentPassword.isEmpty || newPassword.isEmpty) {
          throw const PortalApiException(
            message: 'Current and new password are required.',
            code: 'validation_error',
          );
        }
        if (newPassword.length < 8 ||
            !newPassword.contains(RegExp(r'[A-Z]')) ||
            !newPassword.contains(RegExp(r'[0-9]'))) {
          throw const PortalApiException(
            message:
                'Password must be at least 8 characters and include 1 uppercase letter and 1 number.',
            code: 'validation_error',
          );
        }

        AdminUser? matched;
        for (final user in _dataStore.users) {
          if (user.isActive &&
              _dataStore.verifyPassword(
                email: user.email,
                password: currentPassword,
              )) {
            matched = user;
            break;
          }
        }
        if (matched == null) {
          throw const PortalApiException(
            message: 'Current password is incorrect.',
            code: 'invalid_credentials',
            statusCode: 401,
          );
        }

        _dataStore.setPassword(email: matched.email, password: newPassword);
        return unit;
      },
      (error, _) => error is PortalApiException
          ? error
          : PortalApiException(message: error.toString()),
    );
  }
}
