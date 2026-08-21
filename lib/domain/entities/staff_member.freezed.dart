// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_member.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StaffMember {

 String get id; String get email;@JsonKey(name: 'full_name') String get fullName; String get status;@JsonKey(name: 'role_keys') List<String> get roleKeys;@JsonKey(name: 'mfa_enabled') bool get mfaEnabled;@JsonKey(name: 'last_login_at') DateTime? get lastLoginAt;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of StaffMember
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffMemberCopyWith<StaffMember> get copyWith => _$StaffMemberCopyWithImpl<StaffMember>(this as StaffMember, _$identity);

  /// Serializes this StaffMember to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffMember&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.roleKeys, roleKeys)&&(identical(other.mfaEnabled, mfaEnabled) || other.mfaEnabled == mfaEnabled)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,status,const DeepCollectionEquality().hash(roleKeys),mfaEnabled,lastLoginAt,createdAt);

@override
String toString() {
  return 'StaffMember(id: $id, email: $email, fullName: $fullName, status: $status, roleKeys: $roleKeys, mfaEnabled: $mfaEnabled, lastLoginAt: $lastLoginAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $StaffMemberCopyWith<$Res>  {
  factory $StaffMemberCopyWith(StaffMember value, $Res Function(StaffMember) _then) = _$StaffMemberCopyWithImpl;
@useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName, String status,@JsonKey(name: 'role_keys') List<String> roleKeys,@JsonKey(name: 'mfa_enabled') bool mfaEnabled,@JsonKey(name: 'last_login_at') DateTime? lastLoginAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$StaffMemberCopyWithImpl<$Res>
    implements $StaffMemberCopyWith<$Res> {
  _$StaffMemberCopyWithImpl(this._self, this._then);

  final StaffMember _self;
  final $Res Function(StaffMember) _then;

/// Create a copy of StaffMember
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? status = null,Object? roleKeys = null,Object? mfaEnabled = null,Object? lastLoginAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,roleKeys: null == roleKeys ? _self.roleKeys : roleKeys // ignore: cast_nullable_to_non_nullable
as List<String>,mfaEnabled: null == mfaEnabled ? _self.mfaEnabled : mfaEnabled // ignore: cast_nullable_to_non_nullable
as bool,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffMember].
extension StaffMemberPatterns on StaffMember {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffMember value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffMember() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffMember value)  $default,){
final _that = this;
switch (_that) {
case _StaffMember():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffMember value)?  $default,){
final _that = this;
switch (_that) {
case _StaffMember() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName,  String status, @JsonKey(name: 'role_keys')  List<String> roleKeys, @JsonKey(name: 'mfa_enabled')  bool mfaEnabled, @JsonKey(name: 'last_login_at')  DateTime? lastLoginAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffMember() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.status,_that.roleKeys,_that.mfaEnabled,_that.lastLoginAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName,  String status, @JsonKey(name: 'role_keys')  List<String> roleKeys, @JsonKey(name: 'mfa_enabled')  bool mfaEnabled, @JsonKey(name: 'last_login_at')  DateTime? lastLoginAt, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _StaffMember():
return $default(_that.id,_that.email,_that.fullName,_that.status,_that.roleKeys,_that.mfaEnabled,_that.lastLoginAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName,  String status, @JsonKey(name: 'role_keys')  List<String> roleKeys, @JsonKey(name: 'mfa_enabled')  bool mfaEnabled, @JsonKey(name: 'last_login_at')  DateTime? lastLoginAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _StaffMember() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.status,_that.roleKeys,_that.mfaEnabled,_that.lastLoginAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffMember extends StaffMember {
  const _StaffMember({required this.id, required this.email, @JsonKey(name: 'full_name') required this.fullName, required this.status, @JsonKey(name: 'role_keys') final  List<String> roleKeys = const <String>[], @JsonKey(name: 'mfa_enabled') this.mfaEnabled = false, @JsonKey(name: 'last_login_at') this.lastLoginAt, @JsonKey(name: 'created_at') required this.createdAt}): _roleKeys = roleKeys,super._();
  factory _StaffMember.fromJson(Map<String, dynamic> json) => _$StaffMemberFromJson(json);

@override final  String id;
@override final  String email;
@override@JsonKey(name: 'full_name') final  String fullName;
@override final  String status;
 final  List<String> _roleKeys;
@override@JsonKey(name: 'role_keys') List<String> get roleKeys {
  if (_roleKeys is EqualUnmodifiableListView) return _roleKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roleKeys);
}

@override@JsonKey(name: 'mfa_enabled') final  bool mfaEnabled;
@override@JsonKey(name: 'last_login_at') final  DateTime? lastLoginAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of StaffMember
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffMemberCopyWith<_StaffMember> get copyWith => __$StaffMemberCopyWithImpl<_StaffMember>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffMemberToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffMember&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._roleKeys, _roleKeys)&&(identical(other.mfaEnabled, mfaEnabled) || other.mfaEnabled == mfaEnabled)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,status,const DeepCollectionEquality().hash(_roleKeys),mfaEnabled,lastLoginAt,createdAt);

@override
String toString() {
  return 'StaffMember(id: $id, email: $email, fullName: $fullName, status: $status, roleKeys: $roleKeys, mfaEnabled: $mfaEnabled, lastLoginAt: $lastLoginAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$StaffMemberCopyWith<$Res> implements $StaffMemberCopyWith<$Res> {
  factory _$StaffMemberCopyWith(_StaffMember value, $Res Function(_StaffMember) _then) = __$StaffMemberCopyWithImpl;
@override @useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName, String status,@JsonKey(name: 'role_keys') List<String> roleKeys,@JsonKey(name: 'mfa_enabled') bool mfaEnabled,@JsonKey(name: 'last_login_at') DateTime? lastLoginAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$StaffMemberCopyWithImpl<$Res>
    implements _$StaffMemberCopyWith<$Res> {
  __$StaffMemberCopyWithImpl(this._self, this._then);

  final _StaffMember _self;
  final $Res Function(_StaffMember) _then;

/// Create a copy of StaffMember
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? status = null,Object? roleKeys = null,Object? mfaEnabled = null,Object? lastLoginAt = freezed,Object? createdAt = null,}) {
  return _then(_StaffMember(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,roleKeys: null == roleKeys ? _self._roleKeys : roleKeys // ignore: cast_nullable_to_non_nullable
as List<String>,mfaEnabled: null == mfaEnabled ? _self.mfaEnabled : mfaEnabled // ignore: cast_nullable_to_non_nullable
as bool,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$StaffInviteResult {

 StaffMember get staff;@JsonKey(name: 'temporary_password') String get temporaryPassword;
/// Create a copy of StaffInviteResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffInviteResultCopyWith<StaffInviteResult> get copyWith => _$StaffInviteResultCopyWithImpl<StaffInviteResult>(this as StaffInviteResult, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffInviteResult&&(identical(other.staff, staff) || other.staff == staff)&&(identical(other.temporaryPassword, temporaryPassword) || other.temporaryPassword == temporaryPassword));
}


@override
int get hashCode => Object.hash(runtimeType,staff,temporaryPassword);

@override
String toString() {
  return 'StaffInviteResult(staff: $staff, temporaryPassword: $temporaryPassword)';
}


}

/// @nodoc
abstract mixin class $StaffInviteResultCopyWith<$Res>  {
  factory $StaffInviteResultCopyWith(StaffInviteResult value, $Res Function(StaffInviteResult) _then) = _$StaffInviteResultCopyWithImpl;
@useResult
$Res call({
 StaffMember staff,@JsonKey(name: 'temporary_password') String temporaryPassword
});


$StaffMemberCopyWith<$Res> get staff;

}
/// @nodoc
class _$StaffInviteResultCopyWithImpl<$Res>
    implements $StaffInviteResultCopyWith<$Res> {
  _$StaffInviteResultCopyWithImpl(this._self, this._then);

  final StaffInviteResult _self;
  final $Res Function(StaffInviteResult) _then;

/// Create a copy of StaffInviteResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? staff = null,Object? temporaryPassword = null,}) {
  return _then(_self.copyWith(
staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as StaffMember,temporaryPassword: null == temporaryPassword ? _self.temporaryPassword : temporaryPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of StaffInviteResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffMemberCopyWith<$Res> get staff {
  
  return $StaffMemberCopyWith<$Res>(_self.staff, (value) {
    return _then(_self.copyWith(staff: value));
  });
}
}


/// Adds pattern-matching-related methods to [StaffInviteResult].
extension StaffInviteResultPatterns on StaffInviteResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffInviteResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffInviteResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffInviteResult value)  $default,){
final _that = this;
switch (_that) {
case _StaffInviteResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffInviteResult value)?  $default,){
final _that = this;
switch (_that) {
case _StaffInviteResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StaffMember staff, @JsonKey(name: 'temporary_password')  String temporaryPassword)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffInviteResult() when $default != null:
return $default(_that.staff,_that.temporaryPassword);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StaffMember staff, @JsonKey(name: 'temporary_password')  String temporaryPassword)  $default,) {final _that = this;
switch (_that) {
case _StaffInviteResult():
return $default(_that.staff,_that.temporaryPassword);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StaffMember staff, @JsonKey(name: 'temporary_password')  String temporaryPassword)?  $default,) {final _that = this;
switch (_that) {
case _StaffInviteResult() when $default != null:
return $default(_that.staff,_that.temporaryPassword);case _:
  return null;

}
}

}

/// @nodoc


class _StaffInviteResult implements StaffInviteResult {
  const _StaffInviteResult({required this.staff, @JsonKey(name: 'temporary_password') required this.temporaryPassword});
  

@override final  StaffMember staff;
@override@JsonKey(name: 'temporary_password') final  String temporaryPassword;

/// Create a copy of StaffInviteResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffInviteResultCopyWith<_StaffInviteResult> get copyWith => __$StaffInviteResultCopyWithImpl<_StaffInviteResult>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffInviteResult&&(identical(other.staff, staff) || other.staff == staff)&&(identical(other.temporaryPassword, temporaryPassword) || other.temporaryPassword == temporaryPassword));
}


@override
int get hashCode => Object.hash(runtimeType,staff,temporaryPassword);

@override
String toString() {
  return 'StaffInviteResult(staff: $staff, temporaryPassword: $temporaryPassword)';
}


}

/// @nodoc
abstract mixin class _$StaffInviteResultCopyWith<$Res> implements $StaffInviteResultCopyWith<$Res> {
  factory _$StaffInviteResultCopyWith(_StaffInviteResult value, $Res Function(_StaffInviteResult) _then) = __$StaffInviteResultCopyWithImpl;
@override @useResult
$Res call({
 StaffMember staff,@JsonKey(name: 'temporary_password') String temporaryPassword
});


@override $StaffMemberCopyWith<$Res> get staff;

}
/// @nodoc
class __$StaffInviteResultCopyWithImpl<$Res>
    implements _$StaffInviteResultCopyWith<$Res> {
  __$StaffInviteResultCopyWithImpl(this._self, this._then);

  final _StaffInviteResult _self;
  final $Res Function(_StaffInviteResult) _then;

/// Create a copy of StaffInviteResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? staff = null,Object? temporaryPassword = null,}) {
  return _then(_StaffInviteResult(
staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as StaffMember,temporaryPassword: null == temporaryPassword ? _self.temporaryPassword : temporaryPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of StaffInviteResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StaffMemberCopyWith<$Res> get staff {
  
  return $StaffMemberCopyWith<$Res>(_self.staff, (value) {
    return _then(_self.copyWith(staff: value));
  });
}
}

// dart format on
