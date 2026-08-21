import 'package:freezed_annotation/freezed_annotation.dart';

part 'promo_redemption.freezed.dart';
part 'promo_redemption.g.dart';

double _doubleFromJson(Object? value) {
  if (value is num) {
    return value.toDouble();
  }
  return double.tryParse(value?.toString() ?? '') ?? 0;
}

@freezed
abstract class PromoRedemption with _$PromoRedemption {
  const factory PromoRedemption({
    required String id,
    @JsonKey(name: 'promo_code_id') required String promoCodeId,
    @JsonKey(name: 'ventor_id') required String ventorId,
    @JsonKey(name: 'session_id') String? sessionId,
    @JsonKey(name: 'discount_amount', fromJson: _doubleFromJson)
    required double discountAmount,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _PromoRedemption;

  factory PromoRedemption.fromJson(Map<String, dynamic> json) =>
      _$PromoRedemptionFromJson(json);
}
