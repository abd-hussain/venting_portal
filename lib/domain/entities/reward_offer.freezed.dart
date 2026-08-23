// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reward_offer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RewardOffer {

 String get id; String get code; String get kind;@JsonKey(name: 'points_cost') int get pointsCost;@JsonKey(name: 'percent_off') int? get percentOff;@JsonKey(name: 'free_minutes') int? get freeMinutes;@JsonKey(name: 'min_tier') String? get minTier;@JsonKey(name: 'max_tier') String? get maxTier;@JsonKey(name: 'is_welcome_gift') bool get isWelcomeGift;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'expires_at') DateTime? get expiresAt;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of RewardOffer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardOfferCopyWith<RewardOffer> get copyWith => _$RewardOfferCopyWithImpl<RewardOffer>(this as RewardOffer, _$identity);

  /// Serializes this RewardOffer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardOffer&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.pointsCost, pointsCost) || other.pointsCost == pointsCost)&&(identical(other.percentOff, percentOff) || other.percentOff == percentOff)&&(identical(other.freeMinutes, freeMinutes) || other.freeMinutes == freeMinutes)&&(identical(other.minTier, minTier) || other.minTier == minTier)&&(identical(other.maxTier, maxTier) || other.maxTier == maxTier)&&(identical(other.isWelcomeGift, isWelcomeGift) || other.isWelcomeGift == isWelcomeGift)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,kind,pointsCost,percentOff,freeMinutes,minTier,maxTier,isWelcomeGift,isActive,expiresAt,createdAt);

@override
String toString() {
  return 'RewardOffer(id: $id, code: $code, kind: $kind, pointsCost: $pointsCost, percentOff: $percentOff, freeMinutes: $freeMinutes, minTier: $minTier, maxTier: $maxTier, isWelcomeGift: $isWelcomeGift, isActive: $isActive, expiresAt: $expiresAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $RewardOfferCopyWith<$Res>  {
  factory $RewardOfferCopyWith(RewardOffer value, $Res Function(RewardOffer) _then) = _$RewardOfferCopyWithImpl;
@useResult
$Res call({
 String id, String code, String kind,@JsonKey(name: 'points_cost') int pointsCost,@JsonKey(name: 'percent_off') int? percentOff,@JsonKey(name: 'free_minutes') int? freeMinutes,@JsonKey(name: 'min_tier') String? minTier,@JsonKey(name: 'max_tier') String? maxTier,@JsonKey(name: 'is_welcome_gift') bool isWelcomeGift,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'expires_at') DateTime? expiresAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$RewardOfferCopyWithImpl<$Res>
    implements $RewardOfferCopyWith<$Res> {
  _$RewardOfferCopyWithImpl(this._self, this._then);

  final RewardOffer _self;
  final $Res Function(RewardOffer) _then;

/// Create a copy of RewardOffer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? kind = null,Object? pointsCost = null,Object? percentOff = freezed,Object? freeMinutes = freezed,Object? minTier = freezed,Object? maxTier = freezed,Object? isWelcomeGift = null,Object? isActive = null,Object? expiresAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,pointsCost: null == pointsCost ? _self.pointsCost : pointsCost // ignore: cast_nullable_to_non_nullable
as int,percentOff: freezed == percentOff ? _self.percentOff : percentOff // ignore: cast_nullable_to_non_nullable
as int?,freeMinutes: freezed == freeMinutes ? _self.freeMinutes : freeMinutes // ignore: cast_nullable_to_non_nullable
as int?,minTier: freezed == minTier ? _self.minTier : minTier // ignore: cast_nullable_to_non_nullable
as String?,maxTier: freezed == maxTier ? _self.maxTier : maxTier // ignore: cast_nullable_to_non_nullable
as String?,isWelcomeGift: null == isWelcomeGift ? _self.isWelcomeGift : isWelcomeGift // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [RewardOffer].
extension RewardOfferPatterns on RewardOffer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardOffer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardOffer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardOffer value)  $default,){
final _that = this;
switch (_that) {
case _RewardOffer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardOffer value)?  $default,){
final _that = this;
switch (_that) {
case _RewardOffer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String kind, @JsonKey(name: 'points_cost')  int pointsCost, @JsonKey(name: 'percent_off')  int? percentOff, @JsonKey(name: 'free_minutes')  int? freeMinutes, @JsonKey(name: 'min_tier')  String? minTier, @JsonKey(name: 'max_tier')  String? maxTier, @JsonKey(name: 'is_welcome_gift')  bool isWelcomeGift, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardOffer() when $default != null:
return $default(_that.id,_that.code,_that.kind,_that.pointsCost,_that.percentOff,_that.freeMinutes,_that.minTier,_that.maxTier,_that.isWelcomeGift,_that.isActive,_that.expiresAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String kind, @JsonKey(name: 'points_cost')  int pointsCost, @JsonKey(name: 'percent_off')  int? percentOff, @JsonKey(name: 'free_minutes')  int? freeMinutes, @JsonKey(name: 'min_tier')  String? minTier, @JsonKey(name: 'max_tier')  String? maxTier, @JsonKey(name: 'is_welcome_gift')  bool isWelcomeGift, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _RewardOffer():
return $default(_that.id,_that.code,_that.kind,_that.pointsCost,_that.percentOff,_that.freeMinutes,_that.minTier,_that.maxTier,_that.isWelcomeGift,_that.isActive,_that.expiresAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String kind, @JsonKey(name: 'points_cost')  int pointsCost, @JsonKey(name: 'percent_off')  int? percentOff, @JsonKey(name: 'free_minutes')  int? freeMinutes, @JsonKey(name: 'min_tier')  String? minTier, @JsonKey(name: 'max_tier')  String? maxTier, @JsonKey(name: 'is_welcome_gift')  bool isWelcomeGift, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RewardOffer() when $default != null:
return $default(_that.id,_that.code,_that.kind,_that.pointsCost,_that.percentOff,_that.freeMinutes,_that.minTier,_that.maxTier,_that.isWelcomeGift,_that.isActive,_that.expiresAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RewardOffer extends RewardOffer {
  const _RewardOffer({required this.id, required this.code, required this.kind, @JsonKey(name: 'points_cost') required this.pointsCost, @JsonKey(name: 'percent_off') this.percentOff, @JsonKey(name: 'free_minutes') this.freeMinutes, @JsonKey(name: 'min_tier') this.minTier, @JsonKey(name: 'max_tier') this.maxTier, @JsonKey(name: 'is_welcome_gift') this.isWelcomeGift = false, @JsonKey(name: 'is_active') this.isActive = true, @JsonKey(name: 'expires_at') this.expiresAt, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _RewardOffer.fromJson(Map<String, dynamic> json) => _$RewardOfferFromJson(json);

@override final  String id;
@override final  String code;
@override final  String kind;
@override@JsonKey(name: 'points_cost') final  int pointsCost;
@override@JsonKey(name: 'percent_off') final  int? percentOff;
@override@JsonKey(name: 'free_minutes') final  int? freeMinutes;
@override@JsonKey(name: 'min_tier') final  String? minTier;
@override@JsonKey(name: 'max_tier') final  String? maxTier;
@override@JsonKey(name: 'is_welcome_gift') final  bool isWelcomeGift;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'expires_at') final  DateTime? expiresAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of RewardOffer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardOfferCopyWith<_RewardOffer> get copyWith => __$RewardOfferCopyWithImpl<_RewardOffer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RewardOfferToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardOffer&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.pointsCost, pointsCost) || other.pointsCost == pointsCost)&&(identical(other.percentOff, percentOff) || other.percentOff == percentOff)&&(identical(other.freeMinutes, freeMinutes) || other.freeMinutes == freeMinutes)&&(identical(other.minTier, minTier) || other.minTier == minTier)&&(identical(other.maxTier, maxTier) || other.maxTier == maxTier)&&(identical(other.isWelcomeGift, isWelcomeGift) || other.isWelcomeGift == isWelcomeGift)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,kind,pointsCost,percentOff,freeMinutes,minTier,maxTier,isWelcomeGift,isActive,expiresAt,createdAt);

@override
String toString() {
  return 'RewardOffer(id: $id, code: $code, kind: $kind, pointsCost: $pointsCost, percentOff: $percentOff, freeMinutes: $freeMinutes, minTier: $minTier, maxTier: $maxTier, isWelcomeGift: $isWelcomeGift, isActive: $isActive, expiresAt: $expiresAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RewardOfferCopyWith<$Res> implements $RewardOfferCopyWith<$Res> {
  factory _$RewardOfferCopyWith(_RewardOffer value, $Res Function(_RewardOffer) _then) = __$RewardOfferCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String kind,@JsonKey(name: 'points_cost') int pointsCost,@JsonKey(name: 'percent_off') int? percentOff,@JsonKey(name: 'free_minutes') int? freeMinutes,@JsonKey(name: 'min_tier') String? minTier,@JsonKey(name: 'max_tier') String? maxTier,@JsonKey(name: 'is_welcome_gift') bool isWelcomeGift,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'expires_at') DateTime? expiresAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$RewardOfferCopyWithImpl<$Res>
    implements _$RewardOfferCopyWith<$Res> {
  __$RewardOfferCopyWithImpl(this._self, this._then);

  final _RewardOffer _self;
  final $Res Function(_RewardOffer) _then;

/// Create a copy of RewardOffer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? kind = null,Object? pointsCost = null,Object? percentOff = freezed,Object? freeMinutes = freezed,Object? minTier = freezed,Object? maxTier = freezed,Object? isWelcomeGift = null,Object? isActive = null,Object? expiresAt = freezed,Object? createdAt = null,}) {
  return _then(_RewardOffer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,pointsCost: null == pointsCost ? _self.pointsCost : pointsCost // ignore: cast_nullable_to_non_nullable
as int,percentOff: freezed == percentOff ? _self.percentOff : percentOff // ignore: cast_nullable_to_non_nullable
as int?,freeMinutes: freezed == freeMinutes ? _self.freeMinutes : freeMinutes // ignore: cast_nullable_to_non_nullable
as int?,minTier: freezed == minTier ? _self.minTier : minTier // ignore: cast_nullable_to_non_nullable
as String?,maxTier: freezed == maxTier ? _self.maxTier : maxTier // ignore: cast_nullable_to_non_nullable
as String?,isWelcomeGift: null == isWelcomeGift ? _self.isWelcomeGift : isWelcomeGift // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
