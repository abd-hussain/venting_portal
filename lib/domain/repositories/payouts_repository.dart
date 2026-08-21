import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/listener_wallet.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/payout.dart';
import 'package:venting_portal/domain/enums/payout_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class PayoutsRepository {
  TaskEither<PortalApiException, PaginatedResult<Payout>> listPayouts({
    PayoutStatus status = PayoutStatus.pending,
    int page = 1,
    int pageSize = 20,
  });

  TaskEither<PortalApiException, Payout> getPayout(String payoutId);

  TaskEither<PortalApiException, Payout> approvePayout({
    required String payoutId,
    String? reference,
  });

  TaskEither<PortalApiException, Payout> rejectPayout({
    required String payoutId,
    required String reason,
  });

  TaskEither<PortalApiException, ListenerWallet> getWallet({
    required String listenerId,
    int page = 1,
    int pageSize = 20,
  });

  TaskEither<PortalApiException, ListenerWallet> adjustWallet({
    required String listenerId,
    required String amount,
    required String note,
    required String idempotencyKey,
  });

  TaskEither<PortalApiException, Map<String, Map<String, num>>>
  getEarningsTiers();
}
