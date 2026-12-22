// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'point_package.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PointPackage {

 String get id; String get code; int get points;@JsonKey(name: 'price_usd') double get priceUsd;@JsonKey(name: 'bonus_percent') int? get bonusPercent;@JsonKey(name: 'sort_order') int get sortOrder;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of PointPackage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PointPackageCopyWith<PointPackage> get copyWith => _$PointPackageCopyWithImpl<PointPackage>(this as PointPackage, _$identity);

  /// Serializes this PointPackage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PointPackage&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.points, points) || other.points == points)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.bonusPercent, bonusPercent) || other.bonusPercent == bonusPercent)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,points,priceUsd,bonusPercent,sortOrder,isActive,createdAt,updatedAt);

@override
String toString() {
  return 'PointPackage(id: $id, code: $code, points: $points, priceUsd: $priceUsd, bonusPercent: $bonusPercent, sortOrder: $sortOrder, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $PointPackageCopyWith<$Res>  {
  factory $PointPackageCopyWith(PointPackage value, $Res Function(PointPackage) _then) = _$PointPackageCopyWithImpl;
@useResult
$Res call({
 String id, String code, int points,@JsonKey(name: 'price_usd') double priceUsd,@JsonKey(name: 'bonus_percent') int? bonusPercent,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$PointPackageCopyWithImpl<$Res>
    implements $PointPackageCopyWith<$Res> {
  _$PointPackageCopyWithImpl(this._self, this._then);

  final PointPackage _self;
  final $Res Function(PointPackage) _then;

/// Create a copy of PointPackage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? points = null,Object? priceUsd = null,Object? bonusPercent = freezed,Object? sortOrder = null,Object? isActive = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as double,bonusPercent: freezed == bonusPercent ? _self.bonusPercent : bonusPercent // ignore: cast_nullable_to_non_nullable
as int?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PointPackage].
extension PointPackagePatterns on PointPackage {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PointPackage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PointPackage() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PointPackage value)  $default,){
final _that = this;
switch (_that) {
case _PointPackage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PointPackage value)?  $default,){
final _that = this;
switch (_that) {
case _PointPackage() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  int points, @JsonKey(name: 'price_usd')  double priceUsd, @JsonKey(name: 'bonus_percent')  int? bonusPercent, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PointPackage() when $default != null:
return $default(_that.id,_that.code,_that.points,_that.priceUsd,_that.bonusPercent,_that.sortOrder,_that.isActive,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  int points, @JsonKey(name: 'price_usd')  double priceUsd, @JsonKey(name: 'bonus_percent')  int? bonusPercent, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _PointPackage():
return $default(_that.id,_that.code,_that.points,_that.priceUsd,_that.bonusPercent,_that.sortOrder,_that.isActive,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  int points, @JsonKey(name: 'price_usd')  double priceUsd, @JsonKey(name: 'bonus_percent')  int? bonusPercent, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _PointPackage() when $default != null:
return $default(_that.id,_that.code,_that.points,_that.priceUsd,_that.bonusPercent,_that.sortOrder,_that.isActive,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PointPackage implements PointPackage {
  const _PointPackage({required this.id, required this.code, required this.points, @JsonKey(name: 'price_usd') required this.priceUsd, @JsonKey(name: 'bonus_percent') this.bonusPercent, @JsonKey(name: 'sort_order') this.sortOrder = 0, @JsonKey(name: 'is_active') this.isActive = true, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _PointPackage.fromJson(Map<String, dynamic> json) => _$PointPackageFromJson(json);

@override final  String id;
@override final  String code;
@override final  int points;
@override@JsonKey(name: 'price_usd') final  double priceUsd;
@override@JsonKey(name: 'bonus_percent') final  int? bonusPercent;
@override@JsonKey(name: 'sort_order') final  int sortOrder;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of PointPackage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PointPackageCopyWith<_PointPackage> get copyWith => __$PointPackageCopyWithImpl<_PointPackage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PointPackageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PointPackage&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.points, points) || other.points == points)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.bonusPercent, bonusPercent) || other.bonusPercent == bonusPercent)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,points,priceUsd,bonusPercent,sortOrder,isActive,createdAt,updatedAt);

@override
String toString() {
  return 'PointPackage(id: $id, code: $code, points: $points, priceUsd: $priceUsd, bonusPercent: $bonusPercent, sortOrder: $sortOrder, isActive: $isActive, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PointPackageCopyWith<$Res> implements $PointPackageCopyWith<$Res> {
  factory _$PointPackageCopyWith(_PointPackage value, $Res Function(_PointPackage) _then) = __$PointPackageCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, int points,@JsonKey(name: 'price_usd') double priceUsd,@JsonKey(name: 'bonus_percent') int? bonusPercent,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$PointPackageCopyWithImpl<$Res>
    implements _$PointPackageCopyWith<$Res> {
  __$PointPackageCopyWithImpl(this._self, this._then);

  final _PointPackage _self;
  final $Res Function(_PointPackage) _then;

/// Create a copy of PointPackage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? points = null,Object? priceUsd = null,Object? bonusPercent = freezed,Object? sortOrder = null,Object? isActive = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_PointPackage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as int,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as double,bonusPercent: freezed == bonusPercent ? _self.bonusPercent : bonusPercent // ignore: cast_nullable_to_non_nullable
as int?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$PointPurchase {

 String get id;@JsonKey(name: 'ventor_id') String get ventorId;@JsonKey(name: 'package_id') String get packageId;@JsonKey(name: 'package_code') String get packageCode;@JsonKey(name: 'points_added') int get pointsAdded;@JsonKey(name: 'price_usd') double get priceUsd;@JsonKey(name: 'payment_provider') String? get paymentProvider;@JsonKey(name: 'payment_reference') String? get paymentReference; String get status;@JsonKey(name: 'purchased_at') DateTime get purchasedAt;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of PointPurchase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PointPurchaseCopyWith<PointPurchase> get copyWith => _$PointPurchaseCopyWithImpl<PointPurchase>(this as PointPurchase, _$identity);

  /// Serializes this PointPurchase to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PointPurchase&&(identical(other.id, id) || other.id == id)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.packageId, packageId) || other.packageId == packageId)&&(identical(other.packageCode, packageCode) || other.packageCode == packageCode)&&(identical(other.pointsAdded, pointsAdded) || other.pointsAdded == pointsAdded)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.paymentProvider, paymentProvider) || other.paymentProvider == paymentProvider)&&(identical(other.paymentReference, paymentReference) || other.paymentReference == paymentReference)&&(identical(other.status, status) || other.status == status)&&(identical(other.purchasedAt, purchasedAt) || other.purchasedAt == purchasedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ventorId,packageId,packageCode,pointsAdded,priceUsd,paymentProvider,paymentReference,status,purchasedAt,createdAt);

@override
String toString() {
  return 'PointPurchase(id: $id, ventorId: $ventorId, packageId: $packageId, packageCode: $packageCode, pointsAdded: $pointsAdded, priceUsd: $priceUsd, paymentProvider: $paymentProvider, paymentReference: $paymentReference, status: $status, purchasedAt: $purchasedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PointPurchaseCopyWith<$Res>  {
  factory $PointPurchaseCopyWith(PointPurchase value, $Res Function(PointPurchase) _then) = _$PointPurchaseCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'package_id') String packageId,@JsonKey(name: 'package_code') String packageCode,@JsonKey(name: 'points_added') int pointsAdded,@JsonKey(name: 'price_usd') double priceUsd,@JsonKey(name: 'payment_provider') String? paymentProvider,@JsonKey(name: 'payment_reference') String? paymentReference, String status,@JsonKey(name: 'purchased_at') DateTime purchasedAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$PointPurchaseCopyWithImpl<$Res>
    implements $PointPurchaseCopyWith<$Res> {
  _$PointPurchaseCopyWithImpl(this._self, this._then);

  final PointPurchase _self;
  final $Res Function(PointPurchase) _then;

/// Create a copy of PointPurchase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ventorId = null,Object? packageId = null,Object? packageCode = null,Object? pointsAdded = null,Object? priceUsd = null,Object? paymentProvider = freezed,Object? paymentReference = freezed,Object? status = null,Object? purchasedAt = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,packageId: null == packageId ? _self.packageId : packageId // ignore: cast_nullable_to_non_nullable
as String,packageCode: null == packageCode ? _self.packageCode : packageCode // ignore: cast_nullable_to_non_nullable
as String,pointsAdded: null == pointsAdded ? _self.pointsAdded : pointsAdded // ignore: cast_nullable_to_non_nullable
as int,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as double,paymentProvider: freezed == paymentProvider ? _self.paymentProvider : paymentProvider // ignore: cast_nullable_to_non_nullable
as String?,paymentReference: freezed == paymentReference ? _self.paymentReference : paymentReference // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,purchasedAt: null == purchasedAt ? _self.purchasedAt : purchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PointPurchase].
extension PointPurchasePatterns on PointPurchase {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PointPurchase value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PointPurchase() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PointPurchase value)  $default,){
final _that = this;
switch (_that) {
case _PointPurchase():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PointPurchase value)?  $default,){
final _that = this;
switch (_that) {
case _PointPurchase() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'package_id')  String packageId, @JsonKey(name: 'package_code')  String packageCode, @JsonKey(name: 'points_added')  int pointsAdded, @JsonKey(name: 'price_usd')  double priceUsd, @JsonKey(name: 'payment_provider')  String? paymentProvider, @JsonKey(name: 'payment_reference')  String? paymentReference,  String status, @JsonKey(name: 'purchased_at')  DateTime purchasedAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PointPurchase() when $default != null:
return $default(_that.id,_that.ventorId,_that.packageId,_that.packageCode,_that.pointsAdded,_that.priceUsd,_that.paymentProvider,_that.paymentReference,_that.status,_that.purchasedAt,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'package_id')  String packageId, @JsonKey(name: 'package_code')  String packageCode, @JsonKey(name: 'points_added')  int pointsAdded, @JsonKey(name: 'price_usd')  double priceUsd, @JsonKey(name: 'payment_provider')  String? paymentProvider, @JsonKey(name: 'payment_reference')  String? paymentReference,  String status, @JsonKey(name: 'purchased_at')  DateTime purchasedAt, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PointPurchase():
return $default(_that.id,_that.ventorId,_that.packageId,_that.packageCode,_that.pointsAdded,_that.priceUsd,_that.paymentProvider,_that.paymentReference,_that.status,_that.purchasedAt,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'package_id')  String packageId, @JsonKey(name: 'package_code')  String packageCode, @JsonKey(name: 'points_added')  int pointsAdded, @JsonKey(name: 'price_usd')  double priceUsd, @JsonKey(name: 'payment_provider')  String? paymentProvider, @JsonKey(name: 'payment_reference')  String? paymentReference,  String status, @JsonKey(name: 'purchased_at')  DateTime purchasedAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PointPurchase() when $default != null:
return $default(_that.id,_that.ventorId,_that.packageId,_that.packageCode,_that.pointsAdded,_that.priceUsd,_that.paymentProvider,_that.paymentReference,_that.status,_that.purchasedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PointPurchase implements PointPurchase {
  const _PointPurchase({required this.id, @JsonKey(name: 'ventor_id') required this.ventorId, @JsonKey(name: 'package_id') required this.packageId, @JsonKey(name: 'package_code') required this.packageCode, @JsonKey(name: 'points_added') required this.pointsAdded, @JsonKey(name: 'price_usd') required this.priceUsd, @JsonKey(name: 'payment_provider') this.paymentProvider, @JsonKey(name: 'payment_reference') this.paymentReference, required this.status, @JsonKey(name: 'purchased_at') required this.purchasedAt, @JsonKey(name: 'created_at') required this.createdAt});
  factory _PointPurchase.fromJson(Map<String, dynamic> json) => _$PointPurchaseFromJson(json);

@override final  String id;
@override@JsonKey(name: 'ventor_id') final  String ventorId;
@override@JsonKey(name: 'package_id') final  String packageId;
@override@JsonKey(name: 'package_code') final  String packageCode;
@override@JsonKey(name: 'points_added') final  int pointsAdded;
@override@JsonKey(name: 'price_usd') final  double priceUsd;
@override@JsonKey(name: 'payment_provider') final  String? paymentProvider;
@override@JsonKey(name: 'payment_reference') final  String? paymentReference;
@override final  String status;
@override@JsonKey(name: 'purchased_at') final  DateTime purchasedAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of PointPurchase
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PointPurchaseCopyWith<_PointPurchase> get copyWith => __$PointPurchaseCopyWithImpl<_PointPurchase>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PointPurchaseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PointPurchase&&(identical(other.id, id) || other.id == id)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.packageId, packageId) || other.packageId == packageId)&&(identical(other.packageCode, packageCode) || other.packageCode == packageCode)&&(identical(other.pointsAdded, pointsAdded) || other.pointsAdded == pointsAdded)&&(identical(other.priceUsd, priceUsd) || other.priceUsd == priceUsd)&&(identical(other.paymentProvider, paymentProvider) || other.paymentProvider == paymentProvider)&&(identical(other.paymentReference, paymentReference) || other.paymentReference == paymentReference)&&(identical(other.status, status) || other.status == status)&&(identical(other.purchasedAt, purchasedAt) || other.purchasedAt == purchasedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ventorId,packageId,packageCode,pointsAdded,priceUsd,paymentProvider,paymentReference,status,purchasedAt,createdAt);

@override
String toString() {
  return 'PointPurchase(id: $id, ventorId: $ventorId, packageId: $packageId, packageCode: $packageCode, pointsAdded: $pointsAdded, priceUsd: $priceUsd, paymentProvider: $paymentProvider, paymentReference: $paymentReference, status: $status, purchasedAt: $purchasedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PointPurchaseCopyWith<$Res> implements $PointPurchaseCopyWith<$Res> {
  factory _$PointPurchaseCopyWith(_PointPurchase value, $Res Function(_PointPurchase) _then) = __$PointPurchaseCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'package_id') String packageId,@JsonKey(name: 'package_code') String packageCode,@JsonKey(name: 'points_added') int pointsAdded,@JsonKey(name: 'price_usd') double priceUsd,@JsonKey(name: 'payment_provider') String? paymentProvider,@JsonKey(name: 'payment_reference') String? paymentReference, String status,@JsonKey(name: 'purchased_at') DateTime purchasedAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$PointPurchaseCopyWithImpl<$Res>
    implements _$PointPurchaseCopyWith<$Res> {
  __$PointPurchaseCopyWithImpl(this._self, this._then);

  final _PointPurchase _self;
  final $Res Function(_PointPurchase) _then;

/// Create a copy of PointPurchase
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ventorId = null,Object? packageId = null,Object? packageCode = null,Object? pointsAdded = null,Object? priceUsd = null,Object? paymentProvider = freezed,Object? paymentReference = freezed,Object? status = null,Object? purchasedAt = null,Object? createdAt = null,}) {
  return _then(_PointPurchase(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,packageId: null == packageId ? _self.packageId : packageId // ignore: cast_nullable_to_non_nullable
as String,packageCode: null == packageCode ? _self.packageCode : packageCode // ignore: cast_nullable_to_non_nullable
as String,pointsAdded: null == pointsAdded ? _self.pointsAdded : pointsAdded // ignore: cast_nullable_to_non_nullable
as int,priceUsd: null == priceUsd ? _self.priceUsd : priceUsd // ignore: cast_nullable_to_non_nullable
as double,paymentProvider: freezed == paymentProvider ? _self.paymentProvider : paymentProvider // ignore: cast_nullable_to_non_nullable
as String?,paymentReference: freezed == paymentReference ? _self.paymentReference : paymentReference // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,purchasedAt: null == purchasedAt ? _self.purchasedAt : purchasedAt // ignore: cast_nullable_to_non_nullable
as DateTime,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
