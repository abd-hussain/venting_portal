// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LifecycleCount {

@JsonKey(name: 'all_time') int get allTime;@JsonKey(name: 'this_month') int get thisMonth;
/// Create a copy of LifecycleCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LifecycleCountCopyWith<LifecycleCount> get copyWith => _$LifecycleCountCopyWithImpl<LifecycleCount>(this as LifecycleCount, _$identity);

  /// Serializes this LifecycleCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LifecycleCount&&(identical(other.allTime, allTime) || other.allTime == allTime)&&(identical(other.thisMonth, thisMonth) || other.thisMonth == thisMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allTime,thisMonth);

@override
String toString() {
  return 'LifecycleCount(allTime: $allTime, thisMonth: $thisMonth)';
}


}

/// @nodoc
abstract mixin class $LifecycleCountCopyWith<$Res>  {
  factory $LifecycleCountCopyWith(LifecycleCount value, $Res Function(LifecycleCount) _then) = _$LifecycleCountCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'all_time') int allTime,@JsonKey(name: 'this_month') int thisMonth
});




}
/// @nodoc
class _$LifecycleCountCopyWithImpl<$Res>
    implements $LifecycleCountCopyWith<$Res> {
  _$LifecycleCountCopyWithImpl(this._self, this._then);

  final LifecycleCount _self;
  final $Res Function(LifecycleCount) _then;

/// Create a copy of LifecycleCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allTime = null,Object? thisMonth = null,}) {
  return _then(_self.copyWith(
allTime: null == allTime ? _self.allTime : allTime // ignore: cast_nullable_to_non_nullable
as int,thisMonth: null == thisMonth ? _self.thisMonth : thisMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LifecycleCount].
extension LifecycleCountPatterns on LifecycleCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LifecycleCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LifecycleCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LifecycleCount value)  $default,){
final _that = this;
switch (_that) {
case _LifecycleCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LifecycleCount value)?  $default,){
final _that = this;
switch (_that) {
case _LifecycleCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'all_time')  int allTime, @JsonKey(name: 'this_month')  int thisMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LifecycleCount() when $default != null:
return $default(_that.allTime,_that.thisMonth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'all_time')  int allTime, @JsonKey(name: 'this_month')  int thisMonth)  $default,) {final _that = this;
switch (_that) {
case _LifecycleCount():
return $default(_that.allTime,_that.thisMonth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'all_time')  int allTime, @JsonKey(name: 'this_month')  int thisMonth)?  $default,) {final _that = this;
switch (_that) {
case _LifecycleCount() when $default != null:
return $default(_that.allTime,_that.thisMonth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LifecycleCount implements LifecycleCount {
  const _LifecycleCount({@JsonKey(name: 'all_time') this.allTime = 0, @JsonKey(name: 'this_month') this.thisMonth = 0});
  factory _LifecycleCount.fromJson(Map<String, dynamic> json) => _$LifecycleCountFromJson(json);

@override@JsonKey(name: 'all_time') final  int allTime;
@override@JsonKey(name: 'this_month') final  int thisMonth;

/// Create a copy of LifecycleCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LifecycleCountCopyWith<_LifecycleCount> get copyWith => __$LifecycleCountCopyWithImpl<_LifecycleCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LifecycleCountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LifecycleCount&&(identical(other.allTime, allTime) || other.allTime == allTime)&&(identical(other.thisMonth, thisMonth) || other.thisMonth == thisMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allTime,thisMonth);

@override
String toString() {
  return 'LifecycleCount(allTime: $allTime, thisMonth: $thisMonth)';
}


}

/// @nodoc
abstract mixin class _$LifecycleCountCopyWith<$Res> implements $LifecycleCountCopyWith<$Res> {
  factory _$LifecycleCountCopyWith(_LifecycleCount value, $Res Function(_LifecycleCount) _then) = __$LifecycleCountCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'all_time') int allTime,@JsonKey(name: 'this_month') int thisMonth
});




}
/// @nodoc
class __$LifecycleCountCopyWithImpl<$Res>
    implements _$LifecycleCountCopyWith<$Res> {
  __$LifecycleCountCopyWithImpl(this._self, this._then);

  final _LifecycleCount _self;
  final $Res Function(_LifecycleCount) _then;

/// Create a copy of LifecycleCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allTime = null,Object? thisMonth = null,}) {
  return _then(_LifecycleCount(
allTime: null == allTime ? _self.allTime : allTime // ignore: cast_nullable_to_non_nullable
as int,thisMonth: null == thisMonth ? _self.thisMonth : thisMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LifecycleByRole {

 LifecycleCount? get ventor; LifecycleCount? get listener;
/// Create a copy of LifecycleByRole
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LifecycleByRoleCopyWith<LifecycleByRole> get copyWith => _$LifecycleByRoleCopyWithImpl<LifecycleByRole>(this as LifecycleByRole, _$identity);

  /// Serializes this LifecycleByRole to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LifecycleByRole&&(identical(other.ventor, ventor) || other.ventor == ventor)&&(identical(other.listener, listener) || other.listener == listener));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ventor,listener);

@override
String toString() {
  return 'LifecycleByRole(ventor: $ventor, listener: $listener)';
}


}

/// @nodoc
abstract mixin class $LifecycleByRoleCopyWith<$Res>  {
  factory $LifecycleByRoleCopyWith(LifecycleByRole value, $Res Function(LifecycleByRole) _then) = _$LifecycleByRoleCopyWithImpl;
@useResult
$Res call({
 LifecycleCount? ventor, LifecycleCount? listener
});


$LifecycleCountCopyWith<$Res>? get ventor;$LifecycleCountCopyWith<$Res>? get listener;

}
/// @nodoc
class _$LifecycleByRoleCopyWithImpl<$Res>
    implements $LifecycleByRoleCopyWith<$Res> {
  _$LifecycleByRoleCopyWithImpl(this._self, this._then);

  final LifecycleByRole _self;
  final $Res Function(LifecycleByRole) _then;

/// Create a copy of LifecycleByRole
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ventor = freezed,Object? listener = freezed,}) {
  return _then(_self.copyWith(
ventor: freezed == ventor ? _self.ventor : ventor // ignore: cast_nullable_to_non_nullable
as LifecycleCount?,listener: freezed == listener ? _self.listener : listener // ignore: cast_nullable_to_non_nullable
as LifecycleCount?,
  ));
}
/// Create a copy of LifecycleByRole
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleCountCopyWith<$Res>? get ventor {
    if (_self.ventor == null) {
    return null;
  }

  return $LifecycleCountCopyWith<$Res>(_self.ventor!, (value) {
    return _then(_self.copyWith(ventor: value));
  });
}/// Create a copy of LifecycleByRole
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleCountCopyWith<$Res>? get listener {
    if (_self.listener == null) {
    return null;
  }

  return $LifecycleCountCopyWith<$Res>(_self.listener!, (value) {
    return _then(_self.copyWith(listener: value));
  });
}
}


/// Adds pattern-matching-related methods to [LifecycleByRole].
extension LifecycleByRolePatterns on LifecycleByRole {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LifecycleByRole value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LifecycleByRole() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LifecycleByRole value)  $default,){
final _that = this;
switch (_that) {
case _LifecycleByRole():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LifecycleByRole value)?  $default,){
final _that = this;
switch (_that) {
case _LifecycleByRole() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LifecycleCount? ventor,  LifecycleCount? listener)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LifecycleByRole() when $default != null:
return $default(_that.ventor,_that.listener);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LifecycleCount? ventor,  LifecycleCount? listener)  $default,) {final _that = this;
switch (_that) {
case _LifecycleByRole():
return $default(_that.ventor,_that.listener);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LifecycleCount? ventor,  LifecycleCount? listener)?  $default,) {final _that = this;
switch (_that) {
case _LifecycleByRole() when $default != null:
return $default(_that.ventor,_that.listener);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LifecycleByRole implements LifecycleByRole {
  const _LifecycleByRole({this.ventor, this.listener});
  factory _LifecycleByRole.fromJson(Map<String, dynamic> json) => _$LifecycleByRoleFromJson(json);

@override final  LifecycleCount? ventor;
@override final  LifecycleCount? listener;

/// Create a copy of LifecycleByRole
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LifecycleByRoleCopyWith<_LifecycleByRole> get copyWith => __$LifecycleByRoleCopyWithImpl<_LifecycleByRole>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LifecycleByRoleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LifecycleByRole&&(identical(other.ventor, ventor) || other.ventor == ventor)&&(identical(other.listener, listener) || other.listener == listener));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ventor,listener);

@override
String toString() {
  return 'LifecycleByRole(ventor: $ventor, listener: $listener)';
}


}

/// @nodoc
abstract mixin class _$LifecycleByRoleCopyWith<$Res> implements $LifecycleByRoleCopyWith<$Res> {
  factory _$LifecycleByRoleCopyWith(_LifecycleByRole value, $Res Function(_LifecycleByRole) _then) = __$LifecycleByRoleCopyWithImpl;
@override @useResult
$Res call({
 LifecycleCount? ventor, LifecycleCount? listener
});


@override $LifecycleCountCopyWith<$Res>? get ventor;@override $LifecycleCountCopyWith<$Res>? get listener;

}
/// @nodoc
class __$LifecycleByRoleCopyWithImpl<$Res>
    implements _$LifecycleByRoleCopyWith<$Res> {
  __$LifecycleByRoleCopyWithImpl(this._self, this._then);

  final _LifecycleByRole _self;
  final $Res Function(_LifecycleByRole) _then;

/// Create a copy of LifecycleByRole
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ventor = freezed,Object? listener = freezed,}) {
  return _then(_LifecycleByRole(
ventor: freezed == ventor ? _self.ventor : ventor // ignore: cast_nullable_to_non_nullable
as LifecycleCount?,listener: freezed == listener ? _self.listener : listener // ignore: cast_nullable_to_non_nullable
as LifecycleCount?,
  ));
}

/// Create a copy of LifecycleByRole
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleCountCopyWith<$Res>? get ventor {
    if (_self.ventor == null) {
    return null;
  }

  return $LifecycleCountCopyWith<$Res>(_self.ventor!, (value) {
    return _then(_self.copyWith(ventor: value));
  });
}/// Create a copy of LifecycleByRole
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleCountCopyWith<$Res>? get listener {
    if (_self.listener == null) {
    return null;
  }

  return $LifecycleCountCopyWith<$Res>(_self.listener!, (value) {
    return _then(_self.copyWith(listener: value));
  });
}
}


/// @nodoc
mixin _$LifecycleMetric {

@JsonKey(name: 'all_time') int get allTime;@JsonKey(name: 'this_month') int get thisMonth;@JsonKey(name: 'by_role') LifecycleByRole? get byRole;
/// Create a copy of LifecycleMetric
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LifecycleMetricCopyWith<LifecycleMetric> get copyWith => _$LifecycleMetricCopyWithImpl<LifecycleMetric>(this as LifecycleMetric, _$identity);

  /// Serializes this LifecycleMetric to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LifecycleMetric&&(identical(other.allTime, allTime) || other.allTime == allTime)&&(identical(other.thisMonth, thisMonth) || other.thisMonth == thisMonth)&&(identical(other.byRole, byRole) || other.byRole == byRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allTime,thisMonth,byRole);

@override
String toString() {
  return 'LifecycleMetric(allTime: $allTime, thisMonth: $thisMonth, byRole: $byRole)';
}


}

/// @nodoc
abstract mixin class $LifecycleMetricCopyWith<$Res>  {
  factory $LifecycleMetricCopyWith(LifecycleMetric value, $Res Function(LifecycleMetric) _then) = _$LifecycleMetricCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'all_time') int allTime,@JsonKey(name: 'this_month') int thisMonth,@JsonKey(name: 'by_role') LifecycleByRole? byRole
});


$LifecycleByRoleCopyWith<$Res>? get byRole;

}
/// @nodoc
class _$LifecycleMetricCopyWithImpl<$Res>
    implements $LifecycleMetricCopyWith<$Res> {
  _$LifecycleMetricCopyWithImpl(this._self, this._then);

  final LifecycleMetric _self;
  final $Res Function(LifecycleMetric) _then;

/// Create a copy of LifecycleMetric
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? allTime = null,Object? thisMonth = null,Object? byRole = freezed,}) {
  return _then(_self.copyWith(
allTime: null == allTime ? _self.allTime : allTime // ignore: cast_nullable_to_non_nullable
as int,thisMonth: null == thisMonth ? _self.thisMonth : thisMonth // ignore: cast_nullable_to_non_nullable
as int,byRole: freezed == byRole ? _self.byRole : byRole // ignore: cast_nullable_to_non_nullable
as LifecycleByRole?,
  ));
}
/// Create a copy of LifecycleMetric
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleByRoleCopyWith<$Res>? get byRole {
    if (_self.byRole == null) {
    return null;
  }

  return $LifecycleByRoleCopyWith<$Res>(_self.byRole!, (value) {
    return _then(_self.copyWith(byRole: value));
  });
}
}


/// Adds pattern-matching-related methods to [LifecycleMetric].
extension LifecycleMetricPatterns on LifecycleMetric {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LifecycleMetric value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LifecycleMetric() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LifecycleMetric value)  $default,){
final _that = this;
switch (_that) {
case _LifecycleMetric():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LifecycleMetric value)?  $default,){
final _that = this;
switch (_that) {
case _LifecycleMetric() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'all_time')  int allTime, @JsonKey(name: 'this_month')  int thisMonth, @JsonKey(name: 'by_role')  LifecycleByRole? byRole)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LifecycleMetric() when $default != null:
return $default(_that.allTime,_that.thisMonth,_that.byRole);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'all_time')  int allTime, @JsonKey(name: 'this_month')  int thisMonth, @JsonKey(name: 'by_role')  LifecycleByRole? byRole)  $default,) {final _that = this;
switch (_that) {
case _LifecycleMetric():
return $default(_that.allTime,_that.thisMonth,_that.byRole);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'all_time')  int allTime, @JsonKey(name: 'this_month')  int thisMonth, @JsonKey(name: 'by_role')  LifecycleByRole? byRole)?  $default,) {final _that = this;
switch (_that) {
case _LifecycleMetric() when $default != null:
return $default(_that.allTime,_that.thisMonth,_that.byRole);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LifecycleMetric implements LifecycleMetric {
  const _LifecycleMetric({@JsonKey(name: 'all_time') this.allTime = 0, @JsonKey(name: 'this_month') this.thisMonth = 0, @JsonKey(name: 'by_role') this.byRole});
  factory _LifecycleMetric.fromJson(Map<String, dynamic> json) => _$LifecycleMetricFromJson(json);

@override@JsonKey(name: 'all_time') final  int allTime;
@override@JsonKey(name: 'this_month') final  int thisMonth;
@override@JsonKey(name: 'by_role') final  LifecycleByRole? byRole;

/// Create a copy of LifecycleMetric
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LifecycleMetricCopyWith<_LifecycleMetric> get copyWith => __$LifecycleMetricCopyWithImpl<_LifecycleMetric>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LifecycleMetricToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LifecycleMetric&&(identical(other.allTime, allTime) || other.allTime == allTime)&&(identical(other.thisMonth, thisMonth) || other.thisMonth == thisMonth)&&(identical(other.byRole, byRole) || other.byRole == byRole));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,allTime,thisMonth,byRole);

@override
String toString() {
  return 'LifecycleMetric(allTime: $allTime, thisMonth: $thisMonth, byRole: $byRole)';
}


}

/// @nodoc
abstract mixin class _$LifecycleMetricCopyWith<$Res> implements $LifecycleMetricCopyWith<$Res> {
  factory _$LifecycleMetricCopyWith(_LifecycleMetric value, $Res Function(_LifecycleMetric) _then) = __$LifecycleMetricCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'all_time') int allTime,@JsonKey(name: 'this_month') int thisMonth,@JsonKey(name: 'by_role') LifecycleByRole? byRole
});


@override $LifecycleByRoleCopyWith<$Res>? get byRole;

}
/// @nodoc
class __$LifecycleMetricCopyWithImpl<$Res>
    implements _$LifecycleMetricCopyWith<$Res> {
  __$LifecycleMetricCopyWithImpl(this._self, this._then);

  final _LifecycleMetric _self;
  final $Res Function(_LifecycleMetric) _then;

/// Create a copy of LifecycleMetric
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? allTime = null,Object? thisMonth = null,Object? byRole = freezed,}) {
  return _then(_LifecycleMetric(
allTime: null == allTime ? _self.allTime : allTime // ignore: cast_nullable_to_non_nullable
as int,thisMonth: null == thisMonth ? _self.thisMonth : thisMonth // ignore: cast_nullable_to_non_nullable
as int,byRole: freezed == byRole ? _self.byRole : byRole // ignore: cast_nullable_to_non_nullable
as LifecycleByRole?,
  ));
}

/// Create a copy of LifecycleMetric
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleByRoleCopyWith<$Res>? get byRole {
    if (_self.byRole == null) {
    return null;
  }

  return $LifecycleByRoleCopyWith<$Res>(_self.byRole!, (value) {
    return _then(_self.copyWith(byRole: value));
  });
}
}


/// @nodoc
mixin _$UserLifecycleStats {

 LifecycleMetric get registrations;@JsonKey(name: 'account_deletions') LifecycleMetric get accountDeletions;@JsonKey(name: 'net_this_month') int get netThisMonth;
/// Create a copy of UserLifecycleStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserLifecycleStatsCopyWith<UserLifecycleStats> get copyWith => _$UserLifecycleStatsCopyWithImpl<UserLifecycleStats>(this as UserLifecycleStats, _$identity);

  /// Serializes this UserLifecycleStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserLifecycleStats&&(identical(other.registrations, registrations) || other.registrations == registrations)&&(identical(other.accountDeletions, accountDeletions) || other.accountDeletions == accountDeletions)&&(identical(other.netThisMonth, netThisMonth) || other.netThisMonth == netThisMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,registrations,accountDeletions,netThisMonth);

@override
String toString() {
  return 'UserLifecycleStats(registrations: $registrations, accountDeletions: $accountDeletions, netThisMonth: $netThisMonth)';
}


}

/// @nodoc
abstract mixin class $UserLifecycleStatsCopyWith<$Res>  {
  factory $UserLifecycleStatsCopyWith(UserLifecycleStats value, $Res Function(UserLifecycleStats) _then) = _$UserLifecycleStatsCopyWithImpl;
@useResult
$Res call({
 LifecycleMetric registrations,@JsonKey(name: 'account_deletions') LifecycleMetric accountDeletions,@JsonKey(name: 'net_this_month') int netThisMonth
});


$LifecycleMetricCopyWith<$Res> get registrations;$LifecycleMetricCopyWith<$Res> get accountDeletions;

}
/// @nodoc
class _$UserLifecycleStatsCopyWithImpl<$Res>
    implements $UserLifecycleStatsCopyWith<$Res> {
  _$UserLifecycleStatsCopyWithImpl(this._self, this._then);

  final UserLifecycleStats _self;
  final $Res Function(UserLifecycleStats) _then;

/// Create a copy of UserLifecycleStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? registrations = null,Object? accountDeletions = null,Object? netThisMonth = null,}) {
  return _then(_self.copyWith(
registrations: null == registrations ? _self.registrations : registrations // ignore: cast_nullable_to_non_nullable
as LifecycleMetric,accountDeletions: null == accountDeletions ? _self.accountDeletions : accountDeletions // ignore: cast_nullable_to_non_nullable
as LifecycleMetric,netThisMonth: null == netThisMonth ? _self.netThisMonth : netThisMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of UserLifecycleStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleMetricCopyWith<$Res> get registrations {
  
  return $LifecycleMetricCopyWith<$Res>(_self.registrations, (value) {
    return _then(_self.copyWith(registrations: value));
  });
}/// Create a copy of UserLifecycleStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleMetricCopyWith<$Res> get accountDeletions {
  
  return $LifecycleMetricCopyWith<$Res>(_self.accountDeletions, (value) {
    return _then(_self.copyWith(accountDeletions: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserLifecycleStats].
extension UserLifecycleStatsPatterns on UserLifecycleStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserLifecycleStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserLifecycleStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserLifecycleStats value)  $default,){
final _that = this;
switch (_that) {
case _UserLifecycleStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserLifecycleStats value)?  $default,){
final _that = this;
switch (_that) {
case _UserLifecycleStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LifecycleMetric registrations, @JsonKey(name: 'account_deletions')  LifecycleMetric accountDeletions, @JsonKey(name: 'net_this_month')  int netThisMonth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserLifecycleStats() when $default != null:
return $default(_that.registrations,_that.accountDeletions,_that.netThisMonth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LifecycleMetric registrations, @JsonKey(name: 'account_deletions')  LifecycleMetric accountDeletions, @JsonKey(name: 'net_this_month')  int netThisMonth)  $default,) {final _that = this;
switch (_that) {
case _UserLifecycleStats():
return $default(_that.registrations,_that.accountDeletions,_that.netThisMonth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LifecycleMetric registrations, @JsonKey(name: 'account_deletions')  LifecycleMetric accountDeletions, @JsonKey(name: 'net_this_month')  int netThisMonth)?  $default,) {final _that = this;
switch (_that) {
case _UserLifecycleStats() when $default != null:
return $default(_that.registrations,_that.accountDeletions,_that.netThisMonth);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserLifecycleStats implements UserLifecycleStats {
  const _UserLifecycleStats({required this.registrations, @JsonKey(name: 'account_deletions') required this.accountDeletions, @JsonKey(name: 'net_this_month') this.netThisMonth = 0});
  factory _UserLifecycleStats.fromJson(Map<String, dynamic> json) => _$UserLifecycleStatsFromJson(json);

@override final  LifecycleMetric registrations;
@override@JsonKey(name: 'account_deletions') final  LifecycleMetric accountDeletions;
@override@JsonKey(name: 'net_this_month') final  int netThisMonth;

/// Create a copy of UserLifecycleStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserLifecycleStatsCopyWith<_UserLifecycleStats> get copyWith => __$UserLifecycleStatsCopyWithImpl<_UserLifecycleStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserLifecycleStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserLifecycleStats&&(identical(other.registrations, registrations) || other.registrations == registrations)&&(identical(other.accountDeletions, accountDeletions) || other.accountDeletions == accountDeletions)&&(identical(other.netThisMonth, netThisMonth) || other.netThisMonth == netThisMonth));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,registrations,accountDeletions,netThisMonth);

@override
String toString() {
  return 'UserLifecycleStats(registrations: $registrations, accountDeletions: $accountDeletions, netThisMonth: $netThisMonth)';
}


}

/// @nodoc
abstract mixin class _$UserLifecycleStatsCopyWith<$Res> implements $UserLifecycleStatsCopyWith<$Res> {
  factory _$UserLifecycleStatsCopyWith(_UserLifecycleStats value, $Res Function(_UserLifecycleStats) _then) = __$UserLifecycleStatsCopyWithImpl;
@override @useResult
$Res call({
 LifecycleMetric registrations,@JsonKey(name: 'account_deletions') LifecycleMetric accountDeletions,@JsonKey(name: 'net_this_month') int netThisMonth
});


@override $LifecycleMetricCopyWith<$Res> get registrations;@override $LifecycleMetricCopyWith<$Res> get accountDeletions;

}
/// @nodoc
class __$UserLifecycleStatsCopyWithImpl<$Res>
    implements _$UserLifecycleStatsCopyWith<$Res> {
  __$UserLifecycleStatsCopyWithImpl(this._self, this._then);

  final _UserLifecycleStats _self;
  final $Res Function(_UserLifecycleStats) _then;

/// Create a copy of UserLifecycleStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? registrations = null,Object? accountDeletions = null,Object? netThisMonth = null,}) {
  return _then(_UserLifecycleStats(
registrations: null == registrations ? _self.registrations : registrations // ignore: cast_nullable_to_non_nullable
as LifecycleMetric,accountDeletions: null == accountDeletions ? _self.accountDeletions : accountDeletions // ignore: cast_nullable_to_non_nullable
as LifecycleMetric,netThisMonth: null == netThisMonth ? _self.netThisMonth : netThisMonth // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of UserLifecycleStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleMetricCopyWith<$Res> get registrations {
  
  return $LifecycleMetricCopyWith<$Res>(_self.registrations, (value) {
    return _then(_self.copyWith(registrations: value));
  });
}/// Create a copy of UserLifecycleStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LifecycleMetricCopyWith<$Res> get accountDeletions {
  
  return $LifecycleMetricCopyWith<$Res>(_self.accountDeletions, (value) {
    return _then(_self.copyWith(accountDeletions: value));
  });
}
}


/// @nodoc
mixin _$OverviewStats {

 int get users;@JsonKey(name: 'sessions_today') int get sessionsToday; double get gmv;@JsonKey(name: 'pending_reviews') int get pendingReviews;@JsonKey(name: 'open_reports') int get openReports;@JsonKey(name: 'user_lifecycle') UserLifecycleStats? get userLifecycle;
/// Create a copy of OverviewStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewStatsCopyWith<OverviewStats> get copyWith => _$OverviewStatsCopyWithImpl<OverviewStats>(this as OverviewStats, _$identity);

  /// Serializes this OverviewStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewStats&&(identical(other.users, users) || other.users == users)&&(identical(other.sessionsToday, sessionsToday) || other.sessionsToday == sessionsToday)&&(identical(other.gmv, gmv) || other.gmv == gmv)&&(identical(other.pendingReviews, pendingReviews) || other.pendingReviews == pendingReviews)&&(identical(other.openReports, openReports) || other.openReports == openReports)&&(identical(other.userLifecycle, userLifecycle) || other.userLifecycle == userLifecycle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,users,sessionsToday,gmv,pendingReviews,openReports,userLifecycle);

@override
String toString() {
  return 'OverviewStats(users: $users, sessionsToday: $sessionsToday, gmv: $gmv, pendingReviews: $pendingReviews, openReports: $openReports, userLifecycle: $userLifecycle)';
}


}

/// @nodoc
abstract mixin class $OverviewStatsCopyWith<$Res>  {
  factory $OverviewStatsCopyWith(OverviewStats value, $Res Function(OverviewStats) _then) = _$OverviewStatsCopyWithImpl;
@useResult
$Res call({
 int users,@JsonKey(name: 'sessions_today') int sessionsToday, double gmv,@JsonKey(name: 'pending_reviews') int pendingReviews,@JsonKey(name: 'open_reports') int openReports,@JsonKey(name: 'user_lifecycle') UserLifecycleStats? userLifecycle
});


$UserLifecycleStatsCopyWith<$Res>? get userLifecycle;

}
/// @nodoc
class _$OverviewStatsCopyWithImpl<$Res>
    implements $OverviewStatsCopyWith<$Res> {
  _$OverviewStatsCopyWithImpl(this._self, this._then);

  final OverviewStats _self;
  final $Res Function(OverviewStats) _then;

/// Create a copy of OverviewStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? users = null,Object? sessionsToday = null,Object? gmv = null,Object? pendingReviews = null,Object? openReports = null,Object? userLifecycle = freezed,}) {
  return _then(_self.copyWith(
users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,sessionsToday: null == sessionsToday ? _self.sessionsToday : sessionsToday // ignore: cast_nullable_to_non_nullable
as int,gmv: null == gmv ? _self.gmv : gmv // ignore: cast_nullable_to_non_nullable
as double,pendingReviews: null == pendingReviews ? _self.pendingReviews : pendingReviews // ignore: cast_nullable_to_non_nullable
as int,openReports: null == openReports ? _self.openReports : openReports // ignore: cast_nullable_to_non_nullable
as int,userLifecycle: freezed == userLifecycle ? _self.userLifecycle : userLifecycle // ignore: cast_nullable_to_non_nullable
as UserLifecycleStats?,
  ));
}
/// Create a copy of OverviewStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserLifecycleStatsCopyWith<$Res>? get userLifecycle {
    if (_self.userLifecycle == null) {
    return null;
  }

  return $UserLifecycleStatsCopyWith<$Res>(_self.userLifecycle!, (value) {
    return _then(_self.copyWith(userLifecycle: value));
  });
}
}


/// Adds pattern-matching-related methods to [OverviewStats].
extension OverviewStatsPatterns on OverviewStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewStats value)  $default,){
final _that = this;
switch (_that) {
case _OverviewStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewStats value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int users, @JsonKey(name: 'sessions_today')  int sessionsToday,  double gmv, @JsonKey(name: 'pending_reviews')  int pendingReviews, @JsonKey(name: 'open_reports')  int openReports, @JsonKey(name: 'user_lifecycle')  UserLifecycleStats? userLifecycle)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewStats() when $default != null:
return $default(_that.users,_that.sessionsToday,_that.gmv,_that.pendingReviews,_that.openReports,_that.userLifecycle);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int users, @JsonKey(name: 'sessions_today')  int sessionsToday,  double gmv, @JsonKey(name: 'pending_reviews')  int pendingReviews, @JsonKey(name: 'open_reports')  int openReports, @JsonKey(name: 'user_lifecycle')  UserLifecycleStats? userLifecycle)  $default,) {final _that = this;
switch (_that) {
case _OverviewStats():
return $default(_that.users,_that.sessionsToday,_that.gmv,_that.pendingReviews,_that.openReports,_that.userLifecycle);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int users, @JsonKey(name: 'sessions_today')  int sessionsToday,  double gmv, @JsonKey(name: 'pending_reviews')  int pendingReviews, @JsonKey(name: 'open_reports')  int openReports, @JsonKey(name: 'user_lifecycle')  UserLifecycleStats? userLifecycle)?  $default,) {final _that = this;
switch (_that) {
case _OverviewStats() when $default != null:
return $default(_that.users,_that.sessionsToday,_that.gmv,_that.pendingReviews,_that.openReports,_that.userLifecycle);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewStats implements OverviewStats {
  const _OverviewStats({this.users = 0, @JsonKey(name: 'sessions_today') this.sessionsToday = 0, this.gmv = 0, @JsonKey(name: 'pending_reviews') this.pendingReviews = 0, @JsonKey(name: 'open_reports') this.openReports = 0, @JsonKey(name: 'user_lifecycle') this.userLifecycle});
  factory _OverviewStats.fromJson(Map<String, dynamic> json) => _$OverviewStatsFromJson(json);

@override@JsonKey() final  int users;
@override@JsonKey(name: 'sessions_today') final  int sessionsToday;
@override@JsonKey() final  double gmv;
@override@JsonKey(name: 'pending_reviews') final  int pendingReviews;
@override@JsonKey(name: 'open_reports') final  int openReports;
@override@JsonKey(name: 'user_lifecycle') final  UserLifecycleStats? userLifecycle;

/// Create a copy of OverviewStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewStatsCopyWith<_OverviewStats> get copyWith => __$OverviewStatsCopyWithImpl<_OverviewStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewStats&&(identical(other.users, users) || other.users == users)&&(identical(other.sessionsToday, sessionsToday) || other.sessionsToday == sessionsToday)&&(identical(other.gmv, gmv) || other.gmv == gmv)&&(identical(other.pendingReviews, pendingReviews) || other.pendingReviews == pendingReviews)&&(identical(other.openReports, openReports) || other.openReports == openReports)&&(identical(other.userLifecycle, userLifecycle) || other.userLifecycle == userLifecycle));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,users,sessionsToday,gmv,pendingReviews,openReports,userLifecycle);

@override
String toString() {
  return 'OverviewStats(users: $users, sessionsToday: $sessionsToday, gmv: $gmv, pendingReviews: $pendingReviews, openReports: $openReports, userLifecycle: $userLifecycle)';
}


}

/// @nodoc
abstract mixin class _$OverviewStatsCopyWith<$Res> implements $OverviewStatsCopyWith<$Res> {
  factory _$OverviewStatsCopyWith(_OverviewStats value, $Res Function(_OverviewStats) _then) = __$OverviewStatsCopyWithImpl;
@override @useResult
$Res call({
 int users,@JsonKey(name: 'sessions_today') int sessionsToday, double gmv,@JsonKey(name: 'pending_reviews') int pendingReviews,@JsonKey(name: 'open_reports') int openReports,@JsonKey(name: 'user_lifecycle') UserLifecycleStats? userLifecycle
});


@override $UserLifecycleStatsCopyWith<$Res>? get userLifecycle;

}
/// @nodoc
class __$OverviewStatsCopyWithImpl<$Res>
    implements _$OverviewStatsCopyWith<$Res> {
  __$OverviewStatsCopyWithImpl(this._self, this._then);

  final _OverviewStats _self;
  final $Res Function(_OverviewStats) _then;

/// Create a copy of OverviewStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? users = null,Object? sessionsToday = null,Object? gmv = null,Object? pendingReviews = null,Object? openReports = null,Object? userLifecycle = freezed,}) {
  return _then(_OverviewStats(
users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as int,sessionsToday: null == sessionsToday ? _self.sessionsToday : sessionsToday // ignore: cast_nullable_to_non_nullable
as int,gmv: null == gmv ? _self.gmv : gmv // ignore: cast_nullable_to_non_nullable
as double,pendingReviews: null == pendingReviews ? _self.pendingReviews : pendingReviews // ignore: cast_nullable_to_non_nullable
as int,openReports: null == openReports ? _self.openReports : openReports // ignore: cast_nullable_to_non_nullable
as int,userLifecycle: freezed == userLifecycle ? _self.userLifecycle : userLifecycle // ignore: cast_nullable_to_non_nullable
as UserLifecycleStats?,
  ));
}

/// Create a copy of OverviewStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserLifecycleStatsCopyWith<$Res>? get userLifecycle {
    if (_self.userLifecycle == null) {
    return null;
  }

  return $UserLifecycleStatsCopyWith<$Res>(_self.userLifecycle!, (value) {
    return _then(_self.copyWith(userLifecycle: value));
  });
}
}


/// @nodoc
mixin _$StatNamedCount {

 String get name; int get count;
/// Create a copy of StatNamedCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatNamedCountCopyWith<StatNamedCount> get copyWith => _$StatNamedCountCopyWithImpl<StatNamedCount>(this as StatNamedCount, _$identity);

  /// Serializes this StatNamedCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatNamedCount&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,count);

@override
String toString() {
  return 'StatNamedCount(name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class $StatNamedCountCopyWith<$Res>  {
  factory $StatNamedCountCopyWith(StatNamedCount value, $Res Function(StatNamedCount) _then) = _$StatNamedCountCopyWithImpl;
@useResult
$Res call({
 String name, int count
});




}
/// @nodoc
class _$StatNamedCountCopyWithImpl<$Res>
    implements $StatNamedCountCopyWith<$Res> {
  _$StatNamedCountCopyWithImpl(this._self, this._then);

  final StatNamedCount _self;
  final $Res Function(StatNamedCount) _then;

/// Create a copy of StatNamedCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? count = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StatNamedCount].
extension StatNamedCountPatterns on StatNamedCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StatNamedCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StatNamedCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StatNamedCount value)  $default,){
final _that = this;
switch (_that) {
case _StatNamedCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StatNamedCount value)?  $default,){
final _that = this;
switch (_that) {
case _StatNamedCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StatNamedCount() when $default != null:
return $default(_that.name,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int count)  $default,) {final _that = this;
switch (_that) {
case _StatNamedCount():
return $default(_that.name,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int count)?  $default,) {final _that = this;
switch (_that) {
case _StatNamedCount() when $default != null:
return $default(_that.name,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StatNamedCount implements StatNamedCount {
  const _StatNamedCount({required this.name, this.count = 0});
  factory _StatNamedCount.fromJson(Map<String, dynamic> json) => _$StatNamedCountFromJson(json);

@override final  String name;
@override@JsonKey() final  int count;

/// Create a copy of StatNamedCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatNamedCountCopyWith<_StatNamedCount> get copyWith => __$StatNamedCountCopyWithImpl<_StatNamedCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatNamedCountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatNamedCount&&(identical(other.name, name) || other.name == name)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,count);

@override
String toString() {
  return 'StatNamedCount(name: $name, count: $count)';
}


}

/// @nodoc
abstract mixin class _$StatNamedCountCopyWith<$Res> implements $StatNamedCountCopyWith<$Res> {
  factory _$StatNamedCountCopyWith(_StatNamedCount value, $Res Function(_StatNamedCount) _then) = __$StatNamedCountCopyWithImpl;
@override @useResult
$Res call({
 String name, int count
});




}
/// @nodoc
class __$StatNamedCountCopyWithImpl<$Res>
    implements _$StatNamedCountCopyWith<$Res> {
  __$StatNamedCountCopyWithImpl(this._self, this._then);

  final _StatNamedCount _self;
  final $Res Function(_StatNamedCount) _then;

/// Create a copy of StatNamedCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? count = null,}) {
  return _then(_StatNamedCount(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$UsersBucket {

 DateTime get period; int get ventors; int get listeners; int get total;
/// Create a copy of UsersBucket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersBucketCopyWith<UsersBucket> get copyWith => _$UsersBucketCopyWithImpl<UsersBucket>(this as UsersBucket, _$identity);

  /// Serializes this UsersBucket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersBucket&&(identical(other.period, period) || other.period == period)&&(identical(other.ventors, ventors) || other.ventors == ventors)&&(identical(other.listeners, listeners) || other.listeners == listeners)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,period,ventors,listeners,total);

@override
String toString() {
  return 'UsersBucket(period: $period, ventors: $ventors, listeners: $listeners, total: $total)';
}


}

/// @nodoc
abstract mixin class $UsersBucketCopyWith<$Res>  {
  factory $UsersBucketCopyWith(UsersBucket value, $Res Function(UsersBucket) _then) = _$UsersBucketCopyWithImpl;
@useResult
$Res call({
 DateTime period, int ventors, int listeners, int total
});




}
/// @nodoc
class _$UsersBucketCopyWithImpl<$Res>
    implements $UsersBucketCopyWith<$Res> {
  _$UsersBucketCopyWithImpl(this._self, this._then);

  final UsersBucket _self;
  final $Res Function(UsersBucket) _then;

/// Create a copy of UsersBucket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? ventors = null,Object? listeners = null,Object? total = null,}) {
  return _then(_self.copyWith(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as DateTime,ventors: null == ventors ? _self.ventors : ventors // ignore: cast_nullable_to_non_nullable
as int,listeners: null == listeners ? _self.listeners : listeners // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UsersBucket].
extension UsersBucketPatterns on UsersBucket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UsersBucket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UsersBucket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UsersBucket value)  $default,){
final _that = this;
switch (_that) {
case _UsersBucket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UsersBucket value)?  $default,){
final _that = this;
switch (_that) {
case _UsersBucket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime period,  int ventors,  int listeners,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UsersBucket() when $default != null:
return $default(_that.period,_that.ventors,_that.listeners,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime period,  int ventors,  int listeners,  int total)  $default,) {final _that = this;
switch (_that) {
case _UsersBucket():
return $default(_that.period,_that.ventors,_that.listeners,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime period,  int ventors,  int listeners,  int total)?  $default,) {final _that = this;
switch (_that) {
case _UsersBucket() when $default != null:
return $default(_that.period,_that.ventors,_that.listeners,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UsersBucket implements UsersBucket {
  const _UsersBucket({required this.period, this.ventors = 0, this.listeners = 0, this.total = 0});
  factory _UsersBucket.fromJson(Map<String, dynamic> json) => _$UsersBucketFromJson(json);

@override final  DateTime period;
@override@JsonKey() final  int ventors;
@override@JsonKey() final  int listeners;
@override@JsonKey() final  int total;

/// Create a copy of UsersBucket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UsersBucketCopyWith<_UsersBucket> get copyWith => __$UsersBucketCopyWithImpl<_UsersBucket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UsersBucketToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UsersBucket&&(identical(other.period, period) || other.period == period)&&(identical(other.ventors, ventors) || other.ventors == ventors)&&(identical(other.listeners, listeners) || other.listeners == listeners)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,period,ventors,listeners,total);

@override
String toString() {
  return 'UsersBucket(period: $period, ventors: $ventors, listeners: $listeners, total: $total)';
}


}

/// @nodoc
abstract mixin class _$UsersBucketCopyWith<$Res> implements $UsersBucketCopyWith<$Res> {
  factory _$UsersBucketCopyWith(_UsersBucket value, $Res Function(_UsersBucket) _then) = __$UsersBucketCopyWithImpl;
@override @useResult
$Res call({
 DateTime period, int ventors, int listeners, int total
});




}
/// @nodoc
class __$UsersBucketCopyWithImpl<$Res>
    implements _$UsersBucketCopyWith<$Res> {
  __$UsersBucketCopyWithImpl(this._self, this._then);

  final _UsersBucket _self;
  final $Res Function(_UsersBucket) _then;

/// Create a copy of UsersBucket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? ventors = null,Object? listeners = null,Object? total = null,}) {
  return _then(_UsersBucket(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as DateTime,ventors: null == ventors ? _self.ventors : ventors // ignore: cast_nullable_to_non_nullable
as int,listeners: null == listeners ? _self.listeners : listeners // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$UsersStats {

 List<UsersBucket> get items; int get active; int get suspended;
/// Create a copy of UsersStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersStatsCopyWith<UsersStats> get copyWith => _$UsersStatsCopyWithImpl<UsersStats>(this as UsersStats, _$identity);

  /// Serializes this UsersStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersStats&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.active, active) || other.active == active)&&(identical(other.suspended, suspended) || other.suspended == suspended));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),active,suspended);

@override
String toString() {
  return 'UsersStats(items: $items, active: $active, suspended: $suspended)';
}


}

/// @nodoc
abstract mixin class $UsersStatsCopyWith<$Res>  {
  factory $UsersStatsCopyWith(UsersStats value, $Res Function(UsersStats) _then) = _$UsersStatsCopyWithImpl;
@useResult
$Res call({
 List<UsersBucket> items, int active, int suspended
});




}
/// @nodoc
class _$UsersStatsCopyWithImpl<$Res>
    implements $UsersStatsCopyWith<$Res> {
  _$UsersStatsCopyWithImpl(this._self, this._then);

  final UsersStats _self;
  final $Res Function(UsersStats) _then;

/// Create a copy of UsersStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? active = null,Object? suspended = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<UsersBucket>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as int,suspended: null == suspended ? _self.suspended : suspended // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UsersStats].
extension UsersStatsPatterns on UsersStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UsersStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UsersStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UsersStats value)  $default,){
final _that = this;
switch (_that) {
case _UsersStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UsersStats value)?  $default,){
final _that = this;
switch (_that) {
case _UsersStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<UsersBucket> items,  int active,  int suspended)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UsersStats() when $default != null:
return $default(_that.items,_that.active,_that.suspended);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<UsersBucket> items,  int active,  int suspended)  $default,) {final _that = this;
switch (_that) {
case _UsersStats():
return $default(_that.items,_that.active,_that.suspended);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<UsersBucket> items,  int active,  int suspended)?  $default,) {final _that = this;
switch (_that) {
case _UsersStats() when $default != null:
return $default(_that.items,_that.active,_that.suspended);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UsersStats implements UsersStats {
  const _UsersStats({final  List<UsersBucket> items = const <UsersBucket>[], this.active = 0, this.suspended = 0}): _items = items;
  factory _UsersStats.fromJson(Map<String, dynamic> json) => _$UsersStatsFromJson(json);

 final  List<UsersBucket> _items;
@override@JsonKey() List<UsersBucket> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  int active;
@override@JsonKey() final  int suspended;

/// Create a copy of UsersStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UsersStatsCopyWith<_UsersStats> get copyWith => __$UsersStatsCopyWithImpl<_UsersStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UsersStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UsersStats&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.active, active) || other.active == active)&&(identical(other.suspended, suspended) || other.suspended == suspended));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),active,suspended);

@override
String toString() {
  return 'UsersStats(items: $items, active: $active, suspended: $suspended)';
}


}

/// @nodoc
abstract mixin class _$UsersStatsCopyWith<$Res> implements $UsersStatsCopyWith<$Res> {
  factory _$UsersStatsCopyWith(_UsersStats value, $Res Function(_UsersStats) _then) = __$UsersStatsCopyWithImpl;
@override @useResult
$Res call({
 List<UsersBucket> items, int active, int suspended
});




}
/// @nodoc
class __$UsersStatsCopyWithImpl<$Res>
    implements _$UsersStatsCopyWith<$Res> {
  __$UsersStatsCopyWithImpl(this._self, this._then);

  final _UsersStats _self;
  final $Res Function(_UsersStats) _then;

/// Create a copy of UsersStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? active = null,Object? suspended = null,}) {
  return _then(_UsersStats(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<UsersBucket>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as int,suspended: null == suspended ? _self.suspended : suspended // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SessionsBucket {

 DateTime get period; int get upcoming; int get live; int get completed; int get cancelled; int get missed; int get total;
/// Create a copy of SessionsBucket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionsBucketCopyWith<SessionsBucket> get copyWith => _$SessionsBucketCopyWithImpl<SessionsBucket>(this as SessionsBucket, _$identity);

  /// Serializes this SessionsBucket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionsBucket&&(identical(other.period, period) || other.period == period)&&(identical(other.upcoming, upcoming) || other.upcoming == upcoming)&&(identical(other.live, live) || other.live == live)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.missed, missed) || other.missed == missed)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,period,upcoming,live,completed,cancelled,missed,total);

@override
String toString() {
  return 'SessionsBucket(period: $period, upcoming: $upcoming, live: $live, completed: $completed, cancelled: $cancelled, missed: $missed, total: $total)';
}


}

/// @nodoc
abstract mixin class $SessionsBucketCopyWith<$Res>  {
  factory $SessionsBucketCopyWith(SessionsBucket value, $Res Function(SessionsBucket) _then) = _$SessionsBucketCopyWithImpl;
@useResult
$Res call({
 DateTime period, int upcoming, int live, int completed, int cancelled, int missed, int total
});




}
/// @nodoc
class _$SessionsBucketCopyWithImpl<$Res>
    implements $SessionsBucketCopyWith<$Res> {
  _$SessionsBucketCopyWithImpl(this._self, this._then);

  final SessionsBucket _self;
  final $Res Function(SessionsBucket) _then;

/// Create a copy of SessionsBucket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? upcoming = null,Object? live = null,Object? completed = null,Object? cancelled = null,Object? missed = null,Object? total = null,}) {
  return _then(_self.copyWith(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as DateTime,upcoming: null == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as int,live: null == live ? _self.live : live // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as int,missed: null == missed ? _self.missed : missed // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionsBucket].
extension SessionsBucketPatterns on SessionsBucket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionsBucket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionsBucket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionsBucket value)  $default,){
final _that = this;
switch (_that) {
case _SessionsBucket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionsBucket value)?  $default,){
final _that = this;
switch (_that) {
case _SessionsBucket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime period,  int upcoming,  int live,  int completed,  int cancelled,  int missed,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionsBucket() when $default != null:
return $default(_that.period,_that.upcoming,_that.live,_that.completed,_that.cancelled,_that.missed,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime period,  int upcoming,  int live,  int completed,  int cancelled,  int missed,  int total)  $default,) {final _that = this;
switch (_that) {
case _SessionsBucket():
return $default(_that.period,_that.upcoming,_that.live,_that.completed,_that.cancelled,_that.missed,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime period,  int upcoming,  int live,  int completed,  int cancelled,  int missed,  int total)?  $default,) {final _that = this;
switch (_that) {
case _SessionsBucket() when $default != null:
return $default(_that.period,_that.upcoming,_that.live,_that.completed,_that.cancelled,_that.missed,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionsBucket implements SessionsBucket {
  const _SessionsBucket({required this.period, this.upcoming = 0, this.live = 0, this.completed = 0, this.cancelled = 0, this.missed = 0, this.total = 0});
  factory _SessionsBucket.fromJson(Map<String, dynamic> json) => _$SessionsBucketFromJson(json);

@override final  DateTime period;
@override@JsonKey() final  int upcoming;
@override@JsonKey() final  int live;
@override@JsonKey() final  int completed;
@override@JsonKey() final  int cancelled;
@override@JsonKey() final  int missed;
@override@JsonKey() final  int total;

/// Create a copy of SessionsBucket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionsBucketCopyWith<_SessionsBucket> get copyWith => __$SessionsBucketCopyWithImpl<_SessionsBucket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionsBucketToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionsBucket&&(identical(other.period, period) || other.period == period)&&(identical(other.upcoming, upcoming) || other.upcoming == upcoming)&&(identical(other.live, live) || other.live == live)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.cancelled, cancelled) || other.cancelled == cancelled)&&(identical(other.missed, missed) || other.missed == missed)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,period,upcoming,live,completed,cancelled,missed,total);

@override
String toString() {
  return 'SessionsBucket(period: $period, upcoming: $upcoming, live: $live, completed: $completed, cancelled: $cancelled, missed: $missed, total: $total)';
}


}

/// @nodoc
abstract mixin class _$SessionsBucketCopyWith<$Res> implements $SessionsBucketCopyWith<$Res> {
  factory _$SessionsBucketCopyWith(_SessionsBucket value, $Res Function(_SessionsBucket) _then) = __$SessionsBucketCopyWithImpl;
@override @useResult
$Res call({
 DateTime period, int upcoming, int live, int completed, int cancelled, int missed, int total
});




}
/// @nodoc
class __$SessionsBucketCopyWithImpl<$Res>
    implements _$SessionsBucketCopyWith<$Res> {
  __$SessionsBucketCopyWithImpl(this._self, this._then);

  final _SessionsBucket _self;
  final $Res Function(_SessionsBucket) _then;

/// Create a copy of SessionsBucket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? upcoming = null,Object? live = null,Object? completed = null,Object? cancelled = null,Object? missed = null,Object? total = null,}) {
  return _then(_SessionsBucket(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as DateTime,upcoming: null == upcoming ? _self.upcoming : upcoming // ignore: cast_nullable_to_non_nullable
as int,live: null == live ? _self.live : live // ignore: cast_nullable_to_non_nullable
as int,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as int,cancelled: null == cancelled ? _self.cancelled : cancelled // ignore: cast_nullable_to_non_nullable
as int,missed: null == missed ? _self.missed : missed // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SessionsStats {

 List<SessionsBucket> get items;
/// Create a copy of SessionsStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionsStatsCopyWith<SessionsStats> get copyWith => _$SessionsStatsCopyWithImpl<SessionsStats>(this as SessionsStats, _$identity);

  /// Serializes this SessionsStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionsStats&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'SessionsStats(items: $items)';
}


}

/// @nodoc
abstract mixin class $SessionsStatsCopyWith<$Res>  {
  factory $SessionsStatsCopyWith(SessionsStats value, $Res Function(SessionsStats) _then) = _$SessionsStatsCopyWithImpl;
@useResult
$Res call({
 List<SessionsBucket> items
});




}
/// @nodoc
class _$SessionsStatsCopyWithImpl<$Res>
    implements $SessionsStatsCopyWith<$Res> {
  _$SessionsStatsCopyWithImpl(this._self, this._then);

  final SessionsStats _self;
  final $Res Function(SessionsStats) _then;

/// Create a copy of SessionsStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SessionsBucket>,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionsStats].
extension SessionsStatsPatterns on SessionsStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionsStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionsStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionsStats value)  $default,){
final _that = this;
switch (_that) {
case _SessionsStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionsStats value)?  $default,){
final _that = this;
switch (_that) {
case _SessionsStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<SessionsBucket> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionsStats() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<SessionsBucket> items)  $default,) {final _that = this;
switch (_that) {
case _SessionsStats():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<SessionsBucket> items)?  $default,) {final _that = this;
switch (_that) {
case _SessionsStats() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionsStats implements SessionsStats {
  const _SessionsStats({final  List<SessionsBucket> items = const <SessionsBucket>[]}): _items = items;
  factory _SessionsStats.fromJson(Map<String, dynamic> json) => _$SessionsStatsFromJson(json);

 final  List<SessionsBucket> _items;
@override@JsonKey() List<SessionsBucket> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of SessionsStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionsStatsCopyWith<_SessionsStats> get copyWith => __$SessionsStatsCopyWithImpl<_SessionsStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionsStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionsStats&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'SessionsStats(items: $items)';
}


}

/// @nodoc
abstract mixin class _$SessionsStatsCopyWith<$Res> implements $SessionsStatsCopyWith<$Res> {
  factory _$SessionsStatsCopyWith(_SessionsStats value, $Res Function(_SessionsStats) _then) = __$SessionsStatsCopyWithImpl;
@override @useResult
$Res call({
 List<SessionsBucket> items
});




}
/// @nodoc
class __$SessionsStatsCopyWithImpl<$Res>
    implements _$SessionsStatsCopyWith<$Res> {
  __$SessionsStatsCopyWithImpl(this._self, this._then);

  final _SessionsStats _self;
  final $Res Function(_SessionsStats) _then;

/// Create a copy of SessionsStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_SessionsStats(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SessionsBucket>,
  ));
}


}


/// @nodoc
mixin _$RevenueBucket {

 DateTime get period; double get payments; double get tips; double get refunds; double get discounts;
/// Create a copy of RevenueBucket
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RevenueBucketCopyWith<RevenueBucket> get copyWith => _$RevenueBucketCopyWithImpl<RevenueBucket>(this as RevenueBucket, _$identity);

  /// Serializes this RevenueBucket to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RevenueBucket&&(identical(other.period, period) || other.period == period)&&(identical(other.payments, payments) || other.payments == payments)&&(identical(other.tips, tips) || other.tips == tips)&&(identical(other.refunds, refunds) || other.refunds == refunds)&&(identical(other.discounts, discounts) || other.discounts == discounts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,period,payments,tips,refunds,discounts);

@override
String toString() {
  return 'RevenueBucket(period: $period, payments: $payments, tips: $tips, refunds: $refunds, discounts: $discounts)';
}


}

/// @nodoc
abstract mixin class $RevenueBucketCopyWith<$Res>  {
  factory $RevenueBucketCopyWith(RevenueBucket value, $Res Function(RevenueBucket) _then) = _$RevenueBucketCopyWithImpl;
@useResult
$Res call({
 DateTime period, double payments, double tips, double refunds, double discounts
});




}
/// @nodoc
class _$RevenueBucketCopyWithImpl<$Res>
    implements $RevenueBucketCopyWith<$Res> {
  _$RevenueBucketCopyWithImpl(this._self, this._then);

  final RevenueBucket _self;
  final $Res Function(RevenueBucket) _then;

/// Create a copy of RevenueBucket
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? period = null,Object? payments = null,Object? tips = null,Object? refunds = null,Object? discounts = null,}) {
  return _then(_self.copyWith(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as DateTime,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as double,tips: null == tips ? _self.tips : tips // ignore: cast_nullable_to_non_nullable
as double,refunds: null == refunds ? _self.refunds : refunds // ignore: cast_nullable_to_non_nullable
as double,discounts: null == discounts ? _self.discounts : discounts // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RevenueBucket].
extension RevenueBucketPatterns on RevenueBucket {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RevenueBucket value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RevenueBucket() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RevenueBucket value)  $default,){
final _that = this;
switch (_that) {
case _RevenueBucket():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RevenueBucket value)?  $default,){
final _that = this;
switch (_that) {
case _RevenueBucket() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime period,  double payments,  double tips,  double refunds,  double discounts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RevenueBucket() when $default != null:
return $default(_that.period,_that.payments,_that.tips,_that.refunds,_that.discounts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime period,  double payments,  double tips,  double refunds,  double discounts)  $default,) {final _that = this;
switch (_that) {
case _RevenueBucket():
return $default(_that.period,_that.payments,_that.tips,_that.refunds,_that.discounts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime period,  double payments,  double tips,  double refunds,  double discounts)?  $default,) {final _that = this;
switch (_that) {
case _RevenueBucket() when $default != null:
return $default(_that.period,_that.payments,_that.tips,_that.refunds,_that.discounts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RevenueBucket implements RevenueBucket {
  const _RevenueBucket({required this.period, this.payments = 0, this.tips = 0, this.refunds = 0, this.discounts = 0});
  factory _RevenueBucket.fromJson(Map<String, dynamic> json) => _$RevenueBucketFromJson(json);

@override final  DateTime period;
@override@JsonKey() final  double payments;
@override@JsonKey() final  double tips;
@override@JsonKey() final  double refunds;
@override@JsonKey() final  double discounts;

/// Create a copy of RevenueBucket
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RevenueBucketCopyWith<_RevenueBucket> get copyWith => __$RevenueBucketCopyWithImpl<_RevenueBucket>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RevenueBucketToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RevenueBucket&&(identical(other.period, period) || other.period == period)&&(identical(other.payments, payments) || other.payments == payments)&&(identical(other.tips, tips) || other.tips == tips)&&(identical(other.refunds, refunds) || other.refunds == refunds)&&(identical(other.discounts, discounts) || other.discounts == discounts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,period,payments,tips,refunds,discounts);

@override
String toString() {
  return 'RevenueBucket(period: $period, payments: $payments, tips: $tips, refunds: $refunds, discounts: $discounts)';
}


}

/// @nodoc
abstract mixin class _$RevenueBucketCopyWith<$Res> implements $RevenueBucketCopyWith<$Res> {
  factory _$RevenueBucketCopyWith(_RevenueBucket value, $Res Function(_RevenueBucket) _then) = __$RevenueBucketCopyWithImpl;
@override @useResult
$Res call({
 DateTime period, double payments, double tips, double refunds, double discounts
});




}
/// @nodoc
class __$RevenueBucketCopyWithImpl<$Res>
    implements _$RevenueBucketCopyWith<$Res> {
  __$RevenueBucketCopyWithImpl(this._self, this._then);

  final _RevenueBucket _self;
  final $Res Function(_RevenueBucket) _then;

/// Create a copy of RevenueBucket
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? period = null,Object? payments = null,Object? tips = null,Object? refunds = null,Object? discounts = null,}) {
  return _then(_RevenueBucket(
period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as DateTime,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as double,tips: null == tips ? _self.tips : tips // ignore: cast_nullable_to_non_nullable
as double,refunds: null == refunds ? _self.refunds : refunds // ignore: cast_nullable_to_non_nullable
as double,discounts: null == discounts ? _self.discounts : discounts // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$RevenueStats {

 List<RevenueBucket> get items; double get payments; double get tips; double get refunds; double get discounts;
/// Create a copy of RevenueStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RevenueStatsCopyWith<RevenueStats> get copyWith => _$RevenueStatsCopyWithImpl<RevenueStats>(this as RevenueStats, _$identity);

  /// Serializes this RevenueStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RevenueStats&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.payments, payments) || other.payments == payments)&&(identical(other.tips, tips) || other.tips == tips)&&(identical(other.refunds, refunds) || other.refunds == refunds)&&(identical(other.discounts, discounts) || other.discounts == discounts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),payments,tips,refunds,discounts);

@override
String toString() {
  return 'RevenueStats(items: $items, payments: $payments, tips: $tips, refunds: $refunds, discounts: $discounts)';
}


}

/// @nodoc
abstract mixin class $RevenueStatsCopyWith<$Res>  {
  factory $RevenueStatsCopyWith(RevenueStats value, $Res Function(RevenueStats) _then) = _$RevenueStatsCopyWithImpl;
@useResult
$Res call({
 List<RevenueBucket> items, double payments, double tips, double refunds, double discounts
});




}
/// @nodoc
class _$RevenueStatsCopyWithImpl<$Res>
    implements $RevenueStatsCopyWith<$Res> {
  _$RevenueStatsCopyWithImpl(this._self, this._then);

  final RevenueStats _self;
  final $Res Function(RevenueStats) _then;

/// Create a copy of RevenueStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? payments = null,Object? tips = null,Object? refunds = null,Object? discounts = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<RevenueBucket>,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as double,tips: null == tips ? _self.tips : tips // ignore: cast_nullable_to_non_nullable
as double,refunds: null == refunds ? _self.refunds : refunds // ignore: cast_nullable_to_non_nullable
as double,discounts: null == discounts ? _self.discounts : discounts // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [RevenueStats].
extension RevenueStatsPatterns on RevenueStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RevenueStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RevenueStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RevenueStats value)  $default,){
final _that = this;
switch (_that) {
case _RevenueStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RevenueStats value)?  $default,){
final _that = this;
switch (_that) {
case _RevenueStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<RevenueBucket> items,  double payments,  double tips,  double refunds,  double discounts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RevenueStats() when $default != null:
return $default(_that.items,_that.payments,_that.tips,_that.refunds,_that.discounts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<RevenueBucket> items,  double payments,  double tips,  double refunds,  double discounts)  $default,) {final _that = this;
switch (_that) {
case _RevenueStats():
return $default(_that.items,_that.payments,_that.tips,_that.refunds,_that.discounts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<RevenueBucket> items,  double payments,  double tips,  double refunds,  double discounts)?  $default,) {final _that = this;
switch (_that) {
case _RevenueStats() when $default != null:
return $default(_that.items,_that.payments,_that.tips,_that.refunds,_that.discounts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RevenueStats implements RevenueStats {
  const _RevenueStats({final  List<RevenueBucket> items = const <RevenueBucket>[], this.payments = 0, this.tips = 0, this.refunds = 0, this.discounts = 0}): _items = items;
  factory _RevenueStats.fromJson(Map<String, dynamic> json) => _$RevenueStatsFromJson(json);

 final  List<RevenueBucket> _items;
@override@JsonKey() List<RevenueBucket> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey() final  double payments;
@override@JsonKey() final  double tips;
@override@JsonKey() final  double refunds;
@override@JsonKey() final  double discounts;

/// Create a copy of RevenueStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RevenueStatsCopyWith<_RevenueStats> get copyWith => __$RevenueStatsCopyWithImpl<_RevenueStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RevenueStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RevenueStats&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.payments, payments) || other.payments == payments)&&(identical(other.tips, tips) || other.tips == tips)&&(identical(other.refunds, refunds) || other.refunds == refunds)&&(identical(other.discounts, discounts) || other.discounts == discounts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),payments,tips,refunds,discounts);

@override
String toString() {
  return 'RevenueStats(items: $items, payments: $payments, tips: $tips, refunds: $refunds, discounts: $discounts)';
}


}

/// @nodoc
abstract mixin class _$RevenueStatsCopyWith<$Res> implements $RevenueStatsCopyWith<$Res> {
  factory _$RevenueStatsCopyWith(_RevenueStats value, $Res Function(_RevenueStats) _then) = __$RevenueStatsCopyWithImpl;
@override @useResult
$Res call({
 List<RevenueBucket> items, double payments, double tips, double refunds, double discounts
});




}
/// @nodoc
class __$RevenueStatsCopyWithImpl<$Res>
    implements _$RevenueStatsCopyWith<$Res> {
  __$RevenueStatsCopyWithImpl(this._self, this._then);

  final _RevenueStats _self;
  final $Res Function(_RevenueStats) _then;

/// Create a copy of RevenueStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? payments = null,Object? tips = null,Object? refunds = null,Object? discounts = null,}) {
  return _then(_RevenueStats(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<RevenueBucket>,payments: null == payments ? _self.payments : payments // ignore: cast_nullable_to_non_nullable
as double,tips: null == tips ? _self.tips : tips // ignore: cast_nullable_to_non_nullable
as double,refunds: null == refunds ? _self.refunds : refunds // ignore: cast_nullable_to_non_nullable
as double,discounts: null == discounts ? _self.discounts : discounts // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ListenerStats {

 int get online;@JsonKey(name: 'by_tier') List<StatNamedCount> get byTier;@JsonKey(name: 'by_country') List<StatNamedCount> get byCountry;@JsonKey(name: 'approval_funnel') List<StatNamedCount> get approvalFunnel;
/// Create a copy of ListenerStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerStatsCopyWith<ListenerStats> get copyWith => _$ListenerStatsCopyWithImpl<ListenerStats>(this as ListenerStats, _$identity);

  /// Serializes this ListenerStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerStats&&(identical(other.online, online) || other.online == online)&&const DeepCollectionEquality().equals(other.byTier, byTier)&&const DeepCollectionEquality().equals(other.byCountry, byCountry)&&const DeepCollectionEquality().equals(other.approvalFunnel, approvalFunnel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,online,const DeepCollectionEquality().hash(byTier),const DeepCollectionEquality().hash(byCountry),const DeepCollectionEquality().hash(approvalFunnel));

@override
String toString() {
  return 'ListenerStats(online: $online, byTier: $byTier, byCountry: $byCountry, approvalFunnel: $approvalFunnel)';
}


}

/// @nodoc
abstract mixin class $ListenerStatsCopyWith<$Res>  {
  factory $ListenerStatsCopyWith(ListenerStats value, $Res Function(ListenerStats) _then) = _$ListenerStatsCopyWithImpl;
@useResult
$Res call({
 int online,@JsonKey(name: 'by_tier') List<StatNamedCount> byTier,@JsonKey(name: 'by_country') List<StatNamedCount> byCountry,@JsonKey(name: 'approval_funnel') List<StatNamedCount> approvalFunnel
});




}
/// @nodoc
class _$ListenerStatsCopyWithImpl<$Res>
    implements $ListenerStatsCopyWith<$Res> {
  _$ListenerStatsCopyWithImpl(this._self, this._then);

  final ListenerStats _self;
  final $Res Function(ListenerStats) _then;

/// Create a copy of ListenerStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? online = null,Object? byTier = null,Object? byCountry = null,Object? approvalFunnel = null,}) {
  return _then(_self.copyWith(
online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as int,byTier: null == byTier ? _self.byTier : byTier // ignore: cast_nullable_to_non_nullable
as List<StatNamedCount>,byCountry: null == byCountry ? _self.byCountry : byCountry // ignore: cast_nullable_to_non_nullable
as List<StatNamedCount>,approvalFunnel: null == approvalFunnel ? _self.approvalFunnel : approvalFunnel // ignore: cast_nullable_to_non_nullable
as List<StatNamedCount>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenerStats].
extension ListenerStatsPatterns on ListenerStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerStats value)  $default,){
final _that = this;
switch (_that) {
case _ListenerStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerStats value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int online, @JsonKey(name: 'by_tier')  List<StatNamedCount> byTier, @JsonKey(name: 'by_country')  List<StatNamedCount> byCountry, @JsonKey(name: 'approval_funnel')  List<StatNamedCount> approvalFunnel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerStats() when $default != null:
return $default(_that.online,_that.byTier,_that.byCountry,_that.approvalFunnel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int online, @JsonKey(name: 'by_tier')  List<StatNamedCount> byTier, @JsonKey(name: 'by_country')  List<StatNamedCount> byCountry, @JsonKey(name: 'approval_funnel')  List<StatNamedCount> approvalFunnel)  $default,) {final _that = this;
switch (_that) {
case _ListenerStats():
return $default(_that.online,_that.byTier,_that.byCountry,_that.approvalFunnel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int online, @JsonKey(name: 'by_tier')  List<StatNamedCount> byTier, @JsonKey(name: 'by_country')  List<StatNamedCount> byCountry, @JsonKey(name: 'approval_funnel')  List<StatNamedCount> approvalFunnel)?  $default,) {final _that = this;
switch (_that) {
case _ListenerStats() when $default != null:
return $default(_that.online,_that.byTier,_that.byCountry,_that.approvalFunnel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerStats implements ListenerStats {
  const _ListenerStats({this.online = 0, @JsonKey(name: 'by_tier') final  List<StatNamedCount> byTier = const <StatNamedCount>[], @JsonKey(name: 'by_country') final  List<StatNamedCount> byCountry = const <StatNamedCount>[], @JsonKey(name: 'approval_funnel') final  List<StatNamedCount> approvalFunnel = const <StatNamedCount>[]}): _byTier = byTier,_byCountry = byCountry,_approvalFunnel = approvalFunnel;
  factory _ListenerStats.fromJson(Map<String, dynamic> json) => _$ListenerStatsFromJson(json);

@override@JsonKey() final  int online;
 final  List<StatNamedCount> _byTier;
@override@JsonKey(name: 'by_tier') List<StatNamedCount> get byTier {
  if (_byTier is EqualUnmodifiableListView) return _byTier;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byTier);
}

 final  List<StatNamedCount> _byCountry;
@override@JsonKey(name: 'by_country') List<StatNamedCount> get byCountry {
  if (_byCountry is EqualUnmodifiableListView) return _byCountry;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byCountry);
}

 final  List<StatNamedCount> _approvalFunnel;
@override@JsonKey(name: 'approval_funnel') List<StatNamedCount> get approvalFunnel {
  if (_approvalFunnel is EqualUnmodifiableListView) return _approvalFunnel;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_approvalFunnel);
}


/// Create a copy of ListenerStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerStatsCopyWith<_ListenerStats> get copyWith => __$ListenerStatsCopyWithImpl<_ListenerStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerStats&&(identical(other.online, online) || other.online == online)&&const DeepCollectionEquality().equals(other._byTier, _byTier)&&const DeepCollectionEquality().equals(other._byCountry, _byCountry)&&const DeepCollectionEquality().equals(other._approvalFunnel, _approvalFunnel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,online,const DeepCollectionEquality().hash(_byTier),const DeepCollectionEquality().hash(_byCountry),const DeepCollectionEquality().hash(_approvalFunnel));

@override
String toString() {
  return 'ListenerStats(online: $online, byTier: $byTier, byCountry: $byCountry, approvalFunnel: $approvalFunnel)';
}


}

/// @nodoc
abstract mixin class _$ListenerStatsCopyWith<$Res> implements $ListenerStatsCopyWith<$Res> {
  factory _$ListenerStatsCopyWith(_ListenerStats value, $Res Function(_ListenerStats) _then) = __$ListenerStatsCopyWithImpl;
@override @useResult
$Res call({
 int online,@JsonKey(name: 'by_tier') List<StatNamedCount> byTier,@JsonKey(name: 'by_country') List<StatNamedCount> byCountry,@JsonKey(name: 'approval_funnel') List<StatNamedCount> approvalFunnel
});




}
/// @nodoc
class __$ListenerStatsCopyWithImpl<$Res>
    implements _$ListenerStatsCopyWith<$Res> {
  __$ListenerStatsCopyWithImpl(this._self, this._then);

  final _ListenerStats _self;
  final $Res Function(_ListenerStats) _then;

/// Create a copy of ListenerStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? online = null,Object? byTier = null,Object? byCountry = null,Object? approvalFunnel = null,}) {
  return _then(_ListenerStats(
online: null == online ? _self.online : online // ignore: cast_nullable_to_non_nullable
as int,byTier: null == byTier ? _self._byTier : byTier // ignore: cast_nullable_to_non_nullable
as List<StatNamedCount>,byCountry: null == byCountry ? _self._byCountry : byCountry // ignore: cast_nullable_to_non_nullable
as List<StatNamedCount>,approvalFunnel: null == approvalFunnel ? _self._approvalFunnel : approvalFunnel // ignore: cast_nullable_to_non_nullable
as List<StatNamedCount>,
  ));
}


}


/// @nodoc
mixin _$WellnessStats {

 int get total; List<StatNamedCount> get distribution;
/// Create a copy of WellnessStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WellnessStatsCopyWith<WellnessStats> get copyWith => _$WellnessStatsCopyWithImpl<WellnessStats>(this as WellnessStats, _$identity);

  /// Serializes this WellnessStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WellnessStats&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.distribution, distribution));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(distribution));

@override
String toString() {
  return 'WellnessStats(total: $total, distribution: $distribution)';
}


}

/// @nodoc
abstract mixin class $WellnessStatsCopyWith<$Res>  {
  factory $WellnessStatsCopyWith(WellnessStats value, $Res Function(WellnessStats) _then) = _$WellnessStatsCopyWithImpl;
@useResult
$Res call({
 int total, List<StatNamedCount> distribution
});




}
/// @nodoc
class _$WellnessStatsCopyWithImpl<$Res>
    implements $WellnessStatsCopyWith<$Res> {
  _$WellnessStatsCopyWithImpl(this._self, this._then);

  final WellnessStats _self;
  final $Res Function(WellnessStats) _then;

/// Create a copy of WellnessStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? total = null,Object? distribution = null,}) {
  return _then(_self.copyWith(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,distribution: null == distribution ? _self.distribution : distribution // ignore: cast_nullable_to_non_nullable
as List<StatNamedCount>,
  ));
}

}


/// Adds pattern-matching-related methods to [WellnessStats].
extension WellnessStatsPatterns on WellnessStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WellnessStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WellnessStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WellnessStats value)  $default,){
final _that = this;
switch (_that) {
case _WellnessStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WellnessStats value)?  $default,){
final _that = this;
switch (_that) {
case _WellnessStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int total,  List<StatNamedCount> distribution)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WellnessStats() when $default != null:
return $default(_that.total,_that.distribution);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int total,  List<StatNamedCount> distribution)  $default,) {final _that = this;
switch (_that) {
case _WellnessStats():
return $default(_that.total,_that.distribution);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int total,  List<StatNamedCount> distribution)?  $default,) {final _that = this;
switch (_that) {
case _WellnessStats() when $default != null:
return $default(_that.total,_that.distribution);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WellnessStats implements WellnessStats {
  const _WellnessStats({this.total = 0, final  List<StatNamedCount> distribution = const <StatNamedCount>[]}): _distribution = distribution;
  factory _WellnessStats.fromJson(Map<String, dynamic> json) => _$WellnessStatsFromJson(json);

@override@JsonKey() final  int total;
 final  List<StatNamedCount> _distribution;
@override@JsonKey() List<StatNamedCount> get distribution {
  if (_distribution is EqualUnmodifiableListView) return _distribution;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_distribution);
}


/// Create a copy of WellnessStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WellnessStatsCopyWith<_WellnessStats> get copyWith => __$WellnessStatsCopyWithImpl<_WellnessStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WellnessStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WellnessStats&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other._distribution, _distribution));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,total,const DeepCollectionEquality().hash(_distribution));

@override
String toString() {
  return 'WellnessStats(total: $total, distribution: $distribution)';
}


}

/// @nodoc
abstract mixin class _$WellnessStatsCopyWith<$Res> implements $WellnessStatsCopyWith<$Res> {
  factory _$WellnessStatsCopyWith(_WellnessStats value, $Res Function(_WellnessStats) _then) = __$WellnessStatsCopyWithImpl;
@override @useResult
$Res call({
 int total, List<StatNamedCount> distribution
});




}
/// @nodoc
class __$WellnessStatsCopyWithImpl<$Res>
    implements _$WellnessStatsCopyWith<$Res> {
  __$WellnessStatsCopyWithImpl(this._self, this._then);

  final _WellnessStats _self;
  final $Res Function(_WellnessStats) _then;

/// Create a copy of WellnessStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? total = null,Object? distribution = null,}) {
  return _then(_WellnessStats(
total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,distribution: null == distribution ? _self._distribution : distribution // ignore: cast_nullable_to_non_nullable
as List<StatNamedCount>,
  ));
}


}

// dart format on
