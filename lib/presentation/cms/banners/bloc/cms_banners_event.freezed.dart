// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cms_banners_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CmsBannersEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmsBannersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CmsBannersEvent()';
}


}

/// @nodoc
class $CmsBannersEventCopyWith<$Res>  {
$CmsBannersEventCopyWith(CmsBannersEvent _, $Res Function(CmsBannersEvent) __);
}


/// Adds pattern-matching-related methods to [CmsBannersEvent].
extension CmsBannersEventPatterns on CmsBannersEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _PlacementFilterChanged value)?  placementFilterChanged,TResult Function( _ShowInactiveChanged value)?  showInactiveChanged,TResult Function( _SearchChanged value)?  searchChanged,TResult Function( _CreateRequested value)?  createRequested,TResult Function( _UpdateRequested value)?  updateRequested,TResult Function( _DeactivateRequested value)?  deactivateRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _PlacementFilterChanged() when placementFilterChanged != null:
return placementFilterChanged(_that);case _ShowInactiveChanged() when showInactiveChanged != null:
return showInactiveChanged(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _CreateRequested() when createRequested != null:
return createRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _DeactivateRequested() when deactivateRequested != null:
return deactivateRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _PlacementFilterChanged value)  placementFilterChanged,required TResult Function( _ShowInactiveChanged value)  showInactiveChanged,required TResult Function( _SearchChanged value)  searchChanged,required TResult Function( _CreateRequested value)  createRequested,required TResult Function( _UpdateRequested value)  updateRequested,required TResult Function( _DeactivateRequested value)  deactivateRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _PlacementFilterChanged():
return placementFilterChanged(_that);case _ShowInactiveChanged():
return showInactiveChanged(_that);case _SearchChanged():
return searchChanged(_that);case _CreateRequested():
return createRequested(_that);case _UpdateRequested():
return updateRequested(_that);case _DeactivateRequested():
return deactivateRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _PlacementFilterChanged value)?  placementFilterChanged,TResult? Function( _ShowInactiveChanged value)?  showInactiveChanged,TResult? Function( _SearchChanged value)?  searchChanged,TResult? Function( _CreateRequested value)?  createRequested,TResult? Function( _UpdateRequested value)?  updateRequested,TResult? Function( _DeactivateRequested value)?  deactivateRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _PlacementFilterChanged() when placementFilterChanged != null:
return placementFilterChanged(_that);case _ShowInactiveChanged() when showInactiveChanged != null:
return showInactiveChanged(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _CreateRequested() when createRequested != null:
return createRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _DeactivateRequested() when deactivateRequested != null:
return deactivateRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( BannerPlacement? placement)?  placementFilterChanged,TResult Function( bool showInactive)?  showInactiveChanged,TResult Function( String query)?  searchChanged,TResult Function( String title,  String body,  String? ctaLabel,  String? ctaUrl,  BannerPlacement placement,  String audience,  DateTime startsAt,  DateTime? endsAt,  bool isActive)?  createRequested,TResult Function( String bannerId,  String title,  String body,  String? ctaLabel,  String? ctaUrl,  BannerPlacement placement,  String audience,  DateTime startsAt,  DateTime? endsAt,  bool isActive)?  updateRequested,TResult Function( String bannerId)?  deactivateRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _PlacementFilterChanged() when placementFilterChanged != null:
return placementFilterChanged(_that.placement);case _ShowInactiveChanged() when showInactiveChanged != null:
return showInactiveChanged(_that.showInactive);case _SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case _CreateRequested() when createRequested != null:
return createRequested(_that.title,_that.body,_that.ctaLabel,_that.ctaUrl,_that.placement,_that.audience,_that.startsAt,_that.endsAt,_that.isActive);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.bannerId,_that.title,_that.body,_that.ctaLabel,_that.ctaUrl,_that.placement,_that.audience,_that.startsAt,_that.endsAt,_that.isActive);case _DeactivateRequested() when deactivateRequested != null:
return deactivateRequested(_that.bannerId);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( BannerPlacement? placement)  placementFilterChanged,required TResult Function( bool showInactive)  showInactiveChanged,required TResult Function( String query)  searchChanged,required TResult Function( String title,  String body,  String? ctaLabel,  String? ctaUrl,  BannerPlacement placement,  String audience,  DateTime startsAt,  DateTime? endsAt,  bool isActive)  createRequested,required TResult Function( String bannerId,  String title,  String body,  String? ctaLabel,  String? ctaUrl,  BannerPlacement placement,  String audience,  DateTime startsAt,  DateTime? endsAt,  bool isActive)  updateRequested,required TResult Function( String bannerId)  deactivateRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _PlacementFilterChanged():
return placementFilterChanged(_that.placement);case _ShowInactiveChanged():
return showInactiveChanged(_that.showInactive);case _SearchChanged():
return searchChanged(_that.query);case _CreateRequested():
return createRequested(_that.title,_that.body,_that.ctaLabel,_that.ctaUrl,_that.placement,_that.audience,_that.startsAt,_that.endsAt,_that.isActive);case _UpdateRequested():
return updateRequested(_that.bannerId,_that.title,_that.body,_that.ctaLabel,_that.ctaUrl,_that.placement,_that.audience,_that.startsAt,_that.endsAt,_that.isActive);case _DeactivateRequested():
return deactivateRequested(_that.bannerId);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( BannerPlacement? placement)?  placementFilterChanged,TResult? Function( bool showInactive)?  showInactiveChanged,TResult? Function( String query)?  searchChanged,TResult? Function( String title,  String body,  String? ctaLabel,  String? ctaUrl,  BannerPlacement placement,  String audience,  DateTime startsAt,  DateTime? endsAt,  bool isActive)?  createRequested,TResult? Function( String bannerId,  String title,  String body,  String? ctaLabel,  String? ctaUrl,  BannerPlacement placement,  String audience,  DateTime startsAt,  DateTime? endsAt,  bool isActive)?  updateRequested,TResult? Function( String bannerId)?  deactivateRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _PlacementFilterChanged() when placementFilterChanged != null:
return placementFilterChanged(_that.placement);case _ShowInactiveChanged() when showInactiveChanged != null:
return showInactiveChanged(_that.showInactive);case _SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case _CreateRequested() when createRequested != null:
return createRequested(_that.title,_that.body,_that.ctaLabel,_that.ctaUrl,_that.placement,_that.audience,_that.startsAt,_that.endsAt,_that.isActive);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.bannerId,_that.title,_that.body,_that.ctaLabel,_that.ctaUrl,_that.placement,_that.audience,_that.startsAt,_that.endsAt,_that.isActive);case _DeactivateRequested() when deactivateRequested != null:
return deactivateRequested(_that.bannerId);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements CmsBannersEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CmsBannersEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements CmsBannersEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CmsBannersEvent.refreshRequested()';
}


}




/// @nodoc


class _PlacementFilterChanged implements CmsBannersEvent {
  const _PlacementFilterChanged(this.placement);
  

 final  BannerPlacement? placement;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlacementFilterChangedCopyWith<_PlacementFilterChanged> get copyWith => __$PlacementFilterChangedCopyWithImpl<_PlacementFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlacementFilterChanged&&(identical(other.placement, placement) || other.placement == placement));
}


@override
int get hashCode => Object.hash(runtimeType,placement);

@override
String toString() {
  return 'CmsBannersEvent.placementFilterChanged(placement: $placement)';
}


}

/// @nodoc
abstract mixin class _$PlacementFilterChangedCopyWith<$Res> implements $CmsBannersEventCopyWith<$Res> {
  factory _$PlacementFilterChangedCopyWith(_PlacementFilterChanged value, $Res Function(_PlacementFilterChanged) _then) = __$PlacementFilterChangedCopyWithImpl;
@useResult
$Res call({
 BannerPlacement? placement
});




}
/// @nodoc
class __$PlacementFilterChangedCopyWithImpl<$Res>
    implements _$PlacementFilterChangedCopyWith<$Res> {
  __$PlacementFilterChangedCopyWithImpl(this._self, this._then);

  final _PlacementFilterChanged _self;
  final $Res Function(_PlacementFilterChanged) _then;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? placement = freezed,}) {
  return _then(_PlacementFilterChanged(
freezed == placement ? _self.placement : placement // ignore: cast_nullable_to_non_nullable
as BannerPlacement?,
  ));
}


}

/// @nodoc


class _ShowInactiveChanged implements CmsBannersEvent {
  const _ShowInactiveChanged(this.showInactive);
  

 final  bool showInactive;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShowInactiveChangedCopyWith<_ShowInactiveChanged> get copyWith => __$ShowInactiveChangedCopyWithImpl<_ShowInactiveChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShowInactiveChanged&&(identical(other.showInactive, showInactive) || other.showInactive == showInactive));
}


@override
int get hashCode => Object.hash(runtimeType,showInactive);

@override
String toString() {
  return 'CmsBannersEvent.showInactiveChanged(showInactive: $showInactive)';
}


}

/// @nodoc
abstract mixin class _$ShowInactiveChangedCopyWith<$Res> implements $CmsBannersEventCopyWith<$Res> {
  factory _$ShowInactiveChangedCopyWith(_ShowInactiveChanged value, $Res Function(_ShowInactiveChanged) _then) = __$ShowInactiveChangedCopyWithImpl;
@useResult
$Res call({
 bool showInactive
});




}
/// @nodoc
class __$ShowInactiveChangedCopyWithImpl<$Res>
    implements _$ShowInactiveChangedCopyWith<$Res> {
  __$ShowInactiveChangedCopyWithImpl(this._self, this._then);

  final _ShowInactiveChanged _self;
  final $Res Function(_ShowInactiveChanged) _then;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? showInactive = null,}) {
  return _then(_ShowInactiveChanged(
null == showInactive ? _self.showInactive : showInactive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SearchChanged implements CmsBannersEvent {
  const _SearchChanged(this.query);
  

 final  String query;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchChangedCopyWith<_SearchChanged> get copyWith => __$SearchChangedCopyWithImpl<_SearchChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchChanged&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'CmsBannersEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchChangedCopyWith<$Res> implements $CmsBannersEventCopyWith<$Res> {
  factory _$SearchChangedCopyWith(_SearchChanged value, $Res Function(_SearchChanged) _then) = __$SearchChangedCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class __$SearchChangedCopyWithImpl<$Res>
    implements _$SearchChangedCopyWith<$Res> {
  __$SearchChangedCopyWithImpl(this._self, this._then);

  final _SearchChanged _self;
  final $Res Function(_SearchChanged) _then;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CreateRequested implements CmsBannersEvent {
  const _CreateRequested({required this.title, required this.body, this.ctaLabel, this.ctaUrl, required this.placement, required this.audience, required this.startsAt, this.endsAt, required this.isActive});
  

 final  String title;
 final  String body;
 final  String? ctaLabel;
 final  String? ctaUrl;
 final  BannerPlacement placement;
 final  String audience;
 final  DateTime startsAt;
 final  DateTime? endsAt;
 final  bool isActive;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateRequestedCopyWith<_CreateRequested> get copyWith => __$CreateRequestedCopyWithImpl<_CreateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateRequested&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.ctaLabel, ctaLabel) || other.ctaLabel == ctaLabel)&&(identical(other.ctaUrl, ctaUrl) || other.ctaUrl == ctaUrl)&&(identical(other.placement, placement) || other.placement == placement)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,title,body,ctaLabel,ctaUrl,placement,audience,startsAt,endsAt,isActive);

@override
String toString() {
  return 'CmsBannersEvent.createRequested(title: $title, body: $body, ctaLabel: $ctaLabel, ctaUrl: $ctaUrl, placement: $placement, audience: $audience, startsAt: $startsAt, endsAt: $endsAt, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$CreateRequestedCopyWith<$Res> implements $CmsBannersEventCopyWith<$Res> {
  factory _$CreateRequestedCopyWith(_CreateRequested value, $Res Function(_CreateRequested) _then) = __$CreateRequestedCopyWithImpl;
@useResult
$Res call({
 String title, String body, String? ctaLabel, String? ctaUrl, BannerPlacement placement, String audience, DateTime startsAt, DateTime? endsAt, bool isActive
});




}
/// @nodoc
class __$CreateRequestedCopyWithImpl<$Res>
    implements _$CreateRequestedCopyWith<$Res> {
  __$CreateRequestedCopyWithImpl(this._self, this._then);

  final _CreateRequested _self;
  final $Res Function(_CreateRequested) _then;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,Object? body = null,Object? ctaLabel = freezed,Object? ctaUrl = freezed,Object? placement = null,Object? audience = null,Object? startsAt = null,Object? endsAt = freezed,Object? isActive = null,}) {
  return _then(_CreateRequested(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,ctaLabel: freezed == ctaLabel ? _self.ctaLabel : ctaLabel // ignore: cast_nullable_to_non_nullable
as String?,ctaUrl: freezed == ctaUrl ? _self.ctaUrl : ctaUrl // ignore: cast_nullable_to_non_nullable
as String?,placement: null == placement ? _self.placement : placement // ignore: cast_nullable_to_non_nullable
as BannerPlacement,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _UpdateRequested implements CmsBannersEvent {
  const _UpdateRequested({required this.bannerId, required this.title, required this.body, this.ctaLabel, this.ctaUrl, required this.placement, required this.audience, required this.startsAt, this.endsAt, required this.isActive});
  

 final  String bannerId;
 final  String title;
 final  String body;
 final  String? ctaLabel;
 final  String? ctaUrl;
 final  BannerPlacement placement;
 final  String audience;
 final  DateTime startsAt;
 final  DateTime? endsAt;
 final  bool isActive;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateRequestedCopyWith<_UpdateRequested> get copyWith => __$UpdateRequestedCopyWithImpl<_UpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateRequested&&(identical(other.bannerId, bannerId) || other.bannerId == bannerId)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.ctaLabel, ctaLabel) || other.ctaLabel == ctaLabel)&&(identical(other.ctaUrl, ctaUrl) || other.ctaUrl == ctaUrl)&&(identical(other.placement, placement) || other.placement == placement)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}


@override
int get hashCode => Object.hash(runtimeType,bannerId,title,body,ctaLabel,ctaUrl,placement,audience,startsAt,endsAt,isActive);

@override
String toString() {
  return 'CmsBannersEvent.updateRequested(bannerId: $bannerId, title: $title, body: $body, ctaLabel: $ctaLabel, ctaUrl: $ctaUrl, placement: $placement, audience: $audience, startsAt: $startsAt, endsAt: $endsAt, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$UpdateRequestedCopyWith<$Res> implements $CmsBannersEventCopyWith<$Res> {
  factory _$UpdateRequestedCopyWith(_UpdateRequested value, $Res Function(_UpdateRequested) _then) = __$UpdateRequestedCopyWithImpl;
@useResult
$Res call({
 String bannerId, String title, String body, String? ctaLabel, String? ctaUrl, BannerPlacement placement, String audience, DateTime startsAt, DateTime? endsAt, bool isActive
});




}
/// @nodoc
class __$UpdateRequestedCopyWithImpl<$Res>
    implements _$UpdateRequestedCopyWith<$Res> {
  __$UpdateRequestedCopyWithImpl(this._self, this._then);

  final _UpdateRequested _self;
  final $Res Function(_UpdateRequested) _then;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bannerId = null,Object? title = null,Object? body = null,Object? ctaLabel = freezed,Object? ctaUrl = freezed,Object? placement = null,Object? audience = null,Object? startsAt = null,Object? endsAt = freezed,Object? isActive = null,}) {
  return _then(_UpdateRequested(
bannerId: null == bannerId ? _self.bannerId : bannerId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,ctaLabel: freezed == ctaLabel ? _self.ctaLabel : ctaLabel // ignore: cast_nullable_to_non_nullable
as String?,ctaUrl: freezed == ctaUrl ? _self.ctaUrl : ctaUrl // ignore: cast_nullable_to_non_nullable
as String?,placement: null == placement ? _self.placement : placement // ignore: cast_nullable_to_non_nullable
as BannerPlacement,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _DeactivateRequested implements CmsBannersEvent {
  const _DeactivateRequested(this.bannerId);
  

 final  String bannerId;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeactivateRequestedCopyWith<_DeactivateRequested> get copyWith => __$DeactivateRequestedCopyWithImpl<_DeactivateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeactivateRequested&&(identical(other.bannerId, bannerId) || other.bannerId == bannerId));
}


@override
int get hashCode => Object.hash(runtimeType,bannerId);

@override
String toString() {
  return 'CmsBannersEvent.deactivateRequested(bannerId: $bannerId)';
}


}

/// @nodoc
abstract mixin class _$DeactivateRequestedCopyWith<$Res> implements $CmsBannersEventCopyWith<$Res> {
  factory _$DeactivateRequestedCopyWith(_DeactivateRequested value, $Res Function(_DeactivateRequested) _then) = __$DeactivateRequestedCopyWithImpl;
@useResult
$Res call({
 String bannerId
});




}
/// @nodoc
class __$DeactivateRequestedCopyWithImpl<$Res>
    implements _$DeactivateRequestedCopyWith<$Res> {
  __$DeactivateRequestedCopyWithImpl(this._self, this._then);

  final _DeactivateRequested _self;
  final $Res Function(_DeactivateRequested) _then;

/// Create a copy of CmsBannersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bannerId = null,}) {
  return _then(_DeactivateRequested(
null == bannerId ? _self.bannerId : bannerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearMessages implements CmsBannersEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CmsBannersEvent.clearMessages()';
}


}




// dart format on
