// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsEvent()';
}


}

/// @nodoc
class $NotificationsEventCopyWith<$Res>  {
$NotificationsEventCopyWith(NotificationsEvent _, $Res Function(NotificationsEvent) __);
}


/// Adds pattern-matching-related methods to [NotificationsEvent].
extension NotificationsEventPatterns on NotificationsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _PageChanged value)?  pageChanged,TResult Function( _BroadcastRequested value)?  broadcastRequested,TResult Function( _SendToUserRequested value)?  sendToUserRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _BroadcastRequested() when broadcastRequested != null:
return broadcastRequested(_that);case _SendToUserRequested() when sendToUserRequested != null:
return sendToUserRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _PageChanged value)  pageChanged,required TResult Function( _BroadcastRequested value)  broadcastRequested,required TResult Function( _SendToUserRequested value)  sendToUserRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _PageChanged():
return pageChanged(_that);case _BroadcastRequested():
return broadcastRequested(_that);case _SendToUserRequested():
return sendToUserRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _PageChanged value)?  pageChanged,TResult? Function( _BroadcastRequested value)?  broadcastRequested,TResult? Function( _SendToUserRequested value)?  sendToUserRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _BroadcastRequested() when broadcastRequested != null:
return broadcastRequested(_that);case _SendToUserRequested() when sendToUserRequested != null:
return sendToUserRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int page)?  pageChanged,TResult Function( String title,  String body,  BroadcastAudience audience,  List<String>? userIds)?  broadcastRequested,TResult Function( String userId,  String title,  String body)?  sendToUserRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _BroadcastRequested() when broadcastRequested != null:
return broadcastRequested(_that.title,_that.body,_that.audience,_that.userIds);case _SendToUserRequested() when sendToUserRequested != null:
return sendToUserRequested(_that.userId,_that.title,_that.body);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int page)  pageChanged,required TResult Function( String title,  String body,  BroadcastAudience audience,  List<String>? userIds)  broadcastRequested,required TResult Function( String userId,  String title,  String body)  sendToUserRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _PageChanged():
return pageChanged(_that.page);case _BroadcastRequested():
return broadcastRequested(_that.title,_that.body,_that.audience,_that.userIds);case _SendToUserRequested():
return sendToUserRequested(_that.userId,_that.title,_that.body);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int page)?  pageChanged,TResult? Function( String title,  String body,  BroadcastAudience audience,  List<String>? userIds)?  broadcastRequested,TResult? Function( String userId,  String title,  String body)?  sendToUserRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _BroadcastRequested() when broadcastRequested != null:
return broadcastRequested(_that.title,_that.body,_that.audience,_that.userIds);case _SendToUserRequested() when sendToUserRequested != null:
return sendToUserRequested(_that.userId,_that.title,_that.body);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements NotificationsEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements NotificationsEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsEvent.refreshRequested()';
}


}




/// @nodoc


class _PageChanged implements NotificationsEvent {
  const _PageChanged(this.page);
  

 final  int page;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageChangedCopyWith<_PageChanged> get copyWith => __$PageChangedCopyWithImpl<_PageChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageChanged&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'NotificationsEvent.pageChanged(page: $page)';
}


}

/// @nodoc
abstract mixin class _$PageChangedCopyWith<$Res> implements $NotificationsEventCopyWith<$Res> {
  factory _$PageChangedCopyWith(_PageChanged value, $Res Function(_PageChanged) _then) = __$PageChangedCopyWithImpl;
@useResult
$Res call({
 int page
});




}
/// @nodoc
class __$PageChangedCopyWithImpl<$Res>
    implements _$PageChangedCopyWith<$Res> {
  __$PageChangedCopyWithImpl(this._self, this._then);

  final _PageChanged _self;
  final $Res Function(_PageChanged) _then;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_PageChanged(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _BroadcastRequested implements NotificationsEvent {
  const _BroadcastRequested({required this.title, required this.body, required this.audience, final  List<String>? userIds}): _userIds = userIds;
  

 final  String title;
 final  String body;
 final  BroadcastAudience audience;
 final  List<String>? _userIds;
 List<String>? get userIds {
  final value = _userIds;
  if (value == null) return null;
  if (_userIds is EqualUnmodifiableListView) return _userIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BroadcastRequestedCopyWith<_BroadcastRequested> get copyWith => __$BroadcastRequestedCopyWithImpl<_BroadcastRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BroadcastRequested&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.audience, audience) || other.audience == audience)&&const DeepCollectionEquality().equals(other._userIds, _userIds));
}


@override
int get hashCode => Object.hash(runtimeType,title,body,audience,const DeepCollectionEquality().hash(_userIds));

@override
String toString() {
  return 'NotificationsEvent.broadcastRequested(title: $title, body: $body, audience: $audience, userIds: $userIds)';
}


}

/// @nodoc
abstract mixin class _$BroadcastRequestedCopyWith<$Res> implements $NotificationsEventCopyWith<$Res> {
  factory _$BroadcastRequestedCopyWith(_BroadcastRequested value, $Res Function(_BroadcastRequested) _then) = __$BroadcastRequestedCopyWithImpl;
@useResult
$Res call({
 String title, String body, BroadcastAudience audience, List<String>? userIds
});




}
/// @nodoc
class __$BroadcastRequestedCopyWithImpl<$Res>
    implements _$BroadcastRequestedCopyWith<$Res> {
  __$BroadcastRequestedCopyWithImpl(this._self, this._then);

  final _BroadcastRequested _self;
  final $Res Function(_BroadcastRequested) _then;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,Object? body = null,Object? audience = null,Object? userIds = freezed,}) {
  return _then(_BroadcastRequested(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as BroadcastAudience,userIds: freezed == userIds ? _self._userIds : userIds // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

/// @nodoc


class _SendToUserRequested implements NotificationsEvent {
  const _SendToUserRequested({required this.userId, required this.title, required this.body});
  

 final  String userId;
 final  String title;
 final  String body;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendToUserRequestedCopyWith<_SendToUserRequested> get copyWith => __$SendToUserRequestedCopyWithImpl<_SendToUserRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendToUserRequested&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,userId,title,body);

@override
String toString() {
  return 'NotificationsEvent.sendToUserRequested(userId: $userId, title: $title, body: $body)';
}


}

/// @nodoc
abstract mixin class _$SendToUserRequestedCopyWith<$Res> implements $NotificationsEventCopyWith<$Res> {
  factory _$SendToUserRequestedCopyWith(_SendToUserRequested value, $Res Function(_SendToUserRequested) _then) = __$SendToUserRequestedCopyWithImpl;
@useResult
$Res call({
 String userId, String title, String body
});




}
/// @nodoc
class __$SendToUserRequestedCopyWithImpl<$Res>
    implements _$SendToUserRequestedCopyWith<$Res> {
  __$SendToUserRequestedCopyWithImpl(this._self, this._then);

  final _SendToUserRequested _self;
  final $Res Function(_SendToUserRequested) _then;

/// Create a copy of NotificationsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? title = null,Object? body = null,}) {
  return _then(_SendToUserRequested(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearMessages implements NotificationsEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'NotificationsEvent.clearMessages()';
}


}




// dart format on
