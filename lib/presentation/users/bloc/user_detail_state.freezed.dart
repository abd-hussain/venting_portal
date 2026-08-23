// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserDetailState {

 String get userId; ProcessStatus get status; ProcessStatus get actionStatus; ProcessStatus get notesStatus; UserDossier? get dossier; VentorDetail? get ventorDetail; ListenerDetail? get listenerDetail; ProcessStatus get listenerRatingsStatus; List<SessionRating> get listenerRatings; List<AdminNote> get notes; String? get errorMessage; String? get actionErrorMessage; String? get notesErrorMessage; String? get successMessage;
/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDetailStateCopyWith<UserDetailState> get copyWith => _$UserDetailStateCopyWithImpl<UserDetailState>(this as UserDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDetailState&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.notesStatus, notesStatus) || other.notesStatus == notesStatus)&&(identical(other.dossier, dossier) || other.dossier == dossier)&&(identical(other.ventorDetail, ventorDetail) || other.ventorDetail == ventorDetail)&&(identical(other.listenerDetail, listenerDetail) || other.listenerDetail == listenerDetail)&&(identical(other.listenerRatingsStatus, listenerRatingsStatus) || other.listenerRatingsStatus == listenerRatingsStatus)&&const DeepCollectionEquality().equals(other.listenerRatings, listenerRatings)&&const DeepCollectionEquality().equals(other.notes, notes)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.notesErrorMessage, notesErrorMessage) || other.notesErrorMessage == notesErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,userId,status,actionStatus,notesStatus,dossier,ventorDetail,listenerDetail,listenerRatingsStatus,const DeepCollectionEquality().hash(listenerRatings),const DeepCollectionEquality().hash(notes),errorMessage,actionErrorMessage,notesErrorMessage,successMessage);

@override
String toString() {
  return 'UserDetailState(userId: $userId, status: $status, actionStatus: $actionStatus, notesStatus: $notesStatus, dossier: $dossier, ventorDetail: $ventorDetail, listenerDetail: $listenerDetail, listenerRatingsStatus: $listenerRatingsStatus, listenerRatings: $listenerRatings, notes: $notes, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, notesErrorMessage: $notesErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $UserDetailStateCopyWith<$Res>  {
  factory $UserDetailStateCopyWith(UserDetailState value, $Res Function(UserDetailState) _then) = _$UserDetailStateCopyWithImpl;
@useResult
$Res call({
 String userId, ProcessStatus status, ProcessStatus actionStatus, ProcessStatus notesStatus, UserDossier? dossier, VentorDetail? ventorDetail, ListenerDetail? listenerDetail, ProcessStatus listenerRatingsStatus, List<SessionRating> listenerRatings, List<AdminNote> notes, String? errorMessage, String? actionErrorMessage, String? notesErrorMessage, String? successMessage
});


$UserDossierCopyWith<$Res>? get dossier;$VentorDetailCopyWith<$Res>? get ventorDetail;$ListenerDetailCopyWith<$Res>? get listenerDetail;

}
/// @nodoc
class _$UserDetailStateCopyWithImpl<$Res>
    implements $UserDetailStateCopyWith<$Res> {
  _$UserDetailStateCopyWithImpl(this._self, this._then);

  final UserDetailState _self;
  final $Res Function(UserDetailState) _then;

/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? status = null,Object? actionStatus = null,Object? notesStatus = null,Object? dossier = freezed,Object? ventorDetail = freezed,Object? listenerDetail = freezed,Object? listenerRatingsStatus = null,Object? listenerRatings = null,Object? notes = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? notesErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,notesStatus: null == notesStatus ? _self.notesStatus : notesStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,dossier: freezed == dossier ? _self.dossier : dossier // ignore: cast_nullable_to_non_nullable
as UserDossier?,ventorDetail: freezed == ventorDetail ? _self.ventorDetail : ventorDetail // ignore: cast_nullable_to_non_nullable
as VentorDetail?,listenerDetail: freezed == listenerDetail ? _self.listenerDetail : listenerDetail // ignore: cast_nullable_to_non_nullable
as ListenerDetail?,listenerRatingsStatus: null == listenerRatingsStatus ? _self.listenerRatingsStatus : listenerRatingsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,listenerRatings: null == listenerRatings ? _self.listenerRatings : listenerRatings // ignore: cast_nullable_to_non_nullable
as List<SessionRating>,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as List<AdminNote>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,notesErrorMessage: freezed == notesErrorMessage ? _self.notesErrorMessage : notesErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDossierCopyWith<$Res>? get dossier {
    if (_self.dossier == null) {
    return null;
  }

  return $UserDossierCopyWith<$Res>(_self.dossier!, (value) {
    return _then(_self.copyWith(dossier: value));
  });
}/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VentorDetailCopyWith<$Res>? get ventorDetail {
    if (_self.ventorDetail == null) {
    return null;
  }

  return $VentorDetailCopyWith<$Res>(_self.ventorDetail!, (value) {
    return _then(_self.copyWith(ventorDetail: value));
  });
}/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerDetailCopyWith<$Res>? get listenerDetail {
    if (_self.listenerDetail == null) {
    return null;
  }

  return $ListenerDetailCopyWith<$Res>(_self.listenerDetail!, (value) {
    return _then(_self.copyWith(listenerDetail: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserDetailState].
extension UserDetailStatePatterns on UserDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserDetailState value)  $default,){
final _that = this;
switch (_that) {
case _UserDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _UserDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus notesStatus,  UserDossier? dossier,  VentorDetail? ventorDetail,  ListenerDetail? listenerDetail,  ProcessStatus listenerRatingsStatus,  List<SessionRating> listenerRatings,  List<AdminNote> notes,  String? errorMessage,  String? actionErrorMessage,  String? notesErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserDetailState() when $default != null:
return $default(_that.userId,_that.status,_that.actionStatus,_that.notesStatus,_that.dossier,_that.ventorDetail,_that.listenerDetail,_that.listenerRatingsStatus,_that.listenerRatings,_that.notes,_that.errorMessage,_that.actionErrorMessage,_that.notesErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus notesStatus,  UserDossier? dossier,  VentorDetail? ventorDetail,  ListenerDetail? listenerDetail,  ProcessStatus listenerRatingsStatus,  List<SessionRating> listenerRatings,  List<AdminNote> notes,  String? errorMessage,  String? actionErrorMessage,  String? notesErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _UserDetailState():
return $default(_that.userId,_that.status,_that.actionStatus,_that.notesStatus,_that.dossier,_that.ventorDetail,_that.listenerDetail,_that.listenerRatingsStatus,_that.listenerRatings,_that.notes,_that.errorMessage,_that.actionErrorMessage,_that.notesErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus notesStatus,  UserDossier? dossier,  VentorDetail? ventorDetail,  ListenerDetail? listenerDetail,  ProcessStatus listenerRatingsStatus,  List<SessionRating> listenerRatings,  List<AdminNote> notes,  String? errorMessage,  String? actionErrorMessage,  String? notesErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _UserDetailState() when $default != null:
return $default(_that.userId,_that.status,_that.actionStatus,_that.notesStatus,_that.dossier,_that.ventorDetail,_that.listenerDetail,_that.listenerRatingsStatus,_that.listenerRatings,_that.notes,_that.errorMessage,_that.actionErrorMessage,_that.notesErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _UserDetailState implements UserDetailState {
  const _UserDetailState({this.userId = '', this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, this.notesStatus = ProcessStatus.idle, this.dossier, this.ventorDetail, this.listenerDetail, this.listenerRatingsStatus = ProcessStatus.idle, final  List<SessionRating> listenerRatings = const <SessionRating>[], final  List<AdminNote> notes = const <AdminNote>[], this.errorMessage, this.actionErrorMessage, this.notesErrorMessage, this.successMessage}): _listenerRatings = listenerRatings,_notes = notes;
  

@override@JsonKey() final  String userId;
@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
@override@JsonKey() final  ProcessStatus notesStatus;
@override final  UserDossier? dossier;
@override final  VentorDetail? ventorDetail;
@override final  ListenerDetail? listenerDetail;
@override@JsonKey() final  ProcessStatus listenerRatingsStatus;
 final  List<SessionRating> _listenerRatings;
@override@JsonKey() List<SessionRating> get listenerRatings {
  if (_listenerRatings is EqualUnmodifiableListView) return _listenerRatings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_listenerRatings);
}

 final  List<AdminNote> _notes;
@override@JsonKey() List<AdminNote> get notes {
  if (_notes is EqualUnmodifiableListView) return _notes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notes);
}

@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? notesErrorMessage;
@override final  String? successMessage;

/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDetailStateCopyWith<_UserDetailState> get copyWith => __$UserDetailStateCopyWithImpl<_UserDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserDetailState&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.notesStatus, notesStatus) || other.notesStatus == notesStatus)&&(identical(other.dossier, dossier) || other.dossier == dossier)&&(identical(other.ventorDetail, ventorDetail) || other.ventorDetail == ventorDetail)&&(identical(other.listenerDetail, listenerDetail) || other.listenerDetail == listenerDetail)&&(identical(other.listenerRatingsStatus, listenerRatingsStatus) || other.listenerRatingsStatus == listenerRatingsStatus)&&const DeepCollectionEquality().equals(other._listenerRatings, _listenerRatings)&&const DeepCollectionEquality().equals(other._notes, _notes)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.notesErrorMessage, notesErrorMessage) || other.notesErrorMessage == notesErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,userId,status,actionStatus,notesStatus,dossier,ventorDetail,listenerDetail,listenerRatingsStatus,const DeepCollectionEquality().hash(_listenerRatings),const DeepCollectionEquality().hash(_notes),errorMessage,actionErrorMessage,notesErrorMessage,successMessage);

@override
String toString() {
  return 'UserDetailState(userId: $userId, status: $status, actionStatus: $actionStatus, notesStatus: $notesStatus, dossier: $dossier, ventorDetail: $ventorDetail, listenerDetail: $listenerDetail, listenerRatingsStatus: $listenerRatingsStatus, listenerRatings: $listenerRatings, notes: $notes, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, notesErrorMessage: $notesErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$UserDetailStateCopyWith<$Res> implements $UserDetailStateCopyWith<$Res> {
  factory _$UserDetailStateCopyWith(_UserDetailState value, $Res Function(_UserDetailState) _then) = __$UserDetailStateCopyWithImpl;
@override @useResult
$Res call({
 String userId, ProcessStatus status, ProcessStatus actionStatus, ProcessStatus notesStatus, UserDossier? dossier, VentorDetail? ventorDetail, ListenerDetail? listenerDetail, ProcessStatus listenerRatingsStatus, List<SessionRating> listenerRatings, List<AdminNote> notes, String? errorMessage, String? actionErrorMessage, String? notesErrorMessage, String? successMessage
});


@override $UserDossierCopyWith<$Res>? get dossier;@override $VentorDetailCopyWith<$Res>? get ventorDetail;@override $ListenerDetailCopyWith<$Res>? get listenerDetail;

}
/// @nodoc
class __$UserDetailStateCopyWithImpl<$Res>
    implements _$UserDetailStateCopyWith<$Res> {
  __$UserDetailStateCopyWithImpl(this._self, this._then);

  final _UserDetailState _self;
  final $Res Function(_UserDetailState) _then;

/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? status = null,Object? actionStatus = null,Object? notesStatus = null,Object? dossier = freezed,Object? ventorDetail = freezed,Object? listenerDetail = freezed,Object? listenerRatingsStatus = null,Object? listenerRatings = null,Object? notes = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? notesErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_UserDetailState(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,notesStatus: null == notesStatus ? _self.notesStatus : notesStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,dossier: freezed == dossier ? _self.dossier : dossier // ignore: cast_nullable_to_non_nullable
as UserDossier?,ventorDetail: freezed == ventorDetail ? _self.ventorDetail : ventorDetail // ignore: cast_nullable_to_non_nullable
as VentorDetail?,listenerDetail: freezed == listenerDetail ? _self.listenerDetail : listenerDetail // ignore: cast_nullable_to_non_nullable
as ListenerDetail?,listenerRatingsStatus: null == listenerRatingsStatus ? _self.listenerRatingsStatus : listenerRatingsStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,listenerRatings: null == listenerRatings ? _self._listenerRatings : listenerRatings // ignore: cast_nullable_to_non_nullable
as List<SessionRating>,notes: null == notes ? _self._notes : notes // ignore: cast_nullable_to_non_nullable
as List<AdminNote>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,notesErrorMessage: freezed == notesErrorMessage ? _self.notesErrorMessage : notesErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserDossierCopyWith<$Res>? get dossier {
    if (_self.dossier == null) {
    return null;
  }

  return $UserDossierCopyWith<$Res>(_self.dossier!, (value) {
    return _then(_self.copyWith(dossier: value));
  });
}/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VentorDetailCopyWith<$Res>? get ventorDetail {
    if (_self.ventorDetail == null) {
    return null;
  }

  return $VentorDetailCopyWith<$Res>(_self.ventorDetail!, (value) {
    return _then(_self.copyWith(ventorDetail: value));
  });
}/// Create a copy of UserDetailState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerDetailCopyWith<$Res>? get listenerDetail {
    if (_self.listenerDetail == null) {
    return null;
  }

  return $ListenerDetailCopyWith<$Res>(_self.listenerDetail!, (value) {
    return _then(_self.copyWith(listenerDetail: value));
  });
}
}

// dart format on
