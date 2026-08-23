// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rewards_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RewardsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RewardsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RewardsEvent()';
}


}

/// @nodoc
class $RewardsEventCopyWith<$Res>  {
$RewardsEventCopyWith(RewardsEvent _, $Res Function(RewardsEvent) __);
}


/// Adds pattern-matching-related methods to [RewardsEvent].
extension RewardsEventPatterns on RewardsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _TabChanged value)?  tabChanged,TResult Function( _OffersPageChanged value)?  offersPageChanged,TResult Function( _TradesPageChanged value)?  tradesPageChanged,TResult Function( _CreateOfferRequested value)?  createOfferRequested,TResult Function( _UpdateOfferRequested value)?  updateOfferRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _OffersPageChanged() when offersPageChanged != null:
return offersPageChanged(_that);case _TradesPageChanged() when tradesPageChanged != null:
return tradesPageChanged(_that);case _CreateOfferRequested() when createOfferRequested != null:
return createOfferRequested(_that);case _UpdateOfferRequested() when updateOfferRequested != null:
return updateOfferRequested(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _TabChanged value)  tabChanged,required TResult Function( _OffersPageChanged value)  offersPageChanged,required TResult Function( _TradesPageChanged value)  tradesPageChanged,required TResult Function( _CreateOfferRequested value)  createOfferRequested,required TResult Function( _UpdateOfferRequested value)  updateOfferRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _TabChanged():
return tabChanged(_that);case _OffersPageChanged():
return offersPageChanged(_that);case _TradesPageChanged():
return tradesPageChanged(_that);case _CreateOfferRequested():
return createOfferRequested(_that);case _UpdateOfferRequested():
return updateOfferRequested(_that);case _ClearMessages():
return clearMessages(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _TabChanged value)?  tabChanged,TResult? Function( _OffersPageChanged value)?  offersPageChanged,TResult? Function( _TradesPageChanged value)?  tradesPageChanged,TResult? Function( _CreateOfferRequested value)?  createOfferRequested,TResult? Function( _UpdateOfferRequested value)?  updateOfferRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _OffersPageChanged() when offersPageChanged != null:
return offersPageChanged(_that);case _TradesPageChanged() when tradesPageChanged != null:
return tradesPageChanged(_that);case _CreateOfferRequested() when createOfferRequested != null:
return createOfferRequested(_that);case _UpdateOfferRequested() when updateOfferRequested != null:
return updateOfferRequested(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int index)?  tabChanged,TResult Function( int page)?  offersPageChanged,TResult Function( int page)?  tradesPageChanged,TResult Function( String code,  RewardOfferKind kind,  int pointsCost,  int? percentOff,  int? freeMinutes,  EarningsTier? minTier,  EarningsTier? maxTier,  bool isWelcomeGift,  bool isActive,  DateTime? expiresAt,  bool clearExpiresAt)?  createOfferRequested,TResult Function( String offerId,  String code,  RewardOfferKind kind,  int pointsCost,  int? percentOff,  int? freeMinutes,  EarningsTier? minTier,  EarningsTier? maxTier,  bool isWelcomeGift,  bool isActive,  DateTime? expiresAt,  bool clearExpiresAt)?  updateOfferRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _OffersPageChanged() when offersPageChanged != null:
return offersPageChanged(_that.page);case _TradesPageChanged() when tradesPageChanged != null:
return tradesPageChanged(_that.page);case _CreateOfferRequested() when createOfferRequested != null:
return createOfferRequested(_that.code,_that.kind,_that.pointsCost,_that.percentOff,_that.freeMinutes,_that.minTier,_that.maxTier,_that.isWelcomeGift,_that.isActive,_that.expiresAt,_that.clearExpiresAt);case _UpdateOfferRequested() when updateOfferRequested != null:
return updateOfferRequested(_that.offerId,_that.code,_that.kind,_that.pointsCost,_that.percentOff,_that.freeMinutes,_that.minTier,_that.maxTier,_that.isWelcomeGift,_that.isActive,_that.expiresAt,_that.clearExpiresAt);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int index)  tabChanged,required TResult Function( int page)  offersPageChanged,required TResult Function( int page)  tradesPageChanged,required TResult Function( String code,  RewardOfferKind kind,  int pointsCost,  int? percentOff,  int? freeMinutes,  EarningsTier? minTier,  EarningsTier? maxTier,  bool isWelcomeGift,  bool isActive,  DateTime? expiresAt,  bool clearExpiresAt)  createOfferRequested,required TResult Function( String offerId,  String code,  RewardOfferKind kind,  int pointsCost,  int? percentOff,  int? freeMinutes,  EarningsTier? minTier,  EarningsTier? maxTier,  bool isWelcomeGift,  bool isActive,  DateTime? expiresAt,  bool clearExpiresAt)  updateOfferRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _TabChanged():
return tabChanged(_that.index);case _OffersPageChanged():
return offersPageChanged(_that.page);case _TradesPageChanged():
return tradesPageChanged(_that.page);case _CreateOfferRequested():
return createOfferRequested(_that.code,_that.kind,_that.pointsCost,_that.percentOff,_that.freeMinutes,_that.minTier,_that.maxTier,_that.isWelcomeGift,_that.isActive,_that.expiresAt,_that.clearExpiresAt);case _UpdateOfferRequested():
return updateOfferRequested(_that.offerId,_that.code,_that.kind,_that.pointsCost,_that.percentOff,_that.freeMinutes,_that.minTier,_that.maxTier,_that.isWelcomeGift,_that.isActive,_that.expiresAt,_that.clearExpiresAt);case _ClearMessages():
return clearMessages();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int index)?  tabChanged,TResult? Function( int page)?  offersPageChanged,TResult? Function( int page)?  tradesPageChanged,TResult? Function( String code,  RewardOfferKind kind,  int pointsCost,  int? percentOff,  int? freeMinutes,  EarningsTier? minTier,  EarningsTier? maxTier,  bool isWelcomeGift,  bool isActive,  DateTime? expiresAt,  bool clearExpiresAt)?  createOfferRequested,TResult? Function( String offerId,  String code,  RewardOfferKind kind,  int pointsCost,  int? percentOff,  int? freeMinutes,  EarningsTier? minTier,  EarningsTier? maxTier,  bool isWelcomeGift,  bool isActive,  DateTime? expiresAt,  bool clearExpiresAt)?  updateOfferRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _OffersPageChanged() when offersPageChanged != null:
return offersPageChanged(_that.page);case _TradesPageChanged() when tradesPageChanged != null:
return tradesPageChanged(_that.page);case _CreateOfferRequested() when createOfferRequested != null:
return createOfferRequested(_that.code,_that.kind,_that.pointsCost,_that.percentOff,_that.freeMinutes,_that.minTier,_that.maxTier,_that.isWelcomeGift,_that.isActive,_that.expiresAt,_that.clearExpiresAt);case _UpdateOfferRequested() when updateOfferRequested != null:
return updateOfferRequested(_that.offerId,_that.code,_that.kind,_that.pointsCost,_that.percentOff,_that.freeMinutes,_that.minTier,_that.maxTier,_that.isWelcomeGift,_that.isActive,_that.expiresAt,_that.clearExpiresAt);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements RewardsEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RewardsEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements RewardsEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RewardsEvent.refreshRequested()';
}


}




/// @nodoc


class _TabChanged implements RewardsEvent {
  const _TabChanged(this.index);
  

 final  int index;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TabChangedCopyWith<_TabChanged> get copyWith => __$TabChangedCopyWithImpl<_TabChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TabChanged&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'RewardsEvent.tabChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class _$TabChangedCopyWith<$Res> implements $RewardsEventCopyWith<$Res> {
  factory _$TabChangedCopyWith(_TabChanged value, $Res Function(_TabChanged) _then) = __$TabChangedCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$TabChangedCopyWithImpl<$Res>
    implements _$TabChangedCopyWith<$Res> {
  __$TabChangedCopyWithImpl(this._self, this._then);

  final _TabChanged _self;
  final $Res Function(_TabChanged) _then;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_TabChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _OffersPageChanged implements RewardsEvent {
  const _OffersPageChanged(this.page);
  

 final  int page;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OffersPageChangedCopyWith<_OffersPageChanged> get copyWith => __$OffersPageChangedCopyWithImpl<_OffersPageChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OffersPageChanged&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'RewardsEvent.offersPageChanged(page: $page)';
}


}

/// @nodoc
abstract mixin class _$OffersPageChangedCopyWith<$Res> implements $RewardsEventCopyWith<$Res> {
  factory _$OffersPageChangedCopyWith(_OffersPageChanged value, $Res Function(_OffersPageChanged) _then) = __$OffersPageChangedCopyWithImpl;
@useResult
$Res call({
 int page
});




}
/// @nodoc
class __$OffersPageChangedCopyWithImpl<$Res>
    implements _$OffersPageChangedCopyWith<$Res> {
  __$OffersPageChangedCopyWithImpl(this._self, this._then);

  final _OffersPageChanged _self;
  final $Res Function(_OffersPageChanged) _then;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_OffersPageChanged(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _TradesPageChanged implements RewardsEvent {
  const _TradesPageChanged(this.page);
  

 final  int page;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TradesPageChangedCopyWith<_TradesPageChanged> get copyWith => __$TradesPageChangedCopyWithImpl<_TradesPageChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TradesPageChanged&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'RewardsEvent.tradesPageChanged(page: $page)';
}


}

/// @nodoc
abstract mixin class _$TradesPageChangedCopyWith<$Res> implements $RewardsEventCopyWith<$Res> {
  factory _$TradesPageChangedCopyWith(_TradesPageChanged value, $Res Function(_TradesPageChanged) _then) = __$TradesPageChangedCopyWithImpl;
@useResult
$Res call({
 int page
});




}
/// @nodoc
class __$TradesPageChangedCopyWithImpl<$Res>
    implements _$TradesPageChangedCopyWith<$Res> {
  __$TradesPageChangedCopyWithImpl(this._self, this._then);

  final _TradesPageChanged _self;
  final $Res Function(_TradesPageChanged) _then;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_TradesPageChanged(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CreateOfferRequested implements RewardsEvent {
  const _CreateOfferRequested({required this.code, required this.kind, required this.pointsCost, this.percentOff, this.freeMinutes, this.minTier, this.maxTier, required this.isWelcomeGift, required this.isActive, this.expiresAt, this.clearExpiresAt = false});
  

 final  String code;
 final  RewardOfferKind kind;
 final  int pointsCost;
 final  int? percentOff;
 final  int? freeMinutes;
 final  EarningsTier? minTier;
 final  EarningsTier? maxTier;
 final  bool isWelcomeGift;
 final  bool isActive;
 final  DateTime? expiresAt;
@JsonKey() final  bool clearExpiresAt;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateOfferRequestedCopyWith<_CreateOfferRequested> get copyWith => __$CreateOfferRequestedCopyWithImpl<_CreateOfferRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateOfferRequested&&(identical(other.code, code) || other.code == code)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.pointsCost, pointsCost) || other.pointsCost == pointsCost)&&(identical(other.percentOff, percentOff) || other.percentOff == percentOff)&&(identical(other.freeMinutes, freeMinutes) || other.freeMinutes == freeMinutes)&&(identical(other.minTier, minTier) || other.minTier == minTier)&&(identical(other.maxTier, maxTier) || other.maxTier == maxTier)&&(identical(other.isWelcomeGift, isWelcomeGift) || other.isWelcomeGift == isWelcomeGift)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.clearExpiresAt, clearExpiresAt) || other.clearExpiresAt == clearExpiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,code,kind,pointsCost,percentOff,freeMinutes,minTier,maxTier,isWelcomeGift,isActive,expiresAt,clearExpiresAt);

@override
String toString() {
  return 'RewardsEvent.createOfferRequested(code: $code, kind: $kind, pointsCost: $pointsCost, percentOff: $percentOff, freeMinutes: $freeMinutes, minTier: $minTier, maxTier: $maxTier, isWelcomeGift: $isWelcomeGift, isActive: $isActive, expiresAt: $expiresAt, clearExpiresAt: $clearExpiresAt)';
}


}

/// @nodoc
abstract mixin class _$CreateOfferRequestedCopyWith<$Res> implements $RewardsEventCopyWith<$Res> {
  factory _$CreateOfferRequestedCopyWith(_CreateOfferRequested value, $Res Function(_CreateOfferRequested) _then) = __$CreateOfferRequestedCopyWithImpl;
@useResult
$Res call({
 String code, RewardOfferKind kind, int pointsCost, int? percentOff, int? freeMinutes, EarningsTier? minTier, EarningsTier? maxTier, bool isWelcomeGift, bool isActive, DateTime? expiresAt, bool clearExpiresAt
});




}
/// @nodoc
class __$CreateOfferRequestedCopyWithImpl<$Res>
    implements _$CreateOfferRequestedCopyWith<$Res> {
  __$CreateOfferRequestedCopyWithImpl(this._self, this._then);

  final _CreateOfferRequested _self;
  final $Res Function(_CreateOfferRequested) _then;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? kind = null,Object? pointsCost = null,Object? percentOff = freezed,Object? freeMinutes = freezed,Object? minTier = freezed,Object? maxTier = freezed,Object? isWelcomeGift = null,Object? isActive = null,Object? expiresAt = freezed,Object? clearExpiresAt = null,}) {
  return _then(_CreateOfferRequested(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RewardOfferKind,pointsCost: null == pointsCost ? _self.pointsCost : pointsCost // ignore: cast_nullable_to_non_nullable
as int,percentOff: freezed == percentOff ? _self.percentOff : percentOff // ignore: cast_nullable_to_non_nullable
as int?,freeMinutes: freezed == freeMinutes ? _self.freeMinutes : freeMinutes // ignore: cast_nullable_to_non_nullable
as int?,minTier: freezed == minTier ? _self.minTier : minTier // ignore: cast_nullable_to_non_nullable
as EarningsTier?,maxTier: freezed == maxTier ? _self.maxTier : maxTier // ignore: cast_nullable_to_non_nullable
as EarningsTier?,isWelcomeGift: null == isWelcomeGift ? _self.isWelcomeGift : isWelcomeGift // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,clearExpiresAt: null == clearExpiresAt ? _self.clearExpiresAt : clearExpiresAt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _UpdateOfferRequested implements RewardsEvent {
  const _UpdateOfferRequested({required this.offerId, required this.code, required this.kind, required this.pointsCost, this.percentOff, this.freeMinutes, this.minTier, this.maxTier, required this.isWelcomeGift, required this.isActive, this.expiresAt, this.clearExpiresAt = false});
  

 final  String offerId;
 final  String code;
 final  RewardOfferKind kind;
 final  int pointsCost;
 final  int? percentOff;
 final  int? freeMinutes;
 final  EarningsTier? minTier;
 final  EarningsTier? maxTier;
 final  bool isWelcomeGift;
 final  bool isActive;
 final  DateTime? expiresAt;
@JsonKey() final  bool clearExpiresAt;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateOfferRequestedCopyWith<_UpdateOfferRequested> get copyWith => __$UpdateOfferRequestedCopyWithImpl<_UpdateOfferRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateOfferRequested&&(identical(other.offerId, offerId) || other.offerId == offerId)&&(identical(other.code, code) || other.code == code)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.pointsCost, pointsCost) || other.pointsCost == pointsCost)&&(identical(other.percentOff, percentOff) || other.percentOff == percentOff)&&(identical(other.freeMinutes, freeMinutes) || other.freeMinutes == freeMinutes)&&(identical(other.minTier, minTier) || other.minTier == minTier)&&(identical(other.maxTier, maxTier) || other.maxTier == maxTier)&&(identical(other.isWelcomeGift, isWelcomeGift) || other.isWelcomeGift == isWelcomeGift)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.clearExpiresAt, clearExpiresAt) || other.clearExpiresAt == clearExpiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,offerId,code,kind,pointsCost,percentOff,freeMinutes,minTier,maxTier,isWelcomeGift,isActive,expiresAt,clearExpiresAt);

@override
String toString() {
  return 'RewardsEvent.updateOfferRequested(offerId: $offerId, code: $code, kind: $kind, pointsCost: $pointsCost, percentOff: $percentOff, freeMinutes: $freeMinutes, minTier: $minTier, maxTier: $maxTier, isWelcomeGift: $isWelcomeGift, isActive: $isActive, expiresAt: $expiresAt, clearExpiresAt: $clearExpiresAt)';
}


}

/// @nodoc
abstract mixin class _$UpdateOfferRequestedCopyWith<$Res> implements $RewardsEventCopyWith<$Res> {
  factory _$UpdateOfferRequestedCopyWith(_UpdateOfferRequested value, $Res Function(_UpdateOfferRequested) _then) = __$UpdateOfferRequestedCopyWithImpl;
@useResult
$Res call({
 String offerId, String code, RewardOfferKind kind, int pointsCost, int? percentOff, int? freeMinutes, EarningsTier? minTier, EarningsTier? maxTier, bool isWelcomeGift, bool isActive, DateTime? expiresAt, bool clearExpiresAt
});




}
/// @nodoc
class __$UpdateOfferRequestedCopyWithImpl<$Res>
    implements _$UpdateOfferRequestedCopyWith<$Res> {
  __$UpdateOfferRequestedCopyWithImpl(this._self, this._then);

  final _UpdateOfferRequested _self;
  final $Res Function(_UpdateOfferRequested) _then;

/// Create a copy of RewardsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? offerId = null,Object? code = null,Object? kind = null,Object? pointsCost = null,Object? percentOff = freezed,Object? freeMinutes = freezed,Object? minTier = freezed,Object? maxTier = freezed,Object? isWelcomeGift = null,Object? isActive = null,Object? expiresAt = freezed,Object? clearExpiresAt = null,}) {
  return _then(_UpdateOfferRequested(
offerId: null == offerId ? _self.offerId : offerId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RewardOfferKind,pointsCost: null == pointsCost ? _self.pointsCost : pointsCost // ignore: cast_nullable_to_non_nullable
as int,percentOff: freezed == percentOff ? _self.percentOff : percentOff // ignore: cast_nullable_to_non_nullable
as int?,freeMinutes: freezed == freeMinutes ? _self.freeMinutes : freeMinutes // ignore: cast_nullable_to_non_nullable
as int?,minTier: freezed == minTier ? _self.minTier : minTier // ignore: cast_nullable_to_non_nullable
as EarningsTier?,maxTier: freezed == maxTier ? _self.maxTier : maxTier // ignore: cast_nullable_to_non_nullable
as EarningsTier?,isWelcomeGift: null == isWelcomeGift ? _self.isWelcomeGift : isWelcomeGift // ignore: cast_nullable_to_non_nullable
as bool,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,clearExpiresAt: null == clearExpiresAt ? _self.clearExpiresAt : clearExpiresAt // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ClearMessages implements RewardsEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RewardsEvent.clearMessages()';
}


}




// dart format on
