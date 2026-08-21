import 'package:venting_portal/domain/data/auth/password_verifier.dart';
import 'package:venting_portal/domain/entities/admin_user.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

/// Shared in-memory data for local tests (mirrors backend seed admins).
class InMemoryPortalDataStore {
  InMemoryPortalDataStore() {
    _seedUsers();
    _seedCredentials();
  }

  final List<AdminUser> users = [];
  final Map<String, String> passwordHashesByEmail = {};

  void _seedUsers() {
    users.addAll([
      const AdminUser(
        id: 'admin-super',
        email: 'super@venting.app',
        fullName: 'Sara Super',
        roles: ['super_admin'],
        permissions: AdminPermissions.all,
      ),
      const AdminUser(
        id: 'admin-ops',
        email: 'ops@venting.app',
        fullName: 'Omar Ops',
        roles: ['ops'],
        permissions: AdminPermissions.ops,
      ),
      const AdminUser(
        id: 'admin-analyst',
        email: 'analyst@venting.app',
        fullName: 'Ana Analyst',
        roles: ['analyst'],
        permissions: AdminPermissions.analyst,
        status: 'invited',
      ),
    ]);
  }

  void _seedCredentials() {
    const password = 'Admin123!';
    for (final user in users) {
      setPassword(email: user.email, password: password);
    }
  }

  void setPassword({required String email, required String password}) {
    passwordHashesByEmail[_normalizeEmail(email)] = PasswordVerifier.hash(
      password,
    );
  }

  AdminUser? findUserByEmail(String email) {
    final normalizedEmail = _normalizeEmail(email);
    for (final user in users) {
      if (_normalizeEmail(user.email) == normalizedEmail) {
        return user;
      }
    }
    return null;
  }

  bool verifyPassword({required String email, required String password}) {
    final hash = passwordHashesByEmail[_normalizeEmail(email)];
    if (hash == null) {
      return false;
    }
    return PasswordVerifier.verify(password: password, passwordHash: hash);
  }

  PortalApiException validationError(String message) {
    return PortalApiException(message: message, code: 'validation_error');
  }

  static String _normalizeEmail(String email) => email.trim().toLowerCase();
}
