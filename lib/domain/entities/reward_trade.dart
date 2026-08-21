import 'package:freezed_annotation/freezed_annotation.dart';

part 'reward_trade.freezed.dart';
part 'reward_trade.g.dart';

@freezed
abstract class RewardTrade with _$RewardTrade {
  const factory RewardTrade({
    required String id,
    @JsonKey(name: 'ventor_id') required String ventorId,
    @JsonKey(name: 'offer_id') required String offerId,
    @JsonKey(name: 'points_spent') required int pointsSpent,
    @JsonKey(name: 'is_welcome_gift') @Default(false) bool isWelcomeGift,
    @JsonKey(name: 'traded_at') required DateTime tradedAt,
  }) = _RewardTrade;

  factory RewardTrade.fromJson(Map<String, dynamic> json) =>
      _$RewardTradeFromJson(json);
}
