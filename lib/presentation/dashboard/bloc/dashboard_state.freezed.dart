// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardState {

 ProcessStatus get status; DateTime get from; DateTime get to; StatsGranularity get granularity; OverviewStats? get overview; UsersStats? get users; SessionsStats? get sessions; RevenueStats? get revenue; ListenerStats? get listeners; WellnessStats? get wellness; String? get errorMessage;
/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DashboardStateCopyWith<DashboardState> get copyWith => _$DashboardStateCopyWithImpl<DashboardState>(this as DashboardState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardState&&(identical(other.status, status) || other.status == status)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.granularity, granularity) || other.granularity == granularity)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.users, users) || other.users == users)&&(identical(other.sessions, sessions) || other.sessions == sessions)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.listeners, listeners) || other.listeners == listeners)&&(identical(other.wellness, wellness) || other.wellness == wellness)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,from,to,granularity,overview,users,sessions,revenue,listeners,wellness,errorMessage);

@override
String toString() {
  return 'DashboardState(status: $status, from: $from, to: $to, granularity: $granularity, overview: $overview, users: $users, sessions: $sessions, revenue: $revenue, listeners: $listeners, wellness: $wellness, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $DashboardStateCopyWith<$Res>  {
  factory $DashboardStateCopyWith(DashboardState value, $Res Function(DashboardState) _then) = _$DashboardStateCopyWithImpl;
@useResult
$Res call({
 ProcessStatus status, DateTime from, DateTime to, StatsGranularity granularity, OverviewStats? overview, UsersStats? users, SessionsStats? sessions, RevenueStats? revenue, ListenerStats? listeners, WellnessStats? wellness, String? errorMessage
});


$OverviewStatsCopyWith<$Res>? get overview;$UsersStatsCopyWith<$Res>? get users;$SessionsStatsCopyWith<$Res>? get sessions;$RevenueStatsCopyWith<$Res>? get revenue;$ListenerStatsCopyWith<$Res>? get listeners;$WellnessStatsCopyWith<$Res>? get wellness;

}
/// @nodoc
class _$DashboardStateCopyWithImpl<$Res>
    implements $DashboardStateCopyWith<$Res> {
  _$DashboardStateCopyWithImpl(this._self, this._then);

  final DashboardState _self;
  final $Res Function(DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? from = null,Object? to = null,Object? granularity = null,Object? overview = freezed,Object? users = freezed,Object? sessions = freezed,Object? revenue = freezed,Object? listeners = freezed,Object? wellness = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,granularity: null == granularity ? _self.granularity : granularity // ignore: cast_nullable_to_non_nullable
as StatsGranularity,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as OverviewStats?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as UsersStats?,sessions: freezed == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as SessionsStats?,revenue: freezed == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as RevenueStats?,listeners: freezed == listeners ? _self.listeners : listeners // ignore: cast_nullable_to_non_nullable
as ListenerStats?,wellness: freezed == wellness ? _self.wellness : wellness // ignore: cast_nullable_to_non_nullable
as WellnessStats?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewStatsCopyWith<$Res>? get overview {
    if (_self.overview == null) {
    return null;
  }

  return $OverviewStatsCopyWith<$Res>(_self.overview!, (value) {
    return _then(_self.copyWith(overview: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UsersStatsCopyWith<$Res>? get users {
    if (_self.users == null) {
    return null;
  }

  return $UsersStatsCopyWith<$Res>(_self.users!, (value) {
    return _then(_self.copyWith(users: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionsStatsCopyWith<$Res>? get sessions {
    if (_self.sessions == null) {
    return null;
  }

  return $SessionsStatsCopyWith<$Res>(_self.sessions!, (value) {
    return _then(_self.copyWith(sessions: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RevenueStatsCopyWith<$Res>? get revenue {
    if (_self.revenue == null) {
    return null;
  }

  return $RevenueStatsCopyWith<$Res>(_self.revenue!, (value) {
    return _then(_self.copyWith(revenue: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerStatsCopyWith<$Res>? get listeners {
    if (_self.listeners == null) {
    return null;
  }

  return $ListenerStatsCopyWith<$Res>(_self.listeners!, (value) {
    return _then(_self.copyWith(listeners: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WellnessStatsCopyWith<$Res>? get wellness {
    if (_self.wellness == null) {
    return null;
  }

  return $WellnessStatsCopyWith<$Res>(_self.wellness!, (value) {
    return _then(_self.copyWith(wellness: value));
  });
}
}


/// Adds pattern-matching-related methods to [DashboardState].
extension DashboardStatePatterns on DashboardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DashboardState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DashboardState value)  $default,){
final _that = this;
switch (_that) {
case _DashboardState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DashboardState value)?  $default,){
final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProcessStatus status,  DateTime from,  DateTime to,  StatsGranularity granularity,  OverviewStats? overview,  UsersStats? users,  SessionsStats? sessions,  RevenueStats? revenue,  ListenerStats? listeners,  WellnessStats? wellness,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
return $default(_that.status,_that.from,_that.to,_that.granularity,_that.overview,_that.users,_that.sessions,_that.revenue,_that.listeners,_that.wellness,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProcessStatus status,  DateTime from,  DateTime to,  StatsGranularity granularity,  OverviewStats? overview,  UsersStats? users,  SessionsStats? sessions,  RevenueStats? revenue,  ListenerStats? listeners,  WellnessStats? wellness,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _DashboardState():
return $default(_that.status,_that.from,_that.to,_that.granularity,_that.overview,_that.users,_that.sessions,_that.revenue,_that.listeners,_that.wellness,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProcessStatus status,  DateTime from,  DateTime to,  StatsGranularity granularity,  OverviewStats? overview,  UsersStats? users,  SessionsStats? sessions,  RevenueStats? revenue,  ListenerStats? listeners,  WellnessStats? wellness,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _DashboardState() when $default != null:
return $default(_that.status,_that.from,_that.to,_that.granularity,_that.overview,_that.users,_that.sessions,_that.revenue,_that.listeners,_that.wellness,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _DashboardState implements DashboardState {
  const _DashboardState({this.status = ProcessStatus.idle, required this.from, required this.to, this.granularity = StatsGranularity.day, this.overview, this.users, this.sessions, this.revenue, this.listeners, this.wellness, this.errorMessage});
  

@override@JsonKey() final  ProcessStatus status;
@override final  DateTime from;
@override final  DateTime to;
@override@JsonKey() final  StatsGranularity granularity;
@override final  OverviewStats? overview;
@override final  UsersStats? users;
@override final  SessionsStats? sessions;
@override final  RevenueStats? revenue;
@override final  ListenerStats? listeners;
@override final  WellnessStats? wellness;
@override final  String? errorMessage;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DashboardStateCopyWith<_DashboardState> get copyWith => __$DashboardStateCopyWithImpl<_DashboardState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DashboardState&&(identical(other.status, status) || other.status == status)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&(identical(other.granularity, granularity) || other.granularity == granularity)&&(identical(other.overview, overview) || other.overview == overview)&&(identical(other.users, users) || other.users == users)&&(identical(other.sessions, sessions) || other.sessions == sessions)&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.listeners, listeners) || other.listeners == listeners)&&(identical(other.wellness, wellness) || other.wellness == wellness)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,from,to,granularity,overview,users,sessions,revenue,listeners,wellness,errorMessage);

@override
String toString() {
  return 'DashboardState(status: $status, from: $from, to: $to, granularity: $granularity, overview: $overview, users: $users, sessions: $sessions, revenue: $revenue, listeners: $listeners, wellness: $wellness, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$DashboardStateCopyWith<$Res> implements $DashboardStateCopyWith<$Res> {
  factory _$DashboardStateCopyWith(_DashboardState value, $Res Function(_DashboardState) _then) = __$DashboardStateCopyWithImpl;
@override @useResult
$Res call({
 ProcessStatus status, DateTime from, DateTime to, StatsGranularity granularity, OverviewStats? overview, UsersStats? users, SessionsStats? sessions, RevenueStats? revenue, ListenerStats? listeners, WellnessStats? wellness, String? errorMessage
});


@override $OverviewStatsCopyWith<$Res>? get overview;@override $UsersStatsCopyWith<$Res>? get users;@override $SessionsStatsCopyWith<$Res>? get sessions;@override $RevenueStatsCopyWith<$Res>? get revenue;@override $ListenerStatsCopyWith<$Res>? get listeners;@override $WellnessStatsCopyWith<$Res>? get wellness;

}
/// @nodoc
class __$DashboardStateCopyWithImpl<$Res>
    implements _$DashboardStateCopyWith<$Res> {
  __$DashboardStateCopyWithImpl(this._self, this._then);

  final _DashboardState _self;
  final $Res Function(_DashboardState) _then;

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? from = null,Object? to = null,Object? granularity = null,Object? overview = freezed,Object? users = freezed,Object? sessions = freezed,Object? revenue = freezed,Object? listeners = freezed,Object? wellness = freezed,Object? errorMessage = freezed,}) {
  return _then(_DashboardState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,granularity: null == granularity ? _self.granularity : granularity // ignore: cast_nullable_to_non_nullable
as StatsGranularity,overview: freezed == overview ? _self.overview : overview // ignore: cast_nullable_to_non_nullable
as OverviewStats?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as UsersStats?,sessions: freezed == sessions ? _self.sessions : sessions // ignore: cast_nullable_to_non_nullable
as SessionsStats?,revenue: freezed == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as RevenueStats?,listeners: freezed == listeners ? _self.listeners : listeners // ignore: cast_nullable_to_non_nullable
as ListenerStats?,wellness: freezed == wellness ? _self.wellness : wellness // ignore: cast_nullable_to_non_nullable
as WellnessStats?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewStatsCopyWith<$Res>? get overview {
    if (_self.overview == null) {
    return null;
  }

  return $OverviewStatsCopyWith<$Res>(_self.overview!, (value) {
    return _then(_self.copyWith(overview: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UsersStatsCopyWith<$Res>? get users {
    if (_self.users == null) {
    return null;
  }

  return $UsersStatsCopyWith<$Res>(_self.users!, (value) {
    return _then(_self.copyWith(users: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionsStatsCopyWith<$Res>? get sessions {
    if (_self.sessions == null) {
    return null;
  }

  return $SessionsStatsCopyWith<$Res>(_self.sessions!, (value) {
    return _then(_self.copyWith(sessions: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RevenueStatsCopyWith<$Res>? get revenue {
    if (_self.revenue == null) {
    return null;
  }

  return $RevenueStatsCopyWith<$Res>(_self.revenue!, (value) {
    return _then(_self.copyWith(revenue: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerStatsCopyWith<$Res>? get listeners {
    if (_self.listeners == null) {
    return null;
  }

  return $ListenerStatsCopyWith<$Res>(_self.listeners!, (value) {
    return _then(_self.copyWith(listeners: value));
  });
}/// Create a copy of DashboardState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WellnessStatsCopyWith<$Res>? get wellness {
    if (_self.wellness == null) {
    return null;
  }

  return $WellnessStatsCopyWith<$Res>(_self.wellness!, (value) {
    return _then(_self.copyWith(wellness: value));
  });
}
}

// dart format on
