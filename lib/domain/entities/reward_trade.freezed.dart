// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reward_trade.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RewardTrade {

 String get id;@JsonKey(name: 'ventor_id') String get ventorId;@JsonKey(name: 'offer_id') String get offerId;@JsonKey(name: 'points_spent') int get pointsSpent;@JsonKey(name: 'is_welcome_gift') bool get isWelcomeGift;@JsonKey(name: 'traded_at') DateTime get tradedAt;
/// Create a copy of RewardTrade
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardTradeCopyWith<RewardTrade> get copyWith => _$RewardTradeCopyWithImpl<RewardTrade>(this as RewardTrade, _$identity);

  /// Serializes this RewardTrade to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardTrade&&(identical(other.id, id) || other.id == id)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.offerId, offerId) || other.offerId == offerId)&&(identical(other.pointsSpent, pointsSpent) || other.pointsSpent == pointsSpent)&&(identical(other.isWelcomeGift, isWelcomeGift) || other.isWelcomeGift == isWelcomeGift)&&(identical(other.tradedAt, tradedAt) || other.tradedAt == tradedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ventorId,offerId,pointsSpent,isWelcomeGift,tradedAt);

@override
String toString() {
  return 'RewardTrade(id: $id, ventorId: $ventorId, offerId: $offerId, pointsSpent: $pointsSpent, isWelcomeGift: $isWelcomeGift, tradedAt: $tradedAt)';
}


}

/// @nodoc
abstract mixin class $RewardTradeCopyWith<$Res>  {
  factory $RewardTradeCopyWith(RewardTrade value, $Res Function(RewardTrade) _then) = _$RewardTradeCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'offer_id') String offerId,@JsonKey(name: 'points_spent') int pointsSpent,@JsonKey(name: 'is_welcome_gift') bool isWelcomeGift,@JsonKey(name: 'traded_at') DateTime tradedAt
});




}
/// @nodoc
class _$RewardTradeCopyWithImpl<$Res>
    implements $RewardTradeCopyWith<$Res> {
  _$RewardTradeCopyWithImpl(this._self, this._then);

  final RewardTrade _self;
  final $Res Function(RewardTrade) _then;

/// Create a copy of RewardTrade
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ventorId = null,Object? offerId = null,Object? pointsSpent = null,Object? isWelcomeGift = null,Object? tradedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as String,pointsSpent: null == pointsSpent ? _self.pointsSpent : pointsSpent // ignore: cast_nullable_to_non_nullable
as int,isWelcomeGift: null == isWelcomeGift ? _self.isWelcomeGift : isWelcomeGift // ignore: cast_nullable_to_non_nullable
as bool,tradedAt: null == tradedAt ? _self.tradedAt : tradedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [RewardTrade].
extension RewardTradePatterns on RewardTrade {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardTrade value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardTrade() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardTrade value)  $default,){
final _that = this;
switch (_that) {
case _RewardTrade():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardTrade value)?  $default,){
final _that = this;
switch (_that) {
case _RewardTrade() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'offer_id')  String offerId, @JsonKey(name: 'points_spent')  int pointsSpent, @JsonKey(name: 'is_welcome_gift')  bool isWelcomeGift, @JsonKey(name: 'traded_at')  DateTime tradedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardTrade() when $default != null:
return $default(_that.id,_that.ventorId,_that.offerId,_that.pointsSpent,_that.isWelcomeGift,_that.tradedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'offer_id')  String offerId, @JsonKey(name: 'points_spent')  int pointsSpent, @JsonKey(name: 'is_welcome_gift')  bool isWelcomeGift, @JsonKey(name: 'traded_at')  DateTime tradedAt)  $default,) {final _that = this;
switch (_that) {
case _RewardTrade():
return $default(_that.id,_that.ventorId,_that.offerId,_that.pointsSpent,_that.isWelcomeGift,_that.tradedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'offer_id')  String offerId, @JsonKey(name: 'points_spent')  int pointsSpent, @JsonKey(name: 'is_welcome_gift')  bool isWelcomeGift, @JsonKey(name: 'traded_at')  DateTime tradedAt)?  $default,) {final _that = this;
switch (_that) {
case _RewardTrade() when $default != null:
return $default(_that.id,_that.ventorId,_that.offerId,_that.pointsSpent,_that.isWelcomeGift,_that.tradedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RewardTrade implements RewardTrade {
  const _RewardTrade({required this.id, @JsonKey(name: 'ventor_id') required this.ventorId, @JsonKey(name: 'offer_id') required this.offerId, @JsonKey(name: 'points_spent') required this.pointsSpent, @JsonKey(name: 'is_welcome_gift') this.isWelcomeGift = false, @JsonKey(name: 'traded_at') required this.tradedAt});
  factory _RewardTrade.fromJson(Map<String, dynamic> json) => _$RewardTradeFromJson(json);

@override final  String id;
@override@JsonKey(name: 'ventor_id') final  String ventorId;
@override@JsonKey(name: 'offer_id') final  String offerId;
@override@JsonKey(name: 'points_spent') final  int pointsSpent;
@override@JsonKey(name: 'is_welcome_gift') final  bool isWelcomeGift;
@override@JsonKey(name: 'traded_at') final  DateTime tradedAt;

/// Create a copy of RewardTrade
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardTradeCopyWith<_RewardTrade> get copyWith => __$RewardTradeCopyWithImpl<_RewardTrade>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RewardTradeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardTrade&&(identical(other.id, id) || other.id == id)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.offerId, offerId) || other.offerId == offerId)&&(identical(other.pointsSpent, pointsSpent) || other.pointsSpent == pointsSpent)&&(identical(other.isWelcomeGift, isWelcomeGift) || other.isWelcomeGift == isWelcomeGift)&&(identical(other.tradedAt, tradedAt) || other.tradedAt == tradedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ventorId,offerId,pointsSpent,isWelcomeGift,tradedAt);

@override
String toString() {
  return 'RewardTrade(id: $id, ventorId: $ventorId, offerId: $offerId, pointsSpent: $pointsSpent, isWelcomeGift: $isWelcomeGift, tradedAt: $tradedAt)';
}


}

/// @nodoc
abstract mixin class _$RewardTradeCopyWith<$Res> implements $RewardTradeCopyWith<$Res> {
  factory _$RewardTradeCopyWith(_RewardTrade value, $Res Function(_RewardTrade) _then) = __$RewardTradeCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'offer_id') String offerId,@JsonKey(name: 'points_spent') int pointsSpent,@JsonKey(name: 'is_welcome_gift') bool isWelcomeGift,@JsonKey(name: 'traded_at') DateTime tradedAt
});




}
/// @nodoc
class __$RewardTradeCopyWithImpl<$Res>
    implements _$RewardTradeCopyWith<$Res> {
  __$RewardTradeCopyWithImpl(this._self, this._then);

  final _RewardTrade _self;
  final $Res Function(_RewardTrade) _then;

/// Create a copy of RewardTrade
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ventorId = null,Object? offerId = null,Object? pointsSpent = null,Object? isWelcomeGift = null,Object? tradedAt = null,}) {
  return _then(_RewardTrade(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as String,pointsSpent: null == pointsSpent ? _self.pointsSpent : pointsSpent // ignore: cast_nullable_to_non_nullable
as int,isWelcomeGift: null == isWelcomeGift ? _self.isWelcomeGift : isWelcomeGift // ignore: cast_nullable_to_non_nullable
as bool,tradedAt: null == tradedAt ? _self.tradedAt : tradedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
