import 'package:venting_portal/config/app_config.dart';
import 'package:venting_portal/config/portal_env.dart';

class DevConfig implements AppConfig {
  const DevConfig();

  @override
  String get baseUrl => const String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://venting-3a5ebaed4621.herokuapp.com',
  );

  @override
  PortalEnv get env => PortalEnv.dev;
}
