// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'users_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UsersState {

 int get tabIndex; ProcessStatus get usersStatus; ProcessStatus get ventorsStatus; ProcessStatus get listenersStatus; String get query; PortalUserRole? get roleFilter; bool? get activeFilter; List<PortalUser> get users; int get usersTotal; int get usersPage; int get usersPageSize; String get ventorQuery; String get listenerQuery; List<VentorSummary> get ventors; int get ventorsTotal; int get ventorsPage; int get ventorsPageSize; ListenerProfileStatus? get listenerStatusFilter; List<ListenerSummary> get listeners; int get listenersTotal; int get listenersPage; int get listenersPageSize; String? get usersErrorMessage; String? get ventorsErrorMessage; String? get listenersErrorMessage;
/// Create a copy of UsersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsersStateCopyWith<UsersState> get copyWith => _$UsersStateCopyWithImpl<UsersState>(this as UsersState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsersState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.usersStatus, usersStatus) || other.usersStatus == usersStatus)&&(identical(other.ventorsStatus, ventorsStatus) || other.ventorsStatus == ventorsStatus)&&(identical(other.listenersStatus, listenersStatus) || other.listenersStatus == listenersStatus)&&(identical(other.query, query) || other.query == query)&&(identical(other.roleFilter, roleFilter) || other.roleFilter == roleFilter)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&const DeepCollectionEquality().equals(other.users, users)&&(identical(other.usersTotal, usersTotal) || other.usersTotal == usersTotal)&&(identical(other.usersPage, usersPage) || other.usersPage == usersPage)&&(identical(other.usersPageSize, usersPageSize) || other.usersPageSize == usersPageSize)&&(identical(other.ventorQuery, ventorQuery) || other.ventorQuery == ventorQuery)&&(identical(other.listenerQuery, listenerQuery) || other.listenerQuery == listenerQuery)&&const DeepCollectionEquality().equals(other.ventors, ventors)&&(identical(other.ventorsTotal, ventorsTotal) || other.ventorsTotal == ventorsTotal)&&(identical(other.ventorsPage, ventorsPage) || other.ventorsPage == ventorsPage)&&(identical(other.ventorsPageSize, ventorsPageSize) || other.ventorsPageSize == ventorsPageSize)&&(identical(other.listenerStatusFilter, listenerStatusFilter) || other.listenerStatusFilter == listenerStatusFilter)&&const DeepCollectionEquality().equals(other.listeners, listeners)&&(identical(other.listenersTotal, listenersTotal) || other.listenersTotal == listenersTotal)&&(identical(other.listenersPage, listenersPage) || other.listenersPage == listenersPage)&&(identical(other.listenersPageSize, listenersPageSize) || other.listenersPageSize == listenersPageSize)&&(identical(other.usersErrorMessage, usersErrorMessage) || other.usersErrorMessage == usersErrorMessage)&&(identical(other.ventorsErrorMessage, ventorsErrorMessage) || other.ventorsErrorMessage == ventorsErrorMessage)&&(identical(other.listenersErrorMessage, listenersErrorMessage) || other.listenersErrorMessage == listenersErrorMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,tabIndex,usersStatus,ventorsStatus,listenersStatus,query,roleFilter,activeFilter,const DeepCollectionEquality().hash(users),usersTotal,usersPage,usersPageSize,ventorQuery,listenerQuery,const DeepCollectionEquality().hash(ventors),ventorsTotal,ventorsPage,ventorsPageSize,listenerStatusFilter,const DeepCollectionEquality().hash(listeners),listenersTotal,listenersPage,listenersPageSize,usersErrorMessage,ventorsErrorMessage,listenersErrorMessage]);

@override
String toString() {
  return 'UsersState(tabIndex: $tabIndex, usersStatus: $usersStatus, ventorsStatus: $ventorsStatus, listenersStatus: $listenersStatus, query: $query, roleFilter: $roleFilter, activeFilter: $activeFilter, users: $users, usersTotal: $usersTotal, usersPage: $usersPage, usersPageSize: $usersPageSize, ventorQuery: $ventorQuery, listenerQuery: $listenerQuery, ventors: $ventors, ventorsTotal: $ventorsTotal, ventorsPage: $ventorsPage, ventorsPageSize: $ventorsPageSize, listenerStatusFilter: $listenerStatusFilter, listeners: $listeners, listenersTotal: $listenersTotal, listenersPage: $listenersPage, listenersPageSize: $listenersPageSize, usersErrorMessage: $usersErrorMessage, ventorsErrorMessage: $ventorsErrorMessage, listenersErrorMessage: $listenersErrorMessage)';
}


}

/// @nodoc
abstract mixin class $UsersStateCopyWith<$Res>  {
  factory $UsersStateCopyWith(UsersState value, $Res Function(UsersState) _then) = _$UsersStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, ProcessStatus usersStatus, ProcessStatus ventorsStatus, ProcessStatus listenersStatus, String query, PortalUserRole? roleFilter, bool? activeFilter, List<PortalUser> users, int usersTotal, int usersPage, int usersPageSize, String ventorQuery, String listenerQuery, List<VentorSummary> ventors, int ventorsTotal, int ventorsPage, int ventorsPageSize, ListenerProfileStatus? listenerStatusFilter, List<ListenerSummary> listeners, int listenersTotal, int listenersPage, int listenersPageSize, String? usersErrorMessage, String? ventorsErrorMessage, String? listenersErrorMessage
});




}
/// @nodoc
class _$UsersStateCopyWithImpl<$Res>
    implements $UsersStateCopyWith<$Res> {
  _$UsersStateCopyWithImpl(this._self, this._then);

  final UsersState _self;
  final $Res Function(UsersState) _then;

/// Create a copy of UsersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? usersStatus = null,Object? ventorsStatus = null,Object? listenersStatus = null,Object? query = null,Object? roleFilter = freezed,Object? activeFilter = freezed,Object? users = null,Object? usersTotal = null,Object? usersPage = null,Object? usersPageSize = null,Object? ventorQuery = null,Object? listenerQuery = null,Object? ventors = null,Object? ventorsTotal = null,Object? ventorsPage = null,Object? ventorsPageSize = null,Object? listenerStatusFilter = freezed,Object? listeners = null,Object? listenersTotal = null,Object? listenersPage = null,Object? listenersPageSize = null,Object? usersErrorMessage = freezed,Object? ventorsErrorMessage = freezed,Object? listenersErrorMessage = freezed,}) {
  return _then(_self.copyWith(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,usersStatus: null == usersStatus ? _self.usersStatus : usersStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,ventorsStatus: null == ventorsStatus ? _self.ventorsStatus : ventorsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,listenersStatus: null == listenersStatus ? _self.listenersStatus : listenersStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,roleFilter: freezed == roleFilter ? _self.roleFilter : roleFilter // ignore: cast_nullable_to_non_nullable
as PortalUserRole?,activeFilter: freezed == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as bool?,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<PortalUser>,usersTotal: null == usersTotal ? _self.usersTotal : usersTotal // ignore: cast_nullable_to_non_nullable
as int,usersPage: null == usersPage ? _self.usersPage : usersPage // ignore: cast_nullable_to_non_nullable
as int,usersPageSize: null == usersPageSize ? _self.usersPageSize : usersPageSize // ignore: cast_nullable_to_non_nullable
as int,ventorQuery: null == ventorQuery ? _self.ventorQuery : ventorQuery // ignore: cast_nullable_to_non_nullable
as String,listenerQuery: null == listenerQuery ? _self.listenerQuery : listenerQuery // ignore: cast_nullable_to_non_nullable
as String,ventors: null == ventors ? _self.ventors : ventors // ignore: cast_nullable_to_non_nullable
as List<VentorSummary>,ventorsTotal: null == ventorsTotal ? _self.ventorsTotal : ventorsTotal // ignore: cast_nullable_to_non_nullable
as int,ventorsPage: null == ventorsPage ? _self.ventorsPage : ventorsPage // ignore: cast_nullable_to_non_nullable
as int,ventorsPageSize: null == ventorsPageSize ? _self.ventorsPageSize : ventorsPageSize // ignore: cast_nullable_to_non_nullable
as int,listenerStatusFilter: freezed == listenerStatusFilter ? _self.listenerStatusFilter : listenerStatusFilter // ignore: cast_nullable_to_non_nullable
as ListenerProfileStatus?,listeners: null == listeners ? _self.listeners : listeners // ignore: cast_nullable_to_non_nullable
as List<ListenerSummary>,listenersTotal: null == listenersTotal ? _self.listenersTotal : listenersTotal // ignore: cast_nullable_to_non_nullable
as int,listenersPage: null == listenersPage ? _self.listenersPage : listenersPage // ignore: cast_nullable_to_non_nullable
as int,listenersPageSize: null == listenersPageSize ? _self.listenersPageSize : listenersPageSize // ignore: cast_nullable_to_non_nullable
as int,usersErrorMessage: freezed == usersErrorMessage ? _self.usersErrorMessage : usersErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,ventorsErrorMessage: freezed == ventorsErrorMessage ? _self.ventorsErrorMessage : ventorsErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,listenersErrorMessage: freezed == listenersErrorMessage ? _self.listenersErrorMessage : listenersErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UsersState].
extension UsersStatePatterns on UsersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UsersState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UsersState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UsersState value)  $default,){
final _that = this;
switch (_that) {
case _UsersState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UsersState value)?  $default,){
final _that = this;
switch (_that) {
case _UsersState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus usersStatus,  ProcessStatus ventorsStatus,  ProcessStatus listenersStatus,  String query,  PortalUserRole? roleFilter,  bool? activeFilter,  List<PortalUser> users,  int usersTotal,  int usersPage,  int usersPageSize,  String ventorQuery,  String listenerQuery,  List<VentorSummary> ventors,  int ventorsTotal,  int ventorsPage,  int ventorsPageSize,  ListenerProfileStatus? listenerStatusFilter,  List<ListenerSummary> listeners,  int listenersTotal,  int listenersPage,  int listenersPageSize,  String? usersErrorMessage,  String? ventorsErrorMessage,  String? listenersErrorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UsersState() when $default != null:
return $default(_that.tabIndex,_that.usersStatus,_that.ventorsStatus,_that.listenersStatus,_that.query,_that.roleFilter,_that.activeFilter,_that.users,_that.usersTotal,_that.usersPage,_that.usersPageSize,_that.ventorQuery,_that.listenerQuery,_that.ventors,_that.ventorsTotal,_that.ventorsPage,_that.ventorsPageSize,_that.listenerStatusFilter,_that.listeners,_that.listenersTotal,_that.listenersPage,_that.listenersPageSize,_that.usersErrorMessage,_that.ventorsErrorMessage,_that.listenersErrorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus usersStatus,  ProcessStatus ventorsStatus,  ProcessStatus listenersStatus,  String query,  PortalUserRole? roleFilter,  bool? activeFilter,  List<PortalUser> users,  int usersTotal,  int usersPage,  int usersPageSize,  String ventorQuery,  String listenerQuery,  List<VentorSummary> ventors,  int ventorsTotal,  int ventorsPage,  int ventorsPageSize,  ListenerProfileStatus? listenerStatusFilter,  List<ListenerSummary> listeners,  int listenersTotal,  int listenersPage,  int listenersPageSize,  String? usersErrorMessage,  String? ventorsErrorMessage,  String? listenersErrorMessage)  $default,) {final _that = this;
switch (_that) {
case _UsersState():
return $default(_that.tabIndex,_that.usersStatus,_that.ventorsStatus,_that.listenersStatus,_that.query,_that.roleFilter,_that.activeFilter,_that.users,_that.usersTotal,_that.usersPage,_that.usersPageSize,_that.ventorQuery,_that.listenerQuery,_that.ventors,_that.ventorsTotal,_that.ventorsPage,_that.ventorsPageSize,_that.listenerStatusFilter,_that.listeners,_that.listenersTotal,_that.listenersPage,_that.listenersPageSize,_that.usersErrorMessage,_that.ventorsErrorMessage,_that.listenersErrorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  ProcessStatus usersStatus,  ProcessStatus ventorsStatus,  ProcessStatus listenersStatus,  String query,  PortalUserRole? roleFilter,  bool? activeFilter,  List<PortalUser> users,  int usersTotal,  int usersPage,  int usersPageSize,  String ventorQuery,  String listenerQuery,  List<VentorSummary> ventors,  int ventorsTotal,  int ventorsPage,  int ventorsPageSize,  ListenerProfileStatus? listenerStatusFilter,  List<ListenerSummary> listeners,  int listenersTotal,  int listenersPage,  int listenersPageSize,  String? usersErrorMessage,  String? ventorsErrorMessage,  String? listenersErrorMessage)?  $default,) {final _that = this;
switch (_that) {
case _UsersState() when $default != null:
return $default(_that.tabIndex,_that.usersStatus,_that.ventorsStatus,_that.listenersStatus,_that.query,_that.roleFilter,_that.activeFilter,_that.users,_that.usersTotal,_that.usersPage,_that.usersPageSize,_that.ventorQuery,_that.listenerQuery,_that.ventors,_that.ventorsTotal,_that.ventorsPage,_that.ventorsPageSize,_that.listenerStatusFilter,_that.listeners,_that.listenersTotal,_that.listenersPage,_that.listenersPageSize,_that.usersErrorMessage,_that.ventorsErrorMessage,_that.listenersErrorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _UsersState implements UsersState {
  const _UsersState({this.tabIndex = 0, this.usersStatus = ProcessStatus.idle, this.ventorsStatus = ProcessStatus.idle, this.listenersStatus = ProcessStatus.idle, this.query = '', this.roleFilter, this.activeFilter, final  List<PortalUser> users = const <PortalUser>[], this.usersTotal = 0, this.usersPage = 1, this.usersPageSize = 20, this.ventorQuery = '', this.listenerQuery = '', final  List<VentorSummary> ventors = const <VentorSummary>[], this.ventorsTotal = 0, this.ventorsPage = 1, this.ventorsPageSize = 20, this.listenerStatusFilter, final  List<ListenerSummary> listeners = const <ListenerSummary>[], this.listenersTotal = 0, this.listenersPage = 1, this.listenersPageSize = 20, this.usersErrorMessage, this.ventorsErrorMessage, this.listenersErrorMessage}): _users = users,_ventors = ventors,_listeners = listeners;
  

@override@JsonKey() final  int tabIndex;
@override@JsonKey() final  ProcessStatus usersStatus;
@override@JsonKey() final  ProcessStatus ventorsStatus;
@override@JsonKey() final  ProcessStatus listenersStatus;
@override@JsonKey() final  String query;
@override final  PortalUserRole? roleFilter;
@override final  bool? activeFilter;
 final  List<PortalUser> _users;
@override@JsonKey() List<PortalUser> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}

@override@JsonKey() final  int usersTotal;
@override@JsonKey() final  int usersPage;
@override@JsonKey() final  int usersPageSize;
@override@JsonKey() final  String ventorQuery;
@override@JsonKey() final  String listenerQuery;
 final  List<VentorSummary> _ventors;
@override@JsonKey() List<VentorSummary> get ventors {
  if (_ventors is EqualUnmodifiableListView) return _ventors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ventors);
}

@override@JsonKey() final  int ventorsTotal;
@override@JsonKey() final  int ventorsPage;
@override@JsonKey() final  int ventorsPageSize;
@override final  ListenerProfileStatus? listenerStatusFilter;
 final  List<ListenerSummary> _listeners;
@override@JsonKey() List<ListenerSummary> get listeners {
  if (_listeners is EqualUnmodifiableListView) return _listeners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listeners);
}

@override@JsonKey() final  int listenersTotal;
@override@JsonKey() final  int listenersPage;
@override@JsonKey() final  int listenersPageSize;
@override final  String? usersErrorMessage;
@override final  String? ventorsErrorMessage;
@override final  String? listenersErrorMessage;

/// Create a copy of UsersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UsersStateCopyWith<_UsersState> get copyWith => __$UsersStateCopyWithImpl<_UsersState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UsersState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.usersStatus, usersStatus) || other.usersStatus == usersStatus)&&(identical(other.ventorsStatus, ventorsStatus) || other.ventorsStatus == ventorsStatus)&&(identical(other.listenersStatus, listenersStatus) || other.listenersStatus == listenersStatus)&&(identical(other.query, query) || other.query == query)&&(identical(other.roleFilter, roleFilter) || other.roleFilter == roleFilter)&&(identical(other.activeFilter, activeFilter) || other.activeFilter == activeFilter)&&const DeepCollectionEquality().equals(other._users, _users)&&(identical(other.usersTotal, usersTotal) || other.usersTotal == usersTotal)&&(identical(other.usersPage, usersPage) || other.usersPage == usersPage)&&(identical(other.usersPageSize, usersPageSize) || other.usersPageSize == usersPageSize)&&(identical(other.ventorQuery, ventorQuery) || other.ventorQuery == ventorQuery)&&(identical(other.listenerQuery, listenerQuery) || other.listenerQuery == listenerQuery)&&const DeepCollectionEquality().equals(other._ventors, _ventors)&&(identical(other.ventorsTotal, ventorsTotal) || other.ventorsTotal == ventorsTotal)&&(identical(other.ventorsPage, ventorsPage) || other.ventorsPage == ventorsPage)&&(identical(other.ventorsPageSize, ventorsPageSize) || other.ventorsPageSize == ventorsPageSize)&&(identical(other.listenerStatusFilter, listenerStatusFilter) || other.listenerStatusFilter == listenerStatusFilter)&&const DeepCollectionEquality().equals(other._listeners, _listeners)&&(identical(other.listenersTotal, listenersTotal) || other.listenersTotal == listenersTotal)&&(identical(other.listenersPage, listenersPage) || other.listenersPage == listenersPage)&&(identical(other.listenersPageSize, listenersPageSize) || other.listenersPageSize == listenersPageSize)&&(identical(other.usersErrorMessage, usersErrorMessage) || other.usersErrorMessage == usersErrorMessage)&&(identical(other.ventorsErrorMessage, ventorsErrorMessage) || other.ventorsErrorMessage == ventorsErrorMessage)&&(identical(other.listenersErrorMessage, listenersErrorMessage) || other.listenersErrorMessage == listenersErrorMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,tabIndex,usersStatus,ventorsStatus,listenersStatus,query,roleFilter,activeFilter,const DeepCollectionEquality().hash(_users),usersTotal,usersPage,usersPageSize,ventorQuery,listenerQuery,const DeepCollectionEquality().hash(_ventors),ventorsTotal,ventorsPage,ventorsPageSize,listenerStatusFilter,const DeepCollectionEquality().hash(_listeners),listenersTotal,listenersPage,listenersPageSize,usersErrorMessage,ventorsErrorMessage,listenersErrorMessage]);

@override
String toString() {
  return 'UsersState(tabIndex: $tabIndex, usersStatus: $usersStatus, ventorsStatus: $ventorsStatus, listenersStatus: $listenersStatus, query: $query, roleFilter: $roleFilter, activeFilter: $activeFilter, users: $users, usersTotal: $usersTotal, usersPage: $usersPage, usersPageSize: $usersPageSize, ventorQuery: $ventorQuery, listenerQuery: $listenerQuery, ventors: $ventors, ventorsTotal: $ventorsTotal, ventorsPage: $ventorsPage, ventorsPageSize: $ventorsPageSize, listenerStatusFilter: $listenerStatusFilter, listeners: $listeners, listenersTotal: $listenersTotal, listenersPage: $listenersPage, listenersPageSize: $listenersPageSize, usersErrorMessage: $usersErrorMessage, ventorsErrorMessage: $ventorsErrorMessage, listenersErrorMessage: $listenersErrorMessage)';
}


}

/// @nodoc
abstract mixin class _$UsersStateCopyWith<$Res> implements $UsersStateCopyWith<$Res> {
  factory _$UsersStateCopyWith(_UsersState value, $Res Function(_UsersState) _then) = __$UsersStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, ProcessStatus usersStatus, ProcessStatus ventorsStatus, ProcessStatus listenersStatus, String query, PortalUserRole? roleFilter, bool? activeFilter, List<PortalUser> users, int usersTotal, int usersPage, int usersPageSize, String ventorQuery, String listenerQuery, List<VentorSummary> ventors, int ventorsTotal, int ventorsPage, int ventorsPageSize, ListenerProfileStatus? listenerStatusFilter, List<ListenerSummary> listeners, int listenersTotal, int listenersPage, int listenersPageSize, String? usersErrorMessage, String? ventorsErrorMessage, String? listenersErrorMessage
});




}
/// @nodoc
class __$UsersStateCopyWithImpl<$Res>
    implements _$UsersStateCopyWith<$Res> {
  __$UsersStateCopyWithImpl(this._self, this._then);

  final _UsersState _self;
  final $Res Function(_UsersState) _then;

/// Create a copy of UsersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? usersStatus = null,Object? ventorsStatus = null,Object? listenersStatus = null,Object? query = null,Object? roleFilter = freezed,Object? activeFilter = freezed,Object? users = null,Object? usersTotal = null,Object? usersPage = null,Object? usersPageSize = null,Object? ventorQuery = null,Object? listenerQuery = null,Object? ventors = null,Object? ventorsTotal = null,Object? ventorsPage = null,Object? ventorsPageSize = null,Object? listenerStatusFilter = freezed,Object? listeners = null,Object? listenersTotal = null,Object? listenersPage = null,Object? listenersPageSize = null,Object? usersErrorMessage = freezed,Object? ventorsErrorMessage = freezed,Object? listenersErrorMessage = freezed,}) {
  return _then(_UsersState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,usersStatus: null == usersStatus ? _self.usersStatus : usersStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,ventorsStatus: null == ventorsStatus ? _self.ventorsStatus : ventorsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,listenersStatus: null == listenersStatus ? _self.listenersStatus : listenersStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,roleFilter: freezed == roleFilter ? _self.roleFilter : roleFilter // ignore: cast_nullable_to_non_nullable
as PortalUserRole?,activeFilter: freezed == activeFilter ? _self.activeFilter : activeFilter // ignore: cast_nullable_to_non_nullable
as bool?,users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<PortalUser>,usersTotal: null == usersTotal ? _self.usersTotal : usersTotal // ignore: cast_nullable_to_non_nullable
as int,usersPage: null == usersPage ? _self.usersPage : usersPage // ignore: cast_nullable_to_non_nullable
as int,usersPageSize: null == usersPageSize ? _self.usersPageSize : usersPageSize // ignore: cast_nullable_to_non_nullable
as int,ventorQuery: null == ventorQuery ? _self.ventorQuery : ventorQuery // ignore: cast_nullable_to_non_nullable
as String,listenerQuery: null == listenerQuery ? _self.listenerQuery : listenerQuery // ignore: cast_nullable_to_non_nullable
as String,ventors: null == ventors ? _self._ventors : ventors // ignore: cast_nullable_to_non_nullable
as List<VentorSummary>,ventorsTotal: null == ventorsTotal ? _self.ventorsTotal : ventorsTotal // ignore: cast_nullable_to_non_nullable
as int,ventorsPage: null == ventorsPage ? _self.ventorsPage : ventorsPage // ignore: cast_nullable_to_non_nullable
as int,ventorsPageSize: null == ventorsPageSize ? _self.ventorsPageSize : ventorsPageSize // ignore: cast_nullable_to_non_nullable
as int,listenerStatusFilter: freezed == listenerStatusFilter ? _self.listenerStatusFilter : listenerStatusFilter // ignore: cast_nullable_to_non_nullable
as ListenerProfileStatus?,listeners: null == listeners ? _self._listeners : listeners // ignore: cast_nullable_to_non_nullable
as List<ListenerSummary>,listenersTotal: null == listenersTotal ? _self.listenersTotal : listenersTotal // ignore: cast_nullable_to_non_nullable
as int,listenersPage: null == listenersPage ? _self.listenersPage : listenersPage // ignore: cast_nullable_to_non_nullable
as int,listenersPageSize: null == listenersPageSize ? _self.listenersPageSize : listenersPageSize // ignore: cast_nullable_to_non_nullable
as int,usersErrorMessage: freezed == usersErrorMessage ? _self.usersErrorMessage : usersErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,ventorsErrorMessage: freezed == ventorsErrorMessage ? _self.ventorsErrorMessage : ventorsErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,listenersErrorMessage: freezed == listenersErrorMessage ? _self.listenersErrorMessage : listenersErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
