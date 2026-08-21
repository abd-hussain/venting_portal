import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/admin_user.dart';

part 'admin_session.freezed.dart';
part 'admin_session.g.dart';

@freezed
abstract class AdminSession with _$AdminSession {
  const factory AdminSession({
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'refresh_token') required String refreshToken,
    required AdminUser user,
  }) = _AdminSession;

  factory AdminSession.fromJson(Map<String, dynamic> json) =>
      _$AdminSessionFromJson(json);
}
