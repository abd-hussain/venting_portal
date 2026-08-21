import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/repositories/auth_repository.dart';
import 'package:venting_portal/domain/services/admin_session_storage_service.dart';
import 'package:venting_portal/domain/services/login_credentials_storage_service.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/auth/login/bloc/login_event.dart';
import 'package:venting_portal/presentation/auth/login/bloc/login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc(
    this._authRepository,
    this._sessionService,
    this._sessionStorage,
    this._credentialsStorage,
  ) : super(const LoginState()) {
    on<LoginEvent>((event, emit) async {
      await event.map(
        started: (_) async => _hydrateCredentials(emit),
        emailChanged: (value) async => emit(state.copyWith(email: value.value)),
        passwordChanged: (value) async =>
            emit(state.copyWith(password: value.value)),
        rememberMeChanged: (value) async =>
            emit(state.copyWith(rememberMe: value.value)),
        submitted: (_) async => _onSubmitted(emit),
      );
    });
  }

  final AuthRepository _authRepository;
  final SessionService _sessionService;
  final AdminSessionStorageService _sessionStorage;
  final LoginCredentialsStorageService _credentialsStorage;

  Future<void> _hydrateCredentials(Emitter<LoginState> emit) async {
    final saved = _credentialsStorage.load();
    emit(
      state.copyWith(
        email: saved.email,
        password: saved.password,
        rememberMe: saved.rememberMe,
        credentialsHydrated: true,
      ),
    );
  }

  Future<void> _onSubmitted(Emitter<LoginState> emit) async {
    emit(state.copyWith(status: ProcessStatus.loading, errorMessage: null));

    final result = await _authRepository
        .login(email: state.email, password: state.password)
        .run();

    await result.fold(
      (error) async {
        emit(
          state.copyWith(
            status: ProcessStatus.error,
            errorMessage: error.message,
          ),
        );
      },
      (session) async {
        await _credentialsStorage.save(
          rememberMe: state.rememberMe,
          email: state.email,
          password: state.password,
        );
        _sessionService.setSession(session);
        await _sessionStorage.saveSession(session);
        final ga = diContainer<PortalGaService>();
        await ga.ensureInitialized();
        ga.syncCurrentUser();
        ga.logAdminLogin(roles: session.user.roles);
        emit(state.copyWith(status: ProcessStatus.success));
      },
    );
  }
}
