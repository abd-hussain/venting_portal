import 'package:venting_portal/domain/data/local/app_preferences.dart';

class SavedLoginCredentials {
  const SavedLoginCredentials({
    required this.email,
    required this.password,
    required this.rememberMe,
  });

  final String email;
  final String password;
  final bool rememberMe;
}

/// Persists optional login email/password when "Remember me" is enabled.
class LoginCredentialsStorageService {
  LoginCredentialsStorageService(this._preferences);

  static const _rememberKey = 'login_remember_me';
  static const _emailKey = 'login_remembered_email';
  static const _passwordKey = 'login_remembered_password';

  final AppPreferences _preferences;

  SavedLoginCredentials load() {
    final rememberMe = _preferences.getBool(_rememberKey) ?? false;
    if (!rememberMe) {
      return const SavedLoginCredentials(
        email: '',
        password: '',
        rememberMe: false,
      );
    }
    return SavedLoginCredentials(
      email: _preferences.getString(_emailKey) ?? '',
      password: _preferences.getString(_passwordKey) ?? '',
      rememberMe: true,
    );
  }

  Future<void> save({
    required bool rememberMe,
    required String email,
    required String password,
  }) async {
    if (!rememberMe) {
      await clear();
      return;
    }
    await _preferences.setBool(_rememberKey, true);
    await _preferences.setString(_emailKey, email.trim());
    await _preferences.setString(_passwordKey, password);
  }

  Future<void> clear() async {
    await _preferences.setBool(_rememberKey, false);
    await _preferences.remove(_emailKey);
    await _preferences.remove(_passwordKey);
  }
}
