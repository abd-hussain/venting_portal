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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _TabChanged value)?  tabChanged,TResult Function( _UpsertFlagRequested value)?  upsertFlagRequested,TResult Function( _UpsertConfigRequested value)?  upsertConfigRequested,TResult Function( _UpsertEarningsTierRequested value)?  upsertEarningsTierRequested,TResult Function( _DeleteEarningsTierRequested value)?  deleteEarningsTierRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _UpsertFlagRequested() when upsertFlagRequested != null:
return upsertFlagRequested(_that);case _UpsertConfigRequested() when upsertConfigRequested != null:
return upsertConfigRequested(_that);case _UpsertEarningsTierRequested() when upsertEarningsTierRequested != null:
return upsertEarningsTierRequested(_that);case _DeleteEarningsTierRequested() when deleteEarningsTierRequested != null:
return deleteEarningsTierRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _TabChanged value)  tabChanged,required TResult Function( _UpsertFlagRequested value)  upsertFlagRequested,required TResult Function( _UpsertConfigRequested value)  upsertConfigRequested,required TResult Function( _UpsertEarningsTierRequested value)  upsertEarningsTierRequested,required TResult Function( _DeleteEarningsTierRequested value)  deleteEarningsTierRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _TabChanged():
return tabChanged(_that);case _UpsertFlagRequested():
return upsertFlagRequested(_that);case _UpsertConfigRequested():
return upsertConfigRequested(_that);case _UpsertEarningsTierRequested():
return upsertEarningsTierRequested(_that);case _DeleteEarningsTierRequested():
return deleteEarningsTierRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _TabChanged value)?  tabChanged,TResult? Function( _UpsertFlagRequested value)?  upsertFlagRequested,TResult? Function( _UpsertConfigRequested value)?  upsertConfigRequested,TResult? Function( _UpsertEarningsTierRequested value)?  upsertEarningsTierRequested,TResult? Function( _DeleteEarningsTierRequested value)?  deleteEarningsTierRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _UpsertFlagRequested() when upsertFlagRequested != null:
return upsertFlagRequested(_that);case _UpsertConfigRequested() when upsertConfigRequested != null:
return upsertConfigRequested(_that);case _UpsertEarningsTierRequested() when upsertEarningsTierRequested != null:
return upsertEarningsTierRequested(_that);case _DeleteEarningsTierRequested() when deleteEarningsTierRequested != null:
return deleteEarningsTierRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int index)?  tabChanged,TResult Function( String key,  String? description,  bool enabled,  int rolloutPercent,  String audience)?  upsertFlagRequested,TResult Function( String key,  Object? value)?  upsertConfigRequested,TResult Function( String id,  double ratePerMinute,  String? label,  bool isNew)?  upsertEarningsTierRequested,TResult Function( String id)?  deleteEarningsTierRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _UpsertFlagRequested() when upsertFlagRequested != null:
return upsertFlagRequested(_that.key,_that.description,_that.enabled,_that.rolloutPercent,_that.audience);case _UpsertConfigRequested() when upsertConfigRequested != null:
return upsertConfigRequested(_that.key,_that.value);case _UpsertEarningsTierRequested() when upsertEarningsTierRequested != null:
return upsertEarningsTierRequested(_that.id,_that.ratePerMinute,_that.label,_that.isNew);case _DeleteEarningsTierRequested() when deleteEarningsTierRequested != null:
return deleteEarningsTierRequested(_that.id);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int index)  tabChanged,required TResult Function( String key,  String? description,  bool enabled,  int rolloutPercent,  String audience)  upsertFlagRequested,required TResult Function( String key,  Object? value)  upsertConfigRequested,required TResult Function( String id,  double ratePerMinute,  String? label,  bool isNew)  upsertEarningsTierRequested,required TResult Function( String id)  deleteEarningsTierRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _TabChanged():
return tabChanged(_that.index);case _UpsertFlagRequested():
return upsertFlagRequested(_that.key,_that.description,_that.enabled,_that.rolloutPercent,_that.audience);case _UpsertConfigRequested():
return upsertConfigRequested(_that.key,_that.value);case _UpsertEarningsTierRequested():
return upsertEarningsTierRequested(_that.id,_that.ratePerMinute,_that.label,_that.isNew);case _DeleteEarningsTierRequested():
return deleteEarningsTierRequested(_that.id);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int index)?  tabChanged,TResult? Function( String key,  String? description,  bool enabled,  int rolloutPercent,  String audience)?  upsertFlagRequested,TResult? Function( String key,  Object? value)?  upsertConfigRequested,TResult? Function( String id,  double ratePerMinute,  String? label,  bool isNew)?  upsertEarningsTierRequested,TResult? Function( String id)?  deleteEarningsTierRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _UpsertFlagRequested() when upsertFlagRequested != null:
return upsertFlagRequested(_that.key,_that.description,_that.enabled,_that.rolloutPercent,_that.audience);case _UpsertConfigRequested() when upsertConfigRequested != null:
return upsertConfigRequested(_that.key,_that.value);case _UpsertEarningsTierRequested() when upsertEarningsTierRequested != null:
return upsertEarningsTierRequested(_that.id,_that.ratePerMinute,_that.label,_that.isNew);case _DeleteEarningsTierRequested() when deleteEarningsTierRequested != null:
return deleteEarningsTierRequested(_that.id);case _ClearMessages() when clearMessages != null:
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


class _UpsertEarningsTierRequested implements ConfigEvent {
  const _UpsertEarningsTierRequested({required this.id, required this.ratePerMinute, this.label, this.isNew = false});
  

 final  String id;
 final  double ratePerMinute;
 final  String? label;
@JsonKey() final  bool isNew;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpsertEarningsTierRequestedCopyWith<_UpsertEarningsTierRequested> get copyWith => __$UpsertEarningsTierRequestedCopyWithImpl<_UpsertEarningsTierRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpsertEarningsTierRequested&&(identical(other.id, id) || other.id == id)&&(identical(other.ratePerMinute, ratePerMinute) || other.ratePerMinute == ratePerMinute)&&(identical(other.label, label) || other.label == label)&&(identical(other.isNew, isNew) || other.isNew == isNew));
}


@override
int get hashCode => Object.hash(runtimeType,id,ratePerMinute,label,isNew);

@override
String toString() {
  return 'ConfigEvent.upsertEarningsTierRequested(id: $id, ratePerMinute: $ratePerMinute, label: $label, isNew: $isNew)';
}


}

/// @nodoc
abstract mixin class _$UpsertEarningsTierRequestedCopyWith<$Res> implements $ConfigEventCopyWith<$Res> {
  factory _$UpsertEarningsTierRequestedCopyWith(_UpsertEarningsTierRequested value, $Res Function(_UpsertEarningsTierRequested) _then) = __$UpsertEarningsTierRequestedCopyWithImpl;
@useResult
$Res call({
 String id, double ratePerMinute, String? label, bool isNew
});




}
/// @nodoc
class __$UpsertEarningsTierRequestedCopyWithImpl<$Res>
    implements _$UpsertEarningsTierRequestedCopyWith<$Res> {
  __$UpsertEarningsTierRequestedCopyWithImpl(this._self, this._then);

  final _UpsertEarningsTierRequested _self;
  final $Res Function(_UpsertEarningsTierRequested) _then;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ratePerMinute = null,Object? label = freezed,Object? isNew = null,}) {
  return _then(_UpsertEarningsTierRequested(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ratePerMinute: null == ratePerMinute ? _self.ratePerMinute : ratePerMinute // ignore: cast_nullable_to_non_nullable
as double,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,isNew: null == isNew ? _self.isNew : isNew // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _DeleteEarningsTierRequested implements ConfigEvent {
  const _DeleteEarningsTierRequested(this.id);
  

 final  String id;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteEarningsTierRequestedCopyWith<_DeleteEarningsTierRequested> get copyWith => __$DeleteEarningsTierRequestedCopyWithImpl<_DeleteEarningsTierRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteEarningsTierRequested&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ConfigEvent.deleteEarningsTierRequested(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteEarningsTierRequestedCopyWith<$Res> implements $ConfigEventCopyWith<$Res> {
  factory _$DeleteEarningsTierRequestedCopyWith(_DeleteEarningsTierRequested value, $Res Function(_DeleteEarningsTierRequested) _then) = __$DeleteEarningsTierRequestedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class __$DeleteEarningsTierRequestedCopyWithImpl<$Res>
    implements _$DeleteEarningsTierRequestedCopyWith<$Res> {
  __$DeleteEarningsTierRequestedCopyWithImpl(this._self, this._then);

  final _DeleteEarningsTierRequested _self;
  final $Res Function(_DeleteEarningsTierRequested) _then;

/// Create a copy of ConfigEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteEarningsTierRequested(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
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
