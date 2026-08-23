import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/reward_enums.dart';

part 'reward_offer.freezed.dart';
part 'reward_offer.g.dart';

@freezed
abstract class RewardOffer with _$RewardOffer {
  const RewardOffer._();

  const factory RewardOffer({
    required String id,
    required String code,
    required String kind,
    @JsonKey(name: 'points_cost') required int pointsCost,
    @JsonKey(name: 'percent_off') int? percentOff,
    @JsonKey(name: 'free_minutes') int? freeMinutes,
    @JsonKey(name: 'min_tier') String? minTier,
    @JsonKey(name: 'max_tier') String? maxTier,
    @JsonKey(name: 'is_welcome_gift') @Default(false) bool isWelcomeGift,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'expires_at') DateTime? expiresAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _RewardOffer;

  RewardOfferKind get offerKind => RewardOfferKind.fromApi(kind);

  EarningsTier? get minEarningsTier => EarningsTier.fromApi(minTier);

  EarningsTier? get maxEarningsTier => EarningsTier.fromApi(maxTier);

  bool get isExpired =>
      expiresAt != null && expiresAt!.isBefore(DateTime.now().toUtc());

  factory RewardOffer.fromJson(Map<String, dynamic> json) =>
      _$RewardOfferFromJson(json);
}
