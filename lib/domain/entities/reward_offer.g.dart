// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_offer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RewardOffer _$RewardOfferFromJson(Map<String, dynamic> json) => _RewardOffer(
  id: json['id'] as String,
  code: json['code'] as String,
  kind: json['kind'] as String,
  pointsCost: (json['points_cost'] as num).toInt(),
  percentOff: (json['percent_off'] as num?)?.toInt(),
  freeMinutes: (json['free_minutes'] as num?)?.toInt(),
  minTier: json['min_tier'] as String?,
  maxTier: json['max_tier'] as String?,
  isWelcomeGift: json['is_welcome_gift'] as bool? ?? false,
  isActive: json['is_active'] as bool? ?? true,
  expiresAt: json['expires_at'] == null
      ? null
      : DateTime.parse(json['expires_at'] as String),
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$RewardOfferToJson(_RewardOffer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'kind': instance.kind,
      'points_cost': instance.pointsCost,
      'percent_off': instance.percentOff,
      'free_minutes': instance.freeMinutes,
      'min_tier': instance.minTier,
      'max_tier': instance.maxTier,
      'is_welcome_gift': instance.isWelcomeGift,
      'is_active': instance.isActive,
      'expires_at': instance.expiresAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };
