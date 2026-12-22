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

 int get tabIndex; ProcessStatus get status; ProcessStatus get actionStatus; List<RewardOffer> get offers; int get offersTotal; int get offersPage; int get offersPageSize; List<RewardTrade> get trades; int get tradesTotal; int get tradesPage; int get tradesPageSize; List<PointPackage> get packages; int get packagesTotal; int get packagesPage; int get packagesPageSize; List<PointPurchase> get purchases; int get purchasesTotal; int get purchasesPage; int get purchasesPageSize; String? get purchasesVentorId; DateTime? get purchasesFrom; DateTime? get purchasesTo; String? get errorMessage; String? get actionErrorMessage; String? get successMessage;
/// Create a copy of RewardsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RewardsStateCopyWith<RewardsState> get copyWith => _$RewardsStateCopyWithImpl<RewardsState>(this as RewardsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other.offers, offers)&&(identical(other.offersTotal, offersTotal) || other.offersTotal == offersTotal)&&(identical(other.offersPage, offersPage) || other.offersPage == offersPage)&&(identical(other.offersPageSize, offersPageSize) || other.offersPageSize == offersPageSize)&&const DeepCollectionEquality().equals(other.trades, trades)&&(identical(other.tradesTotal, tradesTotal) || other.tradesTotal == tradesTotal)&&(identical(other.tradesPage, tradesPage) || other.tradesPage == tradesPage)&&(identical(other.tradesPageSize, tradesPageSize) || other.tradesPageSize == tradesPageSize)&&const DeepCollectionEquality().equals(other.packages, packages)&&(identical(other.packagesTotal, packagesTotal) || other.packagesTotal == packagesTotal)&&(identical(other.packagesPage, packagesPage) || other.packagesPage == packagesPage)&&(identical(other.packagesPageSize, packagesPageSize) || other.packagesPageSize == packagesPageSize)&&const DeepCollectionEquality().equals(other.purchases, purchases)&&(identical(other.purchasesTotal, purchasesTotal) || other.purchasesTotal == purchasesTotal)&&(identical(other.purchasesPage, purchasesPage) || other.purchasesPage == purchasesPage)&&(identical(other.purchasesPageSize, purchasesPageSize) || other.purchasesPageSize == purchasesPageSize)&&(identical(other.purchasesVentorId, purchasesVentorId) || other.purchasesVentorId == purchasesVentorId)&&(identical(other.purchasesFrom, purchasesFrom) || other.purchasesFrom == purchasesFrom)&&(identical(other.purchasesTo, purchasesTo) || other.purchasesTo == purchasesTo)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,tabIndex,status,actionStatus,const DeepCollectionEquality().hash(offers),offersTotal,offersPage,offersPageSize,const DeepCollectionEquality().hash(trades),tradesTotal,tradesPage,tradesPageSize,const DeepCollectionEquality().hash(packages),packagesTotal,packagesPage,packagesPageSize,const DeepCollectionEquality().hash(purchases),purchasesTotal,purchasesPage,purchasesPageSize,purchasesVentorId,purchasesFrom,purchasesTo,errorMessage,actionErrorMessage,successMessage]);

@override
String toString() {
  return 'RewardsState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, offers: $offers, offersTotal: $offersTotal, offersPage: $offersPage, offersPageSize: $offersPageSize, trades: $trades, tradesTotal: $tradesTotal, tradesPage: $tradesPage, tradesPageSize: $tradesPageSize, packages: $packages, packagesTotal: $packagesTotal, packagesPage: $packagesPage, packagesPageSize: $packagesPageSize, purchases: $purchases, purchasesTotal: $purchasesTotal, purchasesPage: $purchasesPage, purchasesPageSize: $purchasesPageSize, purchasesVentorId: $purchasesVentorId, purchasesFrom: $purchasesFrom, purchasesTo: $purchasesTo, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $RewardsStateCopyWith<$Res>  {
  factory $RewardsStateCopyWith(RewardsState value, $Res Function(RewardsState) _then) = _$RewardsStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, List<RewardOffer> offers, int offersTotal, int offersPage, int offersPageSize, List<RewardTrade> trades, int tradesTotal, int tradesPage, int tradesPageSize, List<PointPackage> packages, int packagesTotal, int packagesPage, int packagesPageSize, List<PointPurchase> purchases, int purchasesTotal, int purchasesPage, int purchasesPageSize, String? purchasesVentorId, DateTime? purchasesFrom, DateTime? purchasesTo, String? errorMessage, String? actionErrorMessage, String? successMessage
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
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? offers = null,Object? offersTotal = null,Object? offersPage = null,Object? offersPageSize = null,Object? trades = null,Object? tradesTotal = null,Object? tradesPage = null,Object? tradesPageSize = null,Object? packages = null,Object? packagesTotal = null,Object? packagesPage = null,Object? packagesPageSize = null,Object? purchases = null,Object? purchasesTotal = null,Object? purchasesPage = null,Object? purchasesPageSize = null,Object? purchasesVentorId = freezed,Object? purchasesFrom = freezed,Object? purchasesTo = freezed,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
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
as int,packages: null == packages ? _self.packages : packages // ignore: cast_nullable_to_non_nullable
as List<PointPackage>,packagesTotal: null == packagesTotal ? _self.packagesTotal : packagesTotal // ignore: cast_nullable_to_non_nullable
as int,packagesPage: null == packagesPage ? _self.packagesPage : packagesPage // ignore: cast_nullable_to_non_nullable
as int,packagesPageSize: null == packagesPageSize ? _self.packagesPageSize : packagesPageSize // ignore: cast_nullable_to_non_nullable
as int,purchases: null == purchases ? _self.purchases : purchases // ignore: cast_nullable_to_non_nullable
as List<PointPurchase>,purchasesTotal: null == purchasesTotal ? _self.purchasesTotal : purchasesTotal // ignore: cast_nullable_to_non_nullable
as int,purchasesPage: null == purchasesPage ? _self.purchasesPage : purchasesPage // ignore: cast_nullable_to_non_nullable
as int,purchasesPageSize: null == purchasesPageSize ? _self.purchasesPageSize : purchasesPageSize // ignore: cast_nullable_to_non_nullable
as int,purchasesVentorId: freezed == purchasesVentorId ? _self.purchasesVentorId : purchasesVentorId // ignore: cast_nullable_to_non_nullable
as String?,purchasesFrom: freezed == purchasesFrom ? _self.purchasesFrom : purchasesFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,purchasesTo: freezed == purchasesTo ? _self.purchasesTo : purchasesTo // ignore: cast_nullable_to_non_nullable
as DateTime?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<RewardOffer> offers,  int offersTotal,  int offersPage,  int offersPageSize,  List<RewardTrade> trades,  int tradesTotal,  int tradesPage,  int tradesPageSize,  List<PointPackage> packages,  int packagesTotal,  int packagesPage,  int packagesPageSize,  List<PointPurchase> purchases,  int purchasesTotal,  int purchasesPage,  int purchasesPageSize,  String? purchasesVentorId,  DateTime? purchasesFrom,  DateTime? purchasesTo,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RewardsState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.offers,_that.offersTotal,_that.offersPage,_that.offersPageSize,_that.trades,_that.tradesTotal,_that.tradesPage,_that.tradesPageSize,_that.packages,_that.packagesTotal,_that.packagesPage,_that.packagesPageSize,_that.purchases,_that.purchasesTotal,_that.purchasesPage,_that.purchasesPageSize,_that.purchasesVentorId,_that.purchasesFrom,_that.purchasesTo,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<RewardOffer> offers,  int offersTotal,  int offersPage,  int offersPageSize,  List<RewardTrade> trades,  int tradesTotal,  int tradesPage,  int tradesPageSize,  List<PointPackage> packages,  int packagesTotal,  int packagesPage,  int packagesPageSize,  List<PointPurchase> purchases,  int purchasesTotal,  int purchasesPage,  int purchasesPageSize,  String? purchasesVentorId,  DateTime? purchasesFrom,  DateTime? purchasesTo,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _RewardsState():
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.offers,_that.offersTotal,_that.offersPage,_that.offersPageSize,_that.trades,_that.tradesTotal,_that.tradesPage,_that.tradesPageSize,_that.packages,_that.packagesTotal,_that.packagesPage,_that.packagesPageSize,_that.purchases,_that.purchasesTotal,_that.purchasesPage,_that.purchasesPageSize,_that.purchasesVentorId,_that.purchasesFrom,_that.purchasesTo,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<RewardOffer> offers,  int offersTotal,  int offersPage,  int offersPageSize,  List<RewardTrade> trades,  int tradesTotal,  int tradesPage,  int tradesPageSize,  List<PointPackage> packages,  int packagesTotal,  int packagesPage,  int packagesPageSize,  List<PointPurchase> purchases,  int purchasesTotal,  int purchasesPage,  int purchasesPageSize,  String? purchasesVentorId,  DateTime? purchasesFrom,  DateTime? purchasesTo,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _RewardsState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.offers,_that.offersTotal,_that.offersPage,_that.offersPageSize,_that.trades,_that.tradesTotal,_that.tradesPage,_that.tradesPageSize,_that.packages,_that.packagesTotal,_that.packagesPage,_that.packagesPageSize,_that.purchases,_that.purchasesTotal,_that.purchasesPage,_that.purchasesPageSize,_that.purchasesVentorId,_that.purchasesFrom,_that.purchasesTo,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _RewardsState implements RewardsState {
  const _RewardsState({this.tabIndex = 0, this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, final  List<RewardOffer> offers = const <RewardOffer>[], this.offersTotal = 0, this.offersPage = 1, this.offersPageSize = 20, final  List<RewardTrade> trades = const <RewardTrade>[], this.tradesTotal = 0, this.tradesPage = 1, this.tradesPageSize = 20, final  List<PointPackage> packages = const <PointPackage>[], this.packagesTotal = 0, this.packagesPage = 1, this.packagesPageSize = 20, final  List<PointPurchase> purchases = const <PointPurchase>[], this.purchasesTotal = 0, this.purchasesPage = 1, this.purchasesPageSize = 20, this.purchasesVentorId, this.purchasesFrom, this.purchasesTo, this.errorMessage, this.actionErrorMessage, this.successMessage}): _offers = offers,_trades = trades,_packages = packages,_purchases = purchases;
  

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
 final  List<PointPackage> _packages;
@override@JsonKey() List<PointPackage> get packages {
  if (_packages is EqualUnmodifiableListView) return _packages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_packages);
}

@override@JsonKey() final  int packagesTotal;
@override@JsonKey() final  int packagesPage;
@override@JsonKey() final  int packagesPageSize;
 final  List<PointPurchase> _purchases;
@override@JsonKey() List<PointPurchase> get purchases {
  if (_purchases is EqualUnmodifiableListView) return _purchases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_purchases);
}

@override@JsonKey() final  int purchasesTotal;
@override@JsonKey() final  int purchasesPage;
@override@JsonKey() final  int purchasesPageSize;
@override final  String? purchasesVentorId;
@override final  DateTime? purchasesFrom;
@override final  DateTime? purchasesTo;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RewardsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other._offers, _offers)&&(identical(other.offersTotal, offersTotal) || other.offersTotal == offersTotal)&&(identical(other.offersPage, offersPage) || other.offersPage == offersPage)&&(identical(other.offersPageSize, offersPageSize) || other.offersPageSize == offersPageSize)&&const DeepCollectionEquality().equals(other._trades, _trades)&&(identical(other.tradesTotal, tradesTotal) || other.tradesTotal == tradesTotal)&&(identical(other.tradesPage, tradesPage) || other.tradesPage == tradesPage)&&(identical(other.tradesPageSize, tradesPageSize) || other.tradesPageSize == tradesPageSize)&&const DeepCollectionEquality().equals(other._packages, _packages)&&(identical(other.packagesTotal, packagesTotal) || other.packagesTotal == packagesTotal)&&(identical(other.packagesPage, packagesPage) || other.packagesPage == packagesPage)&&(identical(other.packagesPageSize, packagesPageSize) || other.packagesPageSize == packagesPageSize)&&const DeepCollectionEquality().equals(other._purchases, _purchases)&&(identical(other.purchasesTotal, purchasesTotal) || other.purchasesTotal == purchasesTotal)&&(identical(other.purchasesPage, purchasesPage) || other.purchasesPage == purchasesPage)&&(identical(other.purchasesPageSize, purchasesPageSize) || other.purchasesPageSize == purchasesPageSize)&&(identical(other.purchasesVentorId, purchasesVentorId) || other.purchasesVentorId == purchasesVentorId)&&(identical(other.purchasesFrom, purchasesFrom) || other.purchasesFrom == purchasesFrom)&&(identical(other.purchasesTo, purchasesTo) || other.purchasesTo == purchasesTo)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hashAll([runtimeType,tabIndex,status,actionStatus,const DeepCollectionEquality().hash(_offers),offersTotal,offersPage,offersPageSize,const DeepCollectionEquality().hash(_trades),tradesTotal,tradesPage,tradesPageSize,const DeepCollectionEquality().hash(_packages),packagesTotal,packagesPage,packagesPageSize,const DeepCollectionEquality().hash(_purchases),purchasesTotal,purchasesPage,purchasesPageSize,purchasesVentorId,purchasesFrom,purchasesTo,errorMessage,actionErrorMessage,successMessage]);

@override
String toString() {
  return 'RewardsState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, offers: $offers, offersTotal: $offersTotal, offersPage: $offersPage, offersPageSize: $offersPageSize, trades: $trades, tradesTotal: $tradesTotal, tradesPage: $tradesPage, tradesPageSize: $tradesPageSize, packages: $packages, packagesTotal: $packagesTotal, packagesPage: $packagesPage, packagesPageSize: $packagesPageSize, purchases: $purchases, purchasesTotal: $purchasesTotal, purchasesPage: $purchasesPage, purchasesPageSize: $purchasesPageSize, purchasesVentorId: $purchasesVentorId, purchasesFrom: $purchasesFrom, purchasesTo: $purchasesTo, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$RewardsStateCopyWith<$Res> implements $RewardsStateCopyWith<$Res> {
  factory _$RewardsStateCopyWith(_RewardsState value, $Res Function(_RewardsState) _then) = __$RewardsStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, List<RewardOffer> offers, int offersTotal, int offersPage, int offersPageSize, List<RewardTrade> trades, int tradesTotal, int tradesPage, int tradesPageSize, List<PointPackage> packages, int packagesTotal, int packagesPage, int packagesPageSize, List<PointPurchase> purchases, int purchasesTotal, int purchasesPage, int purchasesPageSize, String? purchasesVentorId, DateTime? purchasesFrom, DateTime? purchasesTo, String? errorMessage, String? actionErrorMessage, String? successMessage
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
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? offers = null,Object? offersTotal = null,Object? offersPage = null,Object? offersPageSize = null,Object? trades = null,Object? tradesTotal = null,Object? tradesPage = null,Object? tradesPageSize = null,Object? packages = null,Object? packagesTotal = null,Object? packagesPage = null,Object? packagesPageSize = null,Object? purchases = null,Object? purchasesTotal = null,Object? purchasesPage = null,Object? purchasesPageSize = null,Object? purchasesVentorId = freezed,Object? purchasesFrom = freezed,Object? purchasesTo = freezed,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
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
as int,packages: null == packages ? _self._packages : packages // ignore: cast_nullable_to_non_nullable
as List<PointPackage>,packagesTotal: null == packagesTotal ? _self.packagesTotal : packagesTotal // ignore: cast_nullable_to_non_nullable
as int,packagesPage: null == packagesPage ? _self.packagesPage : packagesPage // ignore: cast_nullable_to_non_nullable
as int,packagesPageSize: null == packagesPageSize ? _self.packagesPageSize : packagesPageSize // ignore: cast_nullable_to_non_nullable
as int,purchases: null == purchases ? _self._purchases : purchases // ignore: cast_nullable_to_non_nullable
as List<PointPurchase>,purchasesTotal: null == purchasesTotal ? _self.purchasesTotal : purchasesTotal // ignore: cast_nullable_to_non_nullable
as int,purchasesPage: null == purchasesPage ? _self.purchasesPage : purchasesPage // ignore: cast_nullable_to_non_nullable
as int,purchasesPageSize: null == purchasesPageSize ? _self.purchasesPageSize : purchasesPageSize // ignore: cast_nullable_to_non_nullable
as int,purchasesVentorId: freezed == purchasesVentorId ? _self.purchasesVentorId : purchasesVentorId // ignore: cast_nullable_to_non_nullable
as String?,purchasesFrom: freezed == purchasesFrom ? _self.purchasesFrom : purchasesFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,purchasesTo: freezed == purchasesTo ? _self.purchasesTo : purchasesTo // ignore: cast_nullable_to_non_nullable
as DateTime?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
