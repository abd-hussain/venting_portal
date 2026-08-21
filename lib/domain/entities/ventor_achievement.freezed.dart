// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ventor_achievement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VentorAchievement {

@JsonKey(name: 'ventor_id') String get ventorId;@JsonKey(name: 'achievement_id') String get achievementId;@JsonKey(name: 'unlocked_at') DateTime get unlockedAt;
/// Create a copy of VentorAchievement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VentorAchievementCopyWith<VentorAchievement> get copyWith => _$VentorAchievementCopyWithImpl<VentorAchievement>(this as VentorAchievement, _$identity);

  /// Serializes this VentorAchievement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VentorAchievement&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.achievementId, achievementId) || other.achievementId == achievementId)&&(identical(other.unlockedAt, unlockedAt) || other.unlockedAt == unlockedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ventorId,achievementId,unlockedAt);

@override
String toString() {
  return 'VentorAchievement(ventorId: $ventorId, achievementId: $achievementId, unlockedAt: $unlockedAt)';
}


}

/// @nodoc
abstract mixin class $VentorAchievementCopyWith<$Res>  {
  factory $VentorAchievementCopyWith(VentorAchievement value, $Res Function(VentorAchievement) _then) = _$VentorAchievementCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'achievement_id') String achievementId,@JsonKey(name: 'unlocked_at') DateTime unlockedAt
});




}
/// @nodoc
class _$VentorAchievementCopyWithImpl<$Res>
    implements $VentorAchievementCopyWith<$Res> {
  _$VentorAchievementCopyWithImpl(this._self, this._then);

  final VentorAchievement _self;
  final $Res Function(VentorAchievement) _then;

/// Create a copy of VentorAchievement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ventorId = null,Object? achievementId = null,Object? unlockedAt = null,}) {
  return _then(_self.copyWith(
ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,achievementId: null == achievementId ? _self.achievementId : achievementId // ignore: cast_nullable_to_non_nullable
as String,unlockedAt: null == unlockedAt ? _self.unlockedAt : unlockedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [VentorAchievement].
extension VentorAchievementPatterns on VentorAchievement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VentorAchievement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VentorAchievement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VentorAchievement value)  $default,){
final _that = this;
switch (_that) {
case _VentorAchievement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VentorAchievement value)?  $default,){
final _that = this;
switch (_that) {
case _VentorAchievement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'achievement_id')  String achievementId, @JsonKey(name: 'unlocked_at')  DateTime unlockedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VentorAchievement() when $default != null:
return $default(_that.ventorId,_that.achievementId,_that.unlockedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'achievement_id')  String achievementId, @JsonKey(name: 'unlocked_at')  DateTime unlockedAt)  $default,) {final _that = this;
switch (_that) {
case _VentorAchievement():
return $default(_that.ventorId,_that.achievementId,_that.unlockedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'achievement_id')  String achievementId, @JsonKey(name: 'unlocked_at')  DateTime unlockedAt)?  $default,) {final _that = this;
switch (_that) {
case _VentorAchievement() when $default != null:
return $default(_that.ventorId,_that.achievementId,_that.unlockedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VentorAchievement implements VentorAchievement {
  const _VentorAchievement({@JsonKey(name: 'ventor_id') required this.ventorId, @JsonKey(name: 'achievement_id') required this.achievementId, @JsonKey(name: 'unlocked_at') required this.unlockedAt});
  factory _VentorAchievement.fromJson(Map<String, dynamic> json) => _$VentorAchievementFromJson(json);

@override@JsonKey(name: 'ventor_id') final  String ventorId;
@override@JsonKey(name: 'achievement_id') final  String achievementId;
@override@JsonKey(name: 'unlocked_at') final  DateTime unlockedAt;

/// Create a copy of VentorAchievement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VentorAchievementCopyWith<_VentorAchievement> get copyWith => __$VentorAchievementCopyWithImpl<_VentorAchievement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VentorAchievementToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VentorAchievement&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.achievementId, achievementId) || other.achievementId == achievementId)&&(identical(other.unlockedAt, unlockedAt) || other.unlockedAt == unlockedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ventorId,achievementId,unlockedAt);

@override
String toString() {
  return 'VentorAchievement(ventorId: $ventorId, achievementId: $achievementId, unlockedAt: $unlockedAt)';
}


}

/// @nodoc
abstract mixin class _$VentorAchievementCopyWith<$Res> implements $VentorAchievementCopyWith<$Res> {
  factory _$VentorAchievementCopyWith(_VentorAchievement value, $Res Function(_VentorAchievement) _then) = __$VentorAchievementCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'achievement_id') String achievementId,@JsonKey(name: 'unlocked_at') DateTime unlockedAt
});




}
/// @nodoc
class __$VentorAchievementCopyWithImpl<$Res>
    implements _$VentorAchievementCopyWith<$Res> {
  __$VentorAchievementCopyWithImpl(this._self, this._then);

  final _VentorAchievement _self;
  final $Res Function(_VentorAchievement) _then;

/// Create a copy of VentorAchievement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ventorId = null,Object? achievementId = null,Object? unlockedAt = null,}) {
  return _then(_VentorAchievement(
ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,achievementId: null == achievementId ? _self.achievementId : achievementId // ignore: cast_nullable_to_non_nullable
as String,unlockedAt: null == unlockedAt ? _self.unlockedAt : unlockedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
