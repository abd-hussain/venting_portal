// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_role.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminRole {

 String get id; String get key; String get name; String? get description;@JsonKey(name: 'permission_keys') List<String> get permissionKeys;
/// Create a copy of AdminRole
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminRoleCopyWith<AdminRole> get copyWith => _$AdminRoleCopyWithImpl<AdminRole>(this as AdminRole, _$identity);

  /// Serializes this AdminRole to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminRole&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.permissionKeys, permissionKeys));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,key,name,description,const DeepCollectionEquality().hash(permissionKeys));

@override
String toString() {
  return 'AdminRole(id: $id, key: $key, name: $name, description: $description, permissionKeys: $permissionKeys)';
}


}

/// @nodoc
abstract mixin class $AdminRoleCopyWith<$Res>  {
  factory $AdminRoleCopyWith(AdminRole value, $Res Function(AdminRole) _then) = _$AdminRoleCopyWithImpl;
@useResult
$Res call({
 String id, String key, String name, String? description,@JsonKey(name: 'permission_keys') List<String> permissionKeys
});




}
/// @nodoc
class _$AdminRoleCopyWithImpl<$Res>
    implements $AdminRoleCopyWith<$Res> {
  _$AdminRoleCopyWithImpl(this._self, this._then);

  final AdminRole _self;
  final $Res Function(AdminRole) _then;

/// Create a copy of AdminRole
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? key = null,Object? name = null,Object? description = freezed,Object? permissionKeys = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,permissionKeys: null == permissionKeys ? _self.permissionKeys : permissionKeys // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminRole].
extension AdminRolePatterns on AdminRole {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminRole value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminRole() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminRole value)  $default,){
final _that = this;
switch (_that) {
case _AdminRole():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminRole value)?  $default,){
final _that = this;
switch (_that) {
case _AdminRole() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String key,  String name,  String? description, @JsonKey(name: 'permission_keys')  List<String> permissionKeys)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminRole() when $default != null:
return $default(_that.id,_that.key,_that.name,_that.description,_that.permissionKeys);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String key,  String name,  String? description, @JsonKey(name: 'permission_keys')  List<String> permissionKeys)  $default,) {final _that = this;
switch (_that) {
case _AdminRole():
return $default(_that.id,_that.key,_that.name,_that.description,_that.permissionKeys);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String key,  String name,  String? description, @JsonKey(name: 'permission_keys')  List<String> permissionKeys)?  $default,) {final _that = this;
switch (_that) {
case _AdminRole() when $default != null:
return $default(_that.id,_that.key,_that.name,_that.description,_that.permissionKeys);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminRole implements AdminRole {
  const _AdminRole({required this.id, required this.key, required this.name, this.description, @JsonKey(name: 'permission_keys') final  List<String> permissionKeys = const <String>[]}): _permissionKeys = permissionKeys;
  factory _AdminRole.fromJson(Map<String, dynamic> json) => _$AdminRoleFromJson(json);

@override final  String id;
@override final  String key;
@override final  String name;
@override final  String? description;
 final  List<String> _permissionKeys;
@override@JsonKey(name: 'permission_keys') List<String> get permissionKeys {
  if (_permissionKeys is EqualUnmodifiableListView) return _permissionKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissionKeys);
}


/// Create a copy of AdminRole
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminRoleCopyWith<_AdminRole> get copyWith => __$AdminRoleCopyWithImpl<_AdminRole>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminRoleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminRole&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._permissionKeys, _permissionKeys));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,key,name,description,const DeepCollectionEquality().hash(_permissionKeys));

@override
String toString() {
  return 'AdminRole(id: $id, key: $key, name: $name, description: $description, permissionKeys: $permissionKeys)';
}


}

/// @nodoc
abstract mixin class _$AdminRoleCopyWith<$Res> implements $AdminRoleCopyWith<$Res> {
  factory _$AdminRoleCopyWith(_AdminRole value, $Res Function(_AdminRole) _then) = __$AdminRoleCopyWithImpl;
@override @useResult
$Res call({
 String id, String key, String name, String? description,@JsonKey(name: 'permission_keys') List<String> permissionKeys
});




}
/// @nodoc
class __$AdminRoleCopyWithImpl<$Res>
    implements _$AdminRoleCopyWith<$Res> {
  __$AdminRoleCopyWithImpl(this._self, this._then);

  final _AdminRole _self;
  final $Res Function(_AdminRole) _then;

/// Create a copy of AdminRole
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? key = null,Object? name = null,Object? description = freezed,Object? permissionKeys = null,}) {
  return _then(_AdminRole(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,permissionKeys: null == permissionKeys ? _self._permissionKeys : permissionKeys // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$AdminPermissionItem {

 String get id; String get key; String? get description;
/// Create a copy of AdminPermissionItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminPermissionItemCopyWith<AdminPermissionItem> get copyWith => _$AdminPermissionItemCopyWithImpl<AdminPermissionItem>(this as AdminPermissionItem, _$identity);

  /// Serializes this AdminPermissionItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminPermissionItem&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,key,description);

@override
String toString() {
  return 'AdminPermissionItem(id: $id, key: $key, description: $description)';
}


}

/// @nodoc
abstract mixin class $AdminPermissionItemCopyWith<$Res>  {
  factory $AdminPermissionItemCopyWith(AdminPermissionItem value, $Res Function(AdminPermissionItem) _then) = _$AdminPermissionItemCopyWithImpl;
@useResult
$Res call({
 String id, String key, String? description
});




}
/// @nodoc
class _$AdminPermissionItemCopyWithImpl<$Res>
    implements $AdminPermissionItemCopyWith<$Res> {
  _$AdminPermissionItemCopyWithImpl(this._self, this._then);

  final AdminPermissionItem _self;
  final $Res Function(AdminPermissionItem) _then;

/// Create a copy of AdminPermissionItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? key = null,Object? description = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminPermissionItem].
extension AdminPermissionItemPatterns on AdminPermissionItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminPermissionItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminPermissionItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminPermissionItem value)  $default,){
final _that = this;
switch (_that) {
case _AdminPermissionItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminPermissionItem value)?  $default,){
final _that = this;
switch (_that) {
case _AdminPermissionItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String key,  String? description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminPermissionItem() when $default != null:
return $default(_that.id,_that.key,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String key,  String? description)  $default,) {final _that = this;
switch (_that) {
case _AdminPermissionItem():
return $default(_that.id,_that.key,_that.description);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String key,  String? description)?  $default,) {final _that = this;
switch (_that) {
case _AdminPermissionItem() when $default != null:
return $default(_that.id,_that.key,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminPermissionItem implements AdminPermissionItem {
  const _AdminPermissionItem({required this.id, required this.key, this.description});
  factory _AdminPermissionItem.fromJson(Map<String, dynamic> json) => _$AdminPermissionItemFromJson(json);

@override final  String id;
@override final  String key;
@override final  String? description;

/// Create a copy of AdminPermissionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminPermissionItemCopyWith<_AdminPermissionItem> get copyWith => __$AdminPermissionItemCopyWithImpl<_AdminPermissionItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminPermissionItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminPermissionItem&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,key,description);

@override
String toString() {
  return 'AdminPermissionItem(id: $id, key: $key, description: $description)';
}


}

/// @nodoc
abstract mixin class _$AdminPermissionItemCopyWith<$Res> implements $AdminPermissionItemCopyWith<$Res> {
  factory _$AdminPermissionItemCopyWith(_AdminPermissionItem value, $Res Function(_AdminPermissionItem) _then) = __$AdminPermissionItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String key, String? description
});




}
/// @nodoc
class __$AdminPermissionItemCopyWithImpl<$Res>
    implements _$AdminPermissionItemCopyWith<$Res> {
  __$AdminPermissionItemCopyWithImpl(this._self, this._then);

  final _AdminPermissionItem _self;
  final $Res Function(_AdminPermissionItem) _then;

/// Create a copy of AdminPermissionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? key = null,Object? description = freezed,}) {
  return _then(_AdminPermissionItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
