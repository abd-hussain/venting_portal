// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalogs_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CatalogsEvent()';
}


}

/// @nodoc
class $CatalogsEventCopyWith<$Res>  {
$CatalogsEventCopyWith(CatalogsEvent _, $Res Function(CatalogsEvent) __);
}


/// Adds pattern-matching-related methods to [CatalogsEvent].
extension CatalogsEventPatterns on CatalogsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _TabChanged value)?  tabChanged,TResult Function( _SearchChanged value)?  searchChanged,TResult Function( _ShowInactiveChanged value)?  showInactiveChanged,TResult Function( _UpsertRequested value)?  upsertRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _ShowInactiveChanged() when showInactiveChanged != null:
return showInactiveChanged(_that);case _UpsertRequested() when upsertRequested != null:
return upsertRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _TabChanged value)  tabChanged,required TResult Function( _SearchChanged value)  searchChanged,required TResult Function( _ShowInactiveChanged value)  showInactiveChanged,required TResult Function( _UpsertRequested value)  upsertRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _TabChanged():
return tabChanged(_that);case _SearchChanged():
return searchChanged(_that);case _ShowInactiveChanged():
return showInactiveChanged(_that);case _UpsertRequested():
return upsertRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _TabChanged value)?  tabChanged,TResult? Function( _SearchChanged value)?  searchChanged,TResult? Function( _ShowInactiveChanged value)?  showInactiveChanged,TResult? Function( _UpsertRequested value)?  upsertRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _ShowInactiveChanged() when showInactiveChanged != null:
return showInactiveChanged(_that);case _UpsertRequested() when upsertRequested != null:
return upsertRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( CatalogType type)?  tabChanged,TResult Function( String query)?  searchChanged,TResult Function( bool showInactive)?  showInactiveChanged,TResult Function( CatalogType type,  String id,  String nameEn,  String nameAr,  bool isActive,  int sortOrder,  String? topicGroup,  String? nameNative,  String? flagEmoji,  String? flagUrl,  String? iconEmoji,  String? iconUrl,  bool? allowsCustomText,  String? audience,  List<int>? imageBytes,  String? imageFileName)?  upsertRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.type);case _SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case _ShowInactiveChanged() when showInactiveChanged != null:
return showInactiveChanged(_that.showInactive);case _UpsertRequested() when upsertRequested != null:
return upsertRequested(_that.type,_that.id,_that.nameEn,_that.nameAr,_that.isActive,_that.sortOrder,_that.topicGroup,_that.nameNative,_that.flagEmoji,_that.flagUrl,_that.iconEmoji,_that.iconUrl,_that.allowsCustomText,_that.audience,_that.imageBytes,_that.imageFileName);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( CatalogType type)  tabChanged,required TResult Function( String query)  searchChanged,required TResult Function( bool showInactive)  showInactiveChanged,required TResult Function( CatalogType type,  String id,  String nameEn,  String nameAr,  bool isActive,  int sortOrder,  String? topicGroup,  String? nameNative,  String? flagEmoji,  String? flagUrl,  String? iconEmoji,  String? iconUrl,  bool? allowsCustomText,  String? audience,  List<int>? imageBytes,  String? imageFileName)  upsertRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _TabChanged():
return tabChanged(_that.type);case _SearchChanged():
return searchChanged(_that.query);case _ShowInactiveChanged():
return showInactiveChanged(_that.showInactive);case _UpsertRequested():
return upsertRequested(_that.type,_that.id,_that.nameEn,_that.nameAr,_that.isActive,_that.sortOrder,_that.topicGroup,_that.nameNative,_that.flagEmoji,_that.flagUrl,_that.iconEmoji,_that.iconUrl,_that.allowsCustomText,_that.audience,_that.imageBytes,_that.imageFileName);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( CatalogType type)?  tabChanged,TResult? Function( String query)?  searchChanged,TResult? Function( bool showInactive)?  showInactiveChanged,TResult? Function( CatalogType type,  String id,  String nameEn,  String nameAr,  bool isActive,  int sortOrder,  String? topicGroup,  String? nameNative,  String? flagEmoji,  String? flagUrl,  String? iconEmoji,  String? iconUrl,  bool? allowsCustomText,  String? audience,  List<int>? imageBytes,  String? imageFileName)?  upsertRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.type);case _SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case _ShowInactiveChanged() when showInactiveChanged != null:
return showInactiveChanged(_that.showInactive);case _UpsertRequested() when upsertRequested != null:
return upsertRequested(_that.type,_that.id,_that.nameEn,_that.nameAr,_that.isActive,_that.sortOrder,_that.topicGroup,_that.nameNative,_that.flagEmoji,_that.flagUrl,_that.iconEmoji,_that.iconUrl,_that.allowsCustomText,_that.audience,_that.imageBytes,_that.imageFileName);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements CatalogsEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CatalogsEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements CatalogsEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CatalogsEvent.refreshRequested()';
}


}




/// @nodoc


class _TabChanged implements CatalogsEvent {
  const _TabChanged(this.type);
  

 final  CatalogType type;

/// Create a copy of CatalogsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TabChangedCopyWith<_TabChanged> get copyWith => __$TabChangedCopyWithImpl<_TabChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TabChanged&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode => Object.hash(runtimeType,type);

@override
String toString() {
  return 'CatalogsEvent.tabChanged(type: $type)';
}


}

/// @nodoc
abstract mixin class _$TabChangedCopyWith<$Res> implements $CatalogsEventCopyWith<$Res> {
  factory _$TabChangedCopyWith(_TabChanged value, $Res Function(_TabChanged) _then) = __$TabChangedCopyWithImpl;
@useResult
$Res call({
 CatalogType type
});




}
/// @nodoc
class __$TabChangedCopyWithImpl<$Res>
    implements _$TabChangedCopyWith<$Res> {
  __$TabChangedCopyWithImpl(this._self, this._then);

  final _TabChanged _self;
  final $Res Function(_TabChanged) _then;

/// Create a copy of CatalogsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,}) {
  return _then(_TabChanged(
null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CatalogType,
  ));
}


}

/// @nodoc


class _SearchChanged implements CatalogsEvent {
  const _SearchChanged(this.query);
  

 final  String query;

/// Create a copy of CatalogsEvent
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
  return 'CatalogsEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchChangedCopyWith<$Res> implements $CatalogsEventCopyWith<$Res> {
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

/// Create a copy of CatalogsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ShowInactiveChanged implements CatalogsEvent {
  const _ShowInactiveChanged(this.showInactive);
  

 final  bool showInactive;

/// Create a copy of CatalogsEvent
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
  return 'CatalogsEvent.showInactiveChanged(showInactive: $showInactive)';
}


}

/// @nodoc
abstract mixin class _$ShowInactiveChangedCopyWith<$Res> implements $CatalogsEventCopyWith<$Res> {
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

/// Create a copy of CatalogsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? showInactive = null,}) {
  return _then(_ShowInactiveChanged(
null == showInactive ? _self.showInactive : showInactive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _UpsertRequested implements CatalogsEvent {
  const _UpsertRequested({required this.type, required this.id, required this.nameEn, required this.nameAr, required this.isActive, this.sortOrder = 0, this.topicGroup, this.nameNative, this.flagEmoji, this.flagUrl, this.iconEmoji, this.iconUrl, this.allowsCustomText, this.audience, final  List<int>? imageBytes, this.imageFileName}): _imageBytes = imageBytes;
  

 final  CatalogType type;
 final  String id;
 final  String nameEn;
 final  String nameAr;
 final  bool isActive;
@JsonKey() final  int sortOrder;
 final  String? topicGroup;
 final  String? nameNative;
 final  String? flagEmoji;
 final  String? flagUrl;
 final  String? iconEmoji;
 final  String? iconUrl;
 final  bool? allowsCustomText;
 final  String? audience;
 final  List<int>? _imageBytes;
 List<int>? get imageBytes {
  final value = _imageBytes;
  if (value == null) return null;
  if (_imageBytes is EqualUnmodifiableListView) return _imageBytes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  String? imageFileName;

/// Create a copy of CatalogsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpsertRequestedCopyWith<_UpsertRequested> get copyWith => __$UpsertRequestedCopyWithImpl<_UpsertRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpsertRequested&&(identical(other.type, type) || other.type == type)&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.topicGroup, topicGroup) || other.topicGroup == topicGroup)&&(identical(other.nameNative, nameNative) || other.nameNative == nameNative)&&(identical(other.flagEmoji, flagEmoji) || other.flagEmoji == flagEmoji)&&(identical(other.flagUrl, flagUrl) || other.flagUrl == flagUrl)&&(identical(other.iconEmoji, iconEmoji) || other.iconEmoji == iconEmoji)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.allowsCustomText, allowsCustomText) || other.allowsCustomText == allowsCustomText)&&(identical(other.audience, audience) || other.audience == audience)&&const DeepCollectionEquality().equals(other._imageBytes, _imageBytes)&&(identical(other.imageFileName, imageFileName) || other.imageFileName == imageFileName));
}


@override
int get hashCode => Object.hash(runtimeType,type,id,nameEn,nameAr,isActive,sortOrder,topicGroup,nameNative,flagEmoji,flagUrl,iconEmoji,iconUrl,allowsCustomText,audience,const DeepCollectionEquality().hash(_imageBytes),imageFileName);

@override
String toString() {
  return 'CatalogsEvent.upsertRequested(type: $type, id: $id, nameEn: $nameEn, nameAr: $nameAr, isActive: $isActive, sortOrder: $sortOrder, topicGroup: $topicGroup, nameNative: $nameNative, flagEmoji: $flagEmoji, flagUrl: $flagUrl, iconEmoji: $iconEmoji, iconUrl: $iconUrl, allowsCustomText: $allowsCustomText, audience: $audience, imageBytes: $imageBytes, imageFileName: $imageFileName)';
}


}

/// @nodoc
abstract mixin class _$UpsertRequestedCopyWith<$Res> implements $CatalogsEventCopyWith<$Res> {
  factory _$UpsertRequestedCopyWith(_UpsertRequested value, $Res Function(_UpsertRequested) _then) = __$UpsertRequestedCopyWithImpl;
@useResult
$Res call({
 CatalogType type, String id, String nameEn, String nameAr, bool isActive, int sortOrder, String? topicGroup, String? nameNative, String? flagEmoji, String? flagUrl, String? iconEmoji, String? iconUrl, bool? allowsCustomText, String? audience, List<int>? imageBytes, String? imageFileName
});




}
/// @nodoc
class __$UpsertRequestedCopyWithImpl<$Res>
    implements _$UpsertRequestedCopyWith<$Res> {
  __$UpsertRequestedCopyWithImpl(this._self, this._then);

  final _UpsertRequested _self;
  final $Res Function(_UpsertRequested) _then;

/// Create a copy of CatalogsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,Object? id = null,Object? nameEn = null,Object? nameAr = null,Object? isActive = null,Object? sortOrder = null,Object? topicGroup = freezed,Object? nameNative = freezed,Object? flagEmoji = freezed,Object? flagUrl = freezed,Object? iconEmoji = freezed,Object? iconUrl = freezed,Object? allowsCustomText = freezed,Object? audience = freezed,Object? imageBytes = freezed,Object? imageFileName = freezed,}) {
  return _then(_UpsertRequested(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as CatalogType,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,topicGroup: freezed == topicGroup ? _self.topicGroup : topicGroup // ignore: cast_nullable_to_non_nullable
as String?,nameNative: freezed == nameNative ? _self.nameNative : nameNative // ignore: cast_nullable_to_non_nullable
as String?,flagEmoji: freezed == flagEmoji ? _self.flagEmoji : flagEmoji // ignore: cast_nullable_to_non_nullable
as String?,flagUrl: freezed == flagUrl ? _self.flagUrl : flagUrl // ignore: cast_nullable_to_non_nullable
as String?,iconEmoji: freezed == iconEmoji ? _self.iconEmoji : iconEmoji // ignore: cast_nullable_to_non_nullable
as String?,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,allowsCustomText: freezed == allowsCustomText ? _self.allowsCustomText : allowsCustomText // ignore: cast_nullable_to_non_nullable
as bool?,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,imageBytes: freezed == imageBytes ? _self._imageBytes : imageBytes // ignore: cast_nullable_to_non_nullable
as List<int>?,imageFileName: freezed == imageFileName ? _self.imageFileName : imageFileName // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _ClearMessages implements CatalogsEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CatalogsEvent.clearMessages()';
}


}




// dart format on
