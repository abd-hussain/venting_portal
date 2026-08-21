// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rewards_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RewardsState {

 int get tabIndex; ProcessStatus get status; ProcessStatus get actionStatus; List<RewardOffer> get offers; int get offersTotal; int get offersPage; int get offersPageSize; List<RewardTrade> get trades; int get tradesTotal; int get tradesPage; int get tradesPageSize; String? get errorMessage; String? get actionErrorMessage; String? get successMessage;
/// Create a copy of RewardsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardsStateCopyWith<RewardsState> get copyWith => _$RewardsStateCopyWithImpl<RewardsState>(this as RewardsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other.offers, offers)&&(identical(other.offersTotal, offersTotal) || other.offersTotal == offersTotal)&&(identical(other.offersPage, offersPage) || other.offersPage == offersPage)&&(identical(other.offersPageSize, offersPageSize) || other.offersPageSize == offersPageSize)&&const DeepCollectionEquality().equals(other.trades, trades)&&(identical(other.tradesTotal, tradesTotal) || other.tradesTotal == tradesTotal)&&(identical(other.tradesPage, tradesPage) || other.tradesPage == tradesPage)&&(identical(other.tradesPageSize, tradesPageSize) || other.tradesPageSize == tradesPageSize)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,status,actionStatus,const DeepCollectionEquality().hash(offers),offersTotal,offersPage,offersPageSize,const DeepCollectionEquality().hash(trades),tradesTotal,tradesPage,tradesPageSize,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'RewardsState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, offers: $offers, offersTotal: $offersTotal, offersPage: $offersPage, offersPageSize: $offersPageSize, trades: $trades, tradesTotal: $tradesTotal, tradesPage: $tradesPage, tradesPageSize: $tradesPageSize, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $RewardsStateCopyWith<$Res>  {
  factory $RewardsStateCopyWith(RewardsState value, $Res Function(RewardsState) _then) = _$RewardsStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, List<RewardOffer> offers, int offersTotal, int offersPage, int offersPageSize, List<RewardTrade> trades, int tradesTotal, int tradesPage, int tradesPageSize, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class _$RewardsStateCopyWithImpl<$Res>
    implements $RewardsStateCopyWith<$Res> {
  _$RewardsStateCopyWithImpl(this._self, this._then);

  final RewardsState _self;
  final $Res Function(RewardsState) _then;

/// Create a copy of RewardsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? offers = null,Object? offersTotal = null,Object? offersPage = null,Object? offersPageSize = null,Object? trades = null,Object? tradesTotal = null,Object? tradesPage = null,Object? tradesPageSize = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,offers: null == offers ? _self.offers : offers // ignore: cast_nullable_to_non_nullable
as List<RewardOffer>,offersTotal: null == offersTotal ? _self.offersTotal : offersTotal // ignore: cast_nullable_to_non_nullable
as int,offersPage: null == offersPage ? _self.offersPage : offersPage // ignore: cast_nullable_to_non_nullable
as int,offersPageSize: null == offersPageSize ? _self.offersPageSize : offersPageSize // ignore: cast_nullable_to_non_nullable
as int,trades: null == trades ? _self.trades : trades // ignore: cast_nullable_to_non_nullable
as List<RewardTrade>,tradesTotal: null == tradesTotal ? _self.tradesTotal : tradesTotal // ignore: cast_nullable_to_non_nullable
as int,tradesPage: null == tradesPage ? _self.tradesPage : tradesPage // ignore: cast_nullable_to_non_nullable
as int,tradesPageSize: null == tradesPageSize ? _self.tradesPageSize : tradesPageSize // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RewardsState].
extension RewardsStatePatterns on RewardsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RewardsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RewardsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RewardsState value)  $default,){
final _that = this;
switch (_that) {
case _RewardsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RewardsState value)?  $default,){
final _that = this;
switch (_that) {
case _RewardsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<RewardOffer> offers,  int offersTotal,  int offersPage,  int offersPageSize,  List<RewardTrade> trades,  int tradesTotal,  int tradesPage,  int tradesPageSize,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardsState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.offers,_that.offersTotal,_that.offersPage,_that.offersPageSize,_that.trades,_that.tradesTotal,_that.tradesPage,_that.tradesPageSize,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<RewardOffer> offers,  int offersTotal,  int offersPage,  int offersPageSize,  List<RewardTrade> trades,  int tradesTotal,  int tradesPage,  int tradesPageSize,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _RewardsState():
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.offers,_that.offersTotal,_that.offersPage,_that.offersPageSize,_that.trades,_that.tradesTotal,_that.tradesPage,_that.tradesPageSize,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<RewardOffer> offers,  int offersTotal,  int offersPage,  int offersPageSize,  List<RewardTrade> trades,  int tradesTotal,  int tradesPage,  int tradesPageSize,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _RewardsState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.offers,_that.offersTotal,_that.offersPage,_that.offersPageSize,_that.trades,_that.tradesTotal,_that.tradesPage,_that.tradesPageSize,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _RewardsState implements RewardsState {
  const _RewardsState({this.tabIndex = 0, this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, final  List<RewardOffer> offers = const <RewardOffer>[], this.offersTotal = 0, this.offersPage = 1, this.offersPageSize = 20, final  List<RewardTrade> trades = const <RewardTrade>[], this.tradesTotal = 0, this.tradesPage = 1, this.tradesPageSize = 20, this.errorMessage, this.actionErrorMessage, this.successMessage}): _offers = offers,_trades = trades;
  

@override@JsonKey() final  int tabIndex;
@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
 final  List<RewardOffer> _offers;
@override@JsonKey() List<RewardOffer> get offers {
  if (_offers is EqualUnmodifiableListView) return _offers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_offers);
}

@override@JsonKey() final  int offersTotal;
@override@JsonKey() final  int offersPage;
@override@JsonKey() final  int offersPageSize;
 final  List<RewardTrade> _trades;
@override@JsonKey() List<RewardTrade> get trades {
  if (_trades is EqualUnmodifiableListView) return _trades;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trades);
}

@override@JsonKey() final  int tradesTotal;
@override@JsonKey() final  int tradesPage;
@override@JsonKey() final  int tradesPageSize;
@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? successMessage;

/// Create a copy of RewardsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RewardsStateCopyWith<_RewardsState> get copyWith => __$RewardsStateCopyWithImpl<_RewardsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other._offers, _offers)&&(identical(other.offersTotal, offersTotal) || other.offersTotal == offersTotal)&&(identical(other.offersPage, offersPage) || other.offersPage == offersPage)&&(identical(other.offersPageSize, offersPageSize) || other.offersPageSize == offersPageSize)&&const DeepCollectionEquality().equals(other._trades, _trades)&&(identical(other.tradesTotal, tradesTotal) || other.tradesTotal == tradesTotal)&&(identical(other.tradesPage, tradesPage) || other.tradesPage == tradesPage)&&(identical(other.tradesPageSize, tradesPageSize) || other.tradesPageSize == tradesPageSize)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,status,actionStatus,const DeepCollectionEquality().hash(_offers),offersTotal,offersPage,offersPageSize,const DeepCollectionEquality().hash(_trades),tradesTotal,tradesPage,tradesPageSize,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'RewardsState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, offers: $offers, offersTotal: $offersTotal, offersPage: $offersPage, offersPageSize: $offersPageSize, trades: $trades, tradesTotal: $tradesTotal, tradesPage: $tradesPage, tradesPageSize: $tradesPageSize, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$RewardsStateCopyWith<$Res> implements $RewardsStateCopyWith<$Res> {
  factory _$RewardsStateCopyWith(_RewardsState value, $Res Function(_RewardsState) _then) = __$RewardsStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, List<RewardOffer> offers, int offersTotal, int offersPage, int offersPageSize, List<RewardTrade> trades, int tradesTotal, int tradesPage, int tradesPageSize, String? errorMessage, String? actionErrorMessage, String? successMessage
});




}
/// @nodoc
class __$RewardsStateCopyWithImpl<$Res>
    implements _$RewardsStateCopyWith<$Res> {
  __$RewardsStateCopyWithImpl(this._self, this._then);

  final _RewardsState _self;
  final $Res Function(_RewardsState) _then;

/// Create a copy of RewardsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? offers = null,Object? offersTotal = null,Object? offersPage = null,Object? offersPageSize = null,Object? trades = null,Object? tradesTotal = null,Object? tradesPage = null,Object? tradesPageSize = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_RewardsState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,offers: null == offers ? _self._offers : offers // ignore: cast_nullable_to_non_nullable
as List<RewardOffer>,offersTotal: null == offersTotal ? _self.offersTotal : offersTotal // ignore: cast_nullable_to_non_nullable
as int,offersPage: null == offersPage ? _self.offersPage : offersPage // ignore: cast_nullable_to_non_nullable
as int,offersPageSize: null == offersPageSize ? _self.offersPageSize : offersPageSize // ignore: cast_nullable_to_non_nullable
as int,trades: null == trades ? _self._trades : trades // ignore: cast_nullable_to_non_nullable
as List<RewardTrade>,tradesTotal: null == tradesTotal ? _self.tradesTotal : tradesTotal // ignore: cast_nullable_to_non_nullable
as int,tradesPage: null == tradesPage ? _self.tradesPage : tradesPage // ignore: cast_nullable_to_non_nullable
as int,tradesPageSize: null == tradesPageSize ? _self.tradesPageSize : tradesPageSize // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
