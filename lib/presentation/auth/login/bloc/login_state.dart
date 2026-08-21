import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'login_state.freezed.dart';

@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default('') String email,
    @Default('') String password,
    @Default(false) bool rememberMe,
    @Default(false) bool credentialsHydrated,
    @Default(ProcessStatus.idle) ProcessStatus status,
    String? errorMessage,
  }) = _LoginState;
}
