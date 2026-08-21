// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promo_redemption.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PromoRedemption {

 String get id;@JsonKey(name: 'promo_code_id') String get promoCodeId;@JsonKey(name: 'ventor_id') String get ventorId;@JsonKey(name: 'session_id') String? get sessionId;@JsonKey(name: 'discount_amount', fromJson: _doubleFromJson) double get discountAmount;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of PromoRedemption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromoRedemptionCopyWith<PromoRedemption> get copyWith => _$PromoRedemptionCopyWithImpl<PromoRedemption>(this as PromoRedemption, _$identity);

  /// Serializes this PromoRedemption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromoRedemption&&(identical(other.id, id) || other.id == id)&&(identical(other.promoCodeId, promoCodeId) || other.promoCodeId == promoCodeId)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,promoCodeId,ventorId,sessionId,discountAmount,createdAt);

@override
String toString() {
  return 'PromoRedemption(id: $id, promoCodeId: $promoCodeId, ventorId: $ventorId, sessionId: $sessionId, discountAmount: $discountAmount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PromoRedemptionCopyWith<$Res>  {
  factory $PromoRedemptionCopyWith(PromoRedemption value, $Res Function(PromoRedemption) _then) = _$PromoRedemptionCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'promo_code_id') String promoCodeId,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'session_id') String? sessionId,@JsonKey(name: 'discount_amount', fromJson: _doubleFromJson) double discountAmount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$PromoRedemptionCopyWithImpl<$Res>
    implements $PromoRedemptionCopyWith<$Res> {
  _$PromoRedemptionCopyWithImpl(this._self, this._then);

  final PromoRedemption _self;
  final $Res Function(PromoRedemption) _then;

/// Create a copy of PromoRedemption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? promoCodeId = null,Object? ventorId = null,Object? sessionId = freezed,Object? discountAmount = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,promoCodeId: null == promoCodeId ? _self.promoCodeId : promoCodeId // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PromoRedemption].
extension PromoRedemptionPatterns on PromoRedemption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromoRedemption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromoRedemption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromoRedemption value)  $default,){
final _that = this;
switch (_that) {
case _PromoRedemption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromoRedemption value)?  $default,){
final _that = this;
switch (_that) {
case _PromoRedemption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'promo_code_id')  String promoCodeId, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'session_id')  String? sessionId, @JsonKey(name: 'discount_amount', fromJson: _doubleFromJson)  double discountAmount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromoRedemption() when $default != null:
return $default(_that.id,_that.promoCodeId,_that.ventorId,_that.sessionId,_that.discountAmount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'promo_code_id')  String promoCodeId, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'session_id')  String? sessionId, @JsonKey(name: 'discount_amount', fromJson: _doubleFromJson)  double discountAmount, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PromoRedemption():
return $default(_that.id,_that.promoCodeId,_that.ventorId,_that.sessionId,_that.discountAmount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'promo_code_id')  String promoCodeId, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'session_id')  String? sessionId, @JsonKey(name: 'discount_amount', fromJson: _doubleFromJson)  double discountAmount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PromoRedemption() when $default != null:
return $default(_that.id,_that.promoCodeId,_that.ventorId,_that.sessionId,_that.discountAmount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PromoRedemption implements PromoRedemption {
  const _PromoRedemption({required this.id, @JsonKey(name: 'promo_code_id') required this.promoCodeId, @JsonKey(name: 'ventor_id') required this.ventorId, @JsonKey(name: 'session_id') this.sessionId, @JsonKey(name: 'discount_amount', fromJson: _doubleFromJson) required this.discountAmount, @JsonKey(name: 'created_at') required this.createdAt});
  factory _PromoRedemption.fromJson(Map<String, dynamic> json) => _$PromoRedemptionFromJson(json);

@override final  String id;
@override@JsonKey(name: 'promo_code_id') final  String promoCodeId;
@override@JsonKey(name: 'ventor_id') final  String ventorId;
@override@JsonKey(name: 'session_id') final  String? sessionId;
@override@JsonKey(name: 'discount_amount', fromJson: _doubleFromJson) final  double discountAmount;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of PromoRedemption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromoRedemptionCopyWith<_PromoRedemption> get copyWith => __$PromoRedemptionCopyWithImpl<_PromoRedemption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromoRedemptionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromoRedemption&&(identical(other.id, id) || other.id == id)&&(identical(other.promoCodeId, promoCodeId) || other.promoCodeId == promoCodeId)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,promoCodeId,ventorId,sessionId,discountAmount,createdAt);

@override
String toString() {
  return 'PromoRedemption(id: $id, promoCodeId: $promoCodeId, ventorId: $ventorId, sessionId: $sessionId, discountAmount: $discountAmount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PromoRedemptionCopyWith<$Res> implements $PromoRedemptionCopyWith<$Res> {
  factory _$PromoRedemptionCopyWith(_PromoRedemption value, $Res Function(_PromoRedemption) _then) = __$PromoRedemptionCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'promo_code_id') String promoCodeId,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'session_id') String? sessionId,@JsonKey(name: 'discount_amount', fromJson: _doubleFromJson) double discountAmount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$PromoRedemptionCopyWithImpl<$Res>
    implements _$PromoRedemptionCopyWith<$Res> {
  __$PromoRedemptionCopyWithImpl(this._self, this._then);

  final _PromoRedemption _self;
  final $Res Function(_PromoRedemption) _then;

/// Create a copy of PromoRedemption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? promoCodeId = null,Object? ventorId = null,Object? sessionId = freezed,Object? discountAmount = null,Object? createdAt = null,}) {
  return _then(_PromoRedemption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,promoCodeId: null == promoCodeId ? _self.promoCodeId : promoCodeId // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
