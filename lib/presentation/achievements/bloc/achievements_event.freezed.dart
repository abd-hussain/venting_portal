// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'achievements_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AchievementsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AchievementsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AchievementsEvent()';
}


}

/// @nodoc
class $AchievementsEventCopyWith<$Res>  {
$AchievementsEventCopyWith(AchievementsEvent _, $Res Function(AchievementsEvent) __);
}


/// Adds pattern-matching-related methods to [AchievementsEvent].
extension AchievementsEventPatterns on AchievementsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _UpsertRequested value)?  upsertRequested,TResult Function( _GrantRequested value)?  grantRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _UpsertRequested() when upsertRequested != null:
return upsertRequested(_that);case _GrantRequested() when grantRequested != null:
return grantRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _UpsertRequested value)  upsertRequested,required TResult Function( _GrantRequested value)  grantRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _UpsertRequested():
return upsertRequested(_that);case _GrantRequested():
return grantRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _UpsertRequested value)?  upsertRequested,TResult? Function( _GrantRequested value)?  grantRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _UpsertRequested() when upsertRequested != null:
return upsertRequested(_that);case _GrantRequested() when grantRequested != null:
return grantRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( String id,  String titleKey,  String subtitleKey,  String descriptionKey,  int sortOrder,  bool isActive)?  upsertRequested,TResult Function( String ventorId,  String achievementId)?  grantRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _UpsertRequested() when upsertRequested != null:
return upsertRequested(_that.id,_that.titleKey,_that.subtitleKey,_that.descriptionKey,_that.sortOrder,_that.isActive);case _GrantRequested() when grantRequested != null:
return grantRequested(_that.ventorId,_that.achievementId);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( String id,  String titleKey,  String subtitleKey,  String descriptionKey,  int sortOrder,  bool isActive)  upsertRequested,required TResult Function( String ventorId,  String achievementId)  grantRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _UpsertRequested():
return upsertRequested(_that.id,_that.titleKey,_that.subtitleKey,_that.descriptionKey,_that.sortOrder,_that.isActive);case _GrantRequested():
return grantRequested(_that.ventorId,_that.achievementId);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( String id,  String titleKey,  String subtitleKey,  String descriptionKey,  int sortOrder,  bool isActive)?  upsertRequested,TResult? Function( String ventorId,  String achievementId)?  grantRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _UpsertRequested() when upsertRequested != null:
return upsertRequested(_that.id,_that.titleKey,_that.subtitleKey,_that.descriptionKey,_that.sortOrder,_that.isActive);case _GrantRequested() when grantRequested != null:
return grantRequested(_that.ventorId,_that.achievementId);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements AchievementsEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AchievementsEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements AchievementsEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AchievementsEvent.refreshRequested()';
}


}




/// @nodoc


class _UpsertRequested implements AchievementsEvent {
  const _UpsertRequested({required this.id, required this.titleKey, required this.subtitleKey, required this.descriptionKey, required this.sortOrder, required this.isActive});
  

 final  String id;
 final  String titleKey;
 final  String subtitleKey;
 final  String descriptionKey;
 final  int sortOrder;
 final  bool isActive;

/// Create a copy of AchievementsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpsertRequestedCopyWith<_UpsertRequested> get copyWith => __$UpsertRequestedCopyWithImpl<_UpsertRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpsertRequested&&(identical(other.id, id) || other.id == id)&&(identical(other.titleKey, titleKey) || other.titleKey == titleKey)&&(identical(other.subtitleKey, subtitleKey) || other.subtitleKey == subtitleKey)&&(identical(other.descriptionKey, descriptionKey) || other.descriptionKey == descriptionKey)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,id,titleKey,subtitleKey,descriptionKey,sortOrder,isActive);

@override
String toString() {
  return 'AchievementsEvent.upsertRequested(id: $id, titleKey: $titleKey, subtitleKey: $subtitleKey, descriptionKey: $descriptionKey, sortOrder: $sortOrder, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$UpsertRequestedCopyWith<$Res> implements $AchievementsEventCopyWith<$Res> {
  factory _$UpsertRequestedCopyWith(_UpsertRequested value, $Res Function(_UpsertRequested) _then) = __$UpsertRequestedCopyWithImpl;
@useResult
$Res call({
 String id, String titleKey, String subtitleKey, String descriptionKey, int sortOrder, bool isActive
});




}
/// @nodoc
class __$UpsertRequestedCopyWithImpl<$Res>
    implements _$UpsertRequestedCopyWith<$Res> {
  __$UpsertRequestedCopyWithImpl(this._self, this._then);

  final _UpsertRequested _self;
  final $Res Function(_UpsertRequested) _then;

/// Create a copy of AchievementsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? titleKey = null,Object? subtitleKey = null,Object? descriptionKey = null,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(_UpsertRequested(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,subtitleKey: null == subtitleKey ? _self.subtitleKey : subtitleKey // ignore: cast_nullable_to_non_nullable
as String,descriptionKey: null == descriptionKey ? _self.descriptionKey : descriptionKey // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _GrantRequested implements AchievementsEvent {
  const _GrantRequested({required this.ventorId, required this.achievementId});
  

 final  String ventorId;
 final  String achievementId;

/// Create a copy of AchievementsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GrantRequestedCopyWith<_GrantRequested> get copyWith => __$GrantRequestedCopyWithImpl<_GrantRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GrantRequested&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.achievementId, achievementId) || other.achievementId == achievementId));
}


@override
int get hashCode => Object.hash(runtimeType,ventorId,achievementId);

@override
String toString() {
  return 'AchievementsEvent.grantRequested(ventorId: $ventorId, achievementId: $achievementId)';
}


}

/// @nodoc
abstract mixin class _$GrantRequestedCopyWith<$Res> implements $AchievementsEventCopyWith<$Res> {
  factory _$GrantRequestedCopyWith(_GrantRequested value, $Res Function(_GrantRequested) _then) = __$GrantRequestedCopyWithImpl;
@useResult
$Res call({
 String ventorId, String achievementId
});




}
/// @nodoc
class __$GrantRequestedCopyWithImpl<$Res>
    implements _$GrantRequestedCopyWith<$Res> {
  __$GrantRequestedCopyWithImpl(this._self, this._then);

  final _GrantRequested _self;
  final $Res Function(_GrantRequested) _then;

/// Create a copy of AchievementsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ventorId = null,Object? achievementId = null,}) {
  return _then(_GrantRequested(
ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,achievementId: null == achievementId ? _self.achievementId : achievementId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearMessages implements AchievementsEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AchievementsEvent.clearMessages()';
}


}




// dart format on
