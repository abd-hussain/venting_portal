// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'promo_redemption.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PromoRedemption _$PromoRedemptionFromJson(Map<String, dynamic> json) =>
    _PromoRedemption(
      id: json['id'] as String,
      promoCodeId: json['promo_code_id'] as String,
      ventorId: json['ventor_id'] as String,
      sessionId: json['session_id'] as String?,
      discountAmount: _doubleFromJson(json['discount_amount']),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$PromoRedemptionToJson(_PromoRedemption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'promo_code_id': instance.promoCodeId,
      'ventor_id': instance.ventorId,
      'session_id': instance.sessionId,
      'discount_amount': instance.discountAmount,
      'created_at': instance.createdAt.toIso8601String(),
    };
