// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'training_module.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrainingModule {

 String get id;@JsonKey(name: 'title_key') String get titleKey;@JsonKey(name: 'content_url') String get contentUrl;@JsonKey(name: 'sort_order') int get sortOrder;@JsonKey(name: 'is_active') bool get isActive;
/// Create a copy of TrainingModule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrainingModuleCopyWith<TrainingModule> get copyWith => _$TrainingModuleCopyWithImpl<TrainingModule>(this as TrainingModule, _$identity);

  /// Serializes this TrainingModule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrainingModule&&(identical(other.id, id) || other.id == id)&&(identical(other.titleKey, titleKey) || other.titleKey == titleKey)&&(identical(other.contentUrl, contentUrl) || other.contentUrl == contentUrl)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,titleKey,contentUrl,sortOrder,isActive);

@override
String toString() {
  return 'TrainingModule(id: $id, titleKey: $titleKey, contentUrl: $contentUrl, sortOrder: $sortOrder, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $TrainingModuleCopyWith<$Res>  {
  factory $TrainingModuleCopyWith(TrainingModule value, $Res Function(TrainingModule) _then) = _$TrainingModuleCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'title_key') String titleKey,@JsonKey(name: 'content_url') String contentUrl,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'is_active') bool isActive
});




}
/// @nodoc
class _$TrainingModuleCopyWithImpl<$Res>
    implements $TrainingModuleCopyWith<$Res> {
  _$TrainingModuleCopyWithImpl(this._self, this._then);

  final TrainingModule _self;
  final $Res Function(TrainingModule) _then;

/// Create a copy of TrainingModule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? titleKey = null,Object? contentUrl = null,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,contentUrl: null == contentUrl ? _self.contentUrl : contentUrl // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TrainingModule].
extension TrainingModulePatterns on TrainingModule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrainingModule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrainingModule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrainingModule value)  $default,){
final _that = this;
switch (_that) {
case _TrainingModule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrainingModule value)?  $default,){
final _that = this;
switch (_that) {
case _TrainingModule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'title_key')  String titleKey, @JsonKey(name: 'content_url')  String contentUrl, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'is_active')  bool isActive)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrainingModule() when $default != null:
return $default(_that.id,_that.titleKey,_that.contentUrl,_that.sortOrder,_that.isActive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'title_key')  String titleKey, @JsonKey(name: 'content_url')  String contentUrl, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'is_active')  bool isActive)  $default,) {final _that = this;
switch (_that) {
case _TrainingModule():
return $default(_that.id,_that.titleKey,_that.contentUrl,_that.sortOrder,_that.isActive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'title_key')  String titleKey, @JsonKey(name: 'content_url')  String contentUrl, @JsonKey(name: 'sort_order')  int sortOrder, @JsonKey(name: 'is_active')  bool isActive)?  $default,) {final _that = this;
switch (_that) {
case _TrainingModule() when $default != null:
return $default(_that.id,_that.titleKey,_that.contentUrl,_that.sortOrder,_that.isActive);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrainingModule implements TrainingModule {
  const _TrainingModule({required this.id, @JsonKey(name: 'title_key') required this.titleKey, @JsonKey(name: 'content_url') required this.contentUrl, @JsonKey(name: 'sort_order') this.sortOrder = 0, @JsonKey(name: 'is_active') this.isActive = true});
  factory _TrainingModule.fromJson(Map<String, dynamic> json) => _$TrainingModuleFromJson(json);

@override final  String id;
@override@JsonKey(name: 'title_key') final  String titleKey;
@override@JsonKey(name: 'content_url') final  String contentUrl;
@override@JsonKey(name: 'sort_order') final  int sortOrder;
@override@JsonKey(name: 'is_active') final  bool isActive;

/// Create a copy of TrainingModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrainingModuleCopyWith<_TrainingModule> get copyWith => __$TrainingModuleCopyWithImpl<_TrainingModule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrainingModuleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrainingModule&&(identical(other.id, id) || other.id == id)&&(identical(other.titleKey, titleKey) || other.titleKey == titleKey)&&(identical(other.contentUrl, contentUrl) || other.contentUrl == contentUrl)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,titleKey,contentUrl,sortOrder,isActive);

@override
String toString() {
  return 'TrainingModule(id: $id, titleKey: $titleKey, contentUrl: $contentUrl, sortOrder: $sortOrder, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class _$TrainingModuleCopyWith<$Res> implements $TrainingModuleCopyWith<$Res> {
  factory _$TrainingModuleCopyWith(_TrainingModule value, $Res Function(_TrainingModule) _then) = __$TrainingModuleCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'title_key') String titleKey,@JsonKey(name: 'content_url') String contentUrl,@JsonKey(name: 'sort_order') int sortOrder,@JsonKey(name: 'is_active') bool isActive
});




}
/// @nodoc
class __$TrainingModuleCopyWithImpl<$Res>
    implements _$TrainingModuleCopyWith<$Res> {
  __$TrainingModuleCopyWithImpl(this._self, this._then);

  final _TrainingModule _self;
  final $Res Function(_TrainingModule) _then;

/// Create a copy of TrainingModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? titleKey = null,Object? contentUrl = null,Object? sortOrder = null,Object? isActive = null,}) {
  return _then(_TrainingModule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleKey: null == titleKey ? _self.titleKey : titleKey // ignore: cast_nullable_to_non_nullable
as String,contentUrl: null == contentUrl ? _self.contentUrl : contentUrl // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
