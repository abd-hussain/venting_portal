// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cms_pages_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CmsPagesState {

 ProcessStatus get status; ProcessStatus get actionStatus; List<CmsPage> get pages; CmsPageStatus? get statusFilter; String get searchQuery; String? get errorMessage; String? get actionErrorMessage; String? get successMessage;
/// Create a copy of CmsPagesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmsPagesStateCopyWith<CmsPagesState> get copyWith => _$CmsPagesStateCopyWithImpl<CmsPagesState>(this as CmsPagesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmsPagesState&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other.pages, pages)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,actionStatus,const DeepCollectionEquality().hash(pages),statusFilter,searchQuery,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'CmsPagesState(status: $status, actionStatus: $actionStatus, pages: $pages, statusFilter: $statusFilter, searchQuery: $searchQuery, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $CmsPagesStateCopyWith<$Res>  {
  factory $CmsPagesStateCopyWith(CmsPagesState value, $Res Function(CmsPagesState) _then) = _$CmsPagesStateCopyWithImpl;
@useResult
$Res call({
 ProcessStatus status, ProcessStatus actionStatus, List<CmsPage> pages, CmsPageStatus? statusFilter, String searchQuery, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class _$CmsPagesStateCopyWithImpl<$Res>
    implements $CmsPagesStateCopyWith<$Res> {
  _$CmsPagesStateCopyWithImpl(this._self, this._then);

  final CmsPagesState _self;
  final $Res Function(CmsPagesState) _then;

/// Create a copy of CmsPagesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? actionStatus = null,Object? pages = null,Object? statusFilter = freezed,Object? searchQuery = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as List<CmsPage>,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as CmsPageStatus?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CmsPagesState].
extension CmsPagesStatePatterns on CmsPagesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmsPagesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmsPagesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmsPagesState value)  $default,){
final _that = this;
switch (_that) {
case _CmsPagesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmsPagesState value)?  $default,){
final _that = this;
switch (_that) {
case _CmsPagesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProcessStatus status,  ProcessStatus actionStatus,  List<CmsPage> pages,  CmsPageStatus? statusFilter,  String searchQuery,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmsPagesState() when $default != null:
return $default(_that.status,_that.actionStatus,_that.pages,_that.statusFilter,_that.searchQuery,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProcessStatus status,  ProcessStatus actionStatus,  List<CmsPage> pages,  CmsPageStatus? statusFilter,  String searchQuery,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _CmsPagesState():
return $default(_that.status,_that.actionStatus,_that.pages,_that.statusFilter,_that.searchQuery,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProcessStatus status,  ProcessStatus actionStatus,  List<CmsPage> pages,  CmsPageStatus? statusFilter,  String searchQuery,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _CmsPagesState() when $default != null:
return $default(_that.status,_that.actionStatus,_that.pages,_that.statusFilter,_that.searchQuery,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CmsPagesState extends CmsPagesState {
  const _CmsPagesState({this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, final  List<CmsPage> pages = const <CmsPage>[], this.statusFilter, this.searchQuery = '', this.errorMessage, this.actionErrorMessage, this.successMessage}): _pages = pages,super._();
  

@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
 final  List<CmsPage> _pages;
@override@JsonKey() List<CmsPage> get pages {
  if (_pages is EqualUnmodifiableListView) return _pages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pages);
}

@override final  CmsPageStatus? statusFilter;
@override@JsonKey() final  String searchQuery;
@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? successMessage;

/// Create a copy of CmsPagesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmsPagesStateCopyWith<_CmsPagesState> get copyWith => __$CmsPagesStateCopyWithImpl<_CmsPagesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmsPagesState&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other._pages, _pages)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,actionStatus,const DeepCollectionEquality().hash(_pages),statusFilter,searchQuery,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'CmsPagesState(status: $status, actionStatus: $actionStatus, pages: $pages, statusFilter: $statusFilter, searchQuery: $searchQuery, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$CmsPagesStateCopyWith<$Res> implements $CmsPagesStateCopyWith<$Res> {
  factory _$CmsPagesStateCopyWith(_CmsPagesState value, $Res Function(_CmsPagesState) _then) = __$CmsPagesStateCopyWithImpl;
@override @useResult
$Res call({
 ProcessStatus status, ProcessStatus actionStatus, List<CmsPage> pages, CmsPageStatus? statusFilter, String searchQuery, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class __$CmsPagesStateCopyWithImpl<$Res>
    implements _$CmsPagesStateCopyWith<$Res> {
  __$CmsPagesStateCopyWithImpl(this._self, this._then);

  final _CmsPagesState _self;
  final $Res Function(_CmsPagesState) _then;

/// Create a copy of CmsPagesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? actionStatus = null,Object? pages = null,Object? statusFilter = freezed,Object? searchQuery = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_CmsPagesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,pages: null == pages ? _self._pages : pages // ignore: cast_nullable_to_non_nullable
as List<CmsPage>,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as CmsPageStatus?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
