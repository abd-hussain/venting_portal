// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DashboardEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DashboardEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DashboardEvent()';
}


}

/// @nodoc
class $DashboardEventCopyWith<$Res>  {
$DashboardEventCopyWith(DashboardEvent _, $Res Function(DashboardEvent) __);
}


/// Adds pattern-matching-related methods to [DashboardEvent].
extension DashboardEventPatterns on DashboardEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _GranularityChanged value)?  granularityChanged,TResult Function( _RangeChanged value)?  rangeChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _GranularityChanged() when granularityChanged != null:
return granularityChanged(_that);case _RangeChanged() when rangeChanged != null:
return rangeChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _GranularityChanged value)  granularityChanged,required TResult Function( _RangeChanged value)  rangeChanged,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _GranularityChanged():
return granularityChanged(_that);case _RangeChanged():
return rangeChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _GranularityChanged value)?  granularityChanged,TResult? Function( _RangeChanged value)?  rangeChanged,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _GranularityChanged() when granularityChanged != null:
return granularityChanged(_that);case _RangeChanged() when rangeChanged != null:
return rangeChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( StatsGranularity granularity)?  granularityChanged,TResult Function( DateTime from,  DateTime to)?  rangeChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _GranularityChanged() when granularityChanged != null:
return granularityChanged(_that.granularity);case _RangeChanged() when rangeChanged != null:
return rangeChanged(_that.from,_that.to);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( StatsGranularity granularity)  granularityChanged,required TResult Function( DateTime from,  DateTime to)  rangeChanged,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _GranularityChanged():
return granularityChanged(_that.granularity);case _RangeChanged():
return rangeChanged(_that.from,_that.to);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( StatsGranularity granularity)?  granularityChanged,TResult? Function( DateTime from,  DateTime to)?  rangeChanged,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _GranularityChanged() when granularityChanged != null:
return granularityChanged(_that.granularity);case _RangeChanged() when rangeChanged != null:
return rangeChanged(_that.from,_that.to);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements DashboardEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DashboardEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements DashboardEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DashboardEvent.refreshRequested()';
}


}




/// @nodoc


class _GranularityChanged implements DashboardEvent {
  const _GranularityChanged(this.granularity);
  

 final  StatsGranularity granularity;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GranularityChangedCopyWith<_GranularityChanged> get copyWith => __$GranularityChangedCopyWithImpl<_GranularityChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GranularityChanged&&(identical(other.granularity, granularity) || other.granularity == granularity));
}


@override
int get hashCode => Object.hash(runtimeType,granularity);

@override
String toString() {
  return 'DashboardEvent.granularityChanged(granularity: $granularity)';
}


}

/// @nodoc
abstract mixin class _$GranularityChangedCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$GranularityChangedCopyWith(_GranularityChanged value, $Res Function(_GranularityChanged) _then) = __$GranularityChangedCopyWithImpl;
@useResult
$Res call({
 StatsGranularity granularity
});




}
/// @nodoc
class __$GranularityChangedCopyWithImpl<$Res>
    implements _$GranularityChangedCopyWith<$Res> {
  __$GranularityChangedCopyWithImpl(this._self, this._then);

  final _GranularityChanged _self;
  final $Res Function(_GranularityChanged) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? granularity = null,}) {
  return _then(_GranularityChanged(
null == granularity ? _self.granularity : granularity // ignore: cast_nullable_to_non_nullable
as StatsGranularity,
  ));
}


}

/// @nodoc


class _RangeChanged implements DashboardEvent {
  const _RangeChanged({required this.from, required this.to});
  

 final  DateTime from;
 final  DateTime to;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RangeChangedCopyWith<_RangeChanged> get copyWith => __$RangeChangedCopyWithImpl<_RangeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RangeChanged&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode => Object.hash(runtimeType,from,to);

@override
String toString() {
  return 'DashboardEvent.rangeChanged(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class _$RangeChangedCopyWith<$Res> implements $DashboardEventCopyWith<$Res> {
  factory _$RangeChangedCopyWith(_RangeChanged value, $Res Function(_RangeChanged) _then) = __$RangeChangedCopyWithImpl;
@useResult
$Res call({
 DateTime from, DateTime to
});




}
/// @nodoc
class __$RangeChangedCopyWithImpl<$Res>
    implements _$RangeChangedCopyWith<$Res> {
  __$RangeChangedCopyWithImpl(this._self, this._then);

  final _RangeChanged _self;
  final $Res Function(_RangeChanged) _then;

/// Create a copy of DashboardEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,}) {
  return _then(_RangeChanged(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
