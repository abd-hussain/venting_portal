import 'package:freezed_annotation/freezed_annotation.dart';

part 'promo_code.freezed.dart';
part 'promo_code.g.dart';

double? _nullableDoubleFromJson(Object? value) {
  if (value == null) {
    return null;
  }
  if (value is num) {
    return value.toDouble();
  }
  return double.tryParse(value.toString());
}

@freezed
abstract class PromoCode with _$PromoCode {
  const PromoCode._();

  const factory PromoCode({
    required String id,
    required String code,
    @JsonKey(name: 'percent_off') int? percentOff,
    @JsonKey(name: 'fixed_amount', fromJson: _nullableDoubleFromJson)
    double? fixedAmount,
    @JsonKey(name: 'max_redemptions') int? maxRedemptions,
    @JsonKey(name: 'redemption_count') @Default(0) int redemptionCount,
    @JsonKey(name: 'valid_from') DateTime? validFrom,
    @JsonKey(name: 'valid_to') DateTime? validTo,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _PromoCode;

  String get discountLabel {
    if (percentOff != null) {
      return '$percentOff% off';
    }
    if (fixedAmount != null) {
      return '\$${fixedAmount!.toStringAsFixed(2)} off';
    }
    return '—';
  }

  factory PromoCode.fromJson(Map<String, dynamic> json) =>
      _$PromoCodeFromJson(json);
}
