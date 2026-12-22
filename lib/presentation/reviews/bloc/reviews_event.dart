import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/review_enums.dart';

part 'reviews_event.freezed.dart';

@freezed
sealed class ReviewsEvent with _$ReviewsEvent {
  const factory ReviewsEvent.started() = _Started;

  const factory ReviewsEvent.refreshRequested() = _RefreshRequested;

  const factory ReviewsEvent.pageChanged(int page) = _PageChanged;

  const factory ReviewsEvent.openListenerRequested(String listenerId) =
      _OpenListenerRequested;

  const factory ReviewsEvent.clearSelectedListener() = _ClearSelectedListener;

  const factory ReviewsEvent.approveRequested(String listenerId) =
      _ApproveRequested;

  const factory ReviewsEvent.rejectRequested({
    required String listenerId,
    required String reason,
    required List<String> stepsToRefill,
  }) = _RejectRequested;

  const factory ReviewsEvent.identityDecideRequested({
    required String verificationId,
    required IdentityDecision decision,
    String? note,
  }) = _IdentityDecideRequested;

  const factory ReviewsEvent.clearMessages() = _ClearMessages;
}
