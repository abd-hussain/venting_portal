import 'package:dio/dio.dart';
import 'package:venting_portal/config/app_config.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/data/local/app_preferences.dart';
import 'package:venting_portal/domain/data/network/dio_client_factory.dart';
import 'package:venting_portal/domain/data/repositories/remote_achievements_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_analytics_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_audit_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_auth_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_catalogs_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_cms_banners_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_cms_pages_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_config_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_dashboard_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_notifications_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_payouts_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_promos_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_reports_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_reviews_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_rewards_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_sessions_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_staff_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_training_repository.dart';
import 'package:venting_portal/domain/data/repositories/remote_users_repository.dart';
import 'package:venting_portal/domain/entities/admin_session.dart';
import 'package:venting_portal/domain/repositories/achievements_repository.dart';
import 'package:venting_portal/domain/repositories/analytics_repository.dart';
import 'package:venting_portal/domain/repositories/audit_repository.dart';
import 'package:venting_portal/domain/repositories/auth_repository.dart';
import 'package:venting_portal/domain/repositories/catalogs_repository.dart';
import 'package:venting_portal/domain/repositories/cms_banners_repository.dart';
import 'package:venting_portal/domain/repositories/cms_pages_repository.dart';
import 'package:venting_portal/domain/repositories/config_repository.dart';
import 'package:venting_portal/domain/repositories/dashboard_repository.dart';
import 'package:venting_portal/domain/repositories/notifications_repository.dart';
import 'package:venting_portal/domain/repositories/payouts_repository.dart';
import 'package:venting_portal/domain/repositories/promos_repository.dart';
import 'package:venting_portal/domain/repositories/reports_repository.dart';
import 'package:venting_portal/domain/repositories/reviews_repository.dart';
import 'package:venting_portal/domain/repositories/rewards_repository.dart';
import 'package:venting_portal/domain/repositories/sessions_repository.dart';
import 'package:venting_portal/domain/repositories/staff_repository.dart';
import 'package:venting_portal/domain/repositories/training_repository.dart';
import 'package:venting_portal/domain/repositories/users_repository.dart';
import 'package:venting_portal/domain/services/admin_session_storage_service.dart';
import 'package:venting_portal/domain/services/login_credentials_storage_service.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/achievements/bloc/achievements_bloc.dart';
import 'package:venting_portal/presentation/analytics/bloc/analytics_bloc.dart';
import 'package:venting_portal/presentation/audit/bloc/audit_bloc.dart';
import 'package:venting_portal/presentation/auth/login/bloc/login_bloc.dart';
import 'package:venting_portal/presentation/catalogs/bloc/catalogs_bloc.dart';
import 'package:venting_portal/presentation/cms/banners/bloc/cms_banners_bloc.dart';
import 'package:venting_portal/presentation/cms/pages/bloc/cms_pages_bloc.dart';
import 'package:venting_portal/presentation/config/bloc/config_bloc.dart';
import 'package:venting_portal/presentation/dashboard/bloc/dashboard_bloc.dart';
import 'package:venting_portal/presentation/notifications/bloc/notifications_bloc.dart';
import 'package:venting_portal/presentation/payouts/bloc/payouts_bloc.dart';
import 'package:venting_portal/presentation/promos/bloc/promos_bloc.dart';
import 'package:venting_portal/presentation/reports/bloc/reports_bloc.dart';
import 'package:venting_portal/presentation/reviews/bloc/reviews_bloc.dart';
import 'package:venting_portal/presentation/rewards/bloc/rewards_bloc.dart';
import 'package:venting_portal/presentation/sessions/bloc/sessions_bloc.dart';
import 'package:venting_portal/presentation/staff/bloc/staff_bloc.dart';
import 'package:venting_portal/presentation/training/bloc/training_bloc.dart';
import 'package:venting_portal/presentation/users/bloc/user_detail_bloc.dart';
import 'package:venting_portal/presentation/users/bloc/users_bloc.dart';

Future<void> configureDependencies(AppConfig config) async {
  if (diContainer.isRegistered<AppConfig>()) {
    await diContainer.reset();
  }

  final appPreferences = await AppPreferences.init();
  final sessionService = SessionService();
  final sessionStorage = AdminSessionStorageService(appPreferences);
  final plainDio = createPlainDioClient(config);

  late final AuthRepository authRepository;

  Future<AdminSession?> refreshTokens() async {
    final refreshToken = sessionService.session?.refreshToken;
    if (refreshToken == null || refreshToken.isEmpty) {
      return null;
    }

    final result = await authRepository
        .refresh(refreshToken: refreshToken)
        .run();
    final session = result.fold<AdminSession?>((_) => null, (value) => value);
    if (session == null) {
      return null;
    }

    sessionService.setSession(session);
    await sessionStorage.saveSession(session);
    return session;
  }

  Future<void> clearLocalSession() async {
    sessionService.clearSession();
    await sessionStorage.clearSession();
  }

  final authenticatedDio = createAuthenticatedDioClient(
    config: config,
    sessionService: sessionService,
    tokenRefresher: refreshTokens,
    onSessionExpired: clearLocalSession,
  );

  authRepository = RemoteAuthRepository(
    plainDio: plainDio,
    authenticatedDio: authenticatedDio,
  );

  diContainer
    ..registerSingleton<AppConfig>(config)
    ..registerSingleton<AppPreferences>(appPreferences)
    ..registerSingleton<SessionService>(sessionService)
    ..registerSingleton<AdminSessionStorageService>(sessionStorage)
    ..registerSingleton<LoginCredentialsStorageService>(
      LoginCredentialsStorageService(appPreferences),
    )
    ..registerSingleton<Dio>(authenticatedDio, instanceName: 'authenticated')
    ..registerSingleton<Dio>(plainDio, instanceName: 'plain')
    ..registerSingleton<AuthRepository>(authRepository)
    ..registerLazySingleton<StaffRepository>(
      () => RemoteStaffRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<ReportsRepository>(
      () => RemoteReportsRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<CatalogsRepository>(
      () => RemoteCatalogsRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<RewardsRepository>(
      () => RemoteRewardsRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<PromosRepository>(
      () => RemotePromosRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<TrainingRepository>(
      () => RemoteTrainingRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<AchievementsRepository>(
      () => RemoteAchievementsRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<CmsPagesRepository>(
      () => RemoteCmsPagesRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<CmsBannersRepository>(
      () => RemoteCmsBannersRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<PayoutsRepository>(
      () => RemotePayoutsRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<SessionsRepository>(
      () => RemoteSessionsRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<UsersRepository>(
      () => RemoteUsersRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<ReviewsRepository>(
      () => RemoteReviewsRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<DashboardRepository>(
      () => RemoteDashboardRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<AnalyticsRepository>(
      () => RemoteAnalyticsRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<PortalGaService>(PortalGaService.new)
    ..registerLazySingleton<AuditRepository>(
      () => RemoteAuditRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<ConfigRepository>(
      () => RemoteConfigRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerLazySingleton<NotificationsRepository>(
      () => RemoteNotificationsRepository(
        diContainer<Dio>(instanceName: 'authenticated'),
      ),
    )
    ..registerFactory(
      () => LoginBloc(
        diContainer<AuthRepository>(),
        diContainer<SessionService>(),
        diContainer<AdminSessionStorageService>(),
        diContainer<LoginCredentialsStorageService>(),
        diContainer<PortalGaService>(),
      ),
    )
    ..registerFactory(() => StaffBloc(diContainer<StaffRepository>()))
    ..registerFactory(() => ReportsBloc(diContainer<ReportsRepository>()))
    ..registerFactory(() => CatalogsBloc(diContainer<CatalogsRepository>()))
    ..registerFactory(() => RewardsBloc(diContainer<RewardsRepository>()))
    ..registerFactory(() => PromosBloc(diContainer<PromosRepository>()))
    ..registerFactory(() => TrainingBloc(diContainer<TrainingRepository>()))
    ..registerFactory(
      () => AchievementsBloc(diContainer<AchievementsRepository>()),
    )
    ..registerFactory(() => CmsPagesBloc(diContainer<CmsPagesRepository>()))
    ..registerFactory(() => CmsBannersBloc(diContainer<CmsBannersRepository>()))
    ..registerFactory(() => PayoutsBloc(diContainer<PayoutsRepository>()))
    ..registerFactory(
      () => SessionsBloc(
        diContainer<SessionsRepository>(),
        diContainer<UsersRepository>(),
      ),
    )
    ..registerFactory(() => UsersBloc(diContainer<UsersRepository>()))
    ..registerFactory(() => UserDetailBloc(diContainer<UsersRepository>()))
    ..registerFactory(() => ReviewsBloc(diContainer<ReviewsRepository>()))
    ..registerFactory(() => DashboardBloc(diContainer<DashboardRepository>()))
    ..registerFactory(() => AnalyticsBloc(diContainer<AnalyticsRepository>()))
    ..registerFactory(() => AuditBloc(diContainer<AuditRepository>()))
    ..registerFactory(() => ConfigBloc(diContainer<ConfigRepository>()))
    ..registerFactory(
      () => NotificationsBloc(diContainer<NotificationsRepository>()),
    );

  await _restoreSession(
    authRepository: authRepository,
    sessionService: sessionService,
    sessionStorage: sessionStorage,
  );
}

Future<void> _restoreSession({
  required AuthRepository authRepository,
  required SessionService sessionService,
  required AdminSessionStorageService sessionStorage,
}) async {
  final stored = await sessionStorage.getSession();
  if (stored == null) {
    return;
  }

  sessionService.setSession(stored);

  final meResult = await authRepository.me().run();
  final restored = meResult.fold<AdminSession?>(
    (_) => null,
    (user) => stored.copyWith(user: user),
  );

  final AdminSession? session;
  if (restored != null) {
    session = restored;
  } else {
    final refreshResult = await authRepository
        .refresh(refreshToken: stored.refreshToken)
        .run();
    session = refreshResult.fold<AdminSession?>((_) => null, (value) => value);
  }

  if (session == null) {
    sessionService.clearSession();
    await sessionStorage.clearSession();
    return;
  }

  sessionService.setSession(session);
  await sessionStorage.saveSession(session);
  await diContainer<PortalGaService>().ensureInitialized();
}
