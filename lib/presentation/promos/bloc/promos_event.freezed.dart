// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'promos_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PromosEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PromosEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PromosEvent()';
}


}

/// @nodoc
class $PromosEventCopyWith<$Res>  {
$PromosEventCopyWith(PromosEvent _, $Res Function(PromosEvent) __);
}


/// Adds pattern-matching-related methods to [PromosEvent].
extension PromosEventPatterns on PromosEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _PageChanged value)?  pageChanged,TResult Function( _CreateRequested value)?  createRequested,TResult Function( _UpdateRequested value)?  updateRequested,TResult Function( _RedemptionsRequested value)?  redemptionsRequested,TResult Function( _RedemptionsPageChanged value)?  redemptionsPageChanged,TResult Function( _ClearSelectedPromo value)?  clearSelectedPromo,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _CreateRequested() when createRequested != null:
return createRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _RedemptionsRequested() when redemptionsRequested != null:
return redemptionsRequested(_that);case _RedemptionsPageChanged() when redemptionsPageChanged != null:
return redemptionsPageChanged(_that);case _ClearSelectedPromo() when clearSelectedPromo != null:
return clearSelectedPromo(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _PageChanged value)  pageChanged,required TResult Function( _CreateRequested value)  createRequested,required TResult Function( _UpdateRequested value)  updateRequested,required TResult Function( _RedemptionsRequested value)  redemptionsRequested,required TResult Function( _RedemptionsPageChanged value)  redemptionsPageChanged,required TResult Function( _ClearSelectedPromo value)  clearSelectedPromo,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _PageChanged():
return pageChanged(_that);case _CreateRequested():
return createRequested(_that);case _UpdateRequested():
return updateRequested(_that);case _RedemptionsRequested():
return redemptionsRequested(_that);case _RedemptionsPageChanged():
return redemptionsPageChanged(_that);case _ClearSelectedPromo():
return clearSelectedPromo(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _PageChanged value)?  pageChanged,TResult? Function( _CreateRequested value)?  createRequested,TResult? Function( _UpdateRequested value)?  updateRequested,TResult? Function( _RedemptionsRequested value)?  redemptionsRequested,TResult? Function( _RedemptionsPageChanged value)?  redemptionsPageChanged,TResult? Function( _ClearSelectedPromo value)?  clearSelectedPromo,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _CreateRequested() when createRequested != null:
return createRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _RedemptionsRequested() when redemptionsRequested != null:
return redemptionsRequested(_that);case _RedemptionsPageChanged() when redemptionsPageChanged != null:
return redemptionsPageChanged(_that);case _ClearSelectedPromo() when clearSelectedPromo != null:
return clearSelectedPromo(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int page)?  pageChanged,TResult Function( String code,  int? percentOff,  double? fixedAmount,  int? maxRedemptions,  DateTime? validFrom,  DateTime? validTo,  bool isActive)?  createRequested,TResult Function( String promoId,  String code,  int? percentOff,  double? fixedAmount,  int? maxRedemptions,  DateTime? validFrom,  DateTime? validTo,  bool isActive)?  updateRequested,TResult Function( String promoId)?  redemptionsRequested,TResult Function( int page)?  redemptionsPageChanged,TResult Function()?  clearSelectedPromo,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _CreateRequested() when createRequested != null:
return createRequested(_that.code,_that.percentOff,_that.fixedAmount,_that.maxRedemptions,_that.validFrom,_that.validTo,_that.isActive);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.promoId,_that.code,_that.percentOff,_that.fixedAmount,_that.maxRedemptions,_that.validFrom,_that.validTo,_that.isActive);case _RedemptionsRequested() when redemptionsRequested != null:
return redemptionsRequested(_that.promoId);case _RedemptionsPageChanged() when redemptionsPageChanged != null:
return redemptionsPageChanged(_that.page);case _ClearSelectedPromo() when clearSelectedPromo != null:
return clearSelectedPromo();case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int page)  pageChanged,required TResult Function( String code,  int? percentOff,  double? fixedAmount,  int? maxRedemptions,  DateTime? validFrom,  DateTime? validTo,  bool isActive)  createRequested,required TResult Function( String promoId,  String code,  int? percentOff,  double? fixedAmount,  int? maxRedemptions,  DateTime? validFrom,  DateTime? validTo,  bool isActive)  updateRequested,required TResult Function( String promoId)  redemptionsRequested,required TResult Function( int page)  redemptionsPageChanged,required TResult Function()  clearSelectedPromo,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _PageChanged():
return pageChanged(_that.page);case _CreateRequested():
return createRequested(_that.code,_that.percentOff,_that.fixedAmount,_that.maxRedemptions,_that.validFrom,_that.validTo,_that.isActive);case _UpdateRequested():
return updateRequested(_that.promoId,_that.code,_that.percentOff,_that.fixedAmount,_that.maxRedemptions,_that.validFrom,_that.validTo,_that.isActive);case _RedemptionsRequested():
return redemptionsRequested(_that.promoId);case _RedemptionsPageChanged():
return redemptionsPageChanged(_that.page);case _ClearSelectedPromo():
return clearSelectedPromo();case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int page)?  pageChanged,TResult? Function( String code,  int? percentOff,  double? fixedAmount,  int? maxRedemptions,  DateTime? validFrom,  DateTime? validTo,  bool isActive)?  createRequested,TResult? Function( String promoId,  String code,  int? percentOff,  double? fixedAmount,  int? maxRedemptions,  DateTime? validFrom,  DateTime? validTo,  bool isActive)?  updateRequested,TResult? Function( String promoId)?  redemptionsRequested,TResult? Function( int page)?  redemptionsPageChanged,TResult? Function()?  clearSelectedPromo,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _CreateRequested() when createRequested != null:
return createRequested(_that.code,_that.percentOff,_that.fixedAmount,_that.maxRedemptions,_that.validFrom,_that.validTo,_that.isActive);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.promoId,_that.code,_that.percentOff,_that.fixedAmount,_that.maxRedemptions,_that.validFrom,_that.validTo,_that.isActive);case _RedemptionsRequested() when redemptionsRequested != null:
return redemptionsRequested(_that.promoId);case _RedemptionsPageChanged() when redemptionsPageChanged != null:
return redemptionsPageChanged(_that.page);case _ClearSelectedPromo() when clearSelectedPromo != null:
return clearSelectedPromo();case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements PromosEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PromosEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements PromosEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PromosEvent.refreshRequested()';
}


}




/// @nodoc


class _PageChanged implements PromosEvent {
  const _PageChanged(this.page);
  

 final  int page;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PageChangedCopyWith<_PageChanged> get copyWith => __$PageChangedCopyWithImpl<_PageChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PageChanged&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'PromosEvent.pageChanged(page: $page)';
}


}

/// @nodoc
abstract mixin class _$PageChangedCopyWith<$Res> implements $PromosEventCopyWith<$Res> {
  factory _$PageChangedCopyWith(_PageChanged value, $Res Function(_PageChanged) _then) = __$PageChangedCopyWithImpl;
@useResult
$Res call({
 int page
});




}
/// @nodoc
class __$PageChangedCopyWithImpl<$Res>
    implements _$PageChangedCopyWith<$Res> {
  __$PageChangedCopyWithImpl(this._self, this._then);

  final _PageChanged _self;
  final $Res Function(_PageChanged) _then;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_PageChanged(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CreateRequested implements PromosEvent {
  const _CreateRequested({required this.code, this.percentOff, this.fixedAmount, this.maxRedemptions, this.validFrom, this.validTo, required this.isActive});
  

 final  String code;
 final  int? percentOff;
 final  double? fixedAmount;
 final  int? maxRedemptions;
 final  DateTime? validFrom;
 final  DateTime? validTo;
 final  bool isActive;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateRequestedCopyWith<_CreateRequested> get copyWith => __$CreateRequestedCopyWithImpl<_CreateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateRequested&&(identical(other.code, code) || other.code == code)&&(identical(other.percentOff, percentOff) || other.percentOff == percentOff)&&(identical(other.fixedAmount, fixedAmount) || other.fixedAmount == fixedAmount)&&(identical(other.maxRedemptions, maxRedemptions) || other.maxRedemptions == maxRedemptions)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validTo, validTo) || other.validTo == validTo)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,code,percentOff,fixedAmount,maxRedemptions,validFrom,validTo,isActive);

@override
String toString() {
  return 'PromosEvent.createRequested(code: $code, percentOff: $percentOff, fixedAmount: $fixedAmount, maxRedemptions: $maxRedemptions, validFrom: $validFrom, validTo: $validTo, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$CreateRequestedCopyWith<$Res> implements $PromosEventCopyWith<$Res> {
  factory _$CreateRequestedCopyWith(_CreateRequested value, $Res Function(_CreateRequested) _then) = __$CreateRequestedCopyWithImpl;
@useResult
$Res call({
 String code, int? percentOff, double? fixedAmount, int? maxRedemptions, DateTime? validFrom, DateTime? validTo, bool isActive
});




}
/// @nodoc
class __$CreateRequestedCopyWithImpl<$Res>
    implements _$CreateRequestedCopyWith<$Res> {
  __$CreateRequestedCopyWithImpl(this._self, this._then);

  final _CreateRequested _self;
  final $Res Function(_CreateRequested) _then;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? percentOff = freezed,Object? fixedAmount = freezed,Object? maxRedemptions = freezed,Object? validFrom = freezed,Object? validTo = freezed,Object? isActive = null,}) {
  return _then(_CreateRequested(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,percentOff: freezed == percentOff ? _self.percentOff : percentOff // ignore: cast_nullable_to_non_nullable
as int?,fixedAmount: freezed == fixedAmount ? _self.fixedAmount : fixedAmount // ignore: cast_nullable_to_non_nullable
as double?,maxRedemptions: freezed == maxRedemptions ? _self.maxRedemptions : maxRedemptions // ignore: cast_nullable_to_non_nullable
as int?,validFrom: freezed == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,validTo: freezed == validTo ? _self.validTo : validTo // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _UpdateRequested implements PromosEvent {
  const _UpdateRequested({required this.promoId, required this.code, this.percentOff, this.fixedAmount, this.maxRedemptions, this.validFrom, this.validTo, required this.isActive});
  

 final  String promoId;
 final  String code;
 final  int? percentOff;
 final  double? fixedAmount;
 final  int? maxRedemptions;
 final  DateTime? validFrom;
 final  DateTime? validTo;
 final  bool isActive;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateRequestedCopyWith<_UpdateRequested> get copyWith => __$UpdateRequestedCopyWithImpl<_UpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateRequested&&(identical(other.promoId, promoId) || other.promoId == promoId)&&(identical(other.code, code) || other.code == code)&&(identical(other.percentOff, percentOff) || other.percentOff == percentOff)&&(identical(other.fixedAmount, fixedAmount) || other.fixedAmount == fixedAmount)&&(identical(other.maxRedemptions, maxRedemptions) || other.maxRedemptions == maxRedemptions)&&(identical(other.validFrom, validFrom) || other.validFrom == validFrom)&&(identical(other.validTo, validTo) || other.validTo == validTo)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,promoId,code,percentOff,fixedAmount,maxRedemptions,validFrom,validTo,isActive);

@override
String toString() {
  return 'PromosEvent.updateRequested(promoId: $promoId, code: $code, percentOff: $percentOff, fixedAmount: $fixedAmount, maxRedemptions: $maxRedemptions, validFrom: $validFrom, validTo: $validTo, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$UpdateRequestedCopyWith<$Res> implements $PromosEventCopyWith<$Res> {
  factory _$UpdateRequestedCopyWith(_UpdateRequested value, $Res Function(_UpdateRequested) _then) = __$UpdateRequestedCopyWithImpl;
@useResult
$Res call({
 String promoId, String code, int? percentOff, double? fixedAmount, int? maxRedemptions, DateTime? validFrom, DateTime? validTo, bool isActive
});




}
/// @nodoc
class __$UpdateRequestedCopyWithImpl<$Res>
    implements _$UpdateRequestedCopyWith<$Res> {
  __$UpdateRequestedCopyWithImpl(this._self, this._then);

  final _UpdateRequested _self;
  final $Res Function(_UpdateRequested) _then;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? promoId = null,Object? code = null,Object? percentOff = freezed,Object? fixedAmount = freezed,Object? maxRedemptions = freezed,Object? validFrom = freezed,Object? validTo = freezed,Object? isActive = null,}) {
  return _then(_UpdateRequested(
promoId: null == promoId ? _self.promoId : promoId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,percentOff: freezed == percentOff ? _self.percentOff : percentOff // ignore: cast_nullable_to_non_nullable
as int?,fixedAmount: freezed == fixedAmount ? _self.fixedAmount : fixedAmount // ignore: cast_nullable_to_non_nullable
as double?,maxRedemptions: freezed == maxRedemptions ? _self.maxRedemptions : maxRedemptions // ignore: cast_nullable_to_non_nullable
as int?,validFrom: freezed == validFrom ? _self.validFrom : validFrom // ignore: cast_nullable_to_non_nullable
as DateTime?,validTo: freezed == validTo ? _self.validTo : validTo // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _RedemptionsRequested implements PromosEvent {
  const _RedemptionsRequested(this.promoId);
  

 final  String promoId;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RedemptionsRequestedCopyWith<_RedemptionsRequested> get copyWith => __$RedemptionsRequestedCopyWithImpl<_RedemptionsRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RedemptionsRequested&&(identical(other.promoId, promoId) || other.promoId == promoId));
}


@override
int get hashCode => Object.hash(runtimeType,promoId);

@override
String toString() {
  return 'PromosEvent.redemptionsRequested(promoId: $promoId)';
}


}

/// @nodoc
abstract mixin class _$RedemptionsRequestedCopyWith<$Res> implements $PromosEventCopyWith<$Res> {
  factory _$RedemptionsRequestedCopyWith(_RedemptionsRequested value, $Res Function(_RedemptionsRequested) _then) = __$RedemptionsRequestedCopyWithImpl;
@useResult
$Res call({
 String promoId
});




}
/// @nodoc
class __$RedemptionsRequestedCopyWithImpl<$Res>
    implements _$RedemptionsRequestedCopyWith<$Res> {
  __$RedemptionsRequestedCopyWithImpl(this._self, this._then);

  final _RedemptionsRequested _self;
  final $Res Function(_RedemptionsRequested) _then;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? promoId = null,}) {
  return _then(_RedemptionsRequested(
null == promoId ? _self.promoId : promoId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RedemptionsPageChanged implements PromosEvent {
  const _RedemptionsPageChanged(this.page);
  

 final  int page;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RedemptionsPageChangedCopyWith<_RedemptionsPageChanged> get copyWith => __$RedemptionsPageChangedCopyWithImpl<_RedemptionsPageChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RedemptionsPageChanged&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,page);

@override
String toString() {
  return 'PromosEvent.redemptionsPageChanged(page: $page)';
}


}

/// @nodoc
abstract mixin class _$RedemptionsPageChangedCopyWith<$Res> implements $PromosEventCopyWith<$Res> {
  factory _$RedemptionsPageChangedCopyWith(_RedemptionsPageChanged value, $Res Function(_RedemptionsPageChanged) _then) = __$RedemptionsPageChangedCopyWithImpl;
@useResult
$Res call({
 int page
});




}
/// @nodoc
class __$RedemptionsPageChangedCopyWithImpl<$Res>
    implements _$RedemptionsPageChangedCopyWith<$Res> {
  __$RedemptionsPageChangedCopyWithImpl(this._self, this._then);

  final _RedemptionsPageChanged _self;
  final $Res Function(_RedemptionsPageChanged) _then;

/// Create a copy of PromosEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_RedemptionsPageChanged(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ClearSelectedPromo implements PromosEvent {
  const _ClearSelectedPromo();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearSelectedPromo);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PromosEvent.clearSelectedPromo()';
}


}




/// @nodoc


class _ClearMessages implements PromosEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PromosEvent.clearMessages()';
}


}




// dart format on
