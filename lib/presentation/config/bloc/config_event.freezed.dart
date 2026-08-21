// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConfigEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConfigEvent()';
}


}

/// @nodoc
class $ConfigEventCopyWith<$Res>  {
$ConfigEventCopyWith(ConfigEvent _, $Res Function(ConfigEvent) __);
}


/// Adds pattern-matching-related methods to [ConfigEvent].
extension ConfigEventPatterns on ConfigEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _TabChanged value)?  tabChanged,TResult Function( _UpsertFlagRequested value)?  upsertFlagRequested,TResult Function( _UpsertConfigRequested value)?  upsertConfigRequested,TResult Function( _UpdateEarningsTiersRequested value)?  updateEarningsTiersRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _UpsertFlagRequested() when upsertFlagRequested != null:
return upsertFlagRequested(_that);case _UpsertConfigRequested() when upsertConfigRequested != null:
return upsertConfigRequested(_that);case _UpdateEarningsTiersRequested() when updateEarningsTiersRequested != null:
return updateEarningsTiersRequested(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _TabChanged value)  tabChanged,required TResult Function( _UpsertFlagRequested value)  upsertFlagRequested,required TResult Function( _UpsertConfigRequested value)  upsertConfigRequested,required TResult Function( _UpdateEarningsTiersRequested value)  updateEarningsTiersRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _TabChanged():
return tabChanged(_that);case _UpsertFlagRequested():
return upsertFlagRequested(_that);case _UpsertConfigRequested():
return upsertConfigRequested(_that);case _UpdateEarningsTiersRequested():
return updateEarningsTiersRequested(_that);case _ClearMessages():
return clearMessages(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _TabChanged value)?  tabChanged,TResult? Function( _UpsertFlagRequested value)?  upsertFlagRequested,TResult? Function( _UpsertConfigRequested value)?  upsertConfigRequested,TResult? Function( _UpdateEarningsTiersRequested value)?  updateEarningsTiersRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _UpsertFlagRequested() when upsertFlagRequested != null:
return upsertFlagRequested(_that);case _UpsertConfigRequested() when upsertConfigRequested != null:
return upsertConfigRequested(_that);case _UpdateEarningsTiersRequested() when updateEarningsTiersRequested != null:
return updateEarningsTiersRequested(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int index)?  tabChanged,TResult Function( String key,  String? description,  bool enabled,  int rolloutPercent,  String audience)?  upsertFlagRequested,TResult Function( String key,  Object? value)?  upsertConfigRequested,TResult Function( Map<String, dynamic> tiers)?  updateEarningsTiersRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _UpsertFlagRequested() when upsertFlagRequested != null:
return upsertFlagRequested(_that.key,_that.description,_that.enabled,_that.rolloutPercent,_that.audience);case _UpsertConfigRequested() when upsertConfigRequested != null:
return upsertConfigRequested(_that.key,_that.value);case _UpdateEarningsTiersRequested() when updateEarningsTiersRequested != null:
return updateEarningsTiersRequested(_that.tiers);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int index)  tabChanged,required TResult Function( String key,  String? description,  bool enabled,  int rolloutPercent,  String audience)  upsertFlagRequested,required TResult Function( String key,  Object? value)  upsertConfigRequested,required TResult Function( Map<String, dynamic> tiers)  updateEarningsTiersRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _TabChanged():
return tabChanged(_that.index);case _UpsertFlagRequested():
return upsertFlagRequested(_that.key,_that.description,_that.enabled,_that.rolloutPercent,_that.audience);case _UpsertConfigRequested():
return upsertConfigRequested(_that.key,_that.value);case _UpdateEarningsTiersRequested():
return updateEarningsTiersRequested(_that.tiers);case _ClearMessages():
return clearMessages();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int index)?  tabChanged,TResult? Function( String key,  String? description,  bool enabled,  int rolloutPercent,  String audience)?  upsertFlagRequested,TResult? Function( String key,  Object? value)?  upsertConfigRequested,TResult? Function( Map<String, dynamic> tiers)?  updateEarningsTiersRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _UpsertFlagRequested() when upsertFlagRequested != null:
return upsertFlagRequested(_that.key,_that.description,_that.enabled,_that.rolloutPercent,_that.audience);case _UpsertConfigRequested() when upsertConfigRequested != null:
return upsertConfigRequested(_that.key,_that.value);case _UpdateEarningsTiersRequested() when updateEarningsTiersRequested != null:
return updateEarningsTiersRequested(_that.tiers);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements ConfigEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConfigEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements ConfigEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConfigEvent.refreshRequested()';
}


}




/// @nodoc


class _TabChanged implements ConfigEvent {
  const _TabChanged(this.index);
  

 final  int index;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TabChangedCopyWith<_TabChanged> get copyWith => __$TabChangedCopyWithImpl<_TabChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TabChanged&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'ConfigEvent.tabChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class _$TabChangedCopyWith<$Res> implements $ConfigEventCopyWith<$Res> {
  factory _$TabChangedCopyWith(_TabChanged value, $Res Function(_TabChanged) _then) = __$TabChangedCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$TabChangedCopyWithImpl<$Res>
    implements _$TabChangedCopyWith<$Res> {
  __$TabChangedCopyWithImpl(this._self, this._then);

  final _TabChanged _self;
  final $Res Function(_TabChanged) _then;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_TabChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _UpsertFlagRequested implements ConfigEvent {
  const _UpsertFlagRequested({required this.key, this.description, required this.enabled, required this.rolloutPercent, required this.audience});
  

 final  String key;
 final  String? description;
 final  bool enabled;
 final  int rolloutPercent;
 final  String audience;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpsertFlagRequestedCopyWith<_UpsertFlagRequested> get copyWith => __$UpsertFlagRequestedCopyWithImpl<_UpsertFlagRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpsertFlagRequested&&(identical(other.key, key) || other.key == key)&&(identical(other.description, description) || other.description == description)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.rolloutPercent, rolloutPercent) || other.rolloutPercent == rolloutPercent)&&(identical(other.audience, audience) || other.audience == audience));
}


@override
int get hashCode => Object.hash(runtimeType,key,description,enabled,rolloutPercent,audience);

@override
String toString() {
  return 'ConfigEvent.upsertFlagRequested(key: $key, description: $description, enabled: $enabled, rolloutPercent: $rolloutPercent, audience: $audience)';
}


}

/// @nodoc
abstract mixin class _$UpsertFlagRequestedCopyWith<$Res> implements $ConfigEventCopyWith<$Res> {
  factory _$UpsertFlagRequestedCopyWith(_UpsertFlagRequested value, $Res Function(_UpsertFlagRequested) _then) = __$UpsertFlagRequestedCopyWithImpl;
@useResult
$Res call({
 String key, String? description, bool enabled, int rolloutPercent, String audience
});




}
/// @nodoc
class __$UpsertFlagRequestedCopyWithImpl<$Res>
    implements _$UpsertFlagRequestedCopyWith<$Res> {
  __$UpsertFlagRequestedCopyWithImpl(this._self, this._then);

  final _UpsertFlagRequested _self;
  final $Res Function(_UpsertFlagRequested) _then;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,Object? description = freezed,Object? enabled = null,Object? rolloutPercent = null,Object? audience = null,}) {
  return _then(_UpsertFlagRequested(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,rolloutPercent: null == rolloutPercent ? _self.rolloutPercent : rolloutPercent // ignore: cast_nullable_to_non_nullable
as int,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpsertConfigRequested implements ConfigEvent {
  const _UpsertConfigRequested({required this.key, required this.value});
  

 final  String key;
 final  Object? value;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpsertConfigRequestedCopyWith<_UpsertConfigRequested> get copyWith => __$UpsertConfigRequestedCopyWithImpl<_UpsertConfigRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpsertConfigRequested&&(identical(other.key, key) || other.key == key)&&const DeepCollectionEquality().equals(other.value, value));
}


@override
int get hashCode => Object.hash(runtimeType,key,const DeepCollectionEquality().hash(value));

@override
String toString() {
  return 'ConfigEvent.upsertConfigRequested(key: $key, value: $value)';
}


}

/// @nodoc
abstract mixin class _$UpsertConfigRequestedCopyWith<$Res> implements $ConfigEventCopyWith<$Res> {
  factory _$UpsertConfigRequestedCopyWith(_UpsertConfigRequested value, $Res Function(_UpsertConfigRequested) _then) = __$UpsertConfigRequestedCopyWithImpl;
@useResult
$Res call({
 String key, Object? value
});




}
/// @nodoc
class __$UpsertConfigRequestedCopyWithImpl<$Res>
    implements _$UpsertConfigRequestedCopyWith<$Res> {
  __$UpsertConfigRequestedCopyWithImpl(this._self, this._then);

  final _UpsertConfigRequested _self;
  final $Res Function(_UpsertConfigRequested) _then;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = freezed,}) {
  return _then(_UpsertConfigRequested(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value ,
  ));
}


}

/// @nodoc


class _UpdateEarningsTiersRequested implements ConfigEvent {
  const _UpdateEarningsTiersRequested(final  Map<String, dynamic> tiers): _tiers = tiers;
  

 final  Map<String, dynamic> _tiers;
 Map<String, dynamic> get tiers {
  if (_tiers is EqualUnmodifiableMapView) return _tiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tiers);
}


/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateEarningsTiersRequestedCopyWith<_UpdateEarningsTiersRequested> get copyWith => __$UpdateEarningsTiersRequestedCopyWithImpl<_UpdateEarningsTiersRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateEarningsTiersRequested&&const DeepCollectionEquality().equals(other._tiers, _tiers));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tiers));

@override
String toString() {
  return 'ConfigEvent.updateEarningsTiersRequested(tiers: $tiers)';
}


}

/// @nodoc
abstract mixin class _$UpdateEarningsTiersRequestedCopyWith<$Res> implements $ConfigEventCopyWith<$Res> {
  factory _$UpdateEarningsTiersRequestedCopyWith(_UpdateEarningsTiersRequested value, $Res Function(_UpdateEarningsTiersRequested) _then) = __$UpdateEarningsTiersRequestedCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> tiers
});




}
/// @nodoc
class __$UpdateEarningsTiersRequestedCopyWithImpl<$Res>
    implements _$UpdateEarningsTiersRequestedCopyWith<$Res> {
  __$UpdateEarningsTiersRequestedCopyWithImpl(this._self, this._then);

  final _UpdateEarningsTiersRequested _self;
  final $Res Function(_UpdateEarningsTiersRequested) _then;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tiers = null,}) {
  return _then(_UpdateEarningsTiersRequested(
null == tiers ? _self._tiers : tiers // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

/// @nodoc


class _ClearMessages implements ConfigEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConfigEvent.clearMessages()';
}


}




// dart format on
