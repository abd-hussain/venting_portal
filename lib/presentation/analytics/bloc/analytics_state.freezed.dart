// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnalyticsState {

 ProcessStatus get status; OverviewStats? get summary; AnalyticsFunnels? get funnels; InviteStats? get inviteStats; GaEmbedConfig? get gaConfig; String? get errorMessage;
/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalyticsStateCopyWith<AnalyticsState> get copyWith => _$AnalyticsStateCopyWithImpl<AnalyticsState>(this as AnalyticsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsState&&(identical(other.status, status) || other.status == status)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.funnels, funnels) || other.funnels == funnels)&&(identical(other.inviteStats, inviteStats) || other.inviteStats == inviteStats)&&(identical(other.gaConfig, gaConfig) || other.gaConfig == gaConfig)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,summary,funnels,inviteStats,gaConfig,errorMessage);

@override
String toString() {
  return 'AnalyticsState(status: $status, summary: $summary, funnels: $funnels, inviteStats: $inviteStats, gaConfig: $gaConfig, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $AnalyticsStateCopyWith<$Res>  {
  factory $AnalyticsStateCopyWith(AnalyticsState value, $Res Function(AnalyticsState) _then) = _$AnalyticsStateCopyWithImpl;
@useResult
$Res call({
 ProcessStatus status, OverviewStats? summary, AnalyticsFunnels? funnels, InviteStats? inviteStats, GaEmbedConfig? gaConfig, String? errorMessage
});


$OverviewStatsCopyWith<$Res>? get summary;$AnalyticsFunnelsCopyWith<$Res>? get funnels;$InviteStatsCopyWith<$Res>? get inviteStats;$GaEmbedConfigCopyWith<$Res>? get gaConfig;

}
/// @nodoc
class _$AnalyticsStateCopyWithImpl<$Res>
    implements $AnalyticsStateCopyWith<$Res> {
  _$AnalyticsStateCopyWithImpl(this._self, this._then);

  final AnalyticsState _self;
  final $Res Function(AnalyticsState) _then;

/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? summary = freezed,Object? funnels = freezed,Object? inviteStats = freezed,Object? gaConfig = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as OverviewStats?,funnels: freezed == funnels ? _self.funnels : funnels // ignore: cast_nullable_to_non_nullable
as AnalyticsFunnels?,inviteStats: freezed == inviteStats ? _self.inviteStats : inviteStats // ignore: cast_nullable_to_non_nullable
as InviteStats?,gaConfig: freezed == gaConfig ? _self.gaConfig : gaConfig // ignore: cast_nullable_to_non_nullable
as GaEmbedConfig?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewStatsCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $OverviewStatsCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnalyticsFunnelsCopyWith<$Res>? get funnels {
    if (_self.funnels == null) {
    return null;
  }

  return $AnalyticsFunnelsCopyWith<$Res>(_self.funnels!, (value) {
    return _then(_self.copyWith(funnels: value));
  });
}/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InviteStatsCopyWith<$Res>? get inviteStats {
    if (_self.inviteStats == null) {
    return null;
  }

  return $InviteStatsCopyWith<$Res>(_self.inviteStats!, (value) {
    return _then(_self.copyWith(inviteStats: value));
  });
}/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GaEmbedConfigCopyWith<$Res>? get gaConfig {
    if (_self.gaConfig == null) {
    return null;
  }

  return $GaEmbedConfigCopyWith<$Res>(_self.gaConfig!, (value) {
    return _then(_self.copyWith(gaConfig: value));
  });
}
}


/// Adds pattern-matching-related methods to [AnalyticsState].
extension AnalyticsStatePatterns on AnalyticsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalyticsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalyticsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalyticsState value)  $default,){
final _that = this;
switch (_that) {
case _AnalyticsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalyticsState value)?  $default,){
final _that = this;
switch (_that) {
case _AnalyticsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProcessStatus status,  OverviewStats? summary,  AnalyticsFunnels? funnels,  InviteStats? inviteStats,  GaEmbedConfig? gaConfig,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalyticsState() when $default != null:
return $default(_that.status,_that.summary,_that.funnels,_that.inviteStats,_that.gaConfig,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProcessStatus status,  OverviewStats? summary,  AnalyticsFunnels? funnels,  InviteStats? inviteStats,  GaEmbedConfig? gaConfig,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _AnalyticsState():
return $default(_that.status,_that.summary,_that.funnels,_that.inviteStats,_that.gaConfig,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProcessStatus status,  OverviewStats? summary,  AnalyticsFunnels? funnels,  InviteStats? inviteStats,  GaEmbedConfig? gaConfig,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _AnalyticsState() when $default != null:
return $default(_that.status,_that.summary,_that.funnels,_that.inviteStats,_that.gaConfig,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _AnalyticsState implements AnalyticsState {
  const _AnalyticsState({this.status = ProcessStatus.idle, this.summary, this.funnels, this.inviteStats, this.gaConfig, this.errorMessage});
  

@override@JsonKey() final  ProcessStatus status;
@override final  OverviewStats? summary;
@override final  AnalyticsFunnels? funnels;
@override final  InviteStats? inviteStats;
@override final  GaEmbedConfig? gaConfig;
@override final  String? errorMessage;

/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalyticsStateCopyWith<_AnalyticsState> get copyWith => __$AnalyticsStateCopyWithImpl<_AnalyticsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalyticsState&&(identical(other.status, status) || other.status == status)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.funnels, funnels) || other.funnels == funnels)&&(identical(other.inviteStats, inviteStats) || other.inviteStats == inviteStats)&&(identical(other.gaConfig, gaConfig) || other.gaConfig == gaConfig)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,summary,funnels,inviteStats,gaConfig,errorMessage);

@override
String toString() {
  return 'AnalyticsState(status: $status, summary: $summary, funnels: $funnels, inviteStats: $inviteStats, gaConfig: $gaConfig, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$AnalyticsStateCopyWith<$Res> implements $AnalyticsStateCopyWith<$Res> {
  factory _$AnalyticsStateCopyWith(_AnalyticsState value, $Res Function(_AnalyticsState) _then) = __$AnalyticsStateCopyWithImpl;
@override @useResult
$Res call({
 ProcessStatus status, OverviewStats? summary, AnalyticsFunnels? funnels, InviteStats? inviteStats, GaEmbedConfig? gaConfig, String? errorMessage
});


@override $OverviewStatsCopyWith<$Res>? get summary;@override $AnalyticsFunnelsCopyWith<$Res>? get funnels;@override $InviteStatsCopyWith<$Res>? get inviteStats;@override $GaEmbedConfigCopyWith<$Res>? get gaConfig;

}
/// @nodoc
class __$AnalyticsStateCopyWithImpl<$Res>
    implements _$AnalyticsStateCopyWith<$Res> {
  __$AnalyticsStateCopyWithImpl(this._self, this._then);

  final _AnalyticsState _self;
  final $Res Function(_AnalyticsState) _then;

/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? summary = freezed,Object? funnels = freezed,Object? inviteStats = freezed,Object? gaConfig = freezed,Object? errorMessage = freezed,}) {
  return _then(_AnalyticsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as OverviewStats?,funnels: freezed == funnels ? _self.funnels : funnels // ignore: cast_nullable_to_non_nullable
as AnalyticsFunnels?,inviteStats: freezed == inviteStats ? _self.inviteStats : inviteStats // ignore: cast_nullable_to_non_nullable
as InviteStats?,gaConfig: freezed == gaConfig ? _self.gaConfig : gaConfig // ignore: cast_nullable_to_non_nullable
as GaEmbedConfig?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OverviewStatsCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $OverviewStatsCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnalyticsFunnelsCopyWith<$Res>? get funnels {
    if (_self.funnels == null) {
    return null;
  }

  return $AnalyticsFunnelsCopyWith<$Res>(_self.funnels!, (value) {
    return _then(_self.copyWith(funnels: value));
  });
}/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InviteStatsCopyWith<$Res>? get inviteStats {
    if (_self.inviteStats == null) {
    return null;
  }

  return $InviteStatsCopyWith<$Res>(_self.inviteStats!, (value) {
    return _then(_self.copyWith(inviteStats: value));
  });
}/// Create a copy of AnalyticsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GaEmbedConfigCopyWith<$Res>? get gaConfig {
    if (_self.gaConfig == null) {
    return null;
  }

  return $GaEmbedConfigCopyWith<$Res>(_self.gaConfig!, (value) {
    return _then(_self.copyWith(gaConfig: value));
  });
}
}

// dart format on
