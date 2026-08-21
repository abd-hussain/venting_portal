// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TrainingEvent()';
}


}

/// @nodoc
class $TrainingEventCopyWith<$Res>  {
$TrainingEventCopyWith(TrainingEvent _, $Res Function(TrainingEvent) __);
}


/// Adds pattern-matching-related methods to [TrainingEvent].
extension TrainingEventPatterns on TrainingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _TabChanged value)?  tabChanged,TResult Function( _UpsertModuleRequested value)?  upsertModuleRequested,TResult Function( _ListenerIdChanged value)?  listenerIdChanged,TResult Function( _LoadListenerTrainingRequested value)?  loadListenerTrainingRequested,TResult Function( _ForceCompleteRequested value)?  forceCompleteRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _UpsertModuleRequested() when upsertModuleRequested != null:
return upsertModuleRequested(_that);case _ListenerIdChanged() when listenerIdChanged != null:
return listenerIdChanged(_that);case _LoadListenerTrainingRequested() when loadListenerTrainingRequested != null:
return loadListenerTrainingRequested(_that);case _ForceCompleteRequested() when forceCompleteRequested != null:
return forceCompleteRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _TabChanged value)  tabChanged,required TResult Function( _UpsertModuleRequested value)  upsertModuleRequested,required TResult Function( _ListenerIdChanged value)  listenerIdChanged,required TResult Function( _LoadListenerTrainingRequested value)  loadListenerTrainingRequested,required TResult Function( _ForceCompleteRequested value)  forceCompleteRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _TabChanged():
return tabChanged(_that);case _UpsertModuleRequested():
return upsertModuleRequested(_that);case _ListenerIdChanged():
return listenerIdChanged(_that);case _LoadListenerTrainingRequested():
return loadListenerTrainingRequested(_that);case _ForceCompleteRequested():
return forceCompleteRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _TabChanged value)?  tabChanged,TResult? Function( _UpsertModuleRequested value)?  upsertModuleRequested,TResult? Function( _ListenerIdChanged value)?  listenerIdChanged,TResult? Function( _LoadListenerTrainingRequested value)?  loadListenerTrainingRequested,TResult? Function( _ForceCompleteRequested value)?  forceCompleteRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _UpsertModuleRequested() when upsertModuleRequested != null:
return upsertModuleRequested(_that);case _ListenerIdChanged() when listenerIdChanged != null:
return listenerIdChanged(_that);case _LoadListenerTrainingRequested() when loadListenerTrainingRequested != null:
return loadListenerTrainingRequested(_that);case _ForceCompleteRequested() when forceCompleteRequested != null:
return forceCompleteRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int index)?  tabChanged,TResult Function( String id,  String titleKey,  String contentUrl,  int sortOrder,  bool isActive)?  upsertModuleRequested,TResult Function( String listenerId)?  listenerIdChanged,TResult Function()?  loadListenerTrainingRequested,TResult Function( String moduleId)?  forceCompleteRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _UpsertModuleRequested() when upsertModuleRequested != null:
return upsertModuleRequested(_that.id,_that.titleKey,_that.contentUrl,_that.sortOrder,_that.isActive);case _ListenerIdChanged() when listenerIdChanged != null:
return listenerIdChanged(_that.listenerId);case _LoadListenerTrainingRequested() when loadListenerTrainingRequested != null:
return loadListenerTrainingRequested();case _ForceCompleteRequested() when forceCompleteRequested != null:
return forceCompleteRequested(_that.moduleId);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int index)  tabChanged,required TResult Function( String id,  String titleKey,  String contentUrl,  int sortOrder,  bool isActive)  upsertModuleRequested,required TResult Function( String listenerId)  listenerIdChanged,required TResult Function()  loadListenerTrainingRequested,required TResult Function( String moduleId)  forceCompleteRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _TabChanged():
return tabChanged(_that.index);case _UpsertModuleRequested():
return upsertModuleRequested(_that.id,_that.titleKey,_that.contentUrl,_that.sortOrder,_that.isActive);case _ListenerIdChanged():
return listenerIdChanged(_that.listenerId);case _LoadListenerTrainingRequested():
return loadListenerTrainingRequested();case _ForceCompleteRequested():
return forceCompleteRequested(_that.moduleId);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int index)?  tabChanged,TResult? Function( String id,  String titleKey,  String contentUrl,  int sortOrder,  bool isActive)?  upsertModuleRequested,TResult? Function( String listenerId)?  listenerIdChanged,TResult? Function()?  loadListenerTrainingRequested,TResult? Function( String moduleId)?  forceCompleteRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _UpsertModuleRequested() when upsertModuleRequested != null:
return upsertModuleRequested(_that.id,_that.titleKey,_that.contentUrl,_that.sortOrder,_that.isActive);case _ListenerIdChanged() when listenerIdChanged != null:
return listenerIdChanged(_that.listenerId);case _LoadListenerTrainingRequested() when loadListenerTrainingRequested != null:
return loadListenerTrainingRequested();case _ForceCompleteRequested() when forceCompleteRequested != null:
return forceCompleteRequested(_that.moduleId);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements TrainingEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TrainingEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements TrainingEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TrainingEvent.refreshRequested()';
}


}




/// @nodoc


class _TabChanged implements TrainingEvent {
  const _TabChanged(this.index);
  

 final  int index;

/// Create a copy of TrainingEvent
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
  return 'TrainingEvent.tabChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class _$TabChangedCopyWith<$Res> implements $TrainingEventCopyWith<$Res> {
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

/// Create a copy of TrainingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_TabChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _UpsertModuleRequested implements TrainingEvent {
  const _UpsertModuleRequested({required this.id, required this.titleKey, required this.contentUrl, required this.sortOrder, required this.isActive});
  

 final  String id;
 final  String titleKey;
 final  String contentUrl;
 final  int sortOrder;
 final  bool isActive;

/// Create a copy of TrainingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpsertModuleRequestedCopyWith<_UpsertModuleRequested> get copyWith => __$UpsertModuleRequestedCopyWithImpl<_UpsertModuleRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpsertModuleRequested&&(identical(other.id, id) || other.id == id)&&(identical(other.titleKey, titleKey) || other.titleKey == titleKey)&&(identical(other.contentUrl, contentUrl) || other.contentUrl == contentUrl)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,id,titleKey,contentUrl,sortOrder,isActive);

@override
String toString() {
  return 'TrainingEvent.upsertModuleRequested(id: $id, titleKey: $titleKey, contentUrl: $contentUrl, sortOrder: $sortOrder, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$UpsertModuleRequestedCopyWith<$Res> implements $TrainingEventCopyWith<$Res> {
  factory _$UpsertModuleRequestedCopyWith(_UpsertModuleRequested value, $Res Function(_UpsertModuleRequested) _then) = __$UpsertModuleRequestedCopyWithImpl;
@useResult
$Res call({
 String id, String titleKey, String contentUrl, int sortOrder, bool isActive
});




}
/// @nodoc
class __$UpsertModuleRequestedCopyWithImpl<$Res>
    implements _$UpsertModuleRequestedCopyWith<$Res> {
  __$UpsertModuleRequestedCopyWithImpl(this._self, this._then);

  final _UpsertModuleRequested _self;
  final $Res Function(_UpsertModuleRequested) _then;

/// Create a copy of TrainingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? titleKey = null,Object? contentUrl = null,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(_UpsertModuleRequested(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,contentUrl: null == contentUrl ? _self.contentUrl : contentUrl // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ListenerIdChanged implements TrainingEvent {
  const _ListenerIdChanged(this.listenerId);
  

 final  String listenerId;

/// Create a copy of TrainingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerIdChangedCopyWith<_ListenerIdChanged> get copyWith => __$ListenerIdChangedCopyWithImpl<_ListenerIdChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerIdChanged&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId));
}


@override
int get hashCode => Object.hash(runtimeType,listenerId);

@override
String toString() {
  return 'TrainingEvent.listenerIdChanged(listenerId: $listenerId)';
}


}

/// @nodoc
abstract mixin class _$ListenerIdChangedCopyWith<$Res> implements $TrainingEventCopyWith<$Res> {
  factory _$ListenerIdChangedCopyWith(_ListenerIdChanged value, $Res Function(_ListenerIdChanged) _then) = __$ListenerIdChangedCopyWithImpl;
@useResult
$Res call({
 String listenerId
});




}
/// @nodoc
class __$ListenerIdChangedCopyWithImpl<$Res>
    implements _$ListenerIdChangedCopyWith<$Res> {
  __$ListenerIdChangedCopyWithImpl(this._self, this._then);

  final _ListenerIdChanged _self;
  final $Res Function(_ListenerIdChanged) _then;

/// Create a copy of TrainingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listenerId = null,}) {
  return _then(_ListenerIdChanged(
null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LoadListenerTrainingRequested implements TrainingEvent {
  const _LoadListenerTrainingRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadListenerTrainingRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TrainingEvent.loadListenerTrainingRequested()';
}


}




/// @nodoc


class _ForceCompleteRequested implements TrainingEvent {
  const _ForceCompleteRequested(this.moduleId);
  

 final  String moduleId;

/// Create a copy of TrainingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForceCompleteRequestedCopyWith<_ForceCompleteRequested> get copyWith => __$ForceCompleteRequestedCopyWithImpl<_ForceCompleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForceCompleteRequested&&(identical(other.moduleId, moduleId) || other.moduleId == moduleId));
}


@override
int get hashCode => Object.hash(runtimeType,moduleId);

@override
String toString() {
  return 'TrainingEvent.forceCompleteRequested(moduleId: $moduleId)';
}


}

/// @nodoc
abstract mixin class _$ForceCompleteRequestedCopyWith<$Res> implements $TrainingEventCopyWith<$Res> {
  factory _$ForceCompleteRequestedCopyWith(_ForceCompleteRequested value, $Res Function(_ForceCompleteRequested) _then) = __$ForceCompleteRequestedCopyWithImpl;
@useResult
$Res call({
 String moduleId
});




}
/// @nodoc
class __$ForceCompleteRequestedCopyWithImpl<$Res>
    implements _$ForceCompleteRequestedCopyWith<$Res> {
  __$ForceCompleteRequestedCopyWithImpl(this._self, this._then);

  final _ForceCompleteRequested _self;
  final $Res Function(_ForceCompleteRequested) _then;

/// Create a copy of TrainingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? moduleId = null,}) {
  return _then(_ForceCompleteRequested(
null == moduleId ? _self.moduleId : moduleId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearMessages implements TrainingEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TrainingEvent.clearMessages()';
}


}




// dart format on
