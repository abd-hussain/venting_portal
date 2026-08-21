// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cms_pages_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CmsPagesEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmsPagesEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CmsPagesEvent()';
}


}

/// @nodoc
class $CmsPagesEventCopyWith<$Res>  {
$CmsPagesEventCopyWith(CmsPagesEvent _, $Res Function(CmsPagesEvent) __);
}


/// Adds pattern-matching-related methods to [CmsPagesEvent].
extension CmsPagesEventPatterns on CmsPagesEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _StatusFilterChanged value)?  statusFilterChanged,TResult Function( _SearchChanged value)?  searchChanged,TResult Function( _CreateRequested value)?  createRequested,TResult Function( _UpdateRequested value)?  updateRequested,TResult Function( _PublishRequested value)?  publishRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _CreateRequested() when createRequested != null:
return createRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _PublishRequested() when publishRequested != null:
return publishRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _StatusFilterChanged value)  statusFilterChanged,required TResult Function( _SearchChanged value)  searchChanged,required TResult Function( _CreateRequested value)  createRequested,required TResult Function( _UpdateRequested value)  updateRequested,required TResult Function( _PublishRequested value)  publishRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _StatusFilterChanged():
return statusFilterChanged(_that);case _SearchChanged():
return searchChanged(_that);case _CreateRequested():
return createRequested(_that);case _UpdateRequested():
return updateRequested(_that);case _PublishRequested():
return publishRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _StatusFilterChanged value)?  statusFilterChanged,TResult? Function( _SearchChanged value)?  searchChanged,TResult? Function( _CreateRequested value)?  createRequested,TResult? Function( _UpdateRequested value)?  updateRequested,TResult? Function( _PublishRequested value)?  publishRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that);case _SearchChanged() when searchChanged != null:
return searchChanged(_that);case _CreateRequested() when createRequested != null:
return createRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _PublishRequested() when publishRequested != null:
return publishRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( CmsPageStatus? status)?  statusFilterChanged,TResult Function( String query)?  searchChanged,TResult Function( String slug,  String title,  String locale,  String bodyMarkdown)?  createRequested,TResult Function( String pageId,  String slug,  String title,  String locale,  String bodyMarkdown,  CmsPageStatus status)?  updateRequested,TResult Function( String pageId)?  publishRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that.status);case _SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case _CreateRequested() when createRequested != null:
return createRequested(_that.slug,_that.title,_that.locale,_that.bodyMarkdown);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.pageId,_that.slug,_that.title,_that.locale,_that.bodyMarkdown,_that.status);case _PublishRequested() when publishRequested != null:
return publishRequested(_that.pageId);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( CmsPageStatus? status)  statusFilterChanged,required TResult Function( String query)  searchChanged,required TResult Function( String slug,  String title,  String locale,  String bodyMarkdown)  createRequested,required TResult Function( String pageId,  String slug,  String title,  String locale,  String bodyMarkdown,  CmsPageStatus status)  updateRequested,required TResult Function( String pageId)  publishRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _StatusFilterChanged():
return statusFilterChanged(_that.status);case _SearchChanged():
return searchChanged(_that.query);case _CreateRequested():
return createRequested(_that.slug,_that.title,_that.locale,_that.bodyMarkdown);case _UpdateRequested():
return updateRequested(_that.pageId,_that.slug,_that.title,_that.locale,_that.bodyMarkdown,_that.status);case _PublishRequested():
return publishRequested(_that.pageId);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( CmsPageStatus? status)?  statusFilterChanged,TResult? Function( String query)?  searchChanged,TResult? Function( String slug,  String title,  String locale,  String bodyMarkdown)?  createRequested,TResult? Function( String pageId,  String slug,  String title,  String locale,  String bodyMarkdown,  CmsPageStatus status)?  updateRequested,TResult? Function( String pageId)?  publishRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that.status);case _SearchChanged() when searchChanged != null:
return searchChanged(_that.query);case _CreateRequested() when createRequested != null:
return createRequested(_that.slug,_that.title,_that.locale,_that.bodyMarkdown);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.pageId,_that.slug,_that.title,_that.locale,_that.bodyMarkdown,_that.status);case _PublishRequested() when publishRequested != null:
return publishRequested(_that.pageId);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements CmsPagesEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CmsPagesEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements CmsPagesEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CmsPagesEvent.refreshRequested()';
}


}




/// @nodoc


class _StatusFilterChanged implements CmsPagesEvent {
  const _StatusFilterChanged(this.status);
  

 final  CmsPageStatus? status;

/// Create a copy of CmsPagesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusFilterChangedCopyWith<_StatusFilterChanged> get copyWith => __$StatusFilterChangedCopyWithImpl<_StatusFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusFilterChanged&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'CmsPagesEvent.statusFilterChanged(status: $status)';
}


}

/// @nodoc
abstract mixin class _$StatusFilterChangedCopyWith<$Res> implements $CmsPagesEventCopyWith<$Res> {
  factory _$StatusFilterChangedCopyWith(_StatusFilterChanged value, $Res Function(_StatusFilterChanged) _then) = __$StatusFilterChangedCopyWithImpl;
@useResult
$Res call({
 CmsPageStatus? status
});




}
/// @nodoc
class __$StatusFilterChangedCopyWithImpl<$Res>
    implements _$StatusFilterChangedCopyWith<$Res> {
  __$StatusFilterChangedCopyWithImpl(this._self, this._then);

  final _StatusFilterChanged _self;
  final $Res Function(_StatusFilterChanged) _then;

/// Create a copy of CmsPagesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = freezed,}) {
  return _then(_StatusFilterChanged(
freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CmsPageStatus?,
  ));
}


}

/// @nodoc


class _SearchChanged implements CmsPagesEvent {
  const _SearchChanged(this.query);
  

 final  String query;

/// Create a copy of CmsPagesEvent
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
  return 'CmsPagesEvent.searchChanged(query: $query)';
}


}

/// @nodoc
abstract mixin class _$SearchChangedCopyWith<$Res> implements $CmsPagesEventCopyWith<$Res> {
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

/// Create a copy of CmsPagesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(_SearchChanged(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CreateRequested implements CmsPagesEvent {
  const _CreateRequested({required this.slug, required this.title, required this.locale, required this.bodyMarkdown});
  

 final  String slug;
 final  String title;
 final  String locale;
 final  String bodyMarkdown;

/// Create a copy of CmsPagesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateRequestedCopyWith<_CreateRequested> get copyWith => __$CreateRequestedCopyWithImpl<_CreateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateRequested&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.bodyMarkdown, bodyMarkdown) || other.bodyMarkdown == bodyMarkdown));
}


@override
int get hashCode => Object.hash(runtimeType,slug,title,locale,bodyMarkdown);

@override
String toString() {
  return 'CmsPagesEvent.createRequested(slug: $slug, title: $title, locale: $locale, bodyMarkdown: $bodyMarkdown)';
}


}

/// @nodoc
abstract mixin class _$CreateRequestedCopyWith<$Res> implements $CmsPagesEventCopyWith<$Res> {
  factory _$CreateRequestedCopyWith(_CreateRequested value, $Res Function(_CreateRequested) _then) = __$CreateRequestedCopyWithImpl;
@useResult
$Res call({
 String slug, String title, String locale, String bodyMarkdown
});




}
/// @nodoc
class __$CreateRequestedCopyWithImpl<$Res>
    implements _$CreateRequestedCopyWith<$Res> {
  __$CreateRequestedCopyWithImpl(this._self, this._then);

  final _CreateRequested _self;
  final $Res Function(_CreateRequested) _then;

/// Create a copy of CmsPagesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slug = null,Object? title = null,Object? locale = null,Object? bodyMarkdown = null,}) {
  return _then(_CreateRequested(
slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String,bodyMarkdown: null == bodyMarkdown ? _self.bodyMarkdown : bodyMarkdown // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateRequested implements CmsPagesEvent {
  const _UpdateRequested({required this.pageId, required this.slug, required this.title, required this.locale, required this.bodyMarkdown, required this.status});
  

 final  String pageId;
 final  String slug;
 final  String title;
 final  String locale;
 final  String bodyMarkdown;
 final  CmsPageStatus status;

/// Create a copy of CmsPagesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateRequestedCopyWith<_UpdateRequested> get copyWith => __$UpdateRequestedCopyWithImpl<_UpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateRequested&&(identical(other.pageId, pageId) || other.pageId == pageId)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.title, title) || other.title == title)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.bodyMarkdown, bodyMarkdown) || other.bodyMarkdown == bodyMarkdown)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,pageId,slug,title,locale,bodyMarkdown,status);

@override
String toString() {
  return 'CmsPagesEvent.updateRequested(pageId: $pageId, slug: $slug, title: $title, locale: $locale, bodyMarkdown: $bodyMarkdown, status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateRequestedCopyWith<$Res> implements $CmsPagesEventCopyWith<$Res> {
  factory _$UpdateRequestedCopyWith(_UpdateRequested value, $Res Function(_UpdateRequested) _then) = __$UpdateRequestedCopyWithImpl;
@useResult
$Res call({
 String pageId, String slug, String title, String locale, String bodyMarkdown, CmsPageStatus status
});




}
/// @nodoc
class __$UpdateRequestedCopyWithImpl<$Res>
    implements _$UpdateRequestedCopyWith<$Res> {
  __$UpdateRequestedCopyWithImpl(this._self, this._then);

  final _UpdateRequested _self;
  final $Res Function(_UpdateRequested) _then;

/// Create a copy of CmsPagesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pageId = null,Object? slug = null,Object? title = null,Object? locale = null,Object? bodyMarkdown = null,Object? status = null,}) {
  return _then(_UpdateRequested(
pageId: null == pageId ? _self.pageId : pageId // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as String,bodyMarkdown: null == bodyMarkdown ? _self.bodyMarkdown : bodyMarkdown // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CmsPageStatus,
  ));
}


}

/// @nodoc


class _PublishRequested implements CmsPagesEvent {
  const _PublishRequested(this.pageId);
  

 final  String pageId;

/// Create a copy of CmsPagesEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PublishRequestedCopyWith<_PublishRequested> get copyWith => __$PublishRequestedCopyWithImpl<_PublishRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PublishRequested&&(identical(other.pageId, pageId) || other.pageId == pageId));
}


@override
int get hashCode => Object.hash(runtimeType,pageId);

@override
String toString() {
  return 'CmsPagesEvent.publishRequested(pageId: $pageId)';
}


}

/// @nodoc
abstract mixin class _$PublishRequestedCopyWith<$Res> implements $CmsPagesEventCopyWith<$Res> {
  factory _$PublishRequestedCopyWith(_PublishRequested value, $Res Function(_PublishRequested) _then) = __$PublishRequestedCopyWithImpl;
@useResult
$Res call({
 String pageId
});




}
/// @nodoc
class __$PublishRequestedCopyWithImpl<$Res>
    implements _$PublishRequestedCopyWith<$Res> {
  __$PublishRequestedCopyWithImpl(this._self, this._then);

  final _PublishRequested _self;
  final $Res Function(_PublishRequested) _then;

/// Create a copy of CmsPagesEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pageId = null,}) {
  return _then(_PublishRequested(
null == pageId ? _self.pageId : pageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearMessages implements CmsPagesEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CmsPagesEvent.clearMessages()';
}


}




// dart format on
