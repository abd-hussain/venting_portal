// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TrainingState {

 int get tabIndex; ProcessStatus get status; ProcessStatus get actionStatus; ProcessStatus get listenerStatus; List<TrainingModule> get modules; String get listenerIdInput; ListenerTraining? get listenerTraining; String? get errorMessage; String? get actionErrorMessage; String? get listenerErrorMessage; String? get successMessage;
/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingStateCopyWith<TrainingState> get copyWith => _$TrainingStateCopyWithImpl<TrainingState>(this as TrainingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.listenerStatus, listenerStatus) || other.listenerStatus == listenerStatus)&&const DeepCollectionEquality().equals(other.modules, modules)&&(identical(other.listenerIdInput, listenerIdInput) || other.listenerIdInput == listenerIdInput)&&(identical(other.listenerTraining, listenerTraining) || other.listenerTraining == listenerTraining)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.listenerErrorMessage, listenerErrorMessage) || other.listenerErrorMessage == listenerErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,status,actionStatus,listenerStatus,const DeepCollectionEquality().hash(modules),listenerIdInput,listenerTraining,errorMessage,actionErrorMessage,listenerErrorMessage,successMessage);

@override
String toString() {
  return 'TrainingState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, listenerStatus: $listenerStatus, modules: $modules, listenerIdInput: $listenerIdInput, listenerTraining: $listenerTraining, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, listenerErrorMessage: $listenerErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $TrainingStateCopyWith<$Res>  {
  factory $TrainingStateCopyWith(TrainingState value, $Res Function(TrainingState) _then) = _$TrainingStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, ProcessStatus listenerStatus, List<TrainingModule> modules, String listenerIdInput, ListenerTraining? listenerTraining, String? errorMessage, String? actionErrorMessage, String? listenerErrorMessage, String? successMessage
});


$ListenerTrainingCopyWith<$Res>? get listenerTraining;

}
/// @nodoc
class _$TrainingStateCopyWithImpl<$Res>
    implements $TrainingStateCopyWith<$Res> {
  _$TrainingStateCopyWithImpl(this._self, this._then);

  final TrainingState _self;
  final $Res Function(TrainingState) _then;

/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? listenerStatus = null,Object? modules = null,Object? listenerIdInput = null,Object? listenerTraining = freezed,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? listenerErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,listenerStatus: null == listenerStatus ? _self.listenerStatus : listenerStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,modules: null == modules ? _self.modules : modules // ignore: cast_nullable_to_non_nullable
as List<TrainingModule>,listenerIdInput: null == listenerIdInput ? _self.listenerIdInput : listenerIdInput // ignore: cast_nullable_to_non_nullable
as String,listenerTraining: freezed == listenerTraining ? _self.listenerTraining : listenerTraining // ignore: cast_nullable_to_non_nullable
as ListenerTraining?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,listenerErrorMessage: freezed == listenerErrorMessage ? _self.listenerErrorMessage : listenerErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerTrainingCopyWith<$Res>? get listenerTraining {
    if (_self.listenerTraining == null) {
    return null;
  }

  return $ListenerTrainingCopyWith<$Res>(_self.listenerTraining!, (value) {
    return _then(_self.copyWith(listenerTraining: value));
  });
}
}


/// Adds pattern-matching-related methods to [TrainingState].
extension TrainingStatePatterns on TrainingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingState value)  $default,){
final _that = this;
switch (_that) {
case _TrainingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingState value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus listenerStatus,  List<TrainingModule> modules,  String listenerIdInput,  ListenerTraining? listenerTraining,  String? errorMessage,  String? actionErrorMessage,  String? listenerErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.listenerStatus,_that.modules,_that.listenerIdInput,_that.listenerTraining,_that.errorMessage,_that.actionErrorMessage,_that.listenerErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus listenerStatus,  List<TrainingModule> modules,  String listenerIdInput,  ListenerTraining? listenerTraining,  String? errorMessage,  String? actionErrorMessage,  String? listenerErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _TrainingState():
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.listenerStatus,_that.modules,_that.listenerIdInput,_that.listenerTraining,_that.errorMessage,_that.actionErrorMessage,_that.listenerErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus listenerStatus,  List<TrainingModule> modules,  String listenerIdInput,  ListenerTraining? listenerTraining,  String? errorMessage,  String? actionErrorMessage,  String? listenerErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _TrainingState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.listenerStatus,_that.modules,_that.listenerIdInput,_that.listenerTraining,_that.errorMessage,_that.actionErrorMessage,_that.listenerErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _TrainingState implements TrainingState {
  const _TrainingState({this.tabIndex = 0, this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, this.listenerStatus = ProcessStatus.idle, final  List<TrainingModule> modules = const <TrainingModule>[], this.listenerIdInput = '', this.listenerTraining, this.errorMessage, this.actionErrorMessage, this.listenerErrorMessage, this.successMessage}): _modules = modules;
  

@override@JsonKey() final  int tabIndex;
@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
@override@JsonKey() final  ProcessStatus listenerStatus;
 final  List<TrainingModule> _modules;
@override@JsonKey() List<TrainingModule> get modules {
  if (_modules is EqualUnmodifiableListView) return _modules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modules);
}

@override@JsonKey() final  String listenerIdInput;
@override final  ListenerTraining? listenerTraining;
@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? listenerErrorMessage;
@override final  String? successMessage;

/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingStateCopyWith<_TrainingState> get copyWith => __$TrainingStateCopyWithImpl<_TrainingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.listenerStatus, listenerStatus) || other.listenerStatus == listenerStatus)&&const DeepCollectionEquality().equals(other._modules, _modules)&&(identical(other.listenerIdInput, listenerIdInput) || other.listenerIdInput == listenerIdInput)&&(identical(other.listenerTraining, listenerTraining) || other.listenerTraining == listenerTraining)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.listenerErrorMessage, listenerErrorMessage) || other.listenerErrorMessage == listenerErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,status,actionStatus,listenerStatus,const DeepCollectionEquality().hash(_modules),listenerIdInput,listenerTraining,errorMessage,actionErrorMessage,listenerErrorMessage,successMessage);

@override
String toString() {
  return 'TrainingState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, listenerStatus: $listenerStatus, modules: $modules, listenerIdInput: $listenerIdInput, listenerTraining: $listenerTraining, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, listenerErrorMessage: $listenerErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$TrainingStateCopyWith<$Res> implements $TrainingStateCopyWith<$Res> {
  factory _$TrainingStateCopyWith(_TrainingState value, $Res Function(_TrainingState) _then) = __$TrainingStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, ProcessStatus listenerStatus, List<TrainingModule> modules, String listenerIdInput, ListenerTraining? listenerTraining, String? errorMessage, String? actionErrorMessage, String? listenerErrorMessage, String? successMessage
});


@override $ListenerTrainingCopyWith<$Res>? get listenerTraining;

}
/// @nodoc
class __$TrainingStateCopyWithImpl<$Res>
    implements _$TrainingStateCopyWith<$Res> {
  __$TrainingStateCopyWithImpl(this._self, this._then);

  final _TrainingState _self;
  final $Res Function(_TrainingState) _then;

/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? listenerStatus = null,Object? modules = null,Object? listenerIdInput = null,Object? listenerTraining = freezed,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? listenerErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_TrainingState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,listenerStatus: null == listenerStatus ? _self.listenerStatus : listenerStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,modules: null == modules ? _self._modules : modules // ignore: cast_nullable_to_non_nullable
as List<TrainingModule>,listenerIdInput: null == listenerIdInput ? _self.listenerIdInput : listenerIdInput // ignore: cast_nullable_to_non_nullable
as String,listenerTraining: freezed == listenerTraining ? _self.listenerTraining : listenerTraining // ignore: cast_nullable_to_non_nullable
as ListenerTraining?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,listenerErrorMessage: freezed == listenerErrorMessage ? _self.listenerErrorMessage : listenerErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of TrainingState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerTrainingCopyWith<$Res>? get listenerTraining {
    if (_self.listenerTraining == null) {
    return null;
  }

  return $ListenerTrainingCopyWith<$Res>(_self.listenerTraining!, (value) {
    return _then(_self.copyWith(listenerTraining: value));
  });
}
}

// dart format on
