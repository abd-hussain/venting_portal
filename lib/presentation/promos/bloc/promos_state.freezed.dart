// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promos_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PromosState {

 ProcessStatus get status; ProcessStatus get actionStatus; ProcessStatus get redemptionsStatus; List<PromoCode> get codes; int get total; int get page; int get pageSize; PromoCode? get selectedPromo; List<PromoRedemption> get redemptions; int get redemptionsTotal; int get redemptionsPage; int get redemptionsPageSize; String? get errorMessage; String? get actionErrorMessage; String? get redemptionsErrorMessage; String? get successMessage;
/// Create a copy of PromosState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PromosStateCopyWith<PromosState> get copyWith => _$PromosStateCopyWithImpl<PromosState>(this as PromosState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromosState&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.redemptionsStatus, redemptionsStatus) || other.redemptionsStatus == redemptionsStatus)&&const DeepCollectionEquality().equals(other.codes, codes)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedPromo, selectedPromo) || other.selectedPromo == selectedPromo)&&const DeepCollectionEquality().equals(other.redemptions, redemptions)&&(identical(other.redemptionsTotal, redemptionsTotal) || other.redemptionsTotal == redemptionsTotal)&&(identical(other.redemptionsPage, redemptionsPage) || other.redemptionsPage == redemptionsPage)&&(identical(other.redemptionsPageSize, redemptionsPageSize) || other.redemptionsPageSize == redemptionsPageSize)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.redemptionsErrorMessage, redemptionsErrorMessage) || other.redemptionsErrorMessage == redemptionsErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,actionStatus,redemptionsStatus,const DeepCollectionEquality().hash(codes),total,page,pageSize,selectedPromo,const DeepCollectionEquality().hash(redemptions),redemptionsTotal,redemptionsPage,redemptionsPageSize,errorMessage,actionErrorMessage,redemptionsErrorMessage,successMessage);

@override
String toString() {
  return 'PromosState(status: $status, actionStatus: $actionStatus, redemptionsStatus: $redemptionsStatus, codes: $codes, total: $total, page: $page, pageSize: $pageSize, selectedPromo: $selectedPromo, redemptions: $redemptions, redemptionsTotal: $redemptionsTotal, redemptionsPage: $redemptionsPage, redemptionsPageSize: $redemptionsPageSize, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, redemptionsErrorMessage: $redemptionsErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $PromosStateCopyWith<$Res>  {
  factory $PromosStateCopyWith(PromosState value, $Res Function(PromosState) _then) = _$PromosStateCopyWithImpl;
@useResult
$Res call({
 ProcessStatus status, ProcessStatus actionStatus, ProcessStatus redemptionsStatus, List<PromoCode> codes, int total, int page, int pageSize, PromoCode? selectedPromo, List<PromoRedemption> redemptions, int redemptionsTotal, int redemptionsPage, int redemptionsPageSize, String? errorMessage, String? actionErrorMessage, String? redemptionsErrorMessage, String? successMessage
});


$PromoCodeCopyWith<$Res>? get selectedPromo;

}
/// @nodoc
class _$PromosStateCopyWithImpl<$Res>
    implements $PromosStateCopyWith<$Res> {
  _$PromosStateCopyWithImpl(this._self, this._then);

  final PromosState _self;
  final $Res Function(PromosState) _then;

/// Create a copy of PromosState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? actionStatus = null,Object? redemptionsStatus = null,Object? codes = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedPromo = freezed,Object? redemptions = null,Object? redemptionsTotal = null,Object? redemptionsPage = null,Object? redemptionsPageSize = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? redemptionsErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,redemptionsStatus: null == redemptionsStatus ? _self.redemptionsStatus : redemptionsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,codes: null == codes ? _self.codes : codes // ignore: cast_nullable_to_non_nullable
as List<PromoCode>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedPromo: freezed == selectedPromo ? _self.selectedPromo : selectedPromo // ignore: cast_nullable_to_non_nullable
as PromoCode?,redemptions: null == redemptions ? _self.redemptions : redemptions // ignore: cast_nullable_to_non_nullable
as List<PromoRedemption>,redemptionsTotal: null == redemptionsTotal ? _self.redemptionsTotal : redemptionsTotal // ignore: cast_nullable_to_non_nullable
as int,redemptionsPage: null == redemptionsPage ? _self.redemptionsPage : redemptionsPage // ignore: cast_nullable_to_non_nullable
as int,redemptionsPageSize: null == redemptionsPageSize ? _self.redemptionsPageSize : redemptionsPageSize // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,redemptionsErrorMessage: freezed == redemptionsErrorMessage ? _self.redemptionsErrorMessage : redemptionsErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PromosState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromoCodeCopyWith<$Res>? get selectedPromo {
    if (_self.selectedPromo == null) {
    return null;
  }

  return $PromoCodeCopyWith<$Res>(_self.selectedPromo!, (value) {
    return _then(_self.copyWith(selectedPromo: value));
  });
}
}


/// Adds pattern-matching-related methods to [PromosState].
extension PromosStatePatterns on PromosState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PromosState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PromosState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PromosState value)  $default,){
final _that = this;
switch (_that) {
case _PromosState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PromosState value)?  $default,){
final _that = this;
switch (_that) {
case _PromosState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus redemptionsStatus,  List<PromoCode> codes,  int total,  int page,  int pageSize,  PromoCode? selectedPromo,  List<PromoRedemption> redemptions,  int redemptionsTotal,  int redemptionsPage,  int redemptionsPageSize,  String? errorMessage,  String? actionErrorMessage,  String? redemptionsErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PromosState() when $default != null:
return $default(_that.status,_that.actionStatus,_that.redemptionsStatus,_that.codes,_that.total,_that.page,_that.pageSize,_that.selectedPromo,_that.redemptions,_that.redemptionsTotal,_that.redemptionsPage,_that.redemptionsPageSize,_that.errorMessage,_that.actionErrorMessage,_that.redemptionsErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus redemptionsStatus,  List<PromoCode> codes,  int total,  int page,  int pageSize,  PromoCode? selectedPromo,  List<PromoRedemption> redemptions,  int redemptionsTotal,  int redemptionsPage,  int redemptionsPageSize,  String? errorMessage,  String? actionErrorMessage,  String? redemptionsErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _PromosState():
return $default(_that.status,_that.actionStatus,_that.redemptionsStatus,_that.codes,_that.total,_that.page,_that.pageSize,_that.selectedPromo,_that.redemptions,_that.redemptionsTotal,_that.redemptionsPage,_that.redemptionsPageSize,_that.errorMessage,_that.actionErrorMessage,_that.redemptionsErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus redemptionsStatus,  List<PromoCode> codes,  int total,  int page,  int pageSize,  PromoCode? selectedPromo,  List<PromoRedemption> redemptions,  int redemptionsTotal,  int redemptionsPage,  int redemptionsPageSize,  String? errorMessage,  String? actionErrorMessage,  String? redemptionsErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _PromosState() when $default != null:
return $default(_that.status,_that.actionStatus,_that.redemptionsStatus,_that.codes,_that.total,_that.page,_that.pageSize,_that.selectedPromo,_that.redemptions,_that.redemptionsTotal,_that.redemptionsPage,_that.redemptionsPageSize,_that.errorMessage,_that.actionErrorMessage,_that.redemptionsErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PromosState implements PromosState {
  const _PromosState({this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, this.redemptionsStatus = ProcessStatus.idle, final  List<PromoCode> codes = const <PromoCode>[], this.total = 0, this.page = 1, this.pageSize = 20, this.selectedPromo, final  List<PromoRedemption> redemptions = const <PromoRedemption>[], this.redemptionsTotal = 0, this.redemptionsPage = 1, this.redemptionsPageSize = 20, this.errorMessage, this.actionErrorMessage, this.redemptionsErrorMessage, this.successMessage}): _codes = codes,_redemptions = redemptions;
  

@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
@override@JsonKey() final  ProcessStatus redemptionsStatus;
 final  List<PromoCode> _codes;
@override@JsonKey() List<PromoCode> get codes {
  if (_codes is EqualUnmodifiableListView) return _codes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_codes);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override final  PromoCode? selectedPromo;
 final  List<PromoRedemption> _redemptions;
@override@JsonKey() List<PromoRedemption> get redemptions {
  if (_redemptions is EqualUnmodifiableListView) return _redemptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_redemptions);
}

@override@JsonKey() final  int redemptionsTotal;
@override@JsonKey() final  int redemptionsPage;
@override@JsonKey() final  int redemptionsPageSize;
@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? redemptionsErrorMessage;
@override final  String? successMessage;

/// Create a copy of PromosState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PromosStateCopyWith<_PromosState> get copyWith => __$PromosStateCopyWithImpl<_PromosState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PromosState&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.redemptionsStatus, redemptionsStatus) || other.redemptionsStatus == redemptionsStatus)&&const DeepCollectionEquality().equals(other._codes, _codes)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedPromo, selectedPromo) || other.selectedPromo == selectedPromo)&&const DeepCollectionEquality().equals(other._redemptions, _redemptions)&&(identical(other.redemptionsTotal, redemptionsTotal) || other.redemptionsTotal == redemptionsTotal)&&(identical(other.redemptionsPage, redemptionsPage) || other.redemptionsPage == redemptionsPage)&&(identical(other.redemptionsPageSize, redemptionsPageSize) || other.redemptionsPageSize == redemptionsPageSize)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.redemptionsErrorMessage, redemptionsErrorMessage) || other.redemptionsErrorMessage == redemptionsErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,actionStatus,redemptionsStatus,const DeepCollectionEquality().hash(_codes),total,page,pageSize,selectedPromo,const DeepCollectionEquality().hash(_redemptions),redemptionsTotal,redemptionsPage,redemptionsPageSize,errorMessage,actionErrorMessage,redemptionsErrorMessage,successMessage);

@override
String toString() {
  return 'PromosState(status: $status, actionStatus: $actionStatus, redemptionsStatus: $redemptionsStatus, codes: $codes, total: $total, page: $page, pageSize: $pageSize, selectedPromo: $selectedPromo, redemptions: $redemptions, redemptionsTotal: $redemptionsTotal, redemptionsPage: $redemptionsPage, redemptionsPageSize: $redemptionsPageSize, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, redemptionsErrorMessage: $redemptionsErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$PromosStateCopyWith<$Res> implements $PromosStateCopyWith<$Res> {
  factory _$PromosStateCopyWith(_PromosState value, $Res Function(_PromosState) _then) = __$PromosStateCopyWithImpl;
@override @useResult
$Res call({
 ProcessStatus status, ProcessStatus actionStatus, ProcessStatus redemptionsStatus, List<PromoCode> codes, int total, int page, int pageSize, PromoCode? selectedPromo, List<PromoRedemption> redemptions, int redemptionsTotal, int redemptionsPage, int redemptionsPageSize, String? errorMessage, String? actionErrorMessage, String? redemptionsErrorMessage, String? successMessage
});


@override $PromoCodeCopyWith<$Res>? get selectedPromo;

}
/// @nodoc
class __$PromosStateCopyWithImpl<$Res>
    implements _$PromosStateCopyWith<$Res> {
  __$PromosStateCopyWithImpl(this._self, this._then);

  final _PromosState _self;
  final $Res Function(_PromosState) _then;

/// Create a copy of PromosState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? actionStatus = null,Object? redemptionsStatus = null,Object? codes = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedPromo = freezed,Object? redemptions = null,Object? redemptionsTotal = null,Object? redemptionsPage = null,Object? redemptionsPageSize = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? redemptionsErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_PromosState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,redemptionsStatus: null == redemptionsStatus ? _self.redemptionsStatus : redemptionsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,codes: null == codes ? _self._codes : codes // ignore: cast_nullable_to_non_nullable
as List<PromoCode>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedPromo: freezed == selectedPromo ? _self.selectedPromo : selectedPromo // ignore: cast_nullable_to_non_nullable
as PromoCode?,redemptions: null == redemptions ? _self._redemptions : redemptions // ignore: cast_nullable_to_non_nullable
as List<PromoRedemption>,redemptionsTotal: null == redemptionsTotal ? _self.redemptionsTotal : redemptionsTotal // ignore: cast_nullable_to_non_nullable
as int,redemptionsPage: null == redemptionsPage ? _self.redemptionsPage : redemptionsPage // ignore: cast_nullable_to_non_nullable
as int,redemptionsPageSize: null == redemptionsPageSize ? _self.redemptionsPageSize : redemptionsPageSize // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,redemptionsErrorMessage: freezed == redemptionsErrorMessage ? _self.redemptionsErrorMessage : redemptionsErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PromosState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PromoCodeCopyWith<$Res>? get selectedPromo {
    if (_self.selectedPromo == null) {
    return null;
  }

  return $PromoCodeCopyWith<$Res>(_self.selectedPromo!, (value) {
    return _then(_self.copyWith(selectedPromo: value));
  });
}
}

// dart format on
