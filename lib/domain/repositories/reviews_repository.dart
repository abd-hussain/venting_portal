import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/listener_review.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/enums/review_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class ReviewsRepository {
  TaskEither<PortalApiException, PaginatedResult<ListenerQueueItem>> listQueue({
    int page = 1,
    int pageSize = 20,
  });

  TaskEither<PortalApiException, ListenerReviewDetail> getListener(
    String listenerId,
  );

  TaskEither<PortalApiException, IdentityVerification> getIdentity(
    String listenerId,
  );

  /// Bytes of a private ID photo, from its `/v1/...` path.
  TaskEither<PortalApiException, Uint8List> getIdentityImage(String path);

  TaskEither<PortalApiException, ListenerReviewActionResult> approve(
    String listenerId,
  );

  TaskEither<PortalApiException, ListenerReviewActionResult> reject({
    required String listenerId,
    required String reason,
    required List<String> stepsToRefill,
  });

  TaskEither<PortalApiException, IdentityVerification> decideIdentity({
    required String verificationId,
    required IdentityDecision decision,
    String? note,
  });
}
