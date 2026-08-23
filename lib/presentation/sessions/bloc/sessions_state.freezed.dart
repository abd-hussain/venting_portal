// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sessions_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SessionsState {

 int get tabIndex; ProcessStatus get status; ProcessStatus get actionStatus; ProcessStatus get detailStatus; ProcessStatus get requestsStatus; BookingSessionStatus? get statusFilter; String get ventorIdInput; String get listenerIdInput; List<BookingSession> get sessions; int get total; int get page; int get pageSize; BookingSession? get selectedSession; VentorDetail? get sessionVentor; ListenerDetail? get sessionListener; ProcessStatus get participantsStatus; SessionTimeline? get timeline; BookingSessionRequestStatus? get requestStatusFilter; List<BookingSessionRequest> get requests; int get requestsTotal; int get requestsPage; int get requestsPageSize; String? get errorMessage; String? get actionErrorMessage; String? get detailErrorMessage; String? get requestsErrorMessage; String? get successMessage;
/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionsStateCopyWith<SessionsState> get copyWith => _$SessionsStateCopyWithImpl<SessionsState>(this as SessionsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.detailStatus, detailStatus) || other.detailStatus == detailStatus)&&(identical(other.requestsStatus, requestsStatus) || other.requestsStatus == requestsStatus)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.ventorIdInput, ventorIdInput) || other.ventorIdInput == ventorIdInput)&&(identical(other.listenerIdInput, listenerIdInput) || other.listenerIdInput == listenerIdInput)&&const DeepCollectionEquality().equals(other.sessions, sessions)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedSession, selectedSession) || other.selectedSession == selectedSession)&&(identical(other.sessionVentor, sessionVentor) || other.sessionVentor == sessionVentor)&&(identical(other.sessionListener, sessionListener) || other.sessionListener == sessionListener)&&(identical(other.participantsStatus, participantsStatus) || other.participantsStatus == participantsStatus)&&(identical(other.timeline, timeline) || other.timeline == timeline)&&(identical(other.requestStatusFilter, requestStatusFilter) || other.requestStatusFilter == requestStatusFilter)&&const DeepCollectionEquality().equals(other.requests, requests)&&(identical(other.requestsTotal, requestsTotal) || other.requestsTotal == requestsTotal)&&(identical(other.requestsPage, requestsPage) || other.requestsPage == requestsPage)&&(identical(other.requestsPageSize, requestsPageSize) || other.requestsPageSize == requestsPageSize)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.detailErrorMessage, detailErrorMessage) || other.detailErrorMessage == detailErrorMessage)&&(identical(other.requestsErrorMessage, requestsErrorMessage) || other.requestsErrorMessage == requestsErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,tabIndex,status,actionStatus,detailStatus,requestsStatus,statusFilter,ventorIdInput,listenerIdInput,const DeepCollectionEquality().hash(sessions),total,page,pageSize,selectedSession,sessionVentor,sessionListener,participantsStatus,timeline,requestStatusFilter,const DeepCollectionEquality().hash(requests),requestsTotal,requestsPage,requestsPageSize,errorMessage,actionErrorMessage,detailErrorMessage,requestsErrorMessage,successMessage]);

@override
String toString() {
  return 'SessionsState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, detailStatus: $detailStatus, requestsStatus: $requestsStatus, statusFilter: $statusFilter, ventorIdInput: $ventorIdInput, listenerIdInput: $listenerIdInput, sessions: $sessions, total: $total, page: $page, pageSize: $pageSize, selectedSession: $selectedSession, sessionVentor: $sessionVentor, sessionListener: $sessionListener, participantsStatus: $participantsStatus, timeline: $timeline, requestStatusFilter: $requestStatusFilter, requests: $requests, requestsTotal: $requestsTotal, requestsPage: $requestsPage, requestsPageSize: $requestsPageSize, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, detailErrorMessage: $detailErrorMessage, requestsErrorMessage: $requestsErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $SessionsStateCopyWith<$Res>  {
  factory $SessionsStateCopyWith(SessionsState value, $Res Function(SessionsState) _then) = _$SessionsStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, ProcessStatus detailStatus, ProcessStatus requestsStatus, BookingSessionStatus? statusFilter, String ventorIdInput, String listenerIdInput, List<BookingSession> sessions, int total, int page, int pageSize, BookingSession? selectedSession, VentorDetail? sessionVentor, ListenerDetail? sessionListener, ProcessStatus participantsStatus, SessionTimeline? timeline, BookingSessionRequestStatus? requestStatusFilter, List<BookingSessionRequest> requests, int requestsTotal, int requestsPage, int requestsPageSize, String? errorMessage, String? actionErrorMessage, String? detailErrorMessage, String? requestsErrorMessage, String? successMessage
});


$BookingSessionCopyWith<$Res>? get selectedSession;$VentorDetailCopyWith<$Res>? get sessionVentor;$ListenerDetailCopyWith<$Res>? get sessionListener;$SessionTimelineCopyWith<$Res>? get timeline;

}
/// @nodoc
class _$SessionsStateCopyWithImpl<$Res>
    implements $SessionsStateCopyWith<$Res> {
  _$SessionsStateCopyWithImpl(this._self, this._then);

  final SessionsState _self;
  final $Res Function(SessionsState) _then;

/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? detailStatus = null,Object? requestsStatus = null,Object? statusFilter = freezed,Object? ventorIdInput = null,Object? listenerIdInput = null,Object? sessions = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedSession = freezed,Object? sessionVentor = freezed,Object? sessionListener = freezed,Object? participantsStatus = null,Object? timeline = freezed,Object? requestStatusFilter = freezed,Object? requests = null,Object? requestsTotal = null,Object? requestsPage = null,Object? requestsPageSize = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? detailErrorMessage = freezed,Object? requestsErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,detailStatus: null == detailStatus ? _self.detailStatus : detailStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,requestsStatus: null == requestsStatus ? _self.requestsStatus : requestsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as BookingSessionStatus?,ventorIdInput: null == ventorIdInput ? _self.ventorIdInput : ventorIdInput // ignore: cast_nullable_to_non_nullable
as String,listenerIdInput: null == listenerIdInput ? _self.listenerIdInput : listenerIdInput // ignore: cast_nullable_to_non_nullable
as String,sessions: null == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<BookingSession>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedSession: freezed == selectedSession ? _self.selectedSession : selectedSession // ignore: cast_nullable_to_non_nullable
as BookingSession?,sessionVentor: freezed == sessionVentor ? _self.sessionVentor : sessionVentor // ignore: cast_nullable_to_non_nullable
as VentorDetail?,sessionListener: freezed == sessionListener ? _self.sessionListener : sessionListener // ignore: cast_nullable_to_non_nullable
as ListenerDetail?,participantsStatus: null == participantsStatus ? _self.participantsStatus : participantsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,timeline: freezed == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as SessionTimeline?,requestStatusFilter: freezed == requestStatusFilter ? _self.requestStatusFilter : requestStatusFilter // ignore: cast_nullable_to_non_nullable
as BookingSessionRequestStatus?,requests: null == requests ? _self.requests : requests // ignore: cast_nullable_to_non_nullable
as List<BookingSessionRequest>,requestsTotal: null == requestsTotal ? _self.requestsTotal : requestsTotal // ignore: cast_nullable_to_non_nullable
as int,requestsPage: null == requestsPage ? _self.requestsPage : requestsPage // ignore: cast_nullable_to_non_nullable
as int,requestsPageSize: null == requestsPageSize ? _self.requestsPageSize : requestsPageSize // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,detailErrorMessage: freezed == detailErrorMessage ? _self.detailErrorMessage : detailErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,requestsErrorMessage: freezed == requestsErrorMessage ? _self.requestsErrorMessage : requestsErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSessionCopyWith<$Res>? get selectedSession {
    if (_self.selectedSession == null) {
    return null;
  }

  return $BookingSessionCopyWith<$Res>(_self.selectedSession!, (value) {
    return _then(_self.copyWith(selectedSession: value));
  });
}/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VentorDetailCopyWith<$Res>? get sessionVentor {
    if (_self.sessionVentor == null) {
    return null;
  }

  return $VentorDetailCopyWith<$Res>(_self.sessionVentor!, (value) {
    return _then(_self.copyWith(sessionVentor: value));
  });
}/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerDetailCopyWith<$Res>? get sessionListener {
    if (_self.sessionListener == null) {
    return null;
  }

  return $ListenerDetailCopyWith<$Res>(_self.sessionListener!, (value) {
    return _then(_self.copyWith(sessionListener: value));
  });
}/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionTimelineCopyWith<$Res>? get timeline {
    if (_self.timeline == null) {
    return null;
  }

  return $SessionTimelineCopyWith<$Res>(_self.timeline!, (value) {
    return _then(_self.copyWith(timeline: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionsState].
extension SessionsStatePatterns on SessionsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionsState value)  $default,){
final _that = this;
switch (_that) {
case _SessionsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionsState value)?  $default,){
final _that = this;
switch (_that) {
case _SessionsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus detailStatus,  ProcessStatus requestsStatus,  BookingSessionStatus? statusFilter,  String ventorIdInput,  String listenerIdInput,  List<BookingSession> sessions,  int total,  int page,  int pageSize,  BookingSession? selectedSession,  VentorDetail? sessionVentor,  ListenerDetail? sessionListener,  ProcessStatus participantsStatus,  SessionTimeline? timeline,  BookingSessionRequestStatus? requestStatusFilter,  List<BookingSessionRequest> requests,  int requestsTotal,  int requestsPage,  int requestsPageSize,  String? errorMessage,  String? actionErrorMessage,  String? detailErrorMessage,  String? requestsErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionsState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.detailStatus,_that.requestsStatus,_that.statusFilter,_that.ventorIdInput,_that.listenerIdInput,_that.sessions,_that.total,_that.page,_that.pageSize,_that.selectedSession,_that.sessionVentor,_that.sessionListener,_that.participantsStatus,_that.timeline,_that.requestStatusFilter,_that.requests,_that.requestsTotal,_that.requestsPage,_that.requestsPageSize,_that.errorMessage,_that.actionErrorMessage,_that.detailErrorMessage,_that.requestsErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus detailStatus,  ProcessStatus requestsStatus,  BookingSessionStatus? statusFilter,  String ventorIdInput,  String listenerIdInput,  List<BookingSession> sessions,  int total,  int page,  int pageSize,  BookingSession? selectedSession,  VentorDetail? sessionVentor,  ListenerDetail? sessionListener,  ProcessStatus participantsStatus,  SessionTimeline? timeline,  BookingSessionRequestStatus? requestStatusFilter,  List<BookingSessionRequest> requests,  int requestsTotal,  int requestsPage,  int requestsPageSize,  String? errorMessage,  String? actionErrorMessage,  String? detailErrorMessage,  String? requestsErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _SessionsState():
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.detailStatus,_that.requestsStatus,_that.statusFilter,_that.ventorIdInput,_that.listenerIdInput,_that.sessions,_that.total,_that.page,_that.pageSize,_that.selectedSession,_that.sessionVentor,_that.sessionListener,_that.participantsStatus,_that.timeline,_that.requestStatusFilter,_that.requests,_that.requestsTotal,_that.requestsPage,_that.requestsPageSize,_that.errorMessage,_that.actionErrorMessage,_that.detailErrorMessage,_that.requestsErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus detailStatus,  ProcessStatus requestsStatus,  BookingSessionStatus? statusFilter,  String ventorIdInput,  String listenerIdInput,  List<BookingSession> sessions,  int total,  int page,  int pageSize,  BookingSession? selectedSession,  VentorDetail? sessionVentor,  ListenerDetail? sessionListener,  ProcessStatus participantsStatus,  SessionTimeline? timeline,  BookingSessionRequestStatus? requestStatusFilter,  List<BookingSessionRequest> requests,  int requestsTotal,  int requestsPage,  int requestsPageSize,  String? errorMessage,  String? actionErrorMessage,  String? detailErrorMessage,  String? requestsErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _SessionsState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.detailStatus,_that.requestsStatus,_that.statusFilter,_that.ventorIdInput,_that.listenerIdInput,_that.sessions,_that.total,_that.page,_that.pageSize,_that.selectedSession,_that.sessionVentor,_that.sessionListener,_that.participantsStatus,_that.timeline,_that.requestStatusFilter,_that.requests,_that.requestsTotal,_that.requestsPage,_that.requestsPageSize,_that.errorMessage,_that.actionErrorMessage,_that.detailErrorMessage,_that.requestsErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SessionsState implements SessionsState {
  const _SessionsState({this.tabIndex = 0, this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, this.detailStatus = ProcessStatus.idle, this.requestsStatus = ProcessStatus.idle, this.statusFilter, this.ventorIdInput = '', this.listenerIdInput = '', final  List<BookingSession> sessions = const <BookingSession>[], this.total = 0, this.page = 1, this.pageSize = 20, this.selectedSession, this.sessionVentor, this.sessionListener, this.participantsStatus = ProcessStatus.idle, this.timeline, this.requestStatusFilter, final  List<BookingSessionRequest> requests = const <BookingSessionRequest>[], this.requestsTotal = 0, this.requestsPage = 1, this.requestsPageSize = 20, this.errorMessage, this.actionErrorMessage, this.detailErrorMessage, this.requestsErrorMessage, this.successMessage}): _sessions = sessions,_requests = requests;
  

@override@JsonKey() final  int tabIndex;
@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
@override@JsonKey() final  ProcessStatus detailStatus;
@override@JsonKey() final  ProcessStatus requestsStatus;
@override final  BookingSessionStatus? statusFilter;
@override@JsonKey() final  String ventorIdInput;
@override@JsonKey() final  String listenerIdInput;
 final  List<BookingSession> _sessions;
@override@JsonKey() List<BookingSession> get sessions {
  if (_sessions is EqualUnmodifiableListView) return _sessions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sessions);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override final  BookingSession? selectedSession;
@override final  VentorDetail? sessionVentor;
@override final  ListenerDetail? sessionListener;
@override@JsonKey() final  ProcessStatus participantsStatus;
@override final  SessionTimeline? timeline;
@override final  BookingSessionRequestStatus? requestStatusFilter;
 final  List<BookingSessionRequest> _requests;
@override@JsonKey() List<BookingSessionRequest> get requests {
  if (_requests is EqualUnmodifiableListView) return _requests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requests);
}

@override@JsonKey() final  int requestsTotal;
@override@JsonKey() final  int requestsPage;
@override@JsonKey() final  int requestsPageSize;
@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? detailErrorMessage;
@override final  String? requestsErrorMessage;
@override final  String? successMessage;

/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionsStateCopyWith<_SessionsState> get copyWith => __$SessionsStateCopyWithImpl<_SessionsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.detailStatus, detailStatus) || other.detailStatus == detailStatus)&&(identical(other.requestsStatus, requestsStatus) || other.requestsStatus == requestsStatus)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.ventorIdInput, ventorIdInput) || other.ventorIdInput == ventorIdInput)&&(identical(other.listenerIdInput, listenerIdInput) || other.listenerIdInput == listenerIdInput)&&const DeepCollectionEquality().equals(other._sessions, _sessions)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedSession, selectedSession) || other.selectedSession == selectedSession)&&(identical(other.sessionVentor, sessionVentor) || other.sessionVentor == sessionVentor)&&(identical(other.sessionListener, sessionListener) || other.sessionListener == sessionListener)&&(identical(other.participantsStatus, participantsStatus) || other.participantsStatus == participantsStatus)&&(identical(other.timeline, timeline) || other.timeline == timeline)&&(identical(other.requestStatusFilter, requestStatusFilter) || other.requestStatusFilter == requestStatusFilter)&&const DeepCollectionEquality().equals(other._requests, _requests)&&(identical(other.requestsTotal, requestsTotal) || other.requestsTotal == requestsTotal)&&(identical(other.requestsPage, requestsPage) || other.requestsPage == requestsPage)&&(identical(other.requestsPageSize, requestsPageSize) || other.requestsPageSize == requestsPageSize)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.detailErrorMessage, detailErrorMessage) || other.detailErrorMessage == detailErrorMessage)&&(identical(other.requestsErrorMessage, requestsErrorMessage) || other.requestsErrorMessage == requestsErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,tabIndex,status,actionStatus,detailStatus,requestsStatus,statusFilter,ventorIdInput,listenerIdInput,const DeepCollectionEquality().hash(_sessions),total,page,pageSize,selectedSession,sessionVentor,sessionListener,participantsStatus,timeline,requestStatusFilter,const DeepCollectionEquality().hash(_requests),requestsTotal,requestsPage,requestsPageSize,errorMessage,actionErrorMessage,detailErrorMessage,requestsErrorMessage,successMessage]);

@override
String toString() {
  return 'SessionsState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, detailStatus: $detailStatus, requestsStatus: $requestsStatus, statusFilter: $statusFilter, ventorIdInput: $ventorIdInput, listenerIdInput: $listenerIdInput, sessions: $sessions, total: $total, page: $page, pageSize: $pageSize, selectedSession: $selectedSession, sessionVentor: $sessionVentor, sessionListener: $sessionListener, participantsStatus: $participantsStatus, timeline: $timeline, requestStatusFilter: $requestStatusFilter, requests: $requests, requestsTotal: $requestsTotal, requestsPage: $requestsPage, requestsPageSize: $requestsPageSize, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, detailErrorMessage: $detailErrorMessage, requestsErrorMessage: $requestsErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$SessionsStateCopyWith<$Res> implements $SessionsStateCopyWith<$Res> {
  factory _$SessionsStateCopyWith(_SessionsState value, $Res Function(_SessionsState) _then) = __$SessionsStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, ProcessStatus detailStatus, ProcessStatus requestsStatus, BookingSessionStatus? statusFilter, String ventorIdInput, String listenerIdInput, List<BookingSession> sessions, int total, int page, int pageSize, BookingSession? selectedSession, VentorDetail? sessionVentor, ListenerDetail? sessionListener, ProcessStatus participantsStatus, SessionTimeline? timeline, BookingSessionRequestStatus? requestStatusFilter, List<BookingSessionRequest> requests, int requestsTotal, int requestsPage, int requestsPageSize, String? errorMessage, String? actionErrorMessage, String? detailErrorMessage, String? requestsErrorMessage, String? successMessage
});


@override $BookingSessionCopyWith<$Res>? get selectedSession;@override $VentorDetailCopyWith<$Res>? get sessionVentor;@override $ListenerDetailCopyWith<$Res>? get sessionListener;@override $SessionTimelineCopyWith<$Res>? get timeline;

}
/// @nodoc
class __$SessionsStateCopyWithImpl<$Res>
    implements _$SessionsStateCopyWith<$Res> {
  __$SessionsStateCopyWithImpl(this._self, this._then);

  final _SessionsState _self;
  final $Res Function(_SessionsState) _then;

/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? detailStatus = null,Object? requestsStatus = null,Object? statusFilter = freezed,Object? ventorIdInput = null,Object? listenerIdInput = null,Object? sessions = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedSession = freezed,Object? sessionVentor = freezed,Object? sessionListener = freezed,Object? participantsStatus = null,Object? timeline = freezed,Object? requestStatusFilter = freezed,Object? requests = null,Object? requestsTotal = null,Object? requestsPage = null,Object? requestsPageSize = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? detailErrorMessage = freezed,Object? requestsErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_SessionsState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,detailStatus: null == detailStatus ? _self.detailStatus : detailStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,requestsStatus: null == requestsStatus ? _self.requestsStatus : requestsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as BookingSessionStatus?,ventorIdInput: null == ventorIdInput ? _self.ventorIdInput : ventorIdInput // ignore: cast_nullable_to_non_nullable
as String,listenerIdInput: null == listenerIdInput ? _self.listenerIdInput : listenerIdInput // ignore: cast_nullable_to_non_nullable
as String,sessions: null == sessions ? _self._sessions : sessions // ignore: cast_nullable_to_non_nullable
as List<BookingSession>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedSession: freezed == selectedSession ? _self.selectedSession : selectedSession // ignore: cast_nullable_to_non_nullable
as BookingSession?,sessionVentor: freezed == sessionVentor ? _self.sessionVentor : sessionVentor // ignore: cast_nullable_to_non_nullable
as VentorDetail?,sessionListener: freezed == sessionListener ? _self.sessionListener : sessionListener // ignore: cast_nullable_to_non_nullable
as ListenerDetail?,participantsStatus: null == participantsStatus ? _self.participantsStatus : participantsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,timeline: freezed == timeline ? _self.timeline : timeline // ignore: cast_nullable_to_non_nullable
as SessionTimeline?,requestStatusFilter: freezed == requestStatusFilter ? _self.requestStatusFilter : requestStatusFilter // ignore: cast_nullable_to_non_nullable
as BookingSessionRequestStatus?,requests: null == requests ? _self._requests : requests // ignore: cast_nullable_to_non_nullable
as List<BookingSessionRequest>,requestsTotal: null == requestsTotal ? _self.requestsTotal : requestsTotal // ignore: cast_nullable_to_non_nullable
as int,requestsPage: null == requestsPage ? _self.requestsPage : requestsPage // ignore: cast_nullable_to_non_nullable
as int,requestsPageSize: null == requestsPageSize ? _self.requestsPageSize : requestsPageSize // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,detailErrorMessage: freezed == detailErrorMessage ? _self.detailErrorMessage : detailErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,requestsErrorMessage: freezed == requestsErrorMessage ? _self.requestsErrorMessage : requestsErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookingSessionCopyWith<$Res>? get selectedSession {
    if (_self.selectedSession == null) {
    return null;
  }

  return $BookingSessionCopyWith<$Res>(_self.selectedSession!, (value) {
    return _then(_self.copyWith(selectedSession: value));
  });
}/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VentorDetailCopyWith<$Res>? get sessionVentor {
    if (_self.sessionVentor == null) {
    return null;
  }

  return $VentorDetailCopyWith<$Res>(_self.sessionVentor!, (value) {
    return _then(_self.copyWith(sessionVentor: value));
  });
}/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerDetailCopyWith<$Res>? get sessionListener {
    if (_self.sessionListener == null) {
    return null;
  }

  return $ListenerDetailCopyWith<$Res>(_self.sessionListener!, (value) {
    return _then(_self.copyWith(sessionListener: value));
  });
}/// Create a copy of SessionsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionTimelineCopyWith<$Res>? get timeline {
    if (_self.timeline == null) {
    return null;
  }

  return $SessionTimelineCopyWith<$Res>(_self.timeline!, (value) {
    return _then(_self.copyWith(timeline: value));
  });
}
}

// dart format on
