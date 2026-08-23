import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/reward_enums.dart';

part 'rewards_event.freezed.dart';

@freezed
sealed class RewardsEvent with _$RewardsEvent {
  const factory RewardsEvent.started() = _Started;

  const factory RewardsEvent.refreshRequested() = _RefreshRequested;

  const factory RewardsEvent.tabChanged(int index) = _TabChanged;

  const factory RewardsEvent.offersPageChanged(int page) = _OffersPageChanged;

  const factory RewardsEvent.tradesPageChanged(int page) = _TradesPageChanged;

  const factory RewardsEvent.createOfferRequested({
    required String code,
    required RewardOfferKind kind,
    required int pointsCost,
    int? percentOff,
    int? freeMinutes,
    EarningsTier? minTier,
    EarningsTier? maxTier,
    required bool isWelcomeGift,
    required bool isActive,
    DateTime? expiresAt,
    @Default(false) bool clearExpiresAt,
  }) = _CreateOfferRequested;

  const factory RewardsEvent.updateOfferRequested({
    required String offerId,
    required String code,
    required RewardOfferKind kind,
    required int pointsCost,
    int? percentOff,
    int? freeMinutes,
    EarningsTier? minTier,
    EarningsTier? maxTier,
    required bool isWelcomeGift,
    required bool isActive,
    DateTime? expiresAt,
    @Default(false) bool clearExpiresAt,
  }) = _UpdateOfferRequested;

  const factory RewardsEvent.clearMessages() = _ClearMessages;
}
