// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_rating.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionRating {

 String get id;@JsonKey(name: 'session_id') String get sessionId;@JsonKey(name: 'ventor_id') String get ventorId;@JsonKey(name: 'listener_id') String get listenerId; int get stars; String? get review;@JsonKey(name: 'tip_amount') double? get tipAmount;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of SessionRating
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionRatingCopyWith<SessionRating> get copyWith => _$SessionRatingCopyWithImpl<SessionRating>(this as SessionRating, _$identity);

  /// Serializes this SessionRating to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionRating&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.review, review) || other.review == review)&&(identical(other.tipAmount, tipAmount) || other.tipAmount == tipAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sessionId,ventorId,listenerId,stars,review,tipAmount,createdAt);

@override
String toString() {
  return 'SessionRating(id: $id, sessionId: $sessionId, ventorId: $ventorId, listenerId: $listenerId, stars: $stars, review: $review, tipAmount: $tipAmount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SessionRatingCopyWith<$Res>  {
  factory $SessionRatingCopyWith(SessionRating value, $Res Function(SessionRating) _then) = _$SessionRatingCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'session_id') String sessionId,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'listener_id') String listenerId, int stars, String? review,@JsonKey(name: 'tip_amount') double? tipAmount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$SessionRatingCopyWithImpl<$Res>
    implements $SessionRatingCopyWith<$Res> {
  _$SessionRatingCopyWithImpl(this._self, this._then);

  final SessionRating _self;
  final $Res Function(SessionRating) _then;

/// Create a copy of SessionRating
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sessionId = null,Object? ventorId = null,Object? listenerId = null,Object? stars = null,Object? review = freezed,Object? tipAmount = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as String?,tipAmount: freezed == tipAmount ? _self.tipAmount : tipAmount // ignore: cast_nullable_to_non_nullable
as double?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionRating].
extension SessionRatingPatterns on SessionRating {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionRating value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionRating() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionRating value)  $default,){
final _that = this;
switch (_that) {
case _SessionRating():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionRating value)?  $default,){
final _that = this;
switch (_that) {
case _SessionRating() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'session_id')  String sessionId, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'listener_id')  String listenerId,  int stars,  String? review, @JsonKey(name: 'tip_amount')  double? tipAmount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionRating() when $default != null:
return $default(_that.id,_that.sessionId,_that.ventorId,_that.listenerId,_that.stars,_that.review,_that.tipAmount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'session_id')  String sessionId, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'listener_id')  String listenerId,  int stars,  String? review, @JsonKey(name: 'tip_amount')  double? tipAmount, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SessionRating():
return $default(_that.id,_that.sessionId,_that.ventorId,_that.listenerId,_that.stars,_that.review,_that.tipAmount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'session_id')  String sessionId, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'listener_id')  String listenerId,  int stars,  String? review, @JsonKey(name: 'tip_amount')  double? tipAmount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SessionRating() when $default != null:
return $default(_that.id,_that.sessionId,_that.ventorId,_that.listenerId,_that.stars,_that.review,_that.tipAmount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionRating implements SessionRating {
  const _SessionRating({required this.id, @JsonKey(name: 'session_id') required this.sessionId, @JsonKey(name: 'ventor_id') required this.ventorId, @JsonKey(name: 'listener_id') required this.listenerId, required this.stars, this.review, @JsonKey(name: 'tip_amount') this.tipAmount, @JsonKey(name: 'created_at') required this.createdAt});
  factory _SessionRating.fromJson(Map<String, dynamic> json) => _$SessionRatingFromJson(json);

@override final  String id;
@override@JsonKey(name: 'session_id') final  String sessionId;
@override@JsonKey(name: 'ventor_id') final  String ventorId;
@override@JsonKey(name: 'listener_id') final  String listenerId;
@override final  int stars;
@override final  String? review;
@override@JsonKey(name: 'tip_amount') final  double? tipAmount;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of SessionRating
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionRatingCopyWith<_SessionRating> get copyWith => __$SessionRatingCopyWithImpl<_SessionRating>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionRatingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionRating&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.review, review) || other.review == review)&&(identical(other.tipAmount, tipAmount) || other.tipAmount == tipAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sessionId,ventorId,listenerId,stars,review,tipAmount,createdAt);

@override
String toString() {
  return 'SessionRating(id: $id, sessionId: $sessionId, ventorId: $ventorId, listenerId: $listenerId, stars: $stars, review: $review, tipAmount: $tipAmount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SessionRatingCopyWith<$Res> implements $SessionRatingCopyWith<$Res> {
  factory _$SessionRatingCopyWith(_SessionRating value, $Res Function(_SessionRating) _then) = __$SessionRatingCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'session_id') String sessionId,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'listener_id') String listenerId, int stars, String? review,@JsonKey(name: 'tip_amount') double? tipAmount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$SessionRatingCopyWithImpl<$Res>
    implements _$SessionRatingCopyWith<$Res> {
  __$SessionRatingCopyWithImpl(this._self, this._then);

  final _SessionRating _self;
  final $Res Function(_SessionRating) _then;

/// Create a copy of SessionRating
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sessionId = null,Object? ventorId = null,Object? listenerId = null,Object? stars = null,Object? review = freezed,Object? tipAmount = freezed,Object? createdAt = null,}) {
  return _then(_SessionRating(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as String?,tipAmount: freezed == tipAmount ? _self.tipAmount : tipAmount // ignore: cast_nullable_to_non_nullable
as double?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
