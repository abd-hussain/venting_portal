// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_feedback.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionFeedback {

 String get id;@JsonKey(name: 'session_id') String get sessionId;@JsonKey(name: 'listener_id') String get listenerId;@JsonKey(name: 'ventor_id') String get ventorId; int get stars;@JsonKey(name: 'felt_heard') bool get feltHeard;@JsonKey(name: 'talk_again') bool get talkAgain;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of SessionFeedback
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionFeedbackCopyWith<SessionFeedback> get copyWith => _$SessionFeedbackCopyWithImpl<SessionFeedback>(this as SessionFeedback, _$identity);

  /// Serializes this SessionFeedback to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionFeedback&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.feltHeard, feltHeard) || other.feltHeard == feltHeard)&&(identical(other.talkAgain, talkAgain) || other.talkAgain == talkAgain)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sessionId,listenerId,ventorId,stars,feltHeard,talkAgain,createdAt);

@override
String toString() {
  return 'SessionFeedback(id: $id, sessionId: $sessionId, listenerId: $listenerId, ventorId: $ventorId, stars: $stars, feltHeard: $feltHeard, talkAgain: $talkAgain, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SessionFeedbackCopyWith<$Res>  {
  factory $SessionFeedbackCopyWith(SessionFeedback value, $Res Function(SessionFeedback) _then) = _$SessionFeedbackCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'session_id') String sessionId,@JsonKey(name: 'listener_id') String listenerId,@JsonKey(name: 'ventor_id') String ventorId, int stars,@JsonKey(name: 'felt_heard') bool feltHeard,@JsonKey(name: 'talk_again') bool talkAgain,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$SessionFeedbackCopyWithImpl<$Res>
    implements $SessionFeedbackCopyWith<$Res> {
  _$SessionFeedbackCopyWithImpl(this._self, this._then);

  final SessionFeedback _self;
  final $Res Function(SessionFeedback) _then;

/// Create a copy of SessionFeedback
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sessionId = null,Object? listenerId = null,Object? ventorId = null,Object? stars = null,Object? feltHeard = null,Object? talkAgain = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,feltHeard: null == feltHeard ? _self.feltHeard : feltHeard // ignore: cast_nullable_to_non_nullable
as bool,talkAgain: null == talkAgain ? _self.talkAgain : talkAgain // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionFeedback].
extension SessionFeedbackPatterns on SessionFeedback {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionFeedback value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionFeedback() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionFeedback value)  $default,){
final _that = this;
switch (_that) {
case _SessionFeedback():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionFeedback value)?  $default,){
final _that = this;
switch (_that) {
case _SessionFeedback() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'session_id')  String sessionId, @JsonKey(name: 'listener_id')  String listenerId, @JsonKey(name: 'ventor_id')  String ventorId,  int stars, @JsonKey(name: 'felt_heard')  bool feltHeard, @JsonKey(name: 'talk_again')  bool talkAgain, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionFeedback() when $default != null:
return $default(_that.id,_that.sessionId,_that.listenerId,_that.ventorId,_that.stars,_that.feltHeard,_that.talkAgain,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'session_id')  String sessionId, @JsonKey(name: 'listener_id')  String listenerId, @JsonKey(name: 'ventor_id')  String ventorId,  int stars, @JsonKey(name: 'felt_heard')  bool feltHeard, @JsonKey(name: 'talk_again')  bool talkAgain, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SessionFeedback():
return $default(_that.id,_that.sessionId,_that.listenerId,_that.ventorId,_that.stars,_that.feltHeard,_that.talkAgain,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'session_id')  String sessionId, @JsonKey(name: 'listener_id')  String listenerId, @JsonKey(name: 'ventor_id')  String ventorId,  int stars, @JsonKey(name: 'felt_heard')  bool feltHeard, @JsonKey(name: 'talk_again')  bool talkAgain, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SessionFeedback() when $default != null:
return $default(_that.id,_that.sessionId,_that.listenerId,_that.ventorId,_that.stars,_that.feltHeard,_that.talkAgain,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionFeedback implements SessionFeedback {
  const _SessionFeedback({required this.id, @JsonKey(name: 'session_id') required this.sessionId, @JsonKey(name: 'listener_id') required this.listenerId, @JsonKey(name: 'ventor_id') required this.ventorId, required this.stars, @JsonKey(name: 'felt_heard') required this.feltHeard, @JsonKey(name: 'talk_again') required this.talkAgain, @JsonKey(name: 'created_at') required this.createdAt});
  factory _SessionFeedback.fromJson(Map<String, dynamic> json) => _$SessionFeedbackFromJson(json);

@override final  String id;
@override@JsonKey(name: 'session_id') final  String sessionId;
@override@JsonKey(name: 'listener_id') final  String listenerId;
@override@JsonKey(name: 'ventor_id') final  String ventorId;
@override final  int stars;
@override@JsonKey(name: 'felt_heard') final  bool feltHeard;
@override@JsonKey(name: 'talk_again') final  bool talkAgain;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of SessionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionFeedbackCopyWith<_SessionFeedback> get copyWith => __$SessionFeedbackCopyWithImpl<_SessionFeedback>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionFeedbackToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionFeedback&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.feltHeard, feltHeard) || other.feltHeard == feltHeard)&&(identical(other.talkAgain, talkAgain) || other.talkAgain == talkAgain)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sessionId,listenerId,ventorId,stars,feltHeard,talkAgain,createdAt);

@override
String toString() {
  return 'SessionFeedback(id: $id, sessionId: $sessionId, listenerId: $listenerId, ventorId: $ventorId, stars: $stars, feltHeard: $feltHeard, talkAgain: $talkAgain, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SessionFeedbackCopyWith<$Res> implements $SessionFeedbackCopyWith<$Res> {
  factory _$SessionFeedbackCopyWith(_SessionFeedback value, $Res Function(_SessionFeedback) _then) = __$SessionFeedbackCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'session_id') String sessionId,@JsonKey(name: 'listener_id') String listenerId,@JsonKey(name: 'ventor_id') String ventorId, int stars,@JsonKey(name: 'felt_heard') bool feltHeard,@JsonKey(name: 'talk_again') bool talkAgain,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$SessionFeedbackCopyWithImpl<$Res>
    implements _$SessionFeedbackCopyWith<$Res> {
  __$SessionFeedbackCopyWithImpl(this._self, this._then);

  final _SessionFeedback _self;
  final $Res Function(_SessionFeedback) _then;

/// Create a copy of SessionFeedback
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sessionId = null,Object? listenerId = null,Object? ventorId = null,Object? stars = null,Object? feltHeard = null,Object? talkAgain = null,Object? createdAt = null,}) {
  return _then(_SessionFeedback(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,feltHeard: null == feltHeard ? _self.feltHeard : feltHeard // ignore: cast_nullable_to_non_nullable
as bool,talkAgain: null == talkAgain ? _self.talkAgain : talkAgain // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
