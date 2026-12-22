// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'point_package.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PointPackage _$PointPackageFromJson(Map<String, dynamic> json) =>
    _PointPackage(
      id: json['id'] as String,
      code: json['code'] as String,
      points: (json['points'] as num).toInt(),
      priceUsd: (json['price_usd'] as num).toDouble(),
      bonusPercent: (json['bonus_percent'] as num?)?.toInt(),
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$PointPackageToJson(_PointPackage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'points': instance.points,
      'price_usd': instance.priceUsd,
      'bonus_percent': instance.bonusPercent,
      'sort_order': instance.sortOrder,
      'is_active': instance.isActive,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_PointPurchase _$PointPurchaseFromJson(Map<String, dynamic> json) =>
    _PointPurchase(
      id: json['id'] as String,
      ventorId: json['ventor_id'] as String,
      packageId: json['package_id'] as String,
      packageCode: json['package_code'] as String,
      pointsAdded: (json['points_added'] as num).toInt(),
      priceUsd: (json['price_usd'] as num).toDouble(),
      paymentProvider: json['payment_provider'] as String?,
      paymentReference: json['payment_reference'] as String?,
      status: json['status'] as String,
      purchasedAt: DateTime.parse(json['purchased_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$PointPurchaseToJson(_PointPurchase instance) =>
    <String, dynamic>{
      'id': instance.id,
      'ventor_id': instance.ventorId,
      'package_id': instance.packageId,
      'package_code': instance.packageCode,
      'points_added': instance.pointsAdded,
      'price_usd': instance.priceUsd,
      'payment_provider': instance.paymentProvider,
      'payment_reference': instance.paymentReference,
      'status': instance.status,
      'purchased_at': instance.purchasedAt.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };
