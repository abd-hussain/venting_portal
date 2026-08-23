import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/reward_offer.dart';
import 'package:venting_portal/domain/entities/reward_trade.dart';
import 'package:venting_portal/domain/enums/reward_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class RewardsRepository {
  TaskEither<PortalApiException, PaginatedResult<RewardOffer>> listOffers({
    int page = 1,
    int pageSize = 20,
  });

  TaskEither<PortalApiException, RewardOffer> createOffer({
    required String code,
    required RewardOfferKind kind,
    required int pointsCost,
    int? percentOff,
    int? freeMinutes,
    EarningsTier? minTier,
    EarningsTier? maxTier,
    bool isWelcomeGift = false,
    bool isActive = true,
    DateTime? expiresAt,
  });

  TaskEither<PortalApiException, RewardOffer> updateOffer({
    required String offerId,
    String? code,
    RewardOfferKind? kind,
    int? pointsCost,
    int? percentOff,
    bool clearPercentOff = false,
    int? freeMinutes,
    bool clearFreeMinutes = false,
    EarningsTier? minTier,
    bool clearMinTier = false,
    EarningsTier? maxTier,
    bool clearMaxTier = false,
    bool? isWelcomeGift,
    bool? isActive,
    DateTime? expiresAt,
    bool clearExpiresAt = false,
  });

  TaskEither<PortalApiException, PaginatedResult<RewardTrade>> listTrades({
    int page = 1,
    int pageSize = 20,
  });
}
