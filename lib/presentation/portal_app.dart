import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/config/app_config.dart';
import 'package:venting_portal/di/di_initializer.dart';
import 'package:venting_portal/theme/app_theme.dart';
import 'package:venting_portal/utils/custom_bloc_observer.dart';
import 'package:venting_portal/utils/router_config.dart';

Future<void> bootstrap(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = CustomBlocObserver();
  await configureDependencies(config);
  runApp(PortalApp(config: config));
}

class PortalApp extends StatefulWidget {
  const PortalApp({required this.config, super.key});

  final AppConfig config;

  @override
  State<PortalApp> createState() => _PortalAppState();
}

class _PortalAppState extends State<PortalApp> {
  late final _router = createRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Venting Admin Portal',
      theme: AppTheme.light(),
      locale: const Locale('en'),
      supportedLocales: const [Locale('en')],
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
