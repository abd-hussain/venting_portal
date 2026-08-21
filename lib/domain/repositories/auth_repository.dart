import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/admin_session.dart';
import 'package:venting_portal/domain/entities/admin_user.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class AuthRepository {
  TaskEither<PortalApiException, AdminSession> login({
    required String email,
    required String password,
  });

  TaskEither<PortalApiException, AdminSession> refresh({
    required String refreshToken,
  });

  TaskEither<PortalApiException, AdminUser> me();

  TaskEither<PortalApiException, Unit> logout({String? refreshToken});

  TaskEither<PortalApiException, Unit> changePassword({
    required String currentPassword,
    required String newPassword,
  });
}
