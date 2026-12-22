import 'package:freezed_annotation/freezed_annotation.dart';

part 'point_package.freezed.dart';
part 'point_package.g.dart';

@freezed
abstract class PointPackage with _$PointPackage {
  const factory PointPackage({
    required String id,
    required String code,
    required int points,
    @JsonKey(name: 'price_usd') required double priceUsd,
    @JsonKey(name: 'bonus_percent') int? bonusPercent,
    @JsonKey(name: 'sort_order') @Default(0) int sortOrder,
    @JsonKey(name: 'is_active') @Default(true) bool isActive,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _PointPackage;

  factory PointPackage.fromJson(Map<String, dynamic> json) =>
      _$PointPackageFromJson(json);
}

@freezed
abstract class PointPurchase with _$PointPurchase {
  const factory PointPurchase({
    required String id,
    @JsonKey(name: 'ventor_id') required String ventorId,
    @JsonKey(name: 'package_id') required String packageId,
    @JsonKey(name: 'package_code') required String packageCode,
    @JsonKey(name: 'points_added') required int pointsAdded,
    @JsonKey(name: 'price_usd') required double priceUsd,
    @JsonKey(name: 'payment_provider') String? paymentProvider,
    @JsonKey(name: 'payment_reference') String? paymentReference,
    required String status,
    @JsonKey(name: 'purchased_at') required DateTime purchasedAt,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _PointPurchase;

  factory PointPurchase.fromJson(Map<String, dynamic> json) =>
      _$PointPurchaseFromJson(json);
}
