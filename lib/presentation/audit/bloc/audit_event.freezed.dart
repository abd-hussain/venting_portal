// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuditEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuditEvent()';
}


}

/// @nodoc
class $AuditEventCopyWith<$Res>  {
$AuditEventCopyWith(AuditEvent _, $Res Function(AuditEvent) __);
}


/// Adds pattern-matching-related methods to [AuditEvent].
extension AuditEventPatterns on AuditEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _AdminUserIdChanged value)?  adminUserIdChanged,TResult Function( _EntityTypeChanged value)?  entityTypeChanged,TResult Function( _EntityIdChanged value)?  entityIdChanged,TResult Function( _RangeChanged value)?  rangeChanged,TResult Function( _ApplyFiltersRequested value)?  applyFiltersRequested,TResult Function( _PageChanged value)?  pageChanged,TResult Function( _OpenEntryRequested value)?  openEntryRequested,TResult Function( _ClearSelectedEntry value)?  clearSelectedEntry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _AdminUserIdChanged() when adminUserIdChanged != null:
return adminUserIdChanged(_that);case _EntityTypeChanged() when entityTypeChanged != null:
return entityTypeChanged(_that);case _EntityIdChanged() when entityIdChanged != null:
return entityIdChanged(_that);case _RangeChanged() when rangeChanged != null:
return rangeChanged(_that);case _ApplyFiltersRequested() when applyFiltersRequested != null:
return applyFiltersRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _OpenEntryRequested() when openEntryRequested != null:
return openEntryRequested(_that);case _ClearSelectedEntry() when clearSelectedEntry != null:
return clearSelectedEntry(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _AdminUserIdChanged value)  adminUserIdChanged,required TResult Function( _EntityTypeChanged value)  entityTypeChanged,required TResult Function( _EntityIdChanged value)  entityIdChanged,required TResult Function( _RangeChanged value)  rangeChanged,required TResult Function( _ApplyFiltersRequested value)  applyFiltersRequested,required TResult Function( _PageChanged value)  pageChanged,required TResult Function( _OpenEntryRequested value)  openEntryRequested,required TResult Function( _ClearSelectedEntry value)  clearSelectedEntry,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _AdminUserIdChanged():
return adminUserIdChanged(_that);case _EntityTypeChanged():
return entityTypeChanged(_that);case _EntityIdChanged():
return entityIdChanged(_that);case _RangeChanged():
return rangeChanged(_that);case _ApplyFiltersRequested():
return applyFiltersRequested(_that);case _PageChanged():
return pageChanged(_that);case _OpenEntryRequested():
return openEntryRequested(_that);case _ClearSelectedEntry():
return clearSelectedEntry(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _AdminUserIdChanged value)?  adminUserIdChanged,TResult? Function( _EntityTypeChanged value)?  entityTypeChanged,TResult? Function( _EntityIdChanged value)?  entityIdChanged,TResult? Function( _RangeChanged value)?  rangeChanged,TResult? Function( _ApplyFiltersRequested value)?  applyFiltersRequested,TResult? Function( _PageChanged value)?  pageChanged,TResult? Function( _OpenEntryRequested value)?  openEntryRequested,TResult? Function( _ClearSelectedEntry value)?  clearSelectedEntry,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _AdminUserIdChanged() when adminUserIdChanged != null:
return adminUserIdChanged(_that);case _EntityTypeChanged() when entityTypeChanged != null:
return entityTypeChanged(_that);case _EntityIdChanged() when entityIdChanged != null:
return entityIdChanged(_that);case _RangeChanged() when rangeChanged != null:
return rangeChanged(_that);case _ApplyFiltersRequested() when applyFiltersRequested != null:
return applyFiltersRequested(_that);case _PageChanged() when pageChanged != null:
return pageChanged(_that);case _OpenEntryRequested() when openEntryRequested != null:
return openEntryRequested(_that);case _ClearSelectedEntry() when clearSelectedEntry != null:
return clearSelectedEntry(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( String adminUserId)?  adminUserIdChanged,TResult Function( String entityType)?  entityTypeChanged,TResult Function( String entityId)?  entityIdChanged,TResult Function( DateTime? from,  DateTime? to)?  rangeChanged,TResult Function()?  applyFiltersRequested,TResult Function( int page)?  pageChanged,TResult Function( String entryId)?  openEntryRequested,TResult Function()?  clearSelectedEntry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _AdminUserIdChanged() when adminUserIdChanged != null:
return adminUserIdChanged(_that.adminUserId);case _EntityTypeChanged() when entityTypeChanged != null:
return entityTypeChanged(_that.entityType);case _EntityIdChanged() when entityIdChanged != null:
return entityIdChanged(_that.entityId);case _RangeChanged() when rangeChanged != null:
return rangeChanged(_that.from,_that.to);case _ApplyFiltersRequested() when applyFiltersRequested != null:
return applyFiltersRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _OpenEntryRequested() when openEntryRequested != null:
return openEntryRequested(_that.entryId);case _ClearSelectedEntry() when clearSelectedEntry != null:
return clearSelectedEntry();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( String adminUserId)  adminUserIdChanged,required TResult Function( String entityType)  entityTypeChanged,required TResult Function( String entityId)  entityIdChanged,required TResult Function( DateTime? from,  DateTime? to)  rangeChanged,required TResult Function()  applyFiltersRequested,required TResult Function( int page)  pageChanged,required TResult Function( String entryId)  openEntryRequested,required TResult Function()  clearSelectedEntry,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _AdminUserIdChanged():
return adminUserIdChanged(_that.adminUserId);case _EntityTypeChanged():
return entityTypeChanged(_that.entityType);case _EntityIdChanged():
return entityIdChanged(_that.entityId);case _RangeChanged():
return rangeChanged(_that.from,_that.to);case _ApplyFiltersRequested():
return applyFiltersRequested();case _PageChanged():
return pageChanged(_that.page);case _OpenEntryRequested():
return openEntryRequested(_that.entryId);case _ClearSelectedEntry():
return clearSelectedEntry();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( String adminUserId)?  adminUserIdChanged,TResult? Function( String entityType)?  entityTypeChanged,TResult? Function( String entityId)?  entityIdChanged,TResult? Function( DateTime? from,  DateTime? to)?  rangeChanged,TResult? Function()?  applyFiltersRequested,TResult? Function( int page)?  pageChanged,TResult? Function( String entryId)?  openEntryRequested,TResult? Function()?  clearSelectedEntry,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _AdminUserIdChanged() when adminUserIdChanged != null:
return adminUserIdChanged(_that.adminUserId);case _EntityTypeChanged() when entityTypeChanged != null:
return entityTypeChanged(_that.entityType);case _EntityIdChanged() when entityIdChanged != null:
return entityIdChanged(_that.entityId);case _RangeChanged() when rangeChanged != null:
return rangeChanged(_that.from,_that.to);case _ApplyFiltersRequested() when applyFiltersRequested != null:
return applyFiltersRequested();case _PageChanged() when pageChanged != null:
return pageChanged(_that.page);case _OpenEntryRequested() when openEntryRequested != null:
return openEntryRequested(_that.entryId);case _ClearSelectedEntry() when clearSelectedEntry != null:
return clearSelectedEntry();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements AuditEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuditEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements AuditEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuditEvent.refreshRequested()';
}


}




/// @nodoc


class _AdminUserIdChanged implements AuditEvent {
  const _AdminUserIdChanged(this.adminUserId);
  

 final  String adminUserId;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminUserIdChangedCopyWith<_AdminUserIdChanged> get copyWith => __$AdminUserIdChangedCopyWithImpl<_AdminUserIdChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminUserIdChanged&&(identical(other.adminUserId, adminUserId) || other.adminUserId == adminUserId));
}


@override
int get hashCode => Object.hash(runtimeType,adminUserId);

@override
String toString() {
  return 'AuditEvent.adminUserIdChanged(adminUserId: $adminUserId)';
}


}

/// @nodoc
abstract mixin class _$AdminUserIdChangedCopyWith<$Res> implements $AuditEventCopyWith<$Res> {
  factory _$AdminUserIdChangedCopyWith(_AdminUserIdChanged value, $Res Function(_AdminUserIdChanged) _then) = __$AdminUserIdChangedCopyWithImpl;
@useResult
$Res call({
 String adminUserId
});




}
/// @nodoc
class __$AdminUserIdChangedCopyWithImpl<$Res>
    implements _$AdminUserIdChangedCopyWith<$Res> {
  __$AdminUserIdChangedCopyWithImpl(this._self, this._then);

  final _AdminUserIdChanged _self;
  final $Res Function(_AdminUserIdChanged) _then;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? adminUserId = null,}) {
  return _then(_AdminUserIdChanged(
null == adminUserId ? _self.adminUserId : adminUserId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _EntityTypeChanged implements AuditEvent {
  const _EntityTypeChanged(this.entityType);
  

 final  String entityType;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntityTypeChangedCopyWith<_EntityTypeChanged> get copyWith => __$EntityTypeChangedCopyWithImpl<_EntityTypeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntityTypeChanged&&(identical(other.entityType, entityType) || other.entityType == entityType));
}


@override
int get hashCode => Object.hash(runtimeType,entityType);

@override
String toString() {
  return 'AuditEvent.entityTypeChanged(entityType: $entityType)';
}


}

/// @nodoc
abstract mixin class _$EntityTypeChangedCopyWith<$Res> implements $AuditEventCopyWith<$Res> {
  factory _$EntityTypeChangedCopyWith(_EntityTypeChanged value, $Res Function(_EntityTypeChanged) _then) = __$EntityTypeChangedCopyWithImpl;
@useResult
$Res call({
 String entityType
});




}
/// @nodoc
class __$EntityTypeChangedCopyWithImpl<$Res>
    implements _$EntityTypeChangedCopyWith<$Res> {
  __$EntityTypeChangedCopyWithImpl(this._self, this._then);

  final _EntityTypeChanged _self;
  final $Res Function(_EntityTypeChanged) _then;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entityType = null,}) {
  return _then(_EntityTypeChanged(
null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _EntityIdChanged implements AuditEvent {
  const _EntityIdChanged(this.entityId);
  

 final  String entityId;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntityIdChangedCopyWith<_EntityIdChanged> get copyWith => __$EntityIdChangedCopyWithImpl<_EntityIdChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntityIdChanged&&(identical(other.entityId, entityId) || other.entityId == entityId));
}


@override
int get hashCode => Object.hash(runtimeType,entityId);

@override
String toString() {
  return 'AuditEvent.entityIdChanged(entityId: $entityId)';
}


}

/// @nodoc
abstract mixin class _$EntityIdChangedCopyWith<$Res> implements $AuditEventCopyWith<$Res> {
  factory _$EntityIdChangedCopyWith(_EntityIdChanged value, $Res Function(_EntityIdChanged) _then) = __$EntityIdChangedCopyWithImpl;
@useResult
$Res call({
 String entityId
});




}
/// @nodoc
class __$EntityIdChangedCopyWithImpl<$Res>
    implements _$EntityIdChangedCopyWith<$Res> {
  __$EntityIdChangedCopyWithImpl(this._self, this._then);

  final _EntityIdChanged _self;
  final $Res Function(_EntityIdChanged) _then;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entityId = null,}) {
  return _then(_EntityIdChanged(
null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RangeChanged implements AuditEvent {
  const _RangeChanged({this.from, this.to});
  

 final  DateTime? from;
 final  DateTime? to;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RangeChangedCopyWith<_RangeChanged> get copyWith => __$RangeChangedCopyWithImpl<_RangeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RangeChanged&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode => Object.hash(runtimeType,from,to);

@override
String toString() {
  return 'AuditEvent.rangeChanged(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class _$RangeChangedCopyWith<$Res> implements $AuditEventCopyWith<$Res> {
  factory _$RangeChangedCopyWith(_RangeChanged value, $Res Function(_RangeChanged) _then) = __$RangeChangedCopyWithImpl;
@useResult
$Res call({
 DateTime? from, DateTime? to
});




}
/// @nodoc
class __$RangeChangedCopyWithImpl<$Res>
    implements _$RangeChangedCopyWith<$Res> {
  __$RangeChangedCopyWithImpl(this._self, this._then);

  final _RangeChanged _self;
  final $Res Function(_RangeChanged) _then;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = freezed,Object? to = freezed,}) {
  return _then(_RangeChanged(
from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

/// @nodoc


class _ApplyFiltersRequested implements AuditEvent {
  const _ApplyFiltersRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplyFiltersRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuditEvent.applyFiltersRequested()';
}


}




/// @nodoc


class _PageChanged implements AuditEvent {
  const _PageChanged(this.page);
  

 final  int page;

/// Create a copy of AuditEvent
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
  return 'AuditEvent.pageChanged(page: $page)';
}


}

/// @nodoc
abstract mixin class _$PageChangedCopyWith<$Res> implements $AuditEventCopyWith<$Res> {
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

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_PageChanged(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _OpenEntryRequested implements AuditEvent {
  const _OpenEntryRequested(this.entryId);
  

 final  String entryId;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenEntryRequestedCopyWith<_OpenEntryRequested> get copyWith => __$OpenEntryRequestedCopyWithImpl<_OpenEntryRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenEntryRequested&&(identical(other.entryId, entryId) || other.entryId == entryId));
}


@override
int get hashCode => Object.hash(runtimeType,entryId);

@override
String toString() {
  return 'AuditEvent.openEntryRequested(entryId: $entryId)';
}


}

/// @nodoc
abstract mixin class _$OpenEntryRequestedCopyWith<$Res> implements $AuditEventCopyWith<$Res> {
  factory _$OpenEntryRequestedCopyWith(_OpenEntryRequested value, $Res Function(_OpenEntryRequested) _then) = __$OpenEntryRequestedCopyWithImpl;
@useResult
$Res call({
 String entryId
});




}
/// @nodoc
class __$OpenEntryRequestedCopyWithImpl<$Res>
    implements _$OpenEntryRequestedCopyWith<$Res> {
  __$OpenEntryRequestedCopyWithImpl(this._self, this._then);

  final _OpenEntryRequested _self;
  final $Res Function(_OpenEntryRequested) _then;

/// Create a copy of AuditEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entryId = null,}) {
  return _then(_OpenEntryRequested(
null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearSelectedEntry implements AuditEvent {
  const _ClearSelectedEntry();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearSelectedEntry);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuditEvent.clearSelectedEntry()';
}


}




// dart format on
