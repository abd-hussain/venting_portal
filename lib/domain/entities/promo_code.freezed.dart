// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promo_code.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PromoCode {

 String get id; String get code;@JsonKey(name: 'percent_off') int? get percentOff;@JsonKey(name: 'fixed_amount', fromJson: _nullableDoubleFromJson) double? get fixedAmount;@JsonKey(name: 'max_redemptions') int? get maxRedemptions;@JsonKey(name: 'redemption_count') int get redemptionCount;@JsonKey(name: 'valid_from') DateTime? get validFrom;@JsonKey(name: 'valid_to') DateTime? get validTo;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of PromoCode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromoCodeCopyWith<PromoCode> get copyWith => _$PromoCodeCopyWithImpl<PromoCode>(this as PromoCode, _$identity);

  /// Serializes this PromoCode to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromoCode&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.percentOff, percentOff) || other.percentOff == percentOff)&&(identical(other.fixedAmount, fixedAmount) || other.fixedAmount == fixedAmount)&&(identical(other.maxRedemptions, maxRedemptions) || other.maxRedemptions == maxRedemptions)&&(identical(other.redemptionCount, redemptionCount) || other.redemptionCount == redemptionCount)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validTo, validTo) || other.validTo == validTo)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,percentOff,fixedAmount,maxRedemptions,redemptionCount,validFrom,validTo,isActive,createdAt);

@override
String toString() {
  return 'PromoCode(id: $id, code: $code, percentOff: $percentOff, fixedAmount: $fixedAmount, maxRedemptions: $maxRedemptions, redemptionCount: $redemptionCount, validFrom: $validFrom, validTo: $validTo, isActive: $isActive, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PromoCodeCopyWith<$Res>  {
  factory $PromoCodeCopyWith(PromoCode value, $Res Function(PromoCode) _then) = _$PromoCodeCopyWithImpl;
@useResult
$Res call({
 String id, String code,@JsonKey(name: 'percent_off') int? percentOff,@JsonKey(name: 'fixed_amount', fromJson: _nullableDoubleFromJson) double? fixedAmount,@JsonKey(name: 'max_redemptions') int? maxRedemptions,@JsonKey(name: 'redemption_count') int redemptionCount,@JsonKey(name: 'valid_from') DateTime? validFrom,@JsonKey(name: 'valid_to') DateTime? validTo,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$PromoCodeCopyWithImpl<$Res>
    implements $PromoCodeCopyWith<$Res> {
  _$PromoCodeCopyWithImpl(this._self, this._then);

  final PromoCode _self;
  final $Res Function(PromoCode) _then;

/// Create a copy of PromoCode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? percentOff = freezed,Object? fixedAmount = freezed,Object? maxRedemptions = freezed,Object? redemptionCount = null,Object? validFrom = freezed,Object? validTo = freezed,Object? isActive = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,percentOff: freezed == percentOff ? _self.percentOff : percentOff // ignore: cast_nullable_to_non_nullable
as int?,fixedAmount: freezed == fixedAmount ? _self.fixedAmount : fixedAmount // ignore: cast_nullable_to_non_nullable
as double?,maxRedemptions: freezed == maxRedemptions ? _self.maxRedemptions : maxRedemptions // ignore: cast_nullable_to_non_nullable
as int?,redemptionCount: null == redemptionCount ? _self.redemptionCount : redemptionCount // ignore: cast_nullable_to_non_nullable
as int,validFrom: freezed == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,validTo: freezed == validTo ? _self.validTo : validTo // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PromoCode].
extension PromoCodePatterns on PromoCode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromoCode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromoCode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromoCode value)  $default,){
final _that = this;
switch (_that) {
case _PromoCode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromoCode value)?  $default,){
final _that = this;
switch (_that) {
case _PromoCode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code, @JsonKey(name: 'percent_off')  int? percentOff, @JsonKey(name: 'fixed_amount', fromJson: _nullableDoubleFromJson)  double? fixedAmount, @JsonKey(name: 'max_redemptions')  int? maxRedemptions, @JsonKey(name: 'redemption_count')  int redemptionCount, @JsonKey(name: 'valid_from')  DateTime? validFrom, @JsonKey(name: 'valid_to')  DateTime? validTo, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromoCode() when $default != null:
return $default(_that.id,_that.code,_that.percentOff,_that.fixedAmount,_that.maxRedemptions,_that.redemptionCount,_that.validFrom,_that.validTo,_that.isActive,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code, @JsonKey(name: 'percent_off')  int? percentOff, @JsonKey(name: 'fixed_amount', fromJson: _nullableDoubleFromJson)  double? fixedAmount, @JsonKey(name: 'max_redemptions')  int? maxRedemptions, @JsonKey(name: 'redemption_count')  int redemptionCount, @JsonKey(name: 'valid_from')  DateTime? validFrom, @JsonKey(name: 'valid_to')  DateTime? validTo, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PromoCode():
return $default(_that.id,_that.code,_that.percentOff,_that.fixedAmount,_that.maxRedemptions,_that.redemptionCount,_that.validFrom,_that.validTo,_that.isActive,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code, @JsonKey(name: 'percent_off')  int? percentOff, @JsonKey(name: 'fixed_amount', fromJson: _nullableDoubleFromJson)  double? fixedAmount, @JsonKey(name: 'max_redemptions')  int? maxRedemptions, @JsonKey(name: 'redemption_count')  int redemptionCount, @JsonKey(name: 'valid_from')  DateTime? validFrom, @JsonKey(name: 'valid_to')  DateTime? validTo, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PromoCode() when $default != null:
return $default(_that.id,_that.code,_that.percentOff,_that.fixedAmount,_that.maxRedemptions,_that.redemptionCount,_that.validFrom,_that.validTo,_that.isActive,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PromoCode extends PromoCode {
  const _PromoCode({required this.id, required this.code, @JsonKey(name: 'percent_off') this.percentOff, @JsonKey(name: 'fixed_amount', fromJson: _nullableDoubleFromJson) this.fixedAmount, @JsonKey(name: 'max_redemptions') this.maxRedemptions, @JsonKey(name: 'redemption_count') this.redemptionCount = 0, @JsonKey(name: 'valid_from') this.validFrom, @JsonKey(name: 'valid_to') this.validTo, @JsonKey(name: 'is_active') this.isActive = true, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _PromoCode.fromJson(Map<String, dynamic> json) => _$PromoCodeFromJson(json);

@override final  String id;
@override final  String code;
@override@JsonKey(name: 'percent_off') final  int? percentOff;
@override@JsonKey(name: 'fixed_amount', fromJson: _nullableDoubleFromJson) final  double? fixedAmount;
@override@JsonKey(name: 'max_redemptions') final  int? maxRedemptions;
@override@JsonKey(name: 'redemption_count') final  int redemptionCount;
@override@JsonKey(name: 'valid_from') final  DateTime? validFrom;
@override@JsonKey(name: 'valid_to') final  DateTime? validTo;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of PromoCode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromoCodeCopyWith<_PromoCode> get copyWith => __$PromoCodeCopyWithImpl<_PromoCode>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PromoCodeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromoCode&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.percentOff, percentOff) || other.percentOff == percentOff)&&(identical(other.fixedAmount, fixedAmount) || other.fixedAmount == fixedAmount)&&(identical(other.maxRedemptions, maxRedemptions) || other.maxRedemptions == maxRedemptions)&&(identical(other.redemptionCount, redemptionCount) || other.redemptionCount == redemptionCount)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validTo, validTo) || other.validTo == validTo)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,percentOff,fixedAmount,maxRedemptions,redemptionCount,validFrom,validTo,isActive,createdAt);

@override
String toString() {
  return 'PromoCode(id: $id, code: $code, percentOff: $percentOff, fixedAmount: $fixedAmount, maxRedemptions: $maxRedemptions, redemptionCount: $redemptionCount, validFrom: $validFrom, validTo: $validTo, isActive: $isActive, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PromoCodeCopyWith<$Res> implements $PromoCodeCopyWith<$Res> {
  factory _$PromoCodeCopyWith(_PromoCode value, $Res Function(_PromoCode) _then) = __$PromoCodeCopyWithImpl;
@override @useResult
$Res call({
 String id, String code,@JsonKey(name: 'percent_off') int? percentOff,@JsonKey(name: 'fixed_amount', fromJson: _nullableDoubleFromJson) double? fixedAmount,@JsonKey(name: 'max_redemptions') int? maxRedemptions,@JsonKey(name: 'redemption_count') int redemptionCount,@JsonKey(name: 'valid_from') DateTime? validFrom,@JsonKey(name: 'valid_to') DateTime? validTo,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$PromoCodeCopyWithImpl<$Res>
    implements _$PromoCodeCopyWith<$Res> {
  __$PromoCodeCopyWithImpl(this._self, this._then);

  final _PromoCode _self;
  final $Res Function(_PromoCode) _then;

/// Create a copy of PromoCode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? percentOff = freezed,Object? fixedAmount = freezed,Object? maxRedemptions = freezed,Object? redemptionCount = null,Object? validFrom = freezed,Object? validTo = freezed,Object? isActive = null,Object? createdAt = null,}) {
  return _then(_PromoCode(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,percentOff: freezed == percentOff ? _self.percentOff : percentOff // ignore: cast_nullable_to_non_nullable
as int?,fixedAmount: freezed == fixedAmount ? _self.fixedAmount : fixedAmount // ignore: cast_nullable_to_non_nullable
as double?,maxRedemptions: freezed == maxRedemptions ? _self.maxRedemptions : maxRedemptions // ignore: cast_nullable_to_non_nullable
as int?,redemptionCount: null == redemptionCount ? _self.redemptionCount : redemptionCount // ignore: cast_nullable_to_non_nullable
as int,validFrom: freezed == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,validTo: freezed == validTo ? _self.validTo : validTo // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
