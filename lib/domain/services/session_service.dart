import 'package:venting_portal/domain/entities/admin_session.dart';
import 'package:venting_portal/domain/entities/admin_user.dart';

class SessionService {
  AdminSession? _session;

  AdminSession? get session => _session;

  AdminUser? get user => _session?.user;

  bool get isAuthenticated =>
      _session != null && _session!.accessToken.isNotEmpty;

  void setSession(AdminSession session) {
    _session = session;
  }

  void clearSession() {
    _session = null;
  }

  bool hasPermission(String permission) {
    return user?.permissions.contains(permission) ?? false;
  }

  bool hasAnyPermission(Iterable<String> permissions) {
    return permissions.any(hasPermission);
  }

  bool hasAllPermissions(Iterable<String> permissions) {
    return permissions.every(hasPermission);
  }
}
