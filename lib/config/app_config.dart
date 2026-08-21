import 'package:venting_portal/config/portal_env.dart';

abstract interface class AppConfig {
  /// Admin API base URL (includes `/v1` prefix host root).
  String get baseUrl;

  PortalEnv get env;
}
