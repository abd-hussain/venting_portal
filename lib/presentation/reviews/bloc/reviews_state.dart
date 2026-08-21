import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/listener_review.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'reviews_state.freezed.dart';

@freezed
abstract class ReviewsState with _$ReviewsState {
  const factory ReviewsState({
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus detailStatus,
    @Default(ProcessStatus.idle) ProcessStatus identityStatus,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<ListenerQueueItem>[]) List<ListenerQueueItem> queue,
    @Default(0) int total,
    @Default(1) int page,
    @Default(20) int pageSize,
    ListenerReviewDetail? selectedListener,
    IdentityVerification? identity,
    String? identityErrorMessage,
    String? errorMessage,
    String? detailErrorMessage,
    String? actionErrorMessage,
    String? successMessage,
  }) = _ReviewsState;
}
