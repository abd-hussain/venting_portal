import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/portal_user.dart';
import 'package:venting_portal/domain/entities/session_rating.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'user_detail_state.freezed.dart';

@freezed
abstract class UserDetailState with _$UserDetailState {
  const factory UserDetailState({
    @Default('') String userId,
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(ProcessStatus.idle) ProcessStatus notesStatus,
    UserDossier? dossier,
    VentorDetail? ventorDetail,
    ListenerDetail? listenerDetail,
    @Default(ProcessStatus.idle) ProcessStatus listenerRatingsStatus,
    @Default(<SessionRating>[]) List<SessionRating> listenerRatings,
    @Default(<AdminNote>[]) List<AdminNote> notes,
    String? errorMessage,
    String? actionErrorMessage,
    String? notesErrorMessage,
    String? successMessage,
  }) = _UserDetailState;
}
