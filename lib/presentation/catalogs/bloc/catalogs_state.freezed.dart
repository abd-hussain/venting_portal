// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalogs_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogsState {

 CatalogType get selectedType; ProcessStatus get status; ProcessStatus get actionStatus; List<CatalogItem> get languages; List<CatalogItem> get comfortAreas; List<CatalogItem> get lifeExperiences; List<CatalogItem> get boundaries; String get searchQuery; bool get showInactive; String? get errorMessage; String? get actionErrorMessage; String? get successMessage;
/// Create a copy of CatalogsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogsStateCopyWith<CatalogsState> get copyWith => _$CatalogsStateCopyWithImpl<CatalogsState>(this as CatalogsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogsState&&(identical(other.selectedType, selectedType) || other.selectedType == selectedType)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other.languages, languages)&&const DeepCollectionEquality().equals(other.comfortAreas, comfortAreas)&&const DeepCollectionEquality().equals(other.lifeExperiences, lifeExperiences)&&const DeepCollectionEquality().equals(other.boundaries, boundaries)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.showInactive, showInactive) || other.showInactive == showInactive)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,selectedType,status,actionStatus,const DeepCollectionEquality().hash(languages),const DeepCollectionEquality().hash(comfortAreas),const DeepCollectionEquality().hash(lifeExperiences),const DeepCollectionEquality().hash(boundaries),searchQuery,showInactive,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'CatalogsState(selectedType: $selectedType, status: $status, actionStatus: $actionStatus, languages: $languages, comfortAreas: $comfortAreas, lifeExperiences: $lifeExperiences, boundaries: $boundaries, searchQuery: $searchQuery, showInactive: $showInactive, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $CatalogsStateCopyWith<$Res>  {
  factory $CatalogsStateCopyWith(CatalogsState value, $Res Function(CatalogsState) _then) = _$CatalogsStateCopyWithImpl;
@useResult
$Res call({
 CatalogType selectedType, ProcessStatus status, ProcessStatus actionStatus, List<CatalogItem> languages, List<CatalogItem> comfortAreas, List<CatalogItem> lifeExperiences, List<CatalogItem> boundaries, String searchQuery, bool showInactive, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class _$CatalogsStateCopyWithImpl<$Res>
    implements $CatalogsStateCopyWith<$Res> {
  _$CatalogsStateCopyWithImpl(this._self, this._then);

  final CatalogsState _self;
  final $Res Function(CatalogsState) _then;

/// Create a copy of CatalogsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedType = null,Object? status = null,Object? actionStatus = null,Object? languages = null,Object? comfortAreas = null,Object? lifeExperiences = null,Object? boundaries = null,Object? searchQuery = null,Object? showInactive = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
selectedType: null == selectedType ? _self.selectedType : selectedType // ignore: cast_nullable_to_non_nullable
as CatalogType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,comfortAreas: null == comfortAreas ? _self.comfortAreas : comfortAreas // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,lifeExperiences: null == lifeExperiences ? _self.lifeExperiences : lifeExperiences // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,boundaries: null == boundaries ? _self.boundaries : boundaries // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,showInactive: null == showInactive ? _self.showInactive : showInactive // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogsState].
extension CatalogsStatePatterns on CatalogsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogsState value)  $default,){
final _that = this;
switch (_that) {
case _CatalogsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogsState value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CatalogType selectedType,  ProcessStatus status,  ProcessStatus actionStatus,  List<CatalogItem> languages,  List<CatalogItem> comfortAreas,  List<CatalogItem> lifeExperiences,  List<CatalogItem> boundaries,  String searchQuery,  bool showInactive,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogsState() when $default != null:
return $default(_that.selectedType,_that.status,_that.actionStatus,_that.languages,_that.comfortAreas,_that.lifeExperiences,_that.boundaries,_that.searchQuery,_that.showInactive,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CatalogType selectedType,  ProcessStatus status,  ProcessStatus actionStatus,  List<CatalogItem> languages,  List<CatalogItem> comfortAreas,  List<CatalogItem> lifeExperiences,  List<CatalogItem> boundaries,  String searchQuery,  bool showInactive,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _CatalogsState():
return $default(_that.selectedType,_that.status,_that.actionStatus,_that.languages,_that.comfortAreas,_that.lifeExperiences,_that.boundaries,_that.searchQuery,_that.showInactive,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CatalogType selectedType,  ProcessStatus status,  ProcessStatus actionStatus,  List<CatalogItem> languages,  List<CatalogItem> comfortAreas,  List<CatalogItem> lifeExperiences,  List<CatalogItem> boundaries,  String searchQuery,  bool showInactive,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _CatalogsState() when $default != null:
return $default(_that.selectedType,_that.status,_that.actionStatus,_that.languages,_that.comfortAreas,_that.lifeExperiences,_that.boundaries,_that.searchQuery,_that.showInactive,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogsState extends CatalogsState {
  const _CatalogsState({this.selectedType = CatalogType.languages, this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, final  List<CatalogItem> languages = const <CatalogItem>[], final  List<CatalogItem> comfortAreas = const <CatalogItem>[], final  List<CatalogItem> lifeExperiences = const <CatalogItem>[], final  List<CatalogItem> boundaries = const <CatalogItem>[], this.searchQuery = '', this.showInactive = true, this.errorMessage, this.actionErrorMessage, this.successMessage}): _languages = languages,_comfortAreas = comfortAreas,_lifeExperiences = lifeExperiences,_boundaries = boundaries,super._();
  

@override@JsonKey() final  CatalogType selectedType;
@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
 final  List<CatalogItem> _languages;
@override@JsonKey() List<CatalogItem> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

 final  List<CatalogItem> _comfortAreas;
@override@JsonKey() List<CatalogItem> get comfortAreas {
  if (_comfortAreas is EqualUnmodifiableListView) return _comfortAreas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comfortAreas);
}

 final  List<CatalogItem> _lifeExperiences;
@override@JsonKey() List<CatalogItem> get lifeExperiences {
  if (_lifeExperiences is EqualUnmodifiableListView) return _lifeExperiences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lifeExperiences);
}

 final  List<CatalogItem> _boundaries;
@override@JsonKey() List<CatalogItem> get boundaries {
  if (_boundaries is EqualUnmodifiableListView) return _boundaries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_boundaries);
}

@override@JsonKey() final  String searchQuery;
@override@JsonKey() final  bool showInactive;
@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? successMessage;

/// Create a copy of CatalogsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogsStateCopyWith<_CatalogsState> get copyWith => __$CatalogsStateCopyWithImpl<_CatalogsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogsState&&(identical(other.selectedType, selectedType) || other.selectedType == selectedType)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other._languages, _languages)&&const DeepCollectionEquality().equals(other._comfortAreas, _comfortAreas)&&const DeepCollectionEquality().equals(other._lifeExperiences, _lifeExperiences)&&const DeepCollectionEquality().equals(other._boundaries, _boundaries)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.showInactive, showInactive) || other.showInactive == showInactive)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,selectedType,status,actionStatus,const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_comfortAreas),const DeepCollectionEquality().hash(_lifeExperiences),const DeepCollectionEquality().hash(_boundaries),searchQuery,showInactive,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'CatalogsState(selectedType: $selectedType, status: $status, actionStatus: $actionStatus, languages: $languages, comfortAreas: $comfortAreas, lifeExperiences: $lifeExperiences, boundaries: $boundaries, searchQuery: $searchQuery, showInactive: $showInactive, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$CatalogsStateCopyWith<$Res> implements $CatalogsStateCopyWith<$Res> {
  factory _$CatalogsStateCopyWith(_CatalogsState value, $Res Function(_CatalogsState) _then) = __$CatalogsStateCopyWithImpl;
@override @useResult
$Res call({
 CatalogType selectedType, ProcessStatus status, ProcessStatus actionStatus, List<CatalogItem> languages, List<CatalogItem> comfortAreas, List<CatalogItem> lifeExperiences, List<CatalogItem> boundaries, String searchQuery, bool showInactive, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class __$CatalogsStateCopyWithImpl<$Res>
    implements _$CatalogsStateCopyWith<$Res> {
  __$CatalogsStateCopyWithImpl(this._self, this._then);

  final _CatalogsState _self;
  final $Res Function(_CatalogsState) _then;

/// Create a copy of CatalogsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedType = null,Object? status = null,Object? actionStatus = null,Object? languages = null,Object? comfortAreas = null,Object? lifeExperiences = null,Object? boundaries = null,Object? searchQuery = null,Object? showInactive = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_CatalogsState(
selectedType: null == selectedType ? _self.selectedType : selectedType // ignore: cast_nullable_to_non_nullable
as CatalogType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,comfortAreas: null == comfortAreas ? _self._comfortAreas : comfortAreas // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,lifeExperiences: null == lifeExperiences ? _self._lifeExperiences : lifeExperiences // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,boundaries: null == boundaries ? _self._boundaries : boundaries // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,showInactive: null == showInactive ? _self.showInactive : showInactive // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
