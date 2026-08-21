// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_detail_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserDetailEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDetailEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserDetailEvent()';
}


}

/// @nodoc
class $UserDetailEventCopyWith<$Res>  {
$UserDetailEventCopyWith(UserDetailEvent _, $Res Function(UserDetailEvent) __);
}


/// Adds pattern-matching-related methods to [UserDetailEvent].
extension UserDetailEventPatterns on UserDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _SuspendRequested value)?  suspendRequested,TResult Function( _UnsuspendRequested value)?  unsuspendRequested,TResult Function( _BanRequested value)?  banRequested,TResult Function( _ForceLogoutRequested value)?  forceLogoutRequested,TResult Function( _UpdateRequested value)?  updateRequested,TResult Function( _AddNoteRequested value)?  addNoteRequested,TResult Function( _UpdateNoteRequested value)?  updateNoteRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _SuspendRequested() when suspendRequested != null:
return suspendRequested(_that);case _UnsuspendRequested() when unsuspendRequested != null:
return unsuspendRequested(_that);case _BanRequested() when banRequested != null:
return banRequested(_that);case _ForceLogoutRequested() when forceLogoutRequested != null:
return forceLogoutRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _AddNoteRequested() when addNoteRequested != null:
return addNoteRequested(_that);case _UpdateNoteRequested() when updateNoteRequested != null:
return updateNoteRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _SuspendRequested value)  suspendRequested,required TResult Function( _UnsuspendRequested value)  unsuspendRequested,required TResult Function( _BanRequested value)  banRequested,required TResult Function( _ForceLogoutRequested value)  forceLogoutRequested,required TResult Function( _UpdateRequested value)  updateRequested,required TResult Function( _AddNoteRequested value)  addNoteRequested,required TResult Function( _UpdateNoteRequested value)  updateNoteRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _SuspendRequested():
return suspendRequested(_that);case _UnsuspendRequested():
return unsuspendRequested(_that);case _BanRequested():
return banRequested(_that);case _ForceLogoutRequested():
return forceLogoutRequested(_that);case _UpdateRequested():
return updateRequested(_that);case _AddNoteRequested():
return addNoteRequested(_that);case _UpdateNoteRequested():
return updateNoteRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _SuspendRequested value)?  suspendRequested,TResult? Function( _UnsuspendRequested value)?  unsuspendRequested,TResult? Function( _BanRequested value)?  banRequested,TResult? Function( _ForceLogoutRequested value)?  forceLogoutRequested,TResult? Function( _UpdateRequested value)?  updateRequested,TResult? Function( _AddNoteRequested value)?  addNoteRequested,TResult? Function( _UpdateNoteRequested value)?  updateNoteRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _SuspendRequested() when suspendRequested != null:
return suspendRequested(_that);case _UnsuspendRequested() when unsuspendRequested != null:
return unsuspendRequested(_that);case _BanRequested() when banRequested != null:
return banRequested(_that);case _ForceLogoutRequested() when forceLogoutRequested != null:
return forceLogoutRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _AddNoteRequested() when addNoteRequested != null:
return addNoteRequested(_that);case _UpdateNoteRequested() when updateNoteRequested != null:
return updateNoteRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String userId)?  started,TResult Function()?  refreshRequested,TResult Function( String reason,  DateTime? suspendedUntil)?  suspendRequested,TResult Function( String reason)?  unsuspendRequested,TResult Function( String reason)?  banRequested,TResult Function( String reason)?  forceLogoutRequested,TResult Function( String? email,  bool? isActive,  bool? registrationComplete)?  updateRequested,TResult Function( String body)?  addNoteRequested,TResult Function( String noteId,  String body)?  updateNoteRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that.userId);case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _SuspendRequested() when suspendRequested != null:
return suspendRequested(_that.reason,_that.suspendedUntil);case _UnsuspendRequested() when unsuspendRequested != null:
return unsuspendRequested(_that.reason);case _BanRequested() when banRequested != null:
return banRequested(_that.reason);case _ForceLogoutRequested() when forceLogoutRequested != null:
return forceLogoutRequested(_that.reason);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.email,_that.isActive,_that.registrationComplete);case _AddNoteRequested() when addNoteRequested != null:
return addNoteRequested(_that.body);case _UpdateNoteRequested() when updateNoteRequested != null:
return updateNoteRequested(_that.noteId,_that.body);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String userId)  started,required TResult Function()  refreshRequested,required TResult Function( String reason,  DateTime? suspendedUntil)  suspendRequested,required TResult Function( String reason)  unsuspendRequested,required TResult Function( String reason)  banRequested,required TResult Function( String reason)  forceLogoutRequested,required TResult Function( String? email,  bool? isActive,  bool? registrationComplete)  updateRequested,required TResult Function( String body)  addNoteRequested,required TResult Function( String noteId,  String body)  updateNoteRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started(_that.userId);case _RefreshRequested():
return refreshRequested();case _SuspendRequested():
return suspendRequested(_that.reason,_that.suspendedUntil);case _UnsuspendRequested():
return unsuspendRequested(_that.reason);case _BanRequested():
return banRequested(_that.reason);case _ForceLogoutRequested():
return forceLogoutRequested(_that.reason);case _UpdateRequested():
return updateRequested(_that.email,_that.isActive,_that.registrationComplete);case _AddNoteRequested():
return addNoteRequested(_that.body);case _UpdateNoteRequested():
return updateNoteRequested(_that.noteId,_that.body);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String userId)?  started,TResult? Function()?  refreshRequested,TResult? Function( String reason,  DateTime? suspendedUntil)?  suspendRequested,TResult? Function( String reason)?  unsuspendRequested,TResult? Function( String reason)?  banRequested,TResult? Function( String reason)?  forceLogoutRequested,TResult? Function( String? email,  bool? isActive,  bool? registrationComplete)?  updateRequested,TResult? Function( String body)?  addNoteRequested,TResult? Function( String noteId,  String body)?  updateNoteRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that.userId);case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _SuspendRequested() when suspendRequested != null:
return suspendRequested(_that.reason,_that.suspendedUntil);case _UnsuspendRequested() when unsuspendRequested != null:
return unsuspendRequested(_that.reason);case _BanRequested() when banRequested != null:
return banRequested(_that.reason);case _ForceLogoutRequested() when forceLogoutRequested != null:
return forceLogoutRequested(_that.reason);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.email,_that.isActive,_that.registrationComplete);case _AddNoteRequested() when addNoteRequested != null:
return addNoteRequested(_that.body);case _UpdateNoteRequested() when updateNoteRequested != null:
return updateNoteRequested(_that.noteId,_that.body);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements UserDetailEvent {
  const _Started(this.userId);
  

 final  String userId;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartedCopyWith<_Started> get copyWith => __$StartedCopyWithImpl<_Started>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'UserDetailEvent.started(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$StartedCopyWith<$Res> implements $UserDetailEventCopyWith<$Res> {
  factory _$StartedCopyWith(_Started value, $Res Function(_Started) _then) = __$StartedCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$StartedCopyWithImpl<$Res>
    implements _$StartedCopyWith<$Res> {
  __$StartedCopyWithImpl(this._self, this._then);

  final _Started _self;
  final $Res Function(_Started) _then;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_Started(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RefreshRequested implements UserDetailEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserDetailEvent.refreshRequested()';
}


}




/// @nodoc


class _SuspendRequested implements UserDetailEvent {
  const _SuspendRequested({required this.reason, this.suspendedUntil});
  

 final  String reason;
 final  DateTime? suspendedUntil;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuspendRequestedCopyWith<_SuspendRequested> get copyWith => __$SuspendRequestedCopyWithImpl<_SuspendRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SuspendRequested&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.suspendedUntil, suspendedUntil) || other.suspendedUntil == suspendedUntil));
}


@override
int get hashCode => Object.hash(runtimeType,reason,suspendedUntil);

@override
String toString() {
  return 'UserDetailEvent.suspendRequested(reason: $reason, suspendedUntil: $suspendedUntil)';
}


}

/// @nodoc
abstract mixin class _$SuspendRequestedCopyWith<$Res> implements $UserDetailEventCopyWith<$Res> {
  factory _$SuspendRequestedCopyWith(_SuspendRequested value, $Res Function(_SuspendRequested) _then) = __$SuspendRequestedCopyWithImpl;
@useResult
$Res call({
 String reason, DateTime? suspendedUntil
});




}
/// @nodoc
class __$SuspendRequestedCopyWithImpl<$Res>
    implements _$SuspendRequestedCopyWith<$Res> {
  __$SuspendRequestedCopyWithImpl(this._self, this._then);

  final _SuspendRequested _self;
  final $Res Function(_SuspendRequested) _then;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? suspendedUntil = freezed,}) {
  return _then(_SuspendRequested(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,suspendedUntil: freezed == suspendedUntil ? _self.suspendedUntil : suspendedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class _UnsuspendRequested implements UserDetailEvent {
  const _UnsuspendRequested({required this.reason});
  

 final  String reason;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnsuspendRequestedCopyWith<_UnsuspendRequested> get copyWith => __$UnsuspendRequestedCopyWithImpl<_UnsuspendRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnsuspendRequested&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'UserDetailEvent.unsuspendRequested(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$UnsuspendRequestedCopyWith<$Res> implements $UserDetailEventCopyWith<$Res> {
  factory _$UnsuspendRequestedCopyWith(_UnsuspendRequested value, $Res Function(_UnsuspendRequested) _then) = __$UnsuspendRequestedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class __$UnsuspendRequestedCopyWithImpl<$Res>
    implements _$UnsuspendRequestedCopyWith<$Res> {
  __$UnsuspendRequestedCopyWithImpl(this._self, this._then);

  final _UnsuspendRequested _self;
  final $Res Function(_UnsuspendRequested) _then;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_UnsuspendRequested(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _BanRequested implements UserDetailEvent {
  const _BanRequested({required this.reason});
  

 final  String reason;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BanRequestedCopyWith<_BanRequested> get copyWith => __$BanRequestedCopyWithImpl<_BanRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BanRequested&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'UserDetailEvent.banRequested(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$BanRequestedCopyWith<$Res> implements $UserDetailEventCopyWith<$Res> {
  factory _$BanRequestedCopyWith(_BanRequested value, $Res Function(_BanRequested) _then) = __$BanRequestedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class __$BanRequestedCopyWithImpl<$Res>
    implements _$BanRequestedCopyWith<$Res> {
  __$BanRequestedCopyWithImpl(this._self, this._then);

  final _BanRequested _self;
  final $Res Function(_BanRequested) _then;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_BanRequested(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ForceLogoutRequested implements UserDetailEvent {
  const _ForceLogoutRequested({required this.reason});
  

 final  String reason;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForceLogoutRequestedCopyWith<_ForceLogoutRequested> get copyWith => __$ForceLogoutRequestedCopyWithImpl<_ForceLogoutRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ForceLogoutRequested&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'UserDetailEvent.forceLogoutRequested(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ForceLogoutRequestedCopyWith<$Res> implements $UserDetailEventCopyWith<$Res> {
  factory _$ForceLogoutRequestedCopyWith(_ForceLogoutRequested value, $Res Function(_ForceLogoutRequested) _then) = __$ForceLogoutRequestedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class __$ForceLogoutRequestedCopyWithImpl<$Res>
    implements _$ForceLogoutRequestedCopyWith<$Res> {
  __$ForceLogoutRequestedCopyWithImpl(this._self, this._then);

  final _ForceLogoutRequested _self;
  final $Res Function(_ForceLogoutRequested) _then;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_ForceLogoutRequested(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateRequested implements UserDetailEvent {
  const _UpdateRequested({this.email, this.isActive, this.registrationComplete});
  

 final  String? email;
 final  bool? isActive;
 final  bool? registrationComplete;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateRequestedCopyWith<_UpdateRequested> get copyWith => __$UpdateRequestedCopyWithImpl<_UpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateRequested&&(identical(other.email, email) || other.email == email)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.registrationComplete, registrationComplete) || other.registrationComplete == registrationComplete));
}


@override
int get hashCode => Object.hash(runtimeType,email,isActive,registrationComplete);

@override
String toString() {
  return 'UserDetailEvent.updateRequested(email: $email, isActive: $isActive, registrationComplete: $registrationComplete)';
}


}

/// @nodoc
abstract mixin class _$UpdateRequestedCopyWith<$Res> implements $UserDetailEventCopyWith<$Res> {
  factory _$UpdateRequestedCopyWith(_UpdateRequested value, $Res Function(_UpdateRequested) _then) = __$UpdateRequestedCopyWithImpl;
@useResult
$Res call({
 String? email, bool? isActive, bool? registrationComplete
});




}
/// @nodoc
class __$UpdateRequestedCopyWithImpl<$Res>
    implements _$UpdateRequestedCopyWith<$Res> {
  __$UpdateRequestedCopyWithImpl(this._self, this._then);

  final _UpdateRequested _self;
  final $Res Function(_UpdateRequested) _then;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = freezed,Object? isActive = freezed,Object? registrationComplete = freezed,}) {
  return _then(_UpdateRequested(
email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,isActive: freezed == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool?,registrationComplete: freezed == registrationComplete ? _self.registrationComplete : registrationComplete // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc


class _AddNoteRequested implements UserDetailEvent {
  const _AddNoteRequested(this.body);
  

 final  String body;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddNoteRequestedCopyWith<_AddNoteRequested> get copyWith => __$AddNoteRequestedCopyWithImpl<_AddNoteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddNoteRequested&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,body);

@override
String toString() {
  return 'UserDetailEvent.addNoteRequested(body: $body)';
}


}

/// @nodoc
abstract mixin class _$AddNoteRequestedCopyWith<$Res> implements $UserDetailEventCopyWith<$Res> {
  factory _$AddNoteRequestedCopyWith(_AddNoteRequested value, $Res Function(_AddNoteRequested) _then) = __$AddNoteRequestedCopyWithImpl;
@useResult
$Res call({
 String body
});




}
/// @nodoc
class __$AddNoteRequestedCopyWithImpl<$Res>
    implements _$AddNoteRequestedCopyWith<$Res> {
  __$AddNoteRequestedCopyWithImpl(this._self, this._then);

  final _AddNoteRequested _self;
  final $Res Function(_AddNoteRequested) _then;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? body = null,}) {
  return _then(_AddNoteRequested(
null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateNoteRequested implements UserDetailEvent {
  const _UpdateNoteRequested({required this.noteId, required this.body});
  

 final  String noteId;
 final  String body;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateNoteRequestedCopyWith<_UpdateNoteRequested> get copyWith => __$UpdateNoteRequestedCopyWithImpl<_UpdateNoteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateNoteRequested&&(identical(other.noteId, noteId) || other.noteId == noteId)&&(identical(other.body, body) || other.body == body));
}


@override
int get hashCode => Object.hash(runtimeType,noteId,body);

@override
String toString() {
  return 'UserDetailEvent.updateNoteRequested(noteId: $noteId, body: $body)';
}


}

/// @nodoc
abstract mixin class _$UpdateNoteRequestedCopyWith<$Res> implements $UserDetailEventCopyWith<$Res> {
  factory _$UpdateNoteRequestedCopyWith(_UpdateNoteRequested value, $Res Function(_UpdateNoteRequested) _then) = __$UpdateNoteRequestedCopyWithImpl;
@useResult
$Res call({
 String noteId, String body
});




}
/// @nodoc
class __$UpdateNoteRequestedCopyWithImpl<$Res>
    implements _$UpdateNoteRequestedCopyWith<$Res> {
  __$UpdateNoteRequestedCopyWithImpl(this._self, this._then);

  final _UpdateNoteRequested _self;
  final $Res Function(_UpdateNoteRequested) _then;

/// Create a copy of UserDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? noteId = null,Object? body = null,}) {
  return _then(_UpdateNoteRequested(
noteId: null == noteId ? _self.noteId : noteId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearMessages implements UserDetailEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UserDetailEvent.clearMessages()';
}


}




// dart format on
