// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reviews_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewsEvent()';
}


}

/// @nodoc
class $ReviewsEventCopyWith<$Res>  {
$ReviewsEventCopyWith(ReviewsEvent _, $Res Function(ReviewsEvent) __);
}


/// Adds pattern-matching-related methods to [ReviewsEvent].
extension ReviewsEventPatterns on ReviewsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _PageChanged value)?  pageChanged,TResult Function( _OpenListenerRequested value)?  openListenerRequested,TResult Function( _ClearSelectedListener value)?  clearSelectedListener,TResult Function( _ApproveRequested value)?  approveRequested,TResult Function( _RejectRequested value)?  rejectRequested,TResult Function( _IdentityDecideRequested value)?  identityDecideRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _OpenListenerRequested() when openListenerRequested != null:
return openListenerRequested(_that);case _ClearSelectedListener() when clearSelectedListener != null:
return clearSelectedListener(_that);case _ApproveRequested() when approveRequested != null:
return approveRequested(_that);case _RejectRequested() when rejectRequested != null:
return rejectRequested(_that);case _IdentityDecideRequested() when identityDecideRequested != null:
return identityDecideRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _PageChanged value)  pageChanged,required TResult Function( _OpenListenerRequested value)  openListenerRequested,required TResult Function( _ClearSelectedListener value)  clearSelectedListener,required TResult Function( _ApproveRequested value)  approveRequested,required TResult Function( _RejectRequested value)  rejectRequested,required TResult Function( _IdentityDecideRequested value)  identityDecideRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _PageChanged():
return pageChanged(_that);case _OpenListenerRequested():
return openListenerRequested(_that);case _ClearSelectedListener():
return clearSelectedListener(_that);case _ApproveRequested():
return approveRequested(_that);case _RejectRequested():
return rejectRequested(_that);case _IdentityDecideRequested():
return identityDecideRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _PageChanged value)?  pageChanged,TResult? Function( _OpenListenerRequested value)?  openListenerRequested,TResult? Function( _ClearSelectedListener value)?  clearSelectedListener,TResult? Function( _ApproveRequested value)?  approveRequested,TResult? Function( _RejectRequested value)?  rejectRequested,TResult? Function( _IdentityDecideRequested value)?  identityDecideRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _OpenListenerRequested() when openListenerRequested != null:
return openListenerRequested(_that);case _ClearSelectedListener() when clearSelectedListener != null:
return clearSelectedListener(_that);case _ApproveRequested() when approveRequested != null:
return approveRequested(_that);case _RejectRequested() when rejectRequested != null:
return rejectRequested(_that);case _IdentityDecideRequested() when identityDecideRequested != null:
return identityDecideRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int page)?  pageChanged,TResult Function( String listenerId)?  openListenerRequested,TResult Function()?  clearSelectedListener,TResult Function( String listenerId)?  approveRequested,TResult Function( String listenerId,  String reason,  List<String> stepsToRefill)?  rejectRequested,TResult Function( String verificationId,  IdentityDecision decision,  String? note)?  identityDecideRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _OpenListenerRequested() when openListenerRequested != null:
return openListenerRequested(_that.listenerId);case _ClearSelectedListener() when clearSelectedListener != null:
return clearSelectedListener();case _ApproveRequested() when approveRequested != null:
return approveRequested(_that.listenerId);case _RejectRequested() when rejectRequested != null:
return rejectRequested(_that.listenerId,_that.reason,_that.stepsToRefill);case _IdentityDecideRequested() when identityDecideRequested != null:
return identityDecideRequested(_that.verificationId,_that.decision,_that.note);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int page)  pageChanged,required TResult Function( String listenerId)  openListenerRequested,required TResult Function()  clearSelectedListener,required TResult Function( String listenerId)  approveRequested,required TResult Function( String listenerId,  String reason,  List<String> stepsToRefill)  rejectRequested,required TResult Function( String verificationId,  IdentityDecision decision,  String? note)  identityDecideRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _PageChanged():
return pageChanged(_that.page);case _OpenListenerRequested():
return openListenerRequested(_that.listenerId);case _ClearSelectedListener():
return clearSelectedListener();case _ApproveRequested():
return approveRequested(_that.listenerId);case _RejectRequested():
return rejectRequested(_that.listenerId,_that.reason,_that.stepsToRefill);case _IdentityDecideRequested():
return identityDecideRequested(_that.verificationId,_that.decision,_that.note);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int page)?  pageChanged,TResult? Function( String listenerId)?  openListenerRequested,TResult? Function()?  clearSelectedListener,TResult? Function( String listenerId)?  approveRequested,TResult? Function( String listenerId,  String reason,  List<String> stepsToRefill)?  rejectRequested,TResult? Function( String verificationId,  IdentityDecision decision,  String? note)?  identityDecideRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _OpenListenerRequested() when openListenerRequested != null:
return openListenerRequested(_that.listenerId);case _ClearSelectedListener() when clearSelectedListener != null:
return clearSelectedListener();case _ApproveRequested() when approveRequested != null:
return approveRequested(_that.listenerId);case _RejectRequested() when rejectRequested != null:
return rejectRequested(_that.listenerId,_that.reason,_that.stepsToRefill);case _IdentityDecideRequested() when identityDecideRequested != null:
return identityDecideRequested(_that.verificationId,_that.decision,_that.note);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements ReviewsEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewsEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements ReviewsEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewsEvent.refreshRequested()';
}


}




/// @nodoc


class _PageChanged implements ReviewsEvent {
  const _PageChanged(this.page);
  

 final  int page;

/// Create a copy of ReviewsEvent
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
  return 'ReviewsEvent.pageChanged(page: $page)';
}


}

/// @nodoc
abstract mixin class _$PageChangedCopyWith<$Res> implements $ReviewsEventCopyWith<$Res> {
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

/// Create a copy of ReviewsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_PageChanged(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _OpenListenerRequested implements ReviewsEvent {
  const _OpenListenerRequested(this.listenerId);
  

 final  String listenerId;

/// Create a copy of ReviewsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenListenerRequestedCopyWith<_OpenListenerRequested> get copyWith => __$OpenListenerRequestedCopyWithImpl<_OpenListenerRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenListenerRequested&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId));
}


@override
int get hashCode => Object.hash(runtimeType,listenerId);

@override
String toString() {
  return 'ReviewsEvent.openListenerRequested(listenerId: $listenerId)';
}


}

/// @nodoc
abstract mixin class _$OpenListenerRequestedCopyWith<$Res> implements $ReviewsEventCopyWith<$Res> {
  factory _$OpenListenerRequestedCopyWith(_OpenListenerRequested value, $Res Function(_OpenListenerRequested) _then) = __$OpenListenerRequestedCopyWithImpl;
@useResult
$Res call({
 String listenerId
});




}
/// @nodoc
class __$OpenListenerRequestedCopyWithImpl<$Res>
    implements _$OpenListenerRequestedCopyWith<$Res> {
  __$OpenListenerRequestedCopyWithImpl(this._self, this._then);

  final _OpenListenerRequested _self;
  final $Res Function(_OpenListenerRequested) _then;

/// Create a copy of ReviewsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listenerId = null,}) {
  return _then(_OpenListenerRequested(
null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearSelectedListener implements ReviewsEvent {
  const _ClearSelectedListener();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearSelectedListener);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewsEvent.clearSelectedListener()';
}


}




/// @nodoc


class _ApproveRequested implements ReviewsEvent {
  const _ApproveRequested(this.listenerId);
  

 final  String listenerId;

/// Create a copy of ReviewsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApproveRequestedCopyWith<_ApproveRequested> get copyWith => __$ApproveRequestedCopyWithImpl<_ApproveRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApproveRequested&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId));
}


@override
int get hashCode => Object.hash(runtimeType,listenerId);

@override
String toString() {
  return 'ReviewsEvent.approveRequested(listenerId: $listenerId)';
}


}

/// @nodoc
abstract mixin class _$ApproveRequestedCopyWith<$Res> implements $ReviewsEventCopyWith<$Res> {
  factory _$ApproveRequestedCopyWith(_ApproveRequested value, $Res Function(_ApproveRequested) _then) = __$ApproveRequestedCopyWithImpl;
@useResult
$Res call({
 String listenerId
});




}
/// @nodoc
class __$ApproveRequestedCopyWithImpl<$Res>
    implements _$ApproveRequestedCopyWith<$Res> {
  __$ApproveRequestedCopyWithImpl(this._self, this._then);

  final _ApproveRequested _self;
  final $Res Function(_ApproveRequested) _then;

/// Create a copy of ReviewsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listenerId = null,}) {
  return _then(_ApproveRequested(
null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RejectRequested implements ReviewsEvent {
  const _RejectRequested({required this.listenerId, required this.reason, required final  List<String> stepsToRefill}): _stepsToRefill = stepsToRefill;
  

 final  String listenerId;
 final  String reason;
 final  List<String> _stepsToRefill;
 List<String> get stepsToRefill {
  if (_stepsToRefill is EqualUnmodifiableListView) return _stepsToRefill;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stepsToRefill);
}


/// Create a copy of ReviewsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RejectRequestedCopyWith<_RejectRequested> get copyWith => __$RejectRequestedCopyWithImpl<_RejectRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RejectRequested&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.reason, reason) || other.reason == reason)&&const DeepCollectionEquality().equals(other._stepsToRefill, _stepsToRefill));
}


@override
int get hashCode => Object.hash(runtimeType,listenerId,reason,const DeepCollectionEquality().hash(_stepsToRefill));

@override
String toString() {
  return 'ReviewsEvent.rejectRequested(listenerId: $listenerId, reason: $reason, stepsToRefill: $stepsToRefill)';
}


}

/// @nodoc
abstract mixin class _$RejectRequestedCopyWith<$Res> implements $ReviewsEventCopyWith<$Res> {
  factory _$RejectRequestedCopyWith(_RejectRequested value, $Res Function(_RejectRequested) _then) = __$RejectRequestedCopyWithImpl;
@useResult
$Res call({
 String listenerId, String reason, List<String> stepsToRefill
});




}
/// @nodoc
class __$RejectRequestedCopyWithImpl<$Res>
    implements _$RejectRequestedCopyWith<$Res> {
  __$RejectRequestedCopyWithImpl(this._self, this._then);

  final _RejectRequested _self;
  final $Res Function(_RejectRequested) _then;

/// Create a copy of ReviewsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listenerId = null,Object? reason = null,Object? stepsToRefill = null,}) {
  return _then(_RejectRequested(
listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,stepsToRefill: null == stepsToRefill ? _self._stepsToRefill : stepsToRefill // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _IdentityDecideRequested implements ReviewsEvent {
  const _IdentityDecideRequested({required this.verificationId, required this.decision, this.note});
  

 final  String verificationId;
 final  IdentityDecision decision;
 final  String? note;

/// Create a copy of ReviewsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdentityDecideRequestedCopyWith<_IdentityDecideRequested> get copyWith => __$IdentityDecideRequestedCopyWithImpl<_IdentityDecideRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IdentityDecideRequested&&(identical(other.verificationId, verificationId) || other.verificationId == verificationId)&&(identical(other.decision, decision) || other.decision == decision)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode => Object.hash(runtimeType,verificationId,decision,note);

@override
String toString() {
  return 'ReviewsEvent.identityDecideRequested(verificationId: $verificationId, decision: $decision, note: $note)';
}


}

/// @nodoc
abstract mixin class _$IdentityDecideRequestedCopyWith<$Res> implements $ReviewsEventCopyWith<$Res> {
  factory _$IdentityDecideRequestedCopyWith(_IdentityDecideRequested value, $Res Function(_IdentityDecideRequested) _then) = __$IdentityDecideRequestedCopyWithImpl;
@useResult
$Res call({
 String verificationId, IdentityDecision decision, String? note
});




}
/// @nodoc
class __$IdentityDecideRequestedCopyWithImpl<$Res>
    implements _$IdentityDecideRequestedCopyWith<$Res> {
  __$IdentityDecideRequestedCopyWithImpl(this._self, this._then);

  final _IdentityDecideRequested _self;
  final $Res Function(_IdentityDecideRequested) _then;

/// Create a copy of ReviewsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? verificationId = null,Object? decision = null,Object? note = freezed,}) {
  return _then(_IdentityDecideRequested(
verificationId: null == verificationId ? _self.verificationId : verificationId // ignore: cast_nullable_to_non_nullable
as String,decision: null == decision ? _self.decision : decision // ignore: cast_nullable_to_non_nullable
as IdentityDecision,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _ClearMessages implements ReviewsEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewsEvent.clearMessages()';
}


}




// dart format on
