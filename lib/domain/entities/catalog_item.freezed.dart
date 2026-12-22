// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CatalogItem {

 String get id;@JsonKey(name: 'name_en') String get nameEn;@JsonKey(name: 'name_ar') String get nameAr;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'topic_group') String? get topicGroup;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'name_native') String? get nameNative;@JsonKey(name: 'flag_url') String? get flagUrl;@JsonKey(name: 'flag_emoji') String? get flagEmoji;@JsonKey(name: 'icon_emoji') String? get iconEmoji;@JsonKey(name: 'icon_url') String? get iconUrl;@JsonKey(name: 'sort_order') int get sortOrder;@JsonKey(name: 'allows_custom_text') bool get allowsCustomText; String? get audience;
/// Create a copy of CatalogItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogItemCopyWith<CatalogItem> get copyWith => _$CatalogItemCopyWithImpl<CatalogItem>(this as CatalogItem, _$identity);

  /// Serializes this CatalogItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogItem&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.topicGroup, topicGroup) || other.topicGroup == topicGroup)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.nameNative, nameNative) || other.nameNative == nameNative)&&(identical(other.flagUrl, flagUrl) || other.flagUrl == flagUrl)&&(identical(other.flagEmoji, flagEmoji) || other.flagEmoji == flagEmoji)&&(identical(other.iconEmoji, iconEmoji) || other.iconEmoji == iconEmoji)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.allowsCustomText, allowsCustomText) || other.allowsCustomText == allowsCustomText)&&(identical(other.audience, audience) || other.audience == audience));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameAr,isActive,topicGroup,imageUrl,nameNative,flagUrl,flagEmoji,iconEmoji,iconUrl,sortOrder,allowsCustomText,audience);

@override
String toString() {
  return 'CatalogItem(id: $id, nameEn: $nameEn, nameAr: $nameAr, isActive: $isActive, topicGroup: $topicGroup, imageUrl: $imageUrl, nameNative: $nameNative, flagUrl: $flagUrl, flagEmoji: $flagEmoji, iconEmoji: $iconEmoji, iconUrl: $iconUrl, sortOrder: $sortOrder, allowsCustomText: $allowsCustomText, audience: $audience)';
}


}

/// @nodoc
abstract mixin class $CatalogItemCopyWith<$Res>  {
  factory $CatalogItemCopyWith(CatalogItem value, $Res Function(CatalogItem) _then) = _$CatalogItemCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'name_en') String nameEn,@JsonKey(name: 'name_ar') String nameAr,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'topic_group') String? topicGroup,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'name_native') String? nameNative,@JsonKey(name: 'flag_url') String? flagUrl,@JsonKey(name: 'flag_emoji') String? flagEmoji,@JsonKey(name: 'icon_emoji') String? iconEmoji,@JsonKey(name: 'icon_url') String? iconUrl,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'allows_custom_text') bool allowsCustomText, String? audience
});




}
/// @nodoc
class _$CatalogItemCopyWithImpl<$Res>
    implements $CatalogItemCopyWith<$Res> {
  _$CatalogItemCopyWithImpl(this._self, this._then);

  final CatalogItem _self;
  final $Res Function(CatalogItem) _then;

/// Create a copy of CatalogItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameEn = null,Object? nameAr = null,Object? isActive = null,Object? topicGroup = freezed,Object? imageUrl = freezed,Object? nameNative = freezed,Object? flagUrl = freezed,Object? flagEmoji = freezed,Object? iconEmoji = freezed,Object? iconUrl = freezed,Object? sortOrder = null,Object? allowsCustomText = null,Object? audience = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,topicGroup: freezed == topicGroup ? _self.topicGroup : topicGroup // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,nameNative: freezed == nameNative ? _self.nameNative : nameNative // ignore: cast_nullable_to_non_nullable
as String?,flagUrl: freezed == flagUrl ? _self.flagUrl : flagUrl // ignore: cast_nullable_to_non_nullable
as String?,flagEmoji: freezed == flagEmoji ? _self.flagEmoji : flagEmoji // ignore: cast_nullable_to_non_nullable
as String?,iconEmoji: freezed == iconEmoji ? _self.iconEmoji : iconEmoji // ignore: cast_nullable_to_non_nullable
as String?,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,allowsCustomText: null == allowsCustomText ? _self.allowsCustomText : allowsCustomText // ignore: cast_nullable_to_non_nullable
as bool,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogItem].
extension CatalogItemPatterns on CatalogItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogItem value)  $default,){
final _that = this;
switch (_that) {
case _CatalogItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogItem value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'name_en')  String nameEn, @JsonKey(name: 'name_ar')  String nameAr, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'topic_group')  String? topicGroup, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'name_native')  String? nameNative, @JsonKey(name: 'flag_url')  String? flagUrl, @JsonKey(name: 'flag_emoji')  String? flagEmoji, @JsonKey(name: 'icon_emoji')  String? iconEmoji, @JsonKey(name: 'icon_url')  String? iconUrl, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'allows_custom_text')  bool allowsCustomText,  String? audience)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogItem() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameAr,_that.isActive,_that.topicGroup,_that.imageUrl,_that.nameNative,_that.flagUrl,_that.flagEmoji,_that.iconEmoji,_that.iconUrl,_that.sortOrder,_that.allowsCustomText,_that.audience);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'name_en')  String nameEn, @JsonKey(name: 'name_ar')  String nameAr, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'topic_group')  String? topicGroup, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'name_native')  String? nameNative, @JsonKey(name: 'flag_url')  String? flagUrl, @JsonKey(name: 'flag_emoji')  String? flagEmoji, @JsonKey(name: 'icon_emoji')  String? iconEmoji, @JsonKey(name: 'icon_url')  String? iconUrl, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'allows_custom_text')  bool allowsCustomText,  String? audience)  $default,) {final _that = this;
switch (_that) {
case _CatalogItem():
return $default(_that.id,_that.nameEn,_that.nameAr,_that.isActive,_that.topicGroup,_that.imageUrl,_that.nameNative,_that.flagUrl,_that.flagEmoji,_that.iconEmoji,_that.iconUrl,_that.sortOrder,_that.allowsCustomText,_that.audience);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'name_en')  String nameEn, @JsonKey(name: 'name_ar')  String nameAr, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'topic_group')  String? topicGroup, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'name_native')  String? nameNative, @JsonKey(name: 'flag_url')  String? flagUrl, @JsonKey(name: 'flag_emoji')  String? flagEmoji, @JsonKey(name: 'icon_emoji')  String? iconEmoji, @JsonKey(name: 'icon_url')  String? iconUrl, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'allows_custom_text')  bool allowsCustomText,  String? audience)?  $default,) {final _that = this;
switch (_that) {
case _CatalogItem() when $default != null:
return $default(_that.id,_that.nameEn,_that.nameAr,_that.isActive,_that.topicGroup,_that.imageUrl,_that.nameNative,_that.flagUrl,_that.flagEmoji,_that.iconEmoji,_that.iconUrl,_that.sortOrder,_that.allowsCustomText,_that.audience);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogItem extends CatalogItem {
  const _CatalogItem({required this.id, @JsonKey(name: 'name_en') required this.nameEn, @JsonKey(name: 'name_ar') required this.nameAr, @JsonKey(name: 'is_active') this.isActive = true, @JsonKey(name: 'topic_group') this.topicGroup, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'name_native') this.nameNative, @JsonKey(name: 'flag_url') this.flagUrl, @JsonKey(name: 'flag_emoji') this.flagEmoji, @JsonKey(name: 'icon_emoji') this.iconEmoji, @JsonKey(name: 'icon_url') this.iconUrl, @JsonKey(name: 'sort_order') this.sortOrder = 0, @JsonKey(name: 'allows_custom_text') this.allowsCustomText = false, this.audience}): super._();
  factory _CatalogItem.fromJson(Map<String, dynamic> json) => _$CatalogItemFromJson(json);

@override final  String id;
@override@JsonKey(name: 'name_en') final  String nameEn;
@override@JsonKey(name: 'name_ar') final  String nameAr;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'topic_group') final  String? topicGroup;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'name_native') final  String? nameNative;
@override@JsonKey(name: 'flag_url') final  String? flagUrl;
@override@JsonKey(name: 'flag_emoji') final  String? flagEmoji;
@override@JsonKey(name: 'icon_emoji') final  String? iconEmoji;
@override@JsonKey(name: 'icon_url') final  String? iconUrl;
@override@JsonKey(name: 'sort_order') final  int sortOrder;
@override@JsonKey(name: 'allows_custom_text') final  bool allowsCustomText;
@override final  String? audience;

/// Create a copy of CatalogItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogItemCopyWith<_CatalogItem> get copyWith => __$CatalogItemCopyWithImpl<_CatalogItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogItem&&(identical(other.id, id) || other.id == id)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.topicGroup, topicGroup) || other.topicGroup == topicGroup)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.nameNative, nameNative) || other.nameNative == nameNative)&&(identical(other.flagUrl, flagUrl) || other.flagUrl == flagUrl)&&(identical(other.flagEmoji, flagEmoji) || other.flagEmoji == flagEmoji)&&(identical(other.iconEmoji, iconEmoji) || other.iconEmoji == iconEmoji)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.allowsCustomText, allowsCustomText) || other.allowsCustomText == allowsCustomText)&&(identical(other.audience, audience) || other.audience == audience));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameEn,nameAr,isActive,topicGroup,imageUrl,nameNative,flagUrl,flagEmoji,iconEmoji,iconUrl,sortOrder,allowsCustomText,audience);

@override
String toString() {
  return 'CatalogItem(id: $id, nameEn: $nameEn, nameAr: $nameAr, isActive: $isActive, topicGroup: $topicGroup, imageUrl: $imageUrl, nameNative: $nameNative, flagUrl: $flagUrl, flagEmoji: $flagEmoji, iconEmoji: $iconEmoji, iconUrl: $iconUrl, sortOrder: $sortOrder, allowsCustomText: $allowsCustomText, audience: $audience)';
}


}

/// @nodoc
abstract mixin class _$CatalogItemCopyWith<$Res> implements $CatalogItemCopyWith<$Res> {
  factory _$CatalogItemCopyWith(_CatalogItem value, $Res Function(_CatalogItem) _then) = __$CatalogItemCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'name_en') String nameEn,@JsonKey(name: 'name_ar') String nameAr,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'topic_group') String? topicGroup,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'name_native') String? nameNative,@JsonKey(name: 'flag_url') String? flagUrl,@JsonKey(name: 'flag_emoji') String? flagEmoji,@JsonKey(name: 'icon_emoji') String? iconEmoji,@JsonKey(name: 'icon_url') String? iconUrl,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'allows_custom_text') bool allowsCustomText, String? audience
});




}
/// @nodoc
class __$CatalogItemCopyWithImpl<$Res>
    implements _$CatalogItemCopyWith<$Res> {
  __$CatalogItemCopyWithImpl(this._self, this._then);

  final _CatalogItem _self;
  final $Res Function(_CatalogItem) _then;

/// Create a copy of CatalogItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameEn = null,Object? nameAr = null,Object? isActive = null,Object? topicGroup = freezed,Object? imageUrl = freezed,Object? nameNative = freezed,Object? flagUrl = freezed,Object? flagEmoji = freezed,Object? iconEmoji = freezed,Object? iconUrl = freezed,Object? sortOrder = null,Object? allowsCustomText = null,Object? audience = freezed,}) {
  return _then(_CatalogItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,topicGroup: freezed == topicGroup ? _self.topicGroup : topicGroup // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,nameNative: freezed == nameNative ? _self.nameNative : nameNative // ignore: cast_nullable_to_non_nullable
as String?,flagUrl: freezed == flagUrl ? _self.flagUrl : flagUrl // ignore: cast_nullable_to_non_nullable
as String?,flagEmoji: freezed == flagEmoji ? _self.flagEmoji : flagEmoji // ignore: cast_nullable_to_non_nullable
as String?,iconEmoji: freezed == iconEmoji ? _self.iconEmoji : iconEmoji // ignore: cast_nullable_to_non_nullable
as String?,iconUrl: freezed == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String?,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,allowsCustomText: null == allowsCustomText ? _self.allowsCustomText : allowsCustomText // ignore: cast_nullable_to_non_nullable
as bool,audience: freezed == audience ? _self.audience : audience // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
