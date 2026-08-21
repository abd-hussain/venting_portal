// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_trade.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RewardTrade _$RewardTradeFromJson(Map<String, dynamic> json) => _RewardTrade(
  id: json['id'] as String,
  ventorId: json['ventor_id'] as String,
  offerId: json['offer_id'] as String,
  pointsSpent: (json['points_spent'] as num).toInt(),
  isWelcomeGift: json['is_welcome_gift'] as bool? ?? false,
  tradedAt: DateTime.parse(json['traded_at'] as String),
);

Map<String, dynamic> _$RewardTradeToJson(_RewardTrade instance) =>
    <String, dynamic>{
      'id': instance.id,
      'ventor_id': instance.ventorId,
      'offer_id': instance.offerId,
      'points_spent': instance.pointsSpent,
      'is_welcome_gift': instance.isWelcomeGift,
      'traded_at': instance.tradedAt.toIso8601String(),
    };
