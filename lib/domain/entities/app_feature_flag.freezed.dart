// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_feature_flag.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppFeatureFlag {

 String get key; String? get description; bool get enabled;@JsonKey(name: 'rollout_percent') int get rolloutPercent; String get audience;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of AppFeatureFlag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppFeatureFlagCopyWith<AppFeatureFlag> get copyWith => _$AppFeatureFlagCopyWithImpl<AppFeatureFlag>(this as AppFeatureFlag, _$identity);

  /// Serializes this AppFeatureFlag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppFeatureFlag&&(identical(other.key, key) || other.key == key)&&(identical(other.description, description) || other.description == description)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.rolloutPercent, rolloutPercent) || other.rolloutPercent == rolloutPercent)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,description,enabled,rolloutPercent,audience,updatedAt);

@override
String toString() {
  return 'AppFeatureFlag(key: $key, description: $description, enabled: $enabled, rolloutPercent: $rolloutPercent, audience: $audience, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $AppFeatureFlagCopyWith<$Res>  {
  factory $AppFeatureFlagCopyWith(AppFeatureFlag value, $Res Function(AppFeatureFlag) _then) = _$AppFeatureFlagCopyWithImpl;
@useResult
$Res call({
 String key, String? description, bool enabled,@JsonKey(name: 'rollout_percent') int rolloutPercent, String audience,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$AppFeatureFlagCopyWithImpl<$Res>
    implements $AppFeatureFlagCopyWith<$Res> {
  _$AppFeatureFlagCopyWithImpl(this._self, this._then);

  final AppFeatureFlag _self;
  final $Res Function(AppFeatureFlag) _then;

/// Create a copy of AppFeatureFlag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? description = freezed,Object? enabled = null,Object? rolloutPercent = null,Object? audience = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,rolloutPercent: null == rolloutPercent ? _self.rolloutPercent : rolloutPercent // ignore: cast_nullable_to_non_nullable
as int,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AppFeatureFlag].
extension AppFeatureFlagPatterns on AppFeatureFlag {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppFeatureFlag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppFeatureFlag() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppFeatureFlag value)  $default,){
final _that = this;
switch (_that) {
case _AppFeatureFlag():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppFeatureFlag value)?  $default,){
final _that = this;
switch (_that) {
case _AppFeatureFlag() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String? description,  bool enabled, @JsonKey(name: 'rollout_percent')  int rolloutPercent,  String audience, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppFeatureFlag() when $default != null:
return $default(_that.key,_that.description,_that.enabled,_that.rolloutPercent,_that.audience,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String? description,  bool enabled, @JsonKey(name: 'rollout_percent')  int rolloutPercent,  String audience, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AppFeatureFlag():
return $default(_that.key,_that.description,_that.enabled,_that.rolloutPercent,_that.audience,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String? description,  bool enabled, @JsonKey(name: 'rollout_percent')  int rolloutPercent,  String audience, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AppFeatureFlag() when $default != null:
return $default(_that.key,_that.description,_that.enabled,_that.rolloutPercent,_that.audience,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppFeatureFlag implements AppFeatureFlag {
  const _AppFeatureFlag({required this.key, this.description, this.enabled = false, @JsonKey(name: 'rollout_percent') this.rolloutPercent = 100, this.audience = 'all', @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _AppFeatureFlag.fromJson(Map<String, dynamic> json) => _$AppFeatureFlagFromJson(json);

@override final  String key;
@override final  String? description;
@override@JsonKey() final  bool enabled;
@override@JsonKey(name: 'rollout_percent') final  int rolloutPercent;
@override@JsonKey() final  String audience;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of AppFeatureFlag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppFeatureFlagCopyWith<_AppFeatureFlag> get copyWith => __$AppFeatureFlagCopyWithImpl<_AppFeatureFlag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppFeatureFlagToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppFeatureFlag&&(identical(other.key, key) || other.key == key)&&(identical(other.description, description) || other.description == description)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.rolloutPercent, rolloutPercent) || other.rolloutPercent == rolloutPercent)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,description,enabled,rolloutPercent,audience,updatedAt);

@override
String toString() {
  return 'AppFeatureFlag(key: $key, description: $description, enabled: $enabled, rolloutPercent: $rolloutPercent, audience: $audience, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AppFeatureFlagCopyWith<$Res> implements $AppFeatureFlagCopyWith<$Res> {
  factory _$AppFeatureFlagCopyWith(_AppFeatureFlag value, $Res Function(_AppFeatureFlag) _then) = __$AppFeatureFlagCopyWithImpl;
@override @useResult
$Res call({
 String key, String? description, bool enabled,@JsonKey(name: 'rollout_percent') int rolloutPercent, String audience,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$AppFeatureFlagCopyWithImpl<$Res>
    implements _$AppFeatureFlagCopyWith<$Res> {
  __$AppFeatureFlagCopyWithImpl(this._self, this._then);

  final _AppFeatureFlag _self;
  final $Res Function(_AppFeatureFlag) _then;

/// Create a copy of AppFeatureFlag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? description = freezed,Object? enabled = null,Object? rolloutPercent = null,Object? audience = null,Object? updatedAt = null,}) {
  return _then(_AppFeatureFlag(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,rolloutPercent: null == rolloutPercent ? _self.rolloutPercent : rolloutPercent // ignore: cast_nullable_to_non_nullable
as int,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$AppConfigEntry {

 String get key;@JsonKey(fromJson: _valueFromJson, toJson: _valueToJson) Object? get value;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of AppConfigEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppConfigEntryCopyWith<AppConfigEntry> get copyWith => _$AppConfigEntryCopyWithImpl<AppConfigEntry>(this as AppConfigEntry, _$identity);

  /// Serializes this AppConfigEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppConfigEntry&&(identical(other.key, key) || other.key == key)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,const DeepCollectionEquality().hash(value),updatedAt);

@override
String toString() {
  return 'AppConfigEntry(key: $key, value: $value, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $AppConfigEntryCopyWith<$Res>  {
  factory $AppConfigEntryCopyWith(AppConfigEntry value, $Res Function(AppConfigEntry) _then) = _$AppConfigEntryCopyWithImpl;
@useResult
$Res call({
 String key,@JsonKey(fromJson: _valueFromJson, toJson: _valueToJson) Object? value,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$AppConfigEntryCopyWithImpl<$Res>
    implements $AppConfigEntryCopyWith<$Res> {
  _$AppConfigEntryCopyWithImpl(this._self, this._then);

  final AppConfigEntry _self;
  final $Res Function(AppConfigEntry) _then;

/// Create a copy of AppConfigEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? value = freezed,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value ,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AppConfigEntry].
extension AppConfigEntryPatterns on AppConfigEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppConfigEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppConfigEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppConfigEntry value)  $default,){
final _that = this;
switch (_that) {
case _AppConfigEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppConfigEntry value)?  $default,){
final _that = this;
switch (_that) {
case _AppConfigEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key, @JsonKey(fromJson: _valueFromJson, toJson: _valueToJson)  Object? value, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppConfigEntry() when $default != null:
return $default(_that.key,_that.value,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key, @JsonKey(fromJson: _valueFromJson, toJson: _valueToJson)  Object? value, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AppConfigEntry():
return $default(_that.key,_that.value,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key, @JsonKey(fromJson: _valueFromJson, toJson: _valueToJson)  Object? value, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AppConfigEntry() when $default != null:
return $default(_that.key,_that.value,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppConfigEntry implements AppConfigEntry {
  const _AppConfigEntry({required this.key, @JsonKey(fromJson: _valueFromJson, toJson: _valueToJson) this.value, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _AppConfigEntry.fromJson(Map<String, dynamic> json) => _$AppConfigEntryFromJson(json);

@override final  String key;
@override@JsonKey(fromJson: _valueFromJson, toJson: _valueToJson) final  Object? value;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of AppConfigEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppConfigEntryCopyWith<_AppConfigEntry> get copyWith => __$AppConfigEntryCopyWithImpl<_AppConfigEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppConfigEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppConfigEntry&&(identical(other.key, key) || other.key == key)&&const DeepCollectionEquality().equals(other.value, value)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,const DeepCollectionEquality().hash(value),updatedAt);

@override
String toString() {
  return 'AppConfigEntry(key: $key, value: $value, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AppConfigEntryCopyWith<$Res> implements $AppConfigEntryCopyWith<$Res> {
  factory _$AppConfigEntryCopyWith(_AppConfigEntry value, $Res Function(_AppConfigEntry) _then) = __$AppConfigEntryCopyWithImpl;
@override @useResult
$Res call({
 String key,@JsonKey(fromJson: _valueFromJson, toJson: _valueToJson) Object? value,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$AppConfigEntryCopyWithImpl<$Res>
    implements _$AppConfigEntryCopyWith<$Res> {
  __$AppConfigEntryCopyWithImpl(this._self, this._then);

  final _AppConfigEntry _self;
  final $Res Function(_AppConfigEntry) _then;

/// Create a copy of AppConfigEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = freezed,Object? updatedAt = null,}) {
  return _then(_AppConfigEntry(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value ,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
