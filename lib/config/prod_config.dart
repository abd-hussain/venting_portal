import 'package:venting_portal/config/app_config.dart';
import 'package:venting_portal/config/portal_env.dart';

class ProdConfig implements AppConfig {
  const ProdConfig();

  @override
  String get baseUrl => const String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://venting-3a5ebaed4621.herokuapp.com',
  );

  @override
  PortalEnv get env => PortalEnv.prod;
}
