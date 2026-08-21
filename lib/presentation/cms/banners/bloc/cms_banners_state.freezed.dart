// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cms_banners_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CmsBannersState {

 ProcessStatus get status; ProcessStatus get actionStatus; List<CmsBanner> get banners; BannerPlacement? get placementFilter; bool get showInactive; String get searchQuery; String? get errorMessage; String? get actionErrorMessage; String? get successMessage;
/// Create a copy of CmsBannersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmsBannersStateCopyWith<CmsBannersState> get copyWith => _$CmsBannersStateCopyWithImpl<CmsBannersState>(this as CmsBannersState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmsBannersState&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other.banners, banners)&&(identical(other.placementFilter, placementFilter) || other.placementFilter == placementFilter)&&(identical(other.showInactive, showInactive) || other.showInactive == showInactive)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,actionStatus,const DeepCollectionEquality().hash(banners),placementFilter,showInactive,searchQuery,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'CmsBannersState(status: $status, actionStatus: $actionStatus, banners: $banners, placementFilter: $placementFilter, showInactive: $showInactive, searchQuery: $searchQuery, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $CmsBannersStateCopyWith<$Res>  {
  factory $CmsBannersStateCopyWith(CmsBannersState value, $Res Function(CmsBannersState) _then) = _$CmsBannersStateCopyWithImpl;
@useResult
$Res call({
 ProcessStatus status, ProcessStatus actionStatus, List<CmsBanner> banners, BannerPlacement? placementFilter, bool showInactive, String searchQuery, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class _$CmsBannersStateCopyWithImpl<$Res>
    implements $CmsBannersStateCopyWith<$Res> {
  _$CmsBannersStateCopyWithImpl(this._self, this._then);

  final CmsBannersState _self;
  final $Res Function(CmsBannersState) _then;

/// Create a copy of CmsBannersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? actionStatus = null,Object? banners = null,Object? placementFilter = freezed,Object? showInactive = null,Object? searchQuery = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,banners: null == banners ? _self.banners : banners // ignore: cast_nullable_to_non_nullable
as List<CmsBanner>,placementFilter: freezed == placementFilter ? _self.placementFilter : placementFilter // ignore: cast_nullable_to_non_nullable
as BannerPlacement?,showInactive: null == showInactive ? _self.showInactive : showInactive // ignore: cast_nullable_to_non_nullable
as bool,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CmsBannersState].
extension CmsBannersStatePatterns on CmsBannersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmsBannersState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmsBannersState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmsBannersState value)  $default,){
final _that = this;
switch (_that) {
case _CmsBannersState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmsBannersState value)?  $default,){
final _that = this;
switch (_that) {
case _CmsBannersState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProcessStatus status,  ProcessStatus actionStatus,  List<CmsBanner> banners,  BannerPlacement? placementFilter,  bool showInactive,  String searchQuery,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmsBannersState() when $default != null:
return $default(_that.status,_that.actionStatus,_that.banners,_that.placementFilter,_that.showInactive,_that.searchQuery,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProcessStatus status,  ProcessStatus actionStatus,  List<CmsBanner> banners,  BannerPlacement? placementFilter,  bool showInactive,  String searchQuery,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _CmsBannersState():
return $default(_that.status,_that.actionStatus,_that.banners,_that.placementFilter,_that.showInactive,_that.searchQuery,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProcessStatus status,  ProcessStatus actionStatus,  List<CmsBanner> banners,  BannerPlacement? placementFilter,  bool showInactive,  String searchQuery,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _CmsBannersState() when $default != null:
return $default(_that.status,_that.actionStatus,_that.banners,_that.placementFilter,_that.showInactive,_that.searchQuery,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CmsBannersState extends CmsBannersState {
  const _CmsBannersState({this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, final  List<CmsBanner> banners = const <CmsBanner>[], this.placementFilter, this.showInactive = true, this.searchQuery = '', this.errorMessage, this.actionErrorMessage, this.successMessage}): _banners = banners,super._();
  

@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
 final  List<CmsBanner> _banners;
@override@JsonKey() List<CmsBanner> get banners {
  if (_banners is EqualUnmodifiableListView) return _banners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_banners);
}

@override final  BannerPlacement? placementFilter;
@override@JsonKey() final  bool showInactive;
@override@JsonKey() final  String searchQuery;
@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? successMessage;

/// Create a copy of CmsBannersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmsBannersStateCopyWith<_CmsBannersState> get copyWith => __$CmsBannersStateCopyWithImpl<_CmsBannersState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmsBannersState&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other._banners, _banners)&&(identical(other.placementFilter, placementFilter) || other.placementFilter == placementFilter)&&(identical(other.showInactive, showInactive) || other.showInactive == showInactive)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,actionStatus,const DeepCollectionEquality().hash(_banners),placementFilter,showInactive,searchQuery,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'CmsBannersState(status: $status, actionStatus: $actionStatus, banners: $banners, placementFilter: $placementFilter, showInactive: $showInactive, searchQuery: $searchQuery, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$CmsBannersStateCopyWith<$Res> implements $CmsBannersStateCopyWith<$Res> {
  factory _$CmsBannersStateCopyWith(_CmsBannersState value, $Res Function(_CmsBannersState) _then) = __$CmsBannersStateCopyWithImpl;
@override @useResult
$Res call({
 ProcessStatus status, ProcessStatus actionStatus, List<CmsBanner> banners, BannerPlacement? placementFilter, bool showInactive, String searchQuery, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class __$CmsBannersStateCopyWithImpl<$Res>
    implements _$CmsBannersStateCopyWith<$Res> {
  __$CmsBannersStateCopyWithImpl(this._self, this._then);

  final _CmsBannersState _self;
  final $Res Function(_CmsBannersState) _then;

/// Create a copy of CmsBannersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? actionStatus = null,Object? banners = null,Object? placementFilter = freezed,Object? showInactive = null,Object? searchQuery = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_CmsBannersState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,banners: null == banners ? _self._banners : banners // ignore: cast_nullable_to_non_nullable
as List<CmsBanner>,placementFilter: freezed == placementFilter ? _self.placementFilter : placementFilter // ignore: cast_nullable_to_non_nullable
as BannerPlacement?,showInactive: null == showInactive ? _self.showInactive : showInactive // ignore: cast_nullable_to_non_nullable
as bool,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
