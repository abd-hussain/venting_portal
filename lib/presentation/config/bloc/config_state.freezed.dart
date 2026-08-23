// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConfigState {

 int get tabIndex; ProcessStatus get status; ProcessStatus get actionStatus; List<AppFeatureFlag> get flags; List<AppConfigEntry> get configEntries; List<EarningsTierConfig> get earningsTiers; String? get errorMessage; String? get actionErrorMessage; String? get successMessage;
/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigStateCopyWith<ConfigState> get copyWith => _$ConfigStateCopyWithImpl<ConfigState>(this as ConfigState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other.flags, flags)&&const DeepCollectionEquality().equals(other.configEntries, configEntries)&&const DeepCollectionEquality().equals(other.earningsTiers, earningsTiers)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,status,actionStatus,const DeepCollectionEquality().hash(flags),const DeepCollectionEquality().hash(configEntries),const DeepCollectionEquality().hash(earningsTiers),errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'ConfigState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, flags: $flags, configEntries: $configEntries, earningsTiers: $earningsTiers, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $ConfigStateCopyWith<$Res>  {
  factory $ConfigStateCopyWith(ConfigState value, $Res Function(ConfigState) _then) = _$ConfigStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, List<AppFeatureFlag> flags, List<AppConfigEntry> configEntries, List<EarningsTierConfig> earningsTiers, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class _$ConfigStateCopyWithImpl<$Res>
    implements $ConfigStateCopyWith<$Res> {
  _$ConfigStateCopyWithImpl(this._self, this._then);

  final ConfigState _self;
  final $Res Function(ConfigState) _then;

/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? flags = null,Object? configEntries = null,Object? earningsTiers = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,flags: null == flags ? _self.flags : flags // ignore: cast_nullable_to_non_nullable
as List<AppFeatureFlag>,configEntries: null == configEntries ? _self.configEntries : configEntries // ignore: cast_nullable_to_non_nullable
as List<AppConfigEntry>,earningsTiers: null == earningsTiers ? _self.earningsTiers : earningsTiers // ignore: cast_nullable_to_non_nullable
as List<EarningsTierConfig>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigState].
extension ConfigStatePatterns on ConfigState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigState value)  $default,){
final _that = this;
switch (_that) {
case _ConfigState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigState value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<AppFeatureFlag> flags,  List<AppConfigEntry> configEntries,  List<EarningsTierConfig> earningsTiers,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.flags,_that.configEntries,_that.earningsTiers,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<AppFeatureFlag> flags,  List<AppConfigEntry> configEntries,  List<EarningsTierConfig> earningsTiers,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _ConfigState():
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.flags,_that.configEntries,_that.earningsTiers,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<AppFeatureFlag> flags,  List<AppConfigEntry> configEntries,  List<EarningsTierConfig> earningsTiers,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _ConfigState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.flags,_that.configEntries,_that.earningsTiers,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ConfigState implements ConfigState {
  const _ConfigState({this.tabIndex = 0, this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, final  List<AppFeatureFlag> flags = const <AppFeatureFlag>[], final  List<AppConfigEntry> configEntries = const <AppConfigEntry>[], final  List<EarningsTierConfig> earningsTiers = const <EarningsTierConfig>[], this.errorMessage, this.actionErrorMessage, this.successMessage}): _flags = flags,_configEntries = configEntries,_earningsTiers = earningsTiers;
  

@override@JsonKey() final  int tabIndex;
@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
 final  List<AppFeatureFlag> _flags;
@override@JsonKey() List<AppFeatureFlag> get flags {
  if (_flags is EqualUnmodifiableListView) return _flags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flags);
}

 final  List<AppConfigEntry> _configEntries;
@override@JsonKey() List<AppConfigEntry> get configEntries {
  if (_configEntries is EqualUnmodifiableListView) return _configEntries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_configEntries);
}

 final  List<EarningsTierConfig> _earningsTiers;
@override@JsonKey() List<EarningsTierConfig> get earningsTiers {
  if (_earningsTiers is EqualUnmodifiableListView) return _earningsTiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_earningsTiers);
}

@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? successMessage;

/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigStateCopyWith<_ConfigState> get copyWith => __$ConfigStateCopyWithImpl<_ConfigState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other._flags, _flags)&&const DeepCollectionEquality().equals(other._configEntries, _configEntries)&&const DeepCollectionEquality().equals(other._earningsTiers, _earningsTiers)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,status,actionStatus,const DeepCollectionEquality().hash(_flags),const DeepCollectionEquality().hash(_configEntries),const DeepCollectionEquality().hash(_earningsTiers),errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'ConfigState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, flags: $flags, configEntries: $configEntries, earningsTiers: $earningsTiers, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$ConfigStateCopyWith<$Res> implements $ConfigStateCopyWith<$Res> {
  factory _$ConfigStateCopyWith(_ConfigState value, $Res Function(_ConfigState) _then) = __$ConfigStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, List<AppFeatureFlag> flags, List<AppConfigEntry> configEntries, List<EarningsTierConfig> earningsTiers, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class __$ConfigStateCopyWithImpl<$Res>
    implements _$ConfigStateCopyWith<$Res> {
  __$ConfigStateCopyWithImpl(this._self, this._then);

  final _ConfigState _self;
  final $Res Function(_ConfigState) _then;

/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? flags = null,Object? configEntries = null,Object? earningsTiers = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_ConfigState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,flags: null == flags ? _self._flags : flags // ignore: cast_nullable_to_non_nullable
as List<AppFeatureFlag>,configEntries: null == configEntries ? _self._configEntries : configEntries // ignore: cast_nullable_to_non_nullable
as List<AppConfigEntry>,earningsTiers: null == earningsTiers ? _self._earningsTiers : earningsTiers // ignore: cast_nullable_to_non_nullable
as List<EarningsTierConfig>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
