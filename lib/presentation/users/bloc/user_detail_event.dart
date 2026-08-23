import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_detail_event.freezed.dart';

@freezed
sealed class UserDetailEvent with _$UserDetailEvent {
  const factory UserDetailEvent.started(String userId) = _Started;

  const factory UserDetailEvent.refreshRequested() = _RefreshRequested;

  const factory UserDetailEvent.suspendRequested({
    required String reason,
    DateTime? suspendedUntil,
  }) = _SuspendRequested;

  const factory UserDetailEvent.unsuspendRequested({required String reason}) =
      _UnsuspendRequested;

  const factory UserDetailEvent.banRequested({required String reason}) =
      _BanRequested;

  const factory UserDetailEvent.forceLogoutRequested({required String reason}) =
      _ForceLogoutRequested;

  const factory UserDetailEvent.updateRequested({
    String? email,
    bool? isActive,
    bool? registrationComplete,
  }) = _UpdateRequested;

  const factory UserDetailEvent.addNoteRequested(String body) =
      _AddNoteRequested;

  const factory UserDetailEvent.updateNoteRequested({
    required String noteId,
    required String body,
  }) = _UpdateNoteRequested;

  const factory UserDetailEvent.updateListenerMetricsRequested({
    required double ratePerMinute,
    required double rating,
    required int ratingCount,
  }) = _UpdateListenerMetricsRequested;

  const factory UserDetailEvent.updateSessionRatingRequested({
    required String ratingId,
    required int stars,
    String? review,
    @Default(false) bool clearReview,
  }) = _UpdateSessionRatingRequested;

  const factory UserDetailEvent.clearMessages() = _ClearMessages;
}
