import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:venting_portal/domain/data/local/app_preferences.dart';
import 'package:venting_portal/domain/data/repositories/in_memory_auth_repository.dart';
import 'package:venting_portal/domain/data/store/in_memory_portal_data_store.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/admin_session_storage_service.dart';
import 'package:venting_portal/domain/services/login_credentials_storage_service.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/auth/login/bloc/login_bloc.dart';
import 'package:venting_portal/presentation/auth/login/bloc/login_event.dart';

void main() {
  test('stores the authenticated session after login succeeds', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await AppPreferences.init();
    final sessionStorage = AdminSessionStorageService(preferences);
    final sessionService = SessionService();
    final loginBloc = LoginBloc(
      InMemoryAuthRepository(InMemoryPortalDataStore()),
      sessionService,
      sessionStorage,
      LoginCredentialsStorageService(preferences),
      PortalGaService(),
    );

    loginBloc.add(const LoginEvent.emailChanged('super@venting.app'));
    await loginBloc.stream.firstWhere(
      (state) => state.email == 'super@venting.app',
    );

    loginBloc.add(const LoginEvent.passwordChanged('Admin123!'));
    await loginBloc.stream.firstWhere((state) => state.password == 'Admin123!');

    loginBloc.add(const LoginEvent.submitted());
    await loginBloc.stream.firstWhere(
      (state) => state.status == ProcessStatus.success,
    );

    expect(sessionService.isAuthenticated, isTrue);
    expect(sessionService.user?.email, 'super@venting.app');
    expect(
      (await sessionStorage.getSession())?.user.email,
      'super@venting.app',
    );
    expect((await sessionStorage.getSession())?.accessToken, isNotEmpty);

    await loginBloc.close();
  });
}
