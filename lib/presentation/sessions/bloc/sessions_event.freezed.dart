// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sessions_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SessionsEvent()';
}


}

/// @nodoc
class $SessionsEventCopyWith<$Res>  {
$SessionsEventCopyWith(SessionsEvent _, $Res Function(SessionsEvent) __);
}


/// Adds pattern-matching-related methods to [SessionsEvent].
extension SessionsEventPatterns on SessionsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _TabChanged value)?  tabChanged,TResult Function( _StatusFilterChanged value)?  statusFilterChanged,TResult Function( _VentorIdChanged value)?  ventorIdChanged,TResult Function( _ListenerIdChanged value)?  listenerIdChanged,TResult Function( _ApplyFiltersRequested value)?  applyFiltersRequested,TResult Function( _PageChanged value)?  pageChanged,TResult Function( _OpenSessionRequested value)?  openSessionRequested,TResult Function( _ClearSelectedSession value)?  clearSelectedSession,TResult Function( _CancelRequested value)?  cancelRequested,TResult Function( _RefundRequested value)?  refundRequested,TResult Function( _RequestStatusFilterChanged value)?  requestStatusFilterChanged,TResult Function( _RequestsPageChanged value)?  requestsPageChanged,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that);case _VentorIdChanged() when ventorIdChanged != null:
return ventorIdChanged(_that);case _ListenerIdChanged() when listenerIdChanged != null:
return listenerIdChanged(_that);case _ApplyFiltersRequested() when applyFiltersRequested != null:
return applyFiltersRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _OpenSessionRequested() when openSessionRequested != null:
return openSessionRequested(_that);case _ClearSelectedSession() when clearSelectedSession != null:
return clearSelectedSession(_that);case _CancelRequested() when cancelRequested != null:
return cancelRequested(_that);case _RefundRequested() when refundRequested != null:
return refundRequested(_that);case _RequestStatusFilterChanged() when requestStatusFilterChanged != null:
return requestStatusFilterChanged(_that);case _RequestsPageChanged() when requestsPageChanged != null:
return requestsPageChanged(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _TabChanged value)  tabChanged,required TResult Function( _StatusFilterChanged value)  statusFilterChanged,required TResult Function( _VentorIdChanged value)  ventorIdChanged,required TResult Function( _ListenerIdChanged value)  listenerIdChanged,required TResult Function( _ApplyFiltersRequested value)  applyFiltersRequested,required TResult Function( _PageChanged value)  pageChanged,required TResult Function( _OpenSessionRequested value)  openSessionRequested,required TResult Function( _ClearSelectedSession value)  clearSelectedSession,required TResult Function( _CancelRequested value)  cancelRequested,required TResult Function( _RefundRequested value)  refundRequested,required TResult Function( _RequestStatusFilterChanged value)  requestStatusFilterChanged,required TResult Function( _RequestsPageChanged value)  requestsPageChanged,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _TabChanged():
return tabChanged(_that);case _StatusFilterChanged():
return statusFilterChanged(_that);case _VentorIdChanged():
return ventorIdChanged(_that);case _ListenerIdChanged():
return listenerIdChanged(_that);case _ApplyFiltersRequested():
return applyFiltersRequested(_that);case _PageChanged():
return pageChanged(_that);case _OpenSessionRequested():
return openSessionRequested(_that);case _ClearSelectedSession():
return clearSelectedSession(_that);case _CancelRequested():
return cancelRequested(_that);case _RefundRequested():
return refundRequested(_that);case _RequestStatusFilterChanged():
return requestStatusFilterChanged(_that);case _RequestsPageChanged():
return requestsPageChanged(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _TabChanged value)?  tabChanged,TResult? Function( _StatusFilterChanged value)?  statusFilterChanged,TResult? Function( _VentorIdChanged value)?  ventorIdChanged,TResult? Function( _ListenerIdChanged value)?  listenerIdChanged,TResult? Function( _ApplyFiltersRequested value)?  applyFiltersRequested,TResult? Function( _PageChanged value)?  pageChanged,TResult? Function( _OpenSessionRequested value)?  openSessionRequested,TResult? Function( _ClearSelectedSession value)?  clearSelectedSession,TResult? Function( _CancelRequested value)?  cancelRequested,TResult? Function( _RefundRequested value)?  refundRequested,TResult? Function( _RequestStatusFilterChanged value)?  requestStatusFilterChanged,TResult? Function( _RequestsPageChanged value)?  requestsPageChanged,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that);case _VentorIdChanged() when ventorIdChanged != null:
return ventorIdChanged(_that);case _ListenerIdChanged() when listenerIdChanged != null:
return listenerIdChanged(_that);case _ApplyFiltersRequested() when applyFiltersRequested != null:
return applyFiltersRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _OpenSessionRequested() when openSessionRequested != null:
return openSessionRequested(_that);case _ClearSelectedSession() when clearSelectedSession != null:
return clearSelectedSession(_that);case _CancelRequested() when cancelRequested != null:
return cancelRequested(_that);case _RefundRequested() when refundRequested != null:
return refundRequested(_that);case _RequestStatusFilterChanged() when requestStatusFilterChanged != null:
return requestStatusFilterChanged(_that);case _RequestsPageChanged() when requestsPageChanged != null:
return requestsPageChanged(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int index)?  tabChanged,TResult Function( BookingSessionStatus? status)?  statusFilterChanged,TResult Function( String ventorId)?  ventorIdChanged,TResult Function( String listenerId)?  listenerIdChanged,TResult Function()?  applyFiltersRequested,TResult Function( int page)?  pageChanged,TResult Function( String sessionId)?  openSessionRequested,TResult Function()?  clearSelectedSession,TResult Function( String sessionId,  String? reason)?  cancelRequested,TResult Function( String sessionId,  double? amount)?  refundRequested,TResult Function( BookingSessionRequestStatus? status)?  requestStatusFilterChanged,TResult Function( int page)?  requestsPageChanged,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that.status);case _VentorIdChanged() when ventorIdChanged != null:
return ventorIdChanged(_that.ventorId);case _ListenerIdChanged() when listenerIdChanged != null:
return listenerIdChanged(_that.listenerId);case _ApplyFiltersRequested() when applyFiltersRequested != null:
return applyFiltersRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _OpenSessionRequested() when openSessionRequested != null:
return openSessionRequested(_that.sessionId);case _ClearSelectedSession() when clearSelectedSession != null:
return clearSelectedSession();case _CancelRequested() when cancelRequested != null:
return cancelRequested(_that.sessionId,_that.reason);case _RefundRequested() when refundRequested != null:
return refundRequested(_that.sessionId,_that.amount);case _RequestStatusFilterChanged() when requestStatusFilterChanged != null:
return requestStatusFilterChanged(_that.status);case _RequestsPageChanged() when requestsPageChanged != null:
return requestsPageChanged(_that.page);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int index)  tabChanged,required TResult Function( BookingSessionStatus? status)  statusFilterChanged,required TResult Function( String ventorId)  ventorIdChanged,required TResult Function( String listenerId)  listenerIdChanged,required TResult Function()  applyFiltersRequested,required TResult Function( int page)  pageChanged,required TResult Function( String sessionId)  openSessionRequested,required TResult Function()  clearSelectedSession,required TResult Function( String sessionId,  String? reason)  cancelRequested,required TResult Function( String sessionId,  double? amount)  refundRequested,required TResult Function( BookingSessionRequestStatus? status)  requestStatusFilterChanged,required TResult Function( int page)  requestsPageChanged,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _TabChanged():
return tabChanged(_that.index);case _StatusFilterChanged():
return statusFilterChanged(_that.status);case _VentorIdChanged():
return ventorIdChanged(_that.ventorId);case _ListenerIdChanged():
return listenerIdChanged(_that.listenerId);case _ApplyFiltersRequested():
return applyFiltersRequested();case _PageChanged():
return pageChanged(_that.page);case _OpenSessionRequested():
return openSessionRequested(_that.sessionId);case _ClearSelectedSession():
return clearSelectedSession();case _CancelRequested():
return cancelRequested(_that.sessionId,_that.reason);case _RefundRequested():
return refundRequested(_that.sessionId,_that.amount);case _RequestStatusFilterChanged():
return requestStatusFilterChanged(_that.status);case _RequestsPageChanged():
return requestsPageChanged(_that.page);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int index)?  tabChanged,TResult? Function( BookingSessionStatus? status)?  statusFilterChanged,TResult? Function( String ventorId)?  ventorIdChanged,TResult? Function( String listenerId)?  listenerIdChanged,TResult? Function()?  applyFiltersRequested,TResult? Function( int page)?  pageChanged,TResult? Function( String sessionId)?  openSessionRequested,TResult? Function()?  clearSelectedSession,TResult? Function( String sessionId,  String? reason)?  cancelRequested,TResult? Function( String sessionId,  double? amount)?  refundRequested,TResult? Function( BookingSessionRequestStatus? status)?  requestStatusFilterChanged,TResult? Function( int page)?  requestsPageChanged,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that.status);case _VentorIdChanged() when ventorIdChanged != null:
return ventorIdChanged(_that.ventorId);case _ListenerIdChanged() when listenerIdChanged != null:
return listenerIdChanged(_that.listenerId);case _ApplyFiltersRequested() when applyFiltersRequested != null:
return applyFiltersRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _OpenSessionRequested() when openSessionRequested != null:
return openSessionRequested(_that.sessionId);case _ClearSelectedSession() when clearSelectedSession != null:
return clearSelectedSession();case _CancelRequested() when cancelRequested != null:
return cancelRequested(_that.sessionId,_that.reason);case _RefundRequested() when refundRequested != null:
return refundRequested(_that.sessionId,_that.amount);case _RequestStatusFilterChanged() when requestStatusFilterChanged != null:
return requestStatusFilterChanged(_that.status);case _RequestsPageChanged() when requestsPageChanged != null:
return requestsPageChanged(_that.page);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements SessionsEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SessionsEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements SessionsEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SessionsEvent.refreshRequested()';
}


}




/// @nodoc


class _TabChanged implements SessionsEvent {
  const _TabChanged(this.index);
  

 final  int index;

/// Create a copy of SessionsEvent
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
  return 'SessionsEvent.tabChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class _$TabChangedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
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

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_TabChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _StatusFilterChanged implements SessionsEvent {
  const _StatusFilterChanged(this.status);
  

 final  BookingSessionStatus? status;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusFilterChangedCopyWith<_StatusFilterChanged> get copyWith => __$StatusFilterChangedCopyWithImpl<_StatusFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusFilterChanged&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'SessionsEvent.statusFilterChanged(status: $status)';
}


}

/// @nodoc
abstract mixin class _$StatusFilterChangedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
  factory _$StatusFilterChangedCopyWith(_StatusFilterChanged value, $Res Function(_StatusFilterChanged) _then) = __$StatusFilterChangedCopyWithImpl;
@useResult
$Res call({
 BookingSessionStatus? status
});




}
/// @nodoc
class __$StatusFilterChangedCopyWithImpl<$Res>
    implements _$StatusFilterChangedCopyWith<$Res> {
  __$StatusFilterChangedCopyWithImpl(this._self, this._then);

  final _StatusFilterChanged _self;
  final $Res Function(_StatusFilterChanged) _then;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = freezed,}) {
  return _then(_StatusFilterChanged(
freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingSessionStatus?,
  ));
}


}

/// @nodoc


class _VentorIdChanged implements SessionsEvent {
  const _VentorIdChanged(this.ventorId);
  

 final  String ventorId;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VentorIdChangedCopyWith<_VentorIdChanged> get copyWith => __$VentorIdChangedCopyWithImpl<_VentorIdChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VentorIdChanged&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId));
}


@override
int get hashCode => Object.hash(runtimeType,ventorId);

@override
String toString() {
  return 'SessionsEvent.ventorIdChanged(ventorId: $ventorId)';
}


}

/// @nodoc
abstract mixin class _$VentorIdChangedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
  factory _$VentorIdChangedCopyWith(_VentorIdChanged value, $Res Function(_VentorIdChanged) _then) = __$VentorIdChangedCopyWithImpl;
@useResult
$Res call({
 String ventorId
});




}
/// @nodoc
class __$VentorIdChangedCopyWithImpl<$Res>
    implements _$VentorIdChangedCopyWith<$Res> {
  __$VentorIdChangedCopyWithImpl(this._self, this._then);

  final _VentorIdChanged _self;
  final $Res Function(_VentorIdChanged) _then;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? ventorId = null,}) {
  return _then(_VentorIdChanged(
null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ListenerIdChanged implements SessionsEvent {
  const _ListenerIdChanged(this.listenerId);
  

 final  String listenerId;

/// Create a copy of SessionsEvent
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
  return 'SessionsEvent.listenerIdChanged(listenerId: $listenerId)';
}


}

/// @nodoc
abstract mixin class _$ListenerIdChangedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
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

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listenerId = null,}) {
  return _then(_ListenerIdChanged(
null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ApplyFiltersRequested implements SessionsEvent {
  const _ApplyFiltersRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplyFiltersRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SessionsEvent.applyFiltersRequested()';
}


}




/// @nodoc


class _PageChanged implements SessionsEvent {
  const _PageChanged(this.page);
  

 final  int page;

/// Create a copy of SessionsEvent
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
  return 'SessionsEvent.pageChanged(page: $page)';
}


}

/// @nodoc
abstract mixin class _$PageChangedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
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

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_PageChanged(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _OpenSessionRequested implements SessionsEvent {
  const _OpenSessionRequested(this.sessionId);
  

 final  String sessionId;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenSessionRequestedCopyWith<_OpenSessionRequested> get copyWith => __$OpenSessionRequestedCopyWithImpl<_OpenSessionRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenSessionRequested&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId);

@override
String toString() {
  return 'SessionsEvent.openSessionRequested(sessionId: $sessionId)';
}


}

/// @nodoc
abstract mixin class _$OpenSessionRequestedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
  factory _$OpenSessionRequestedCopyWith(_OpenSessionRequested value, $Res Function(_OpenSessionRequested) _then) = __$OpenSessionRequestedCopyWithImpl;
@useResult
$Res call({
 String sessionId
});




}
/// @nodoc
class __$OpenSessionRequestedCopyWithImpl<$Res>
    implements _$OpenSessionRequestedCopyWith<$Res> {
  __$OpenSessionRequestedCopyWithImpl(this._self, this._then);

  final _OpenSessionRequested _self;
  final $Res Function(_OpenSessionRequested) _then;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sessionId = null,}) {
  return _then(_OpenSessionRequested(
null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearSelectedSession implements SessionsEvent {
  const _ClearSelectedSession();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearSelectedSession);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SessionsEvent.clearSelectedSession()';
}


}




/// @nodoc


class _CancelRequested implements SessionsEvent {
  const _CancelRequested({required this.sessionId, this.reason});
  

 final  String sessionId;
 final  String? reason;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancelRequestedCopyWith<_CancelRequested> get copyWith => __$CancelRequestedCopyWithImpl<_CancelRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelRequested&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,reason);

@override
String toString() {
  return 'SessionsEvent.cancelRequested(sessionId: $sessionId, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$CancelRequestedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
  factory _$CancelRequestedCopyWith(_CancelRequested value, $Res Function(_CancelRequested) _then) = __$CancelRequestedCopyWithImpl;
@useResult
$Res call({
 String sessionId, String? reason
});




}
/// @nodoc
class __$CancelRequestedCopyWithImpl<$Res>
    implements _$CancelRequestedCopyWith<$Res> {
  __$CancelRequestedCopyWithImpl(this._self, this._then);

  final _CancelRequested _self;
  final $Res Function(_CancelRequested) _then;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? reason = freezed,}) {
  return _then(_CancelRequested(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _RefundRequested implements SessionsEvent {
  const _RefundRequested({required this.sessionId, this.amount});
  

 final  String sessionId;
 final  double? amount;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefundRequestedCopyWith<_RefundRequested> get copyWith => __$RefundRequestedCopyWithImpl<_RefundRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefundRequested&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,sessionId,amount);

@override
String toString() {
  return 'SessionsEvent.refundRequested(sessionId: $sessionId, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$RefundRequestedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
  factory _$RefundRequestedCopyWith(_RefundRequested value, $Res Function(_RefundRequested) _then) = __$RefundRequestedCopyWithImpl;
@useResult
$Res call({
 String sessionId, double? amount
});




}
/// @nodoc
class __$RefundRequestedCopyWithImpl<$Res>
    implements _$RefundRequestedCopyWith<$Res> {
  __$RefundRequestedCopyWithImpl(this._self, this._then);

  final _RefundRequested _self;
  final $Res Function(_RefundRequested) _then;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? amount = freezed,}) {
  return _then(_RefundRequested(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc


class _RequestStatusFilterChanged implements SessionsEvent {
  const _RequestStatusFilterChanged(this.status);
  

 final  BookingSessionRequestStatus? status;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestStatusFilterChangedCopyWith<_RequestStatusFilterChanged> get copyWith => __$RequestStatusFilterChangedCopyWithImpl<_RequestStatusFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestStatusFilterChanged&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'SessionsEvent.requestStatusFilterChanged(status: $status)';
}


}

/// @nodoc
abstract mixin class _$RequestStatusFilterChangedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
  factory _$RequestStatusFilterChangedCopyWith(_RequestStatusFilterChanged value, $Res Function(_RequestStatusFilterChanged) _then) = __$RequestStatusFilterChangedCopyWithImpl;
@useResult
$Res call({
 BookingSessionRequestStatus? status
});




}
/// @nodoc
class __$RequestStatusFilterChangedCopyWithImpl<$Res>
    implements _$RequestStatusFilterChangedCopyWith<$Res> {
  __$RequestStatusFilterChangedCopyWithImpl(this._self, this._then);

  final _RequestStatusFilterChanged _self;
  final $Res Function(_RequestStatusFilterChanged) _then;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = freezed,}) {
  return _then(_RequestStatusFilterChanged(
freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingSessionRequestStatus?,
  ));
}


}

/// @nodoc


class _RequestsPageChanged implements SessionsEvent {
  const _RequestsPageChanged(this.page);
  

 final  int page;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestsPageChangedCopyWith<_RequestsPageChanged> get copyWith => __$RequestsPageChangedCopyWithImpl<_RequestsPageChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestsPageChanged&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'SessionsEvent.requestsPageChanged(page: $page)';
}


}

/// @nodoc
abstract mixin class _$RequestsPageChangedCopyWith<$Res> implements $SessionsEventCopyWith<$Res> {
  factory _$RequestsPageChangedCopyWith(_RequestsPageChanged value, $Res Function(_RequestsPageChanged) _then) = __$RequestsPageChangedCopyWithImpl;
@useResult
$Res call({
 int page
});




}
/// @nodoc
class __$RequestsPageChangedCopyWithImpl<$Res>
    implements _$RequestsPageChangedCopyWith<$Res> {
  __$RequestsPageChangedCopyWithImpl(this._self, this._then);

  final _RequestsPageChanged _self;
  final $Res Function(_RequestsPageChanged) _then;

/// Create a copy of SessionsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_RequestsPageChanged(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ClearMessages implements SessionsEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SessionsEvent.clearMessages()';
}


}




// dart format on
