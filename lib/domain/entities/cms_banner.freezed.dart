// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cms_banner.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CmsBanner {

 String get id; String get title; String get body;@JsonKey(name: 'cta_label') String? get ctaLabel;@JsonKey(name: 'cta_url') String? get ctaUrl; String get placement; String get audience;@JsonKey(name: 'starts_at') DateTime get startsAt;@JsonKey(name: 'ends_at') DateTime? get endsAt;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of CmsBanner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmsBannerCopyWith<CmsBanner> get copyWith => _$CmsBannerCopyWithImpl<CmsBanner>(this as CmsBanner, _$identity);

  /// Serializes this CmsBanner to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmsBanner&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.ctaLabel, ctaLabel) || other.ctaLabel == ctaLabel)&&(identical(other.ctaUrl, ctaUrl) || other.ctaUrl == ctaUrl)&&(identical(other.placement, placement) || other.placement == placement)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,body,ctaLabel,ctaUrl,placement,audience,startsAt,endsAt,isActive,createdAt);

@override
String toString() {
  return 'CmsBanner(id: $id, title: $title, body: $body, ctaLabel: $ctaLabel, ctaUrl: $ctaUrl, placement: $placement, audience: $audience, startsAt: $startsAt, endsAt: $endsAt, isActive: $isActive, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $CmsBannerCopyWith<$Res>  {
  factory $CmsBannerCopyWith(CmsBanner value, $Res Function(CmsBanner) _then) = _$CmsBannerCopyWithImpl;
@useResult
$Res call({
 String id, String title, String body,@JsonKey(name: 'cta_label') String? ctaLabel,@JsonKey(name: 'cta_url') String? ctaUrl, String placement, String audience,@JsonKey(name: 'starts_at') DateTime startsAt,@JsonKey(name: 'ends_at') DateTime? endsAt,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$CmsBannerCopyWithImpl<$Res>
    implements $CmsBannerCopyWith<$Res> {
  _$CmsBannerCopyWithImpl(this._self, this._then);

  final CmsBanner _self;
  final $Res Function(CmsBanner) _then;

/// Create a copy of CmsBanner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? body = null,Object? ctaLabel = freezed,Object? ctaUrl = freezed,Object? placement = null,Object? audience = null,Object? startsAt = null,Object? endsAt = freezed,Object? isActive = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,ctaLabel: freezed == ctaLabel ? _self.ctaLabel : ctaLabel // ignore: cast_nullable_to_non_nullable
as String?,ctaUrl: freezed == ctaUrl ? _self.ctaUrl : ctaUrl // ignore: cast_nullable_to_non_nullable
as String?,placement: null == placement ? _self.placement : placement // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [CmsBanner].
extension CmsBannerPatterns on CmsBanner {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmsBanner value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmsBanner() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmsBanner value)  $default,){
final _that = this;
switch (_that) {
case _CmsBanner():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmsBanner value)?  $default,){
final _that = this;
switch (_that) {
case _CmsBanner() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String body, @JsonKey(name: 'cta_label')  String? ctaLabel, @JsonKey(name: 'cta_url')  String? ctaUrl,  String placement,  String audience, @JsonKey(name: 'starts_at')  DateTime startsAt, @JsonKey(name: 'ends_at')  DateTime? endsAt, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmsBanner() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.ctaLabel,_that.ctaUrl,_that.placement,_that.audience,_that.startsAt,_that.endsAt,_that.isActive,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String body, @JsonKey(name: 'cta_label')  String? ctaLabel, @JsonKey(name: 'cta_url')  String? ctaUrl,  String placement,  String audience, @JsonKey(name: 'starts_at')  DateTime startsAt, @JsonKey(name: 'ends_at')  DateTime? endsAt, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _CmsBanner():
return $default(_that.id,_that.title,_that.body,_that.ctaLabel,_that.ctaUrl,_that.placement,_that.audience,_that.startsAt,_that.endsAt,_that.isActive,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String body, @JsonKey(name: 'cta_label')  String? ctaLabel, @JsonKey(name: 'cta_url')  String? ctaUrl,  String placement,  String audience, @JsonKey(name: 'starts_at')  DateTime startsAt, @JsonKey(name: 'ends_at')  DateTime? endsAt, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _CmsBanner() when $default != null:
return $default(_that.id,_that.title,_that.body,_that.ctaLabel,_that.ctaUrl,_that.placement,_that.audience,_that.startsAt,_that.endsAt,_that.isActive,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CmsBanner extends CmsBanner {
  const _CmsBanner({required this.id, required this.title, required this.body, @JsonKey(name: 'cta_label') this.ctaLabel, @JsonKey(name: 'cta_url') this.ctaUrl, required this.placement, this.audience = 'all', @JsonKey(name: 'starts_at') required this.startsAt, @JsonKey(name: 'ends_at') this.endsAt, @JsonKey(name: 'is_active') this.isActive = true, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _CmsBanner.fromJson(Map<String, dynamic> json) => _$CmsBannerFromJson(json);

@override final  String id;
@override final  String title;
@override final  String body;
@override@JsonKey(name: 'cta_label') final  String? ctaLabel;
@override@JsonKey(name: 'cta_url') final  String? ctaUrl;
@override final  String placement;
@override@JsonKey() final  String audience;
@override@JsonKey(name: 'starts_at') final  DateTime startsAt;
@override@JsonKey(name: 'ends_at') final  DateTime? endsAt;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of CmsBanner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmsBannerCopyWith<_CmsBanner> get copyWith => __$CmsBannerCopyWithImpl<_CmsBanner>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CmsBannerToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmsBanner&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.ctaLabel, ctaLabel) || other.ctaLabel == ctaLabel)&&(identical(other.ctaUrl, ctaUrl) || other.ctaUrl == ctaUrl)&&(identical(other.placement, placement) || other.placement == placement)&&(identical(other.audience, audience) || other.audience == audience)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,body,ctaLabel,ctaUrl,placement,audience,startsAt,endsAt,isActive,createdAt);

@override
String toString() {
  return 'CmsBanner(id: $id, title: $title, body: $body, ctaLabel: $ctaLabel, ctaUrl: $ctaUrl, placement: $placement, audience: $audience, startsAt: $startsAt, endsAt: $endsAt, isActive: $isActive, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$CmsBannerCopyWith<$Res> implements $CmsBannerCopyWith<$Res> {
  factory _$CmsBannerCopyWith(_CmsBanner value, $Res Function(_CmsBanner) _then) = __$CmsBannerCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String body,@JsonKey(name: 'cta_label') String? ctaLabel,@JsonKey(name: 'cta_url') String? ctaUrl, String placement, String audience,@JsonKey(name: 'starts_at') DateTime startsAt,@JsonKey(name: 'ends_at') DateTime? endsAt,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$CmsBannerCopyWithImpl<$Res>
    implements _$CmsBannerCopyWith<$Res> {
  __$CmsBannerCopyWithImpl(this._self, this._then);

  final _CmsBanner _self;
  final $Res Function(_CmsBanner) _then;

/// Create a copy of CmsBanner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? body = null,Object? ctaLabel = freezed,Object? ctaUrl = freezed,Object? placement = null,Object? audience = null,Object? startsAt = null,Object? endsAt = freezed,Object? isActive = null,Object? createdAt = null,}) {
  return _then(_CmsBanner(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,ctaLabel: freezed == ctaLabel ? _self.ctaLabel : ctaLabel // ignore: cast_nullable_to_non_nullable
as String?,ctaUrl: freezed == ctaUrl ? _self.ctaUrl : ctaUrl // ignore: cast_nullable_to_non_nullable
as String?,placement: null == placement ? _self.placement : placement // ignore: cast_nullable_to_non_nullable
as String,audience: null == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
