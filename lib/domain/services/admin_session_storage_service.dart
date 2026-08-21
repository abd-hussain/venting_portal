import 'dart:convert';

import 'package:venting_portal/domain/data/local/app_preferences.dart';
import 'package:venting_portal/domain/entities/admin_session.dart';

/// Persists admin tokens + profile for cold-start session restore.
class AdminSessionStorageService {
  AdminSessionStorageService(this._preferences);

  static const _sessionKey = 'admin_session';

  final AppPreferences _preferences;

  Future<void> saveSession(AdminSession session) async {
    await _preferences.setString(_sessionKey, jsonEncode(session.toJson()));
  }

  Future<AdminSession?> getSession() async {
    final raw = _preferences.getString(_sessionKey);
    if (raw == null) {
      return null;
    }

    try {
      final json = jsonDecode(raw);
      if (json is! Map<String, dynamic>) {
        return null;
      }
      return AdminSession.fromJson(json);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearSession() async {
    await _preferences.remove(_sessionKey);
  }
}
