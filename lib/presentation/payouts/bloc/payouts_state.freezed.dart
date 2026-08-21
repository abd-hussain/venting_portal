// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payouts_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PayoutsState {

 int get tabIndex; ProcessStatus get status; ProcessStatus get actionStatus; ProcessStatus get detailStatus; ProcessStatus get walletStatus; PayoutStatus get statusFilter; List<Payout> get payouts; int get total; int get page; int get pageSize; Payout? get selectedPayout; String get listenerIdInput; ListenerWallet? get wallet; Map<String, Map<String, num>> get earningsTiers; String? get errorMessage; String? get actionErrorMessage; String? get detailErrorMessage; String? get walletErrorMessage; String? get successMessage;
/// Create a copy of PayoutsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayoutsStateCopyWith<PayoutsState> get copyWith => _$PayoutsStateCopyWithImpl<PayoutsState>(this as PayoutsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayoutsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.detailStatus, detailStatus) || other.detailStatus == detailStatus)&&(identical(other.walletStatus, walletStatus) || other.walletStatus == walletStatus)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&const DeepCollectionEquality().equals(other.payouts, payouts)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedPayout, selectedPayout) || other.selectedPayout == selectedPayout)&&(identical(other.listenerIdInput, listenerIdInput) || other.listenerIdInput == listenerIdInput)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&const DeepCollectionEquality().equals(other.earningsTiers, earningsTiers)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.detailErrorMessage, detailErrorMessage) || other.detailErrorMessage == detailErrorMessage)&&(identical(other.walletErrorMessage, walletErrorMessage) || other.walletErrorMessage == walletErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,tabIndex,status,actionStatus,detailStatus,walletStatus,statusFilter,const DeepCollectionEquality().hash(payouts),total,page,pageSize,selectedPayout,listenerIdInput,wallet,const DeepCollectionEquality().hash(earningsTiers),errorMessage,actionErrorMessage,detailErrorMessage,walletErrorMessage,successMessage]);

@override
String toString() {
  return 'PayoutsState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, detailStatus: $detailStatus, walletStatus: $walletStatus, statusFilter: $statusFilter, payouts: $payouts, total: $total, page: $page, pageSize: $pageSize, selectedPayout: $selectedPayout, listenerIdInput: $listenerIdInput, wallet: $wallet, earningsTiers: $earningsTiers, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, detailErrorMessage: $detailErrorMessage, walletErrorMessage: $walletErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $PayoutsStateCopyWith<$Res>  {
  factory $PayoutsStateCopyWith(PayoutsState value, $Res Function(PayoutsState) _then) = _$PayoutsStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, ProcessStatus detailStatus, ProcessStatus walletStatus, PayoutStatus statusFilter, List<Payout> payouts, int total, int page, int pageSize, Payout? selectedPayout, String listenerIdInput, ListenerWallet? wallet, Map<String, Map<String, num>> earningsTiers, String? errorMessage, String? actionErrorMessage, String? detailErrorMessage, String? walletErrorMessage, String? successMessage
});


$PayoutCopyWith<$Res>? get selectedPayout;

}
/// @nodoc
class _$PayoutsStateCopyWithImpl<$Res>
    implements $PayoutsStateCopyWith<$Res> {
  _$PayoutsStateCopyWithImpl(this._self, this._then);

  final PayoutsState _self;
  final $Res Function(PayoutsState) _then;

/// Create a copy of PayoutsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? detailStatus = null,Object? walletStatus = null,Object? statusFilter = null,Object? payouts = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedPayout = freezed,Object? listenerIdInput = null,Object? wallet = freezed,Object? earningsTiers = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? detailErrorMessage = freezed,Object? walletErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,detailStatus: null == detailStatus ? _self.detailStatus : detailStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,walletStatus: null == walletStatus ? _self.walletStatus : walletStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,statusFilter: null == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as PayoutStatus,payouts: null == payouts ? _self.payouts : payouts // ignore: cast_nullable_to_non_nullable
as List<Payout>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedPayout: freezed == selectedPayout ? _self.selectedPayout : selectedPayout // ignore: cast_nullable_to_non_nullable
as Payout?,listenerIdInput: null == listenerIdInput ? _self.listenerIdInput : listenerIdInput // ignore: cast_nullable_to_non_nullable
as String,wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as ListenerWallet?,earningsTiers: null == earningsTiers ? _self.earningsTiers : earningsTiers // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, num>>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,detailErrorMessage: freezed == detailErrorMessage ? _self.detailErrorMessage : detailErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,walletErrorMessage: freezed == walletErrorMessage ? _self.walletErrorMessage : walletErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PayoutsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoutCopyWith<$Res>? get selectedPayout {
    if (_self.selectedPayout == null) {
    return null;
  }

  return $PayoutCopyWith<$Res>(_self.selectedPayout!, (value) {
    return _then(_self.copyWith(selectedPayout: value));
  });
}
}


/// Adds pattern-matching-related methods to [PayoutsState].
extension PayoutsStatePatterns on PayoutsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayoutsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayoutsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayoutsState value)  $default,){
final _that = this;
switch (_that) {
case _PayoutsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayoutsState value)?  $default,){
final _that = this;
switch (_that) {
case _PayoutsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus detailStatus,  ProcessStatus walletStatus,  PayoutStatus statusFilter,  List<Payout> payouts,  int total,  int page,  int pageSize,  Payout? selectedPayout,  String listenerIdInput,  ListenerWallet? wallet,  Map<String, Map<String, num>> earningsTiers,  String? errorMessage,  String? actionErrorMessage,  String? detailErrorMessage,  String? walletErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayoutsState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.detailStatus,_that.walletStatus,_that.statusFilter,_that.payouts,_that.total,_that.page,_that.pageSize,_that.selectedPayout,_that.listenerIdInput,_that.wallet,_that.earningsTiers,_that.errorMessage,_that.actionErrorMessage,_that.detailErrorMessage,_that.walletErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus detailStatus,  ProcessStatus walletStatus,  PayoutStatus statusFilter,  List<Payout> payouts,  int total,  int page,  int pageSize,  Payout? selectedPayout,  String listenerIdInput,  ListenerWallet? wallet,  Map<String, Map<String, num>> earningsTiers,  String? errorMessage,  String? actionErrorMessage,  String? detailErrorMessage,  String? walletErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _PayoutsState():
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.detailStatus,_that.walletStatus,_that.statusFilter,_that.payouts,_that.total,_that.page,_that.pageSize,_that.selectedPayout,_that.listenerIdInput,_that.wallet,_that.earningsTiers,_that.errorMessage,_that.actionErrorMessage,_that.detailErrorMessage,_that.walletErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  ProcessStatus detailStatus,  ProcessStatus walletStatus,  PayoutStatus statusFilter,  List<Payout> payouts,  int total,  int page,  int pageSize,  Payout? selectedPayout,  String listenerIdInput,  ListenerWallet? wallet,  Map<String, Map<String, num>> earningsTiers,  String? errorMessage,  String? actionErrorMessage,  String? detailErrorMessage,  String? walletErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _PayoutsState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.detailStatus,_that.walletStatus,_that.statusFilter,_that.payouts,_that.total,_that.page,_that.pageSize,_that.selectedPayout,_that.listenerIdInput,_that.wallet,_that.earningsTiers,_that.errorMessage,_that.actionErrorMessage,_that.detailErrorMessage,_that.walletErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _PayoutsState implements PayoutsState {
  const _PayoutsState({this.tabIndex = 0, this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, this.detailStatus = ProcessStatus.idle, this.walletStatus = ProcessStatus.idle, this.statusFilter = PayoutStatus.pending, final  List<Payout> payouts = const <Payout>[], this.total = 0, this.page = 1, this.pageSize = 20, this.selectedPayout, this.listenerIdInput = '', this.wallet, final  Map<String, Map<String, num>> earningsTiers = const <String, Map<String, num>>{}, this.errorMessage, this.actionErrorMessage, this.detailErrorMessage, this.walletErrorMessage, this.successMessage}): _payouts = payouts,_earningsTiers = earningsTiers;
  

@override@JsonKey() final  int tabIndex;
@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
@override@JsonKey() final  ProcessStatus detailStatus;
@override@JsonKey() final  ProcessStatus walletStatus;
@override@JsonKey() final  PayoutStatus statusFilter;
 final  List<Payout> _payouts;
@override@JsonKey() List<Payout> get payouts {
  if (_payouts is EqualUnmodifiableListView) return _payouts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payouts);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override final  Payout? selectedPayout;
@override@JsonKey() final  String listenerIdInput;
@override final  ListenerWallet? wallet;
 final  Map<String, Map<String, num>> _earningsTiers;
@override@JsonKey() Map<String, Map<String, num>> get earningsTiers {
  if (_earningsTiers is EqualUnmodifiableMapView) return _earningsTiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_earningsTiers);
}

@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? detailErrorMessage;
@override final  String? walletErrorMessage;
@override final  String? successMessage;

/// Create a copy of PayoutsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayoutsStateCopyWith<_PayoutsState> get copyWith => __$PayoutsStateCopyWithImpl<_PayoutsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayoutsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.detailStatus, detailStatus) || other.detailStatus == detailStatus)&&(identical(other.walletStatus, walletStatus) || other.walletStatus == walletStatus)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&const DeepCollectionEquality().equals(other._payouts, _payouts)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedPayout, selectedPayout) || other.selectedPayout == selectedPayout)&&(identical(other.listenerIdInput, listenerIdInput) || other.listenerIdInput == listenerIdInput)&&(identical(other.wallet, wallet) || other.wallet == wallet)&&const DeepCollectionEquality().equals(other._earningsTiers, _earningsTiers)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.detailErrorMessage, detailErrorMessage) || other.detailErrorMessage == detailErrorMessage)&&(identical(other.walletErrorMessage, walletErrorMessage) || other.walletErrorMessage == walletErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,tabIndex,status,actionStatus,detailStatus,walletStatus,statusFilter,const DeepCollectionEquality().hash(_payouts),total,page,pageSize,selectedPayout,listenerIdInput,wallet,const DeepCollectionEquality().hash(_earningsTiers),errorMessage,actionErrorMessage,detailErrorMessage,walletErrorMessage,successMessage]);

@override
String toString() {
  return 'PayoutsState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, detailStatus: $detailStatus, walletStatus: $walletStatus, statusFilter: $statusFilter, payouts: $payouts, total: $total, page: $page, pageSize: $pageSize, selectedPayout: $selectedPayout, listenerIdInput: $listenerIdInput, wallet: $wallet, earningsTiers: $earningsTiers, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, detailErrorMessage: $detailErrorMessage, walletErrorMessage: $walletErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$PayoutsStateCopyWith<$Res> implements $PayoutsStateCopyWith<$Res> {
  factory _$PayoutsStateCopyWith(_PayoutsState value, $Res Function(_PayoutsState) _then) = __$PayoutsStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, ProcessStatus detailStatus, ProcessStatus walletStatus, PayoutStatus statusFilter, List<Payout> payouts, int total, int page, int pageSize, Payout? selectedPayout, String listenerIdInput, ListenerWallet? wallet, Map<String, Map<String, num>> earningsTiers, String? errorMessage, String? actionErrorMessage, String? detailErrorMessage, String? walletErrorMessage, String? successMessage
});


@override $PayoutCopyWith<$Res>? get selectedPayout;

}
/// @nodoc
class __$PayoutsStateCopyWithImpl<$Res>
    implements _$PayoutsStateCopyWith<$Res> {
  __$PayoutsStateCopyWithImpl(this._self, this._then);

  final _PayoutsState _self;
  final $Res Function(_PayoutsState) _then;

/// Create a copy of PayoutsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? detailStatus = null,Object? walletStatus = null,Object? statusFilter = null,Object? payouts = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedPayout = freezed,Object? listenerIdInput = null,Object? wallet = freezed,Object? earningsTiers = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? detailErrorMessage = freezed,Object? walletErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_PayoutsState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,detailStatus: null == detailStatus ? _self.detailStatus : detailStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,walletStatus: null == walletStatus ? _self.walletStatus : walletStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,statusFilter: null == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as PayoutStatus,payouts: null == payouts ? _self._payouts : payouts // ignore: cast_nullable_to_non_nullable
as List<Payout>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedPayout: freezed == selectedPayout ? _self.selectedPayout : selectedPayout // ignore: cast_nullable_to_non_nullable
as Payout?,listenerIdInput: null == listenerIdInput ? _self.listenerIdInput : listenerIdInput // ignore: cast_nullable_to_non_nullable
as String,wallet: freezed == wallet ? _self.wallet : wallet // ignore: cast_nullable_to_non_nullable
as ListenerWallet?,earningsTiers: null == earningsTiers ? _self._earningsTiers : earningsTiers // ignore: cast_nullable_to_non_nullable
as Map<String, Map<String, num>>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,detailErrorMessage: freezed == detailErrorMessage ? _self.detailErrorMessage : detailErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,walletErrorMessage: freezed == walletErrorMessage ? _self.walletErrorMessage : walletErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PayoutsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoutCopyWith<$Res>? get selectedPayout {
    if (_self.selectedPayout == null) {
    return null;
  }

  return $PayoutCopyWith<$Res>(_self.selectedPayout!, (value) {
    return _then(_self.copyWith(selectedPayout: value));
  });
}
}

// dart format on
