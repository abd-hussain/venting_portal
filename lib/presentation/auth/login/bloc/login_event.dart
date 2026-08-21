import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_event.freezed.dart';

@freezed
sealed class LoginEvent with _$LoginEvent {
  const factory LoginEvent.started() = _Started;

  const factory LoginEvent.emailChanged(String value) = _EmailChanged;

  const factory LoginEvent.passwordChanged(String value) = _PasswordChanged;

  const factory LoginEvent.rememberMeChanged(bool value) = _RememberMeChanged;

  const factory LoginEvent.submitted() = _Submitted;
}
