// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo_code.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PromoCode _$PromoCodeFromJson(Map<String, dynamic> json) => _PromoCode(
  id: json['id'] as String,
  code: json['code'] as String,
  percentOff: (json['percent_off'] as num?)?.toInt(),
  fixedAmount: _nullableDoubleFromJson(json['fixed_amount']),
  maxRedemptions: (json['max_redemptions'] as num?)?.toInt(),
  redemptionCount: (json['redemption_count'] as num?)?.toInt() ?? 0,
  validFrom: json['valid_from'] == null
      ? null
      : DateTime.parse(json['valid_from'] as String),
  validTo: json['valid_to'] == null
      ? null
      : DateTime.parse(json['valid_to'] as String),
  isActive: json['is_active'] as bool? ?? true,
  createdAt: DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$PromoCodeToJson(_PromoCode instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'percent_off': instance.percentOff,
      'fixed_amount': instance.fixedAmount,
      'max_redemptions': instance.maxRedemptions,
      'redemption_count': instance.redemptionCount,
      'valid_from': instance.validFrom?.toIso8601String(),
      'valid_to': instance.validTo?.toIso8601String(),
      'is_active': instance.isActive,
      'created_at': instance.createdAt.toIso8601String(),
    };
