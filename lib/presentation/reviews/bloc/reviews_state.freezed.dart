// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reviews_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewsState {

 ProcessStatus get status; ProcessStatus get detailStatus; ProcessStatus get identityStatus; ProcessStatus get actionStatus; List<ListenerQueueItem> get queue; int get total; int get page; int get pageSize; ListenerReviewDetail? get selectedListener; IdentityVerification? get identity; String? get identityErrorMessage; String? get errorMessage; String? get detailErrorMessage; String? get actionErrorMessage; String? get successMessage;
/// Create a copy of ReviewsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewsStateCopyWith<ReviewsState> get copyWith => _$ReviewsStateCopyWithImpl<ReviewsState>(this as ReviewsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewsState&&(identical(other.status, status) || other.status == status)&&(identical(other.detailStatus, detailStatus) || other.detailStatus == detailStatus)&&(identical(other.identityStatus, identityStatus) || other.identityStatus == identityStatus)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other.queue, queue)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedListener, selectedListener) || other.selectedListener == selectedListener)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.identityErrorMessage, identityErrorMessage) || other.identityErrorMessage == identityErrorMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.detailErrorMessage, detailErrorMessage) || other.detailErrorMessage == detailErrorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,detailStatus,identityStatus,actionStatus,const DeepCollectionEquality().hash(queue),total,page,pageSize,selectedListener,identity,identityErrorMessage,errorMessage,detailErrorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'ReviewsState(status: $status, detailStatus: $detailStatus, identityStatus: $identityStatus, actionStatus: $actionStatus, queue: $queue, total: $total, page: $page, pageSize: $pageSize, selectedListener: $selectedListener, identity: $identity, identityErrorMessage: $identityErrorMessage, errorMessage: $errorMessage, detailErrorMessage: $detailErrorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $ReviewsStateCopyWith<$Res>  {
  factory $ReviewsStateCopyWith(ReviewsState value, $Res Function(ReviewsState) _then) = _$ReviewsStateCopyWithImpl;
@useResult
$Res call({
 ProcessStatus status, ProcessStatus detailStatus, ProcessStatus identityStatus, ProcessStatus actionStatus, List<ListenerQueueItem> queue, int total, int page, int pageSize, ListenerReviewDetail? selectedListener, IdentityVerification? identity, String? identityErrorMessage, String? errorMessage, String? detailErrorMessage, String? actionErrorMessage, String? successMessage
});


$ListenerReviewDetailCopyWith<$Res>? get selectedListener;$IdentityVerificationCopyWith<$Res>? get identity;

}
/// @nodoc
class _$ReviewsStateCopyWithImpl<$Res>
    implements $ReviewsStateCopyWith<$Res> {
  _$ReviewsStateCopyWithImpl(this._self, this._then);

  final ReviewsState _self;
  final $Res Function(ReviewsState) _then;

/// Create a copy of ReviewsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? detailStatus = null,Object? identityStatus = null,Object? actionStatus = null,Object? queue = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedListener = freezed,Object? identity = freezed,Object? identityErrorMessage = freezed,Object? errorMessage = freezed,Object? detailErrorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,detailStatus: null == detailStatus ? _self.detailStatus : detailStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,identityStatus: null == identityStatus ? _self.identityStatus : identityStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,queue: null == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as List<ListenerQueueItem>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedListener: freezed == selectedListener ? _self.selectedListener : selectedListener // ignore: cast_nullable_to_non_nullable
as ListenerReviewDetail?,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as IdentityVerification?,identityErrorMessage: freezed == identityErrorMessage ? _self.identityErrorMessage : identityErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,detailErrorMessage: freezed == detailErrorMessage ? _self.detailErrorMessage : detailErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ReviewsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerReviewDetailCopyWith<$Res>? get selectedListener {
    if (_self.selectedListener == null) {
    return null;
  }

  return $ListenerReviewDetailCopyWith<$Res>(_self.selectedListener!, (value) {
    return _then(_self.copyWith(selectedListener: value));
  });
}/// Create a copy of ReviewsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdentityVerificationCopyWith<$Res>? get identity {
    if (_self.identity == null) {
    return null;
  }

  return $IdentityVerificationCopyWith<$Res>(_self.identity!, (value) {
    return _then(_self.copyWith(identity: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReviewsState].
extension ReviewsStatePatterns on ReviewsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewsState value)  $default,){
final _that = this;
switch (_that) {
case _ReviewsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewsState value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProcessStatus status,  ProcessStatus detailStatus,  ProcessStatus identityStatus,  ProcessStatus actionStatus,  List<ListenerQueueItem> queue,  int total,  int page,  int pageSize,  ListenerReviewDetail? selectedListener,  IdentityVerification? identity,  String? identityErrorMessage,  String? errorMessage,  String? detailErrorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewsState() when $default != null:
return $default(_that.status,_that.detailStatus,_that.identityStatus,_that.actionStatus,_that.queue,_that.total,_that.page,_that.pageSize,_that.selectedListener,_that.identity,_that.identityErrorMessage,_that.errorMessage,_that.detailErrorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProcessStatus status,  ProcessStatus detailStatus,  ProcessStatus identityStatus,  ProcessStatus actionStatus,  List<ListenerQueueItem> queue,  int total,  int page,  int pageSize,  ListenerReviewDetail? selectedListener,  IdentityVerification? identity,  String? identityErrorMessage,  String? errorMessage,  String? detailErrorMessage,  String? actionErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _ReviewsState():
return $default(_that.status,_that.detailStatus,_that.identityStatus,_that.actionStatus,_that.queue,_that.total,_that.page,_that.pageSize,_that.selectedListener,_that.identity,_that.identityErrorMessage,_that.errorMessage,_that.detailErrorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProcessStatus status,  ProcessStatus detailStatus,  ProcessStatus identityStatus,  ProcessStatus actionStatus,  List<ListenerQueueItem> queue,  int total,  int page,  int pageSize,  ListenerReviewDetail? selectedListener,  IdentityVerification? identity,  String? identityErrorMessage,  String? errorMessage,  String? detailErrorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _ReviewsState() when $default != null:
return $default(_that.status,_that.detailStatus,_that.identityStatus,_that.actionStatus,_that.queue,_that.total,_that.page,_that.pageSize,_that.selectedListener,_that.identity,_that.identityErrorMessage,_that.errorMessage,_that.detailErrorMessage,_that.actionErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewsState implements ReviewsState {
  const _ReviewsState({this.status = ProcessStatus.idle, this.detailStatus = ProcessStatus.idle, this.identityStatus = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, final  List<ListenerQueueItem> queue = const <ListenerQueueItem>[], this.total = 0, this.page = 1, this.pageSize = 20, this.selectedListener, this.identity, this.identityErrorMessage, this.errorMessage, this.detailErrorMessage, this.actionErrorMessage, this.successMessage}): _queue = queue;
  

@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus detailStatus;
@override@JsonKey() final  ProcessStatus identityStatus;
@override@JsonKey() final  ProcessStatus actionStatus;
 final  List<ListenerQueueItem> _queue;
@override@JsonKey() List<ListenerQueueItem> get queue {
  if (_queue is EqualUnmodifiableListView) return _queue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queue);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override final  ListenerReviewDetail? selectedListener;
@override final  IdentityVerification? identity;
@override final  String? identityErrorMessage;
@override final  String? errorMessage;
@override final  String? detailErrorMessage;
@override final  String? actionErrorMessage;
@override final  String? successMessage;

/// Create a copy of ReviewsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewsStateCopyWith<_ReviewsState> get copyWith => __$ReviewsStateCopyWithImpl<_ReviewsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewsState&&(identical(other.status, status) || other.status == status)&&(identical(other.detailStatus, detailStatus) || other.detailStatus == detailStatus)&&(identical(other.identityStatus, identityStatus) || other.identityStatus == identityStatus)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other._queue, _queue)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedListener, selectedListener) || other.selectedListener == selectedListener)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.identityErrorMessage, identityErrorMessage) || other.identityErrorMessage == identityErrorMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.detailErrorMessage, detailErrorMessage) || other.detailErrorMessage == detailErrorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,detailStatus,identityStatus,actionStatus,const DeepCollectionEquality().hash(_queue),total,page,pageSize,selectedListener,identity,identityErrorMessage,errorMessage,detailErrorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'ReviewsState(status: $status, detailStatus: $detailStatus, identityStatus: $identityStatus, actionStatus: $actionStatus, queue: $queue, total: $total, page: $page, pageSize: $pageSize, selectedListener: $selectedListener, identity: $identity, identityErrorMessage: $identityErrorMessage, errorMessage: $errorMessage, detailErrorMessage: $detailErrorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$ReviewsStateCopyWith<$Res> implements $ReviewsStateCopyWith<$Res> {
  factory _$ReviewsStateCopyWith(_ReviewsState value, $Res Function(_ReviewsState) _then) = __$ReviewsStateCopyWithImpl;
@override @useResult
$Res call({
 ProcessStatus status, ProcessStatus detailStatus, ProcessStatus identityStatus, ProcessStatus actionStatus, List<ListenerQueueItem> queue, int total, int page, int pageSize, ListenerReviewDetail? selectedListener, IdentityVerification? identity, String? identityErrorMessage, String? errorMessage, String? detailErrorMessage, String? actionErrorMessage, String? successMessage
});


@override $ListenerReviewDetailCopyWith<$Res>? get selectedListener;@override $IdentityVerificationCopyWith<$Res>? get identity;

}
/// @nodoc
class __$ReviewsStateCopyWithImpl<$Res>
    implements _$ReviewsStateCopyWith<$Res> {
  __$ReviewsStateCopyWithImpl(this._self, this._then);

  final _ReviewsState _self;
  final $Res Function(_ReviewsState) _then;

/// Create a copy of ReviewsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? detailStatus = null,Object? identityStatus = null,Object? actionStatus = null,Object? queue = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedListener = freezed,Object? identity = freezed,Object? identityErrorMessage = freezed,Object? errorMessage = freezed,Object? detailErrorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_ReviewsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,detailStatus: null == detailStatus ? _self.detailStatus : detailStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,identityStatus: null == identityStatus ? _self.identityStatus : identityStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,queue: null == queue ? _self._queue : queue // ignore: cast_nullable_to_non_nullable
as List<ListenerQueueItem>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedListener: freezed == selectedListener ? _self.selectedListener : selectedListener // ignore: cast_nullable_to_non_nullable
as ListenerReviewDetail?,identity: freezed == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as IdentityVerification?,identityErrorMessage: freezed == identityErrorMessage ? _self.identityErrorMessage : identityErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,detailErrorMessage: freezed == detailErrorMessage ? _self.detailErrorMessage : detailErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ReviewsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerReviewDetailCopyWith<$Res>? get selectedListener {
    if (_self.selectedListener == null) {
    return null;
  }

  return $ListenerReviewDetailCopyWith<$Res>(_self.selectedListener!, (value) {
    return _then(_self.copyWith(selectedListener: value));
  });
}/// Create a copy of ReviewsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IdentityVerificationCopyWith<$Res>? get identity {
    if (_self.identity == null) {
    return null;
  }

  return $IdentityVerificationCopyWith<$Res>(_self.identity!, (value) {
    return _then(_self.copyWith(identity: value));
  });
}
}

// dart format on
