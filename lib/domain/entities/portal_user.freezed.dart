// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'portal_user.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PortalUser {

 String get id; String get email; String get role;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'registration_complete') bool get registrationComplete;@JsonKey(name: 'suspended_until') DateTime? get suspendedUntil;@JsonKey(name: 'last_login_at') DateTime? get lastLoginAt;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of PortalUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PortalUserCopyWith<PortalUser> get copyWith => _$PortalUserCopyWithImpl<PortalUser>(this as PortalUser, _$identity);

  /// Serializes this PortalUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PortalUser&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.registrationComplete, registrationComplete) || other.registrationComplete == registrationComplete)&&(identical(other.suspendedUntil, suspendedUntil) || other.suspendedUntil == suspendedUntil)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,role,isActive,registrationComplete,suspendedUntil,lastLoginAt,createdAt);

@override
String toString() {
  return 'PortalUser(id: $id, email: $email, role: $role, isActive: $isActive, registrationComplete: $registrationComplete, suspendedUntil: $suspendedUntil, lastLoginAt: $lastLoginAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $PortalUserCopyWith<$Res>  {
  factory $PortalUserCopyWith(PortalUser value, $Res Function(PortalUser) _then) = _$PortalUserCopyWithImpl;
@useResult
$Res call({
 String id, String email, String role,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'registration_complete') bool registrationComplete,@JsonKey(name: 'suspended_until') DateTime? suspendedUntil,@JsonKey(name: 'last_login_at') DateTime? lastLoginAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$PortalUserCopyWithImpl<$Res>
    implements $PortalUserCopyWith<$Res> {
  _$PortalUserCopyWithImpl(this._self, this._then);

  final PortalUser _self;
  final $Res Function(PortalUser) _then;

/// Create a copy of PortalUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? role = null,Object? isActive = null,Object? registrationComplete = null,Object? suspendedUntil = freezed,Object? lastLoginAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,registrationComplete: null == registrationComplete ? _self.registrationComplete : registrationComplete // ignore: cast_nullable_to_non_nullable
as bool,suspendedUntil: freezed == suspendedUntil ? _self.suspendedUntil : suspendedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PortalUser].
extension PortalUserPatterns on PortalUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PortalUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PortalUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PortalUser value)  $default,){
final _that = this;
switch (_that) {
case _PortalUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PortalUser value)?  $default,){
final _that = this;
switch (_that) {
case _PortalUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String role, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'registration_complete')  bool registrationComplete, @JsonKey(name: 'suspended_until')  DateTime? suspendedUntil, @JsonKey(name: 'last_login_at')  DateTime? lastLoginAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PortalUser() when $default != null:
return $default(_that.id,_that.email,_that.role,_that.isActive,_that.registrationComplete,_that.suspendedUntil,_that.lastLoginAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String role, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'registration_complete')  bool registrationComplete, @JsonKey(name: 'suspended_until')  DateTime? suspendedUntil, @JsonKey(name: 'last_login_at')  DateTime? lastLoginAt, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _PortalUser():
return $default(_that.id,_that.email,_that.role,_that.isActive,_that.registrationComplete,_that.suspendedUntil,_that.lastLoginAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String role, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'registration_complete')  bool registrationComplete, @JsonKey(name: 'suspended_until')  DateTime? suspendedUntil, @JsonKey(name: 'last_login_at')  DateTime? lastLoginAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _PortalUser() when $default != null:
return $default(_that.id,_that.email,_that.role,_that.isActive,_that.registrationComplete,_that.suspendedUntil,_that.lastLoginAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PortalUser extends PortalUser {
  const _PortalUser({required this.id, required this.email, required this.role, @JsonKey(name: 'is_active') required this.isActive, @JsonKey(name: 'registration_complete') this.registrationComplete = false, @JsonKey(name: 'suspended_until') this.suspendedUntil, @JsonKey(name: 'last_login_at') this.lastLoginAt, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _PortalUser.fromJson(Map<String, dynamic> json) => _$PortalUserFromJson(json);

@override final  String id;
@override final  String email;
@override final  String role;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'registration_complete') final  bool registrationComplete;
@override@JsonKey(name: 'suspended_until') final  DateTime? suspendedUntil;
@override@JsonKey(name: 'last_login_at') final  DateTime? lastLoginAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of PortalUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PortalUserCopyWith<_PortalUser> get copyWith => __$PortalUserCopyWithImpl<_PortalUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PortalUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PortalUser&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.registrationComplete, registrationComplete) || other.registrationComplete == registrationComplete)&&(identical(other.suspendedUntil, suspendedUntil) || other.suspendedUntil == suspendedUntil)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,role,isActive,registrationComplete,suspendedUntil,lastLoginAt,createdAt);

@override
String toString() {
  return 'PortalUser(id: $id, email: $email, role: $role, isActive: $isActive, registrationComplete: $registrationComplete, suspendedUntil: $suspendedUntil, lastLoginAt: $lastLoginAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$PortalUserCopyWith<$Res> implements $PortalUserCopyWith<$Res> {
  factory _$PortalUserCopyWith(_PortalUser value, $Res Function(_PortalUser) _then) = __$PortalUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String role,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'registration_complete') bool registrationComplete,@JsonKey(name: 'suspended_until') DateTime? suspendedUntil,@JsonKey(name: 'last_login_at') DateTime? lastLoginAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$PortalUserCopyWithImpl<$Res>
    implements _$PortalUserCopyWith<$Res> {
  __$PortalUserCopyWithImpl(this._self, this._then);

  final _PortalUser _self;
  final $Res Function(_PortalUser) _then;

/// Create a copy of PortalUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? role = null,Object? isActive = null,Object? registrationComplete = null,Object? suspendedUntil = freezed,Object? lastLoginAt = freezed,Object? createdAt = null,}) {
  return _then(_PortalUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,registrationComplete: null == registrationComplete ? _self.registrationComplete : registrationComplete // ignore: cast_nullable_to_non_nullable
as bool,suspendedUntil: freezed == suspendedUntil ? _self.suspendedUntil : suspendedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$UserModerationEntry {

 String get id; String get action; String get reason;@JsonKey(name: 'starts_at') DateTime? get startsAt;@JsonKey(name: 'ends_at') DateTime? get endsAt;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of UserModerationEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModerationEntryCopyWith<UserModerationEntry> get copyWith => _$UserModerationEntryCopyWithImpl<UserModerationEntry>(this as UserModerationEntry, _$identity);

  /// Serializes this UserModerationEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModerationEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.action, action) || other.action == action)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,action,reason,startsAt,endsAt,createdAt);

@override
String toString() {
  return 'UserModerationEntry(id: $id, action: $action, reason: $reason, startsAt: $startsAt, endsAt: $endsAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $UserModerationEntryCopyWith<$Res>  {
  factory $UserModerationEntryCopyWith(UserModerationEntry value, $Res Function(UserModerationEntry) _then) = _$UserModerationEntryCopyWithImpl;
@useResult
$Res call({
 String id, String action, String reason,@JsonKey(name: 'starts_at') DateTime? startsAt,@JsonKey(name: 'ends_at') DateTime? endsAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$UserModerationEntryCopyWithImpl<$Res>
    implements $UserModerationEntryCopyWith<$Res> {
  _$UserModerationEntryCopyWithImpl(this._self, this._then);

  final UserModerationEntry _self;
  final $Res Function(UserModerationEntry) _then;

/// Create a copy of UserModerationEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? action = null,Object? reason = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [UserModerationEntry].
extension UserModerationEntryPatterns on UserModerationEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModerationEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModerationEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModerationEntry value)  $default,){
final _that = this;
switch (_that) {
case _UserModerationEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModerationEntry value)?  $default,){
final _that = this;
switch (_that) {
case _UserModerationEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String action,  String reason, @JsonKey(name: 'starts_at')  DateTime? startsAt, @JsonKey(name: 'ends_at')  DateTime? endsAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserModerationEntry() when $default != null:
return $default(_that.id,_that.action,_that.reason,_that.startsAt,_that.endsAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String action,  String reason, @JsonKey(name: 'starts_at')  DateTime? startsAt, @JsonKey(name: 'ends_at')  DateTime? endsAt, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _UserModerationEntry():
return $default(_that.id,_that.action,_that.reason,_that.startsAt,_that.endsAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String action,  String reason, @JsonKey(name: 'starts_at')  DateTime? startsAt, @JsonKey(name: 'ends_at')  DateTime? endsAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _UserModerationEntry() when $default != null:
return $default(_that.id,_that.action,_that.reason,_that.startsAt,_that.endsAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModerationEntry implements UserModerationEntry {
  const _UserModerationEntry({required this.id, required this.action, required this.reason, @JsonKey(name: 'starts_at') this.startsAt, @JsonKey(name: 'ends_at') this.endsAt, @JsonKey(name: 'created_at') required this.createdAt});
  factory _UserModerationEntry.fromJson(Map<String, dynamic> json) => _$UserModerationEntryFromJson(json);

@override final  String id;
@override final  String action;
@override final  String reason;
@override@JsonKey(name: 'starts_at') final  DateTime? startsAt;
@override@JsonKey(name: 'ends_at') final  DateTime? endsAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of UserModerationEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModerationEntryCopyWith<_UserModerationEntry> get copyWith => __$UserModerationEntryCopyWithImpl<_UserModerationEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModerationEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModerationEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.action, action) || other.action == action)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,action,reason,startsAt,endsAt,createdAt);

@override
String toString() {
  return 'UserModerationEntry(id: $id, action: $action, reason: $reason, startsAt: $startsAt, endsAt: $endsAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$UserModerationEntryCopyWith<$Res> implements $UserModerationEntryCopyWith<$Res> {
  factory _$UserModerationEntryCopyWith(_UserModerationEntry value, $Res Function(_UserModerationEntry) _then) = __$UserModerationEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String action, String reason,@JsonKey(name: 'starts_at') DateTime? startsAt,@JsonKey(name: 'ends_at') DateTime? endsAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$UserModerationEntryCopyWithImpl<$Res>
    implements _$UserModerationEntryCopyWith<$Res> {
  __$UserModerationEntryCopyWithImpl(this._self, this._then);

  final _UserModerationEntry _self;
  final $Res Function(_UserModerationEntry) _then;

/// Create a copy of UserModerationEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? action = null,Object? reason = null,Object? startsAt = freezed,Object? endsAt = freezed,Object? createdAt = null,}) {
  return _then(_UserModerationEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,startsAt: freezed == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$UserDossier {

 String get id; String get email; String get role;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'registration_complete') bool get registrationComplete;@JsonKey(name: 'suspended_until') DateTime? get suspendedUntil;@JsonKey(name: 'last_login_at') DateTime? get lastLoginAt;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(fromJson: _profileFromJson, toJson: _profileToJson) Map<String, dynamic>? get profile;@JsonKey(name: 'session_count') int get sessionCount;@JsonKey(name: 'refresh_token_count') int get refreshTokenCount;@JsonKey(name: 'moderation_actions') List<UserModerationEntry> get moderationActions;
/// Create a copy of UserDossier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserDossierCopyWith<UserDossier> get copyWith => _$UserDossierCopyWithImpl<UserDossier>(this as UserDossier, _$identity);

  /// Serializes this UserDossier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserDossier&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.registrationComplete, registrationComplete) || other.registrationComplete == registrationComplete)&&(identical(other.suspendedUntil, suspendedUntil) || other.suspendedUntil == suspendedUntil)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.profile, profile)&&(identical(other.sessionCount, sessionCount) || other.sessionCount == sessionCount)&&(identical(other.refreshTokenCount, refreshTokenCount) || other.refreshTokenCount == refreshTokenCount)&&const DeepCollectionEquality().equals(other.moderationActions, moderationActions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,role,isActive,registrationComplete,suspendedUntil,lastLoginAt,createdAt,const DeepCollectionEquality().hash(profile),sessionCount,refreshTokenCount,const DeepCollectionEquality().hash(moderationActions));

@override
String toString() {
  return 'UserDossier(id: $id, email: $email, role: $role, isActive: $isActive, registrationComplete: $registrationComplete, suspendedUntil: $suspendedUntil, lastLoginAt: $lastLoginAt, createdAt: $createdAt, profile: $profile, sessionCount: $sessionCount, refreshTokenCount: $refreshTokenCount, moderationActions: $moderationActions)';
}


}

/// @nodoc
abstract mixin class $UserDossierCopyWith<$Res>  {
  factory $UserDossierCopyWith(UserDossier value, $Res Function(UserDossier) _then) = _$UserDossierCopyWithImpl;
@useResult
$Res call({
 String id, String email, String role,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'registration_complete') bool registrationComplete,@JsonKey(name: 'suspended_until') DateTime? suspendedUntil,@JsonKey(name: 'last_login_at') DateTime? lastLoginAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(fromJson: _profileFromJson, toJson: _profileToJson) Map<String, dynamic>? profile,@JsonKey(name: 'session_count') int sessionCount,@JsonKey(name: 'refresh_token_count') int refreshTokenCount,@JsonKey(name: 'moderation_actions') List<UserModerationEntry> moderationActions
});




}
/// @nodoc
class _$UserDossierCopyWithImpl<$Res>
    implements $UserDossierCopyWith<$Res> {
  _$UserDossierCopyWithImpl(this._self, this._then);

  final UserDossier _self;
  final $Res Function(UserDossier) _then;

/// Create a copy of UserDossier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? role = null,Object? isActive = null,Object? registrationComplete = null,Object? suspendedUntil = freezed,Object? lastLoginAt = freezed,Object? createdAt = null,Object? profile = freezed,Object? sessionCount = null,Object? refreshTokenCount = null,Object? moderationActions = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,registrationComplete: null == registrationComplete ? _self.registrationComplete : registrationComplete // ignore: cast_nullable_to_non_nullable
as bool,suspendedUntil: freezed == suspendedUntil ? _self.suspendedUntil : suspendedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,refreshTokenCount: null == refreshTokenCount ? _self.refreshTokenCount : refreshTokenCount // ignore: cast_nullable_to_non_nullable
as int,moderationActions: null == moderationActions ? _self.moderationActions : moderationActions // ignore: cast_nullable_to_non_nullable
as List<UserModerationEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [UserDossier].
extension UserDossierPatterns on UserDossier {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserDossier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserDossier() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserDossier value)  $default,){
final _that = this;
switch (_that) {
case _UserDossier():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserDossier value)?  $default,){
final _that = this;
switch (_that) {
case _UserDossier() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String role, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'registration_complete')  bool registrationComplete, @JsonKey(name: 'suspended_until')  DateTime? suspendedUntil, @JsonKey(name: 'last_login_at')  DateTime? lastLoginAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(fromJson: _profileFromJson, toJson: _profileToJson)  Map<String, dynamic>? profile, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'refresh_token_count')  int refreshTokenCount, @JsonKey(name: 'moderation_actions')  List<UserModerationEntry> moderationActions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserDossier() when $default != null:
return $default(_that.id,_that.email,_that.role,_that.isActive,_that.registrationComplete,_that.suspendedUntil,_that.lastLoginAt,_that.createdAt,_that.profile,_that.sessionCount,_that.refreshTokenCount,_that.moderationActions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String role, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'registration_complete')  bool registrationComplete, @JsonKey(name: 'suspended_until')  DateTime? suspendedUntil, @JsonKey(name: 'last_login_at')  DateTime? lastLoginAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(fromJson: _profileFromJson, toJson: _profileToJson)  Map<String, dynamic>? profile, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'refresh_token_count')  int refreshTokenCount, @JsonKey(name: 'moderation_actions')  List<UserModerationEntry> moderationActions)  $default,) {final _that = this;
switch (_that) {
case _UserDossier():
return $default(_that.id,_that.email,_that.role,_that.isActive,_that.registrationComplete,_that.suspendedUntil,_that.lastLoginAt,_that.createdAt,_that.profile,_that.sessionCount,_that.refreshTokenCount,_that.moderationActions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String role, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'registration_complete')  bool registrationComplete, @JsonKey(name: 'suspended_until')  DateTime? suspendedUntil, @JsonKey(name: 'last_login_at')  DateTime? lastLoginAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(fromJson: _profileFromJson, toJson: _profileToJson)  Map<String, dynamic>? profile, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'refresh_token_count')  int refreshTokenCount, @JsonKey(name: 'moderation_actions')  List<UserModerationEntry> moderationActions)?  $default,) {final _that = this;
switch (_that) {
case _UserDossier() when $default != null:
return $default(_that.id,_that.email,_that.role,_that.isActive,_that.registrationComplete,_that.suspendedUntil,_that.lastLoginAt,_that.createdAt,_that.profile,_that.sessionCount,_that.refreshTokenCount,_that.moderationActions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserDossier extends UserDossier {
  const _UserDossier({required this.id, required this.email, required this.role, @JsonKey(name: 'is_active') required this.isActive, @JsonKey(name: 'registration_complete') this.registrationComplete = false, @JsonKey(name: 'suspended_until') this.suspendedUntil, @JsonKey(name: 'last_login_at') this.lastLoginAt, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(fromJson: _profileFromJson, toJson: _profileToJson) final  Map<String, dynamic>? profile, @JsonKey(name: 'session_count') this.sessionCount = 0, @JsonKey(name: 'refresh_token_count') this.refreshTokenCount = 0, @JsonKey(name: 'moderation_actions') final  List<UserModerationEntry> moderationActions = const <UserModerationEntry>[]}): _profile = profile,_moderationActions = moderationActions,super._();
  factory _UserDossier.fromJson(Map<String, dynamic> json) => _$UserDossierFromJson(json);

@override final  String id;
@override final  String email;
@override final  String role;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'registration_complete') final  bool registrationComplete;
@override@JsonKey(name: 'suspended_until') final  DateTime? suspendedUntil;
@override@JsonKey(name: 'last_login_at') final  DateTime? lastLoginAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
 final  Map<String, dynamic>? _profile;
@override@JsonKey(fromJson: _profileFromJson, toJson: _profileToJson) Map<String, dynamic>? get profile {
  final value = _profile;
  if (value == null) return null;
  if (_profile is EqualUnmodifiableMapView) return _profile;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey(name: 'session_count') final  int sessionCount;
@override@JsonKey(name: 'refresh_token_count') final  int refreshTokenCount;
 final  List<UserModerationEntry> _moderationActions;
@override@JsonKey(name: 'moderation_actions') List<UserModerationEntry> get moderationActions {
  if (_moderationActions is EqualUnmodifiableListView) return _moderationActions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_moderationActions);
}


/// Create a copy of UserDossier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserDossierCopyWith<_UserDossier> get copyWith => __$UserDossierCopyWithImpl<_UserDossier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserDossierToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserDossier&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.registrationComplete, registrationComplete) || other.registrationComplete == registrationComplete)&&(identical(other.suspendedUntil, suspendedUntil) || other.suspendedUntil == suspendedUntil)&&(identical(other.lastLoginAt, lastLoginAt) || other.lastLoginAt == lastLoginAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other._profile, _profile)&&(identical(other.sessionCount, sessionCount) || other.sessionCount == sessionCount)&&(identical(other.refreshTokenCount, refreshTokenCount) || other.refreshTokenCount == refreshTokenCount)&&const DeepCollectionEquality().equals(other._moderationActions, _moderationActions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,role,isActive,registrationComplete,suspendedUntil,lastLoginAt,createdAt,const DeepCollectionEquality().hash(_profile),sessionCount,refreshTokenCount,const DeepCollectionEquality().hash(_moderationActions));

@override
String toString() {
  return 'UserDossier(id: $id, email: $email, role: $role, isActive: $isActive, registrationComplete: $registrationComplete, suspendedUntil: $suspendedUntil, lastLoginAt: $lastLoginAt, createdAt: $createdAt, profile: $profile, sessionCount: $sessionCount, refreshTokenCount: $refreshTokenCount, moderationActions: $moderationActions)';
}


}

/// @nodoc
abstract mixin class _$UserDossierCopyWith<$Res> implements $UserDossierCopyWith<$Res> {
  factory _$UserDossierCopyWith(_UserDossier value, $Res Function(_UserDossier) _then) = __$UserDossierCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String role,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'registration_complete') bool registrationComplete,@JsonKey(name: 'suspended_until') DateTime? suspendedUntil,@JsonKey(name: 'last_login_at') DateTime? lastLoginAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(fromJson: _profileFromJson, toJson: _profileToJson) Map<String, dynamic>? profile,@JsonKey(name: 'session_count') int sessionCount,@JsonKey(name: 'refresh_token_count') int refreshTokenCount,@JsonKey(name: 'moderation_actions') List<UserModerationEntry> moderationActions
});




}
/// @nodoc
class __$UserDossierCopyWithImpl<$Res>
    implements _$UserDossierCopyWith<$Res> {
  __$UserDossierCopyWithImpl(this._self, this._then);

  final _UserDossier _self;
  final $Res Function(_UserDossier) _then;

/// Create a copy of UserDossier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? role = null,Object? isActive = null,Object? registrationComplete = null,Object? suspendedUntil = freezed,Object? lastLoginAt = freezed,Object? createdAt = null,Object? profile = freezed,Object? sessionCount = null,Object? refreshTokenCount = null,Object? moderationActions = null,}) {
  return _then(_UserDossier(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,registrationComplete: null == registrationComplete ? _self.registrationComplete : registrationComplete // ignore: cast_nullable_to_non_nullable
as bool,suspendedUntil: freezed == suspendedUntil ? _self.suspendedUntil : suspendedUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,lastLoginAt: freezed == lastLoginAt ? _self.lastLoginAt : lastLoginAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,profile: freezed == profile ? _self._profile : profile // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,refreshTokenCount: null == refreshTokenCount ? _self.refreshTokenCount : refreshTokenCount // ignore: cast_nullable_to_non_nullable
as int,moderationActions: null == moderationActions ? _self._moderationActions : moderationActions // ignore: cast_nullable_to_non_nullable
as List<UserModerationEntry>,
  ));
}


}


/// @nodoc
mixin _$UserActionResult {

 bool get ok; PortalUser get user;
/// Create a copy of UserActionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserActionResultCopyWith<UserActionResult> get copyWith => _$UserActionResultCopyWithImpl<UserActionResult>(this as UserActionResult, _$identity);

  /// Serializes this UserActionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserActionResult&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ok,user);

@override
String toString() {
  return 'UserActionResult(ok: $ok, user: $user)';
}


}

/// @nodoc
abstract mixin class $UserActionResultCopyWith<$Res>  {
  factory $UserActionResultCopyWith(UserActionResult value, $Res Function(UserActionResult) _then) = _$UserActionResultCopyWithImpl;
@useResult
$Res call({
 bool ok, PortalUser user
});


$PortalUserCopyWith<$Res> get user;

}
/// @nodoc
class _$UserActionResultCopyWithImpl<$Res>
    implements $UserActionResultCopyWith<$Res> {
  _$UserActionResultCopyWithImpl(this._self, this._then);

  final UserActionResult _self;
  final $Res Function(UserActionResult) _then;

/// Create a copy of UserActionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ok = null,Object? user = null,}) {
  return _then(_self.copyWith(
ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as PortalUser,
  ));
}
/// Create a copy of UserActionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PortalUserCopyWith<$Res> get user {
  
  return $PortalUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [UserActionResult].
extension UserActionResultPatterns on UserActionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserActionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserActionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserActionResult value)  $default,){
final _that = this;
switch (_that) {
case _UserActionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserActionResult value)?  $default,){
final _that = this;
switch (_that) {
case _UserActionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ok,  PortalUser user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserActionResult() when $default != null:
return $default(_that.ok,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ok,  PortalUser user)  $default,) {final _that = this;
switch (_that) {
case _UserActionResult():
return $default(_that.ok,_that.user);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ok,  PortalUser user)?  $default,) {final _that = this;
switch (_that) {
case _UserActionResult() when $default != null:
return $default(_that.ok,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserActionResult implements UserActionResult {
  const _UserActionResult({this.ok = true, required this.user});
  factory _UserActionResult.fromJson(Map<String, dynamic> json) => _$UserActionResultFromJson(json);

@override@JsonKey() final  bool ok;
@override final  PortalUser user;

/// Create a copy of UserActionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserActionResultCopyWith<_UserActionResult> get copyWith => __$UserActionResultCopyWithImpl<_UserActionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserActionResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserActionResult&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ok,user);

@override
String toString() {
  return 'UserActionResult(ok: $ok, user: $user)';
}


}

/// @nodoc
abstract mixin class _$UserActionResultCopyWith<$Res> implements $UserActionResultCopyWith<$Res> {
  factory _$UserActionResultCopyWith(_UserActionResult value, $Res Function(_UserActionResult) _then) = __$UserActionResultCopyWithImpl;
@override @useResult
$Res call({
 bool ok, PortalUser user
});


@override $PortalUserCopyWith<$Res> get user;

}
/// @nodoc
class __$UserActionResultCopyWithImpl<$Res>
    implements _$UserActionResultCopyWith<$Res> {
  __$UserActionResultCopyWithImpl(this._self, this._then);

  final _UserActionResult _self;
  final $Res Function(_UserActionResult) _then;

/// Create a copy of UserActionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ok = null,Object? user = null,}) {
  return _then(_UserActionResult(
ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as PortalUser,
  ));
}

/// Create a copy of UserActionResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PortalUserCopyWith<$Res> get user {
  
  return $PortalUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$VentorSummary {

 String get id; String get email; String get nickname;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'points_balance') int get pointsBalance;@JsonKey(name: 'completed_sessions_count') int get completedSessionsCount;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of VentorSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VentorSummaryCopyWith<VentorSummary> get copyWith => _$VentorSummaryCopyWithImpl<VentorSummary>(this as VentorSummary, _$identity);

  /// Serializes this VentorSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VentorSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.pointsBalance, pointsBalance) || other.pointsBalance == pointsBalance)&&(identical(other.completedSessionsCount, completedSessionsCount) || other.completedSessionsCount == completedSessionsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,nickname,avatarUrl,isActive,pointsBalance,completedSessionsCount,createdAt);

@override
String toString() {
  return 'VentorSummary(id: $id, email: $email, nickname: $nickname, avatarUrl: $avatarUrl, isActive: $isActive, pointsBalance: $pointsBalance, completedSessionsCount: $completedSessionsCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $VentorSummaryCopyWith<$Res>  {
  factory $VentorSummaryCopyWith(VentorSummary value, $Res Function(VentorSummary) _then) = _$VentorSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String email, String nickname,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'points_balance') int pointsBalance,@JsonKey(name: 'completed_sessions_count') int completedSessionsCount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$VentorSummaryCopyWithImpl<$Res>
    implements $VentorSummaryCopyWith<$Res> {
  _$VentorSummaryCopyWithImpl(this._self, this._then);

  final VentorSummary _self;
  final $Res Function(VentorSummary) _then;

/// Create a copy of VentorSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? nickname = null,Object? avatarUrl = freezed,Object? isActive = null,Object? pointsBalance = null,Object? completedSessionsCount = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,pointsBalance: null == pointsBalance ? _self.pointsBalance : pointsBalance // ignore: cast_nullable_to_non_nullable
as int,completedSessionsCount: null == completedSessionsCount ? _self.completedSessionsCount : completedSessionsCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [VentorSummary].
extension VentorSummaryPatterns on VentorSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VentorSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VentorSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VentorSummary value)  $default,){
final _that = this;
switch (_that) {
case _VentorSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VentorSummary value)?  $default,){
final _that = this;
switch (_that) {
case _VentorSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String nickname, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'points_balance')  int pointsBalance, @JsonKey(name: 'completed_sessions_count')  int completedSessionsCount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VentorSummary() when $default != null:
return $default(_that.id,_that.email,_that.nickname,_that.avatarUrl,_that.isActive,_that.pointsBalance,_that.completedSessionsCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String nickname, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'points_balance')  int pointsBalance, @JsonKey(name: 'completed_sessions_count')  int completedSessionsCount, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _VentorSummary():
return $default(_that.id,_that.email,_that.nickname,_that.avatarUrl,_that.isActive,_that.pointsBalance,_that.completedSessionsCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String nickname, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'points_balance')  int pointsBalance, @JsonKey(name: 'completed_sessions_count')  int completedSessionsCount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _VentorSummary() when $default != null:
return $default(_that.id,_that.email,_that.nickname,_that.avatarUrl,_that.isActive,_that.pointsBalance,_that.completedSessionsCount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VentorSummary implements VentorSummary {
  const _VentorSummary({required this.id, required this.email, required this.nickname, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'is_active') required this.isActive, @JsonKey(name: 'points_balance') this.pointsBalance = 0, @JsonKey(name: 'completed_sessions_count') this.completedSessionsCount = 0, @JsonKey(name: 'created_at') required this.createdAt});
  factory _VentorSummary.fromJson(Map<String, dynamic> json) => _$VentorSummaryFromJson(json);

@override final  String id;
@override final  String email;
@override final  String nickname;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'points_balance') final  int pointsBalance;
@override@JsonKey(name: 'completed_sessions_count') final  int completedSessionsCount;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of VentorSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VentorSummaryCopyWith<_VentorSummary> get copyWith => __$VentorSummaryCopyWithImpl<_VentorSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VentorSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VentorSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.pointsBalance, pointsBalance) || other.pointsBalance == pointsBalance)&&(identical(other.completedSessionsCount, completedSessionsCount) || other.completedSessionsCount == completedSessionsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,nickname,avatarUrl,isActive,pointsBalance,completedSessionsCount,createdAt);

@override
String toString() {
  return 'VentorSummary(id: $id, email: $email, nickname: $nickname, avatarUrl: $avatarUrl, isActive: $isActive, pointsBalance: $pointsBalance, completedSessionsCount: $completedSessionsCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$VentorSummaryCopyWith<$Res> implements $VentorSummaryCopyWith<$Res> {
  factory _$VentorSummaryCopyWith(_VentorSummary value, $Res Function(_VentorSummary) _then) = __$VentorSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String nickname,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'points_balance') int pointsBalance,@JsonKey(name: 'completed_sessions_count') int completedSessionsCount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$VentorSummaryCopyWithImpl<$Res>
    implements _$VentorSummaryCopyWith<$Res> {
  __$VentorSummaryCopyWithImpl(this._self, this._then);

  final _VentorSummary _self;
  final $Res Function(_VentorSummary) _then;

/// Create a copy of VentorSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? nickname = null,Object? avatarUrl = freezed,Object? isActive = null,Object? pointsBalance = null,Object? completedSessionsCount = null,Object? createdAt = null,}) {
  return _then(_VentorSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,pointsBalance: null == pointsBalance ? _self.pointsBalance : pointsBalance // ignore: cast_nullable_to_non_nullable
as int,completedSessionsCount: null == completedSessionsCount ? _self.completedSessionsCount : completedSessionsCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$VentorDetail {

 String get id; String get email; String get nickname;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'points_balance') int get pointsBalance;@JsonKey(name: 'completed_sessions_count') int get completedSessionsCount;@JsonKey(name: 'created_at') DateTime get createdAt; String get gender; String? get quote;@JsonKey(name: 'is_anonymous') bool get isAnonymous;@JsonKey(name: 'mood_streak_days') int get moodStreakDays;@JsonKey(name: 'last_mood_checkin_date') String? get lastMoodCheckinDate;
/// Create a copy of VentorDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VentorDetailCopyWith<VentorDetail> get copyWith => _$VentorDetailCopyWithImpl<VentorDetail>(this as VentorDetail, _$identity);

  /// Serializes this VentorDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VentorDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.pointsBalance, pointsBalance) || other.pointsBalance == pointsBalance)&&(identical(other.completedSessionsCount, completedSessionsCount) || other.completedSessionsCount == completedSessionsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.moodStreakDays, moodStreakDays) || other.moodStreakDays == moodStreakDays)&&(identical(other.lastMoodCheckinDate, lastMoodCheckinDate) || other.lastMoodCheckinDate == lastMoodCheckinDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,nickname,avatarUrl,isActive,pointsBalance,completedSessionsCount,createdAt,gender,quote,isAnonymous,moodStreakDays,lastMoodCheckinDate);

@override
String toString() {
  return 'VentorDetail(id: $id, email: $email, nickname: $nickname, avatarUrl: $avatarUrl, isActive: $isActive, pointsBalance: $pointsBalance, completedSessionsCount: $completedSessionsCount, createdAt: $createdAt, gender: $gender, quote: $quote, isAnonymous: $isAnonymous, moodStreakDays: $moodStreakDays, lastMoodCheckinDate: $lastMoodCheckinDate)';
}


}

/// @nodoc
abstract mixin class $VentorDetailCopyWith<$Res>  {
  factory $VentorDetailCopyWith(VentorDetail value, $Res Function(VentorDetail) _then) = _$VentorDetailCopyWithImpl;
@useResult
$Res call({
 String id, String email, String nickname,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'points_balance') int pointsBalance,@JsonKey(name: 'completed_sessions_count') int completedSessionsCount,@JsonKey(name: 'created_at') DateTime createdAt, String gender, String? quote,@JsonKey(name: 'is_anonymous') bool isAnonymous,@JsonKey(name: 'mood_streak_days') int moodStreakDays,@JsonKey(name: 'last_mood_checkin_date') String? lastMoodCheckinDate
});




}
/// @nodoc
class _$VentorDetailCopyWithImpl<$Res>
    implements $VentorDetailCopyWith<$Res> {
  _$VentorDetailCopyWithImpl(this._self, this._then);

  final VentorDetail _self;
  final $Res Function(VentorDetail) _then;

/// Create a copy of VentorDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? nickname = null,Object? avatarUrl = freezed,Object? isActive = null,Object? pointsBalance = null,Object? completedSessionsCount = null,Object? createdAt = null,Object? gender = null,Object? quote = freezed,Object? isAnonymous = null,Object? moodStreakDays = null,Object? lastMoodCheckinDate = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,pointsBalance: null == pointsBalance ? _self.pointsBalance : pointsBalance // ignore: cast_nullable_to_non_nullable
as int,completedSessionsCount: null == completedSessionsCount ? _self.completedSessionsCount : completedSessionsCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String?,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,moodStreakDays: null == moodStreakDays ? _self.moodStreakDays : moodStreakDays // ignore: cast_nullable_to_non_nullable
as int,lastMoodCheckinDate: freezed == lastMoodCheckinDate ? _self.lastMoodCheckinDate : lastMoodCheckinDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VentorDetail].
extension VentorDetailPatterns on VentorDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VentorDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VentorDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VentorDetail value)  $default,){
final _that = this;
switch (_that) {
case _VentorDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VentorDetail value)?  $default,){
final _that = this;
switch (_that) {
case _VentorDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email,  String nickname, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'points_balance')  int pointsBalance, @JsonKey(name: 'completed_sessions_count')  int completedSessionsCount, @JsonKey(name: 'created_at')  DateTime createdAt,  String gender,  String? quote, @JsonKey(name: 'is_anonymous')  bool isAnonymous, @JsonKey(name: 'mood_streak_days')  int moodStreakDays, @JsonKey(name: 'last_mood_checkin_date')  String? lastMoodCheckinDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VentorDetail() when $default != null:
return $default(_that.id,_that.email,_that.nickname,_that.avatarUrl,_that.isActive,_that.pointsBalance,_that.completedSessionsCount,_that.createdAt,_that.gender,_that.quote,_that.isAnonymous,_that.moodStreakDays,_that.lastMoodCheckinDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email,  String nickname, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'points_balance')  int pointsBalance, @JsonKey(name: 'completed_sessions_count')  int completedSessionsCount, @JsonKey(name: 'created_at')  DateTime createdAt,  String gender,  String? quote, @JsonKey(name: 'is_anonymous')  bool isAnonymous, @JsonKey(name: 'mood_streak_days')  int moodStreakDays, @JsonKey(name: 'last_mood_checkin_date')  String? lastMoodCheckinDate)  $default,) {final _that = this;
switch (_that) {
case _VentorDetail():
return $default(_that.id,_that.email,_that.nickname,_that.avatarUrl,_that.isActive,_that.pointsBalance,_that.completedSessionsCount,_that.createdAt,_that.gender,_that.quote,_that.isAnonymous,_that.moodStreakDays,_that.lastMoodCheckinDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email,  String nickname, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'points_balance')  int pointsBalance, @JsonKey(name: 'completed_sessions_count')  int completedSessionsCount, @JsonKey(name: 'created_at')  DateTime createdAt,  String gender,  String? quote, @JsonKey(name: 'is_anonymous')  bool isAnonymous, @JsonKey(name: 'mood_streak_days')  int moodStreakDays, @JsonKey(name: 'last_mood_checkin_date')  String? lastMoodCheckinDate)?  $default,) {final _that = this;
switch (_that) {
case _VentorDetail() when $default != null:
return $default(_that.id,_that.email,_that.nickname,_that.avatarUrl,_that.isActive,_that.pointsBalance,_that.completedSessionsCount,_that.createdAt,_that.gender,_that.quote,_that.isAnonymous,_that.moodStreakDays,_that.lastMoodCheckinDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VentorDetail implements VentorDetail {
  const _VentorDetail({required this.id, required this.email, required this.nickname, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'is_active') required this.isActive, @JsonKey(name: 'points_balance') this.pointsBalance = 0, @JsonKey(name: 'completed_sessions_count') this.completedSessionsCount = 0, @JsonKey(name: 'created_at') required this.createdAt, required this.gender, this.quote, @JsonKey(name: 'is_anonymous') this.isAnonymous = false, @JsonKey(name: 'mood_streak_days') this.moodStreakDays = 0, @JsonKey(name: 'last_mood_checkin_date') this.lastMoodCheckinDate});
  factory _VentorDetail.fromJson(Map<String, dynamic> json) => _$VentorDetailFromJson(json);

@override final  String id;
@override final  String email;
@override final  String nickname;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'points_balance') final  int pointsBalance;
@override@JsonKey(name: 'completed_sessions_count') final  int completedSessionsCount;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override final  String gender;
@override final  String? quote;
@override@JsonKey(name: 'is_anonymous') final  bool isAnonymous;
@override@JsonKey(name: 'mood_streak_days') final  int moodStreakDays;
@override@JsonKey(name: 'last_mood_checkin_date') final  String? lastMoodCheckinDate;

/// Create a copy of VentorDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VentorDetailCopyWith<_VentorDetail> get copyWith => __$VentorDetailCopyWithImpl<_VentorDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VentorDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VentorDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.pointsBalance, pointsBalance) || other.pointsBalance == pointsBalance)&&(identical(other.completedSessionsCount, completedSessionsCount) || other.completedSessionsCount == completedSessionsCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.quote, quote) || other.quote == quote)&&(identical(other.isAnonymous, isAnonymous) || other.isAnonymous == isAnonymous)&&(identical(other.moodStreakDays, moodStreakDays) || other.moodStreakDays == moodStreakDays)&&(identical(other.lastMoodCheckinDate, lastMoodCheckinDate) || other.lastMoodCheckinDate == lastMoodCheckinDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,nickname,avatarUrl,isActive,pointsBalance,completedSessionsCount,createdAt,gender,quote,isAnonymous,moodStreakDays,lastMoodCheckinDate);

@override
String toString() {
  return 'VentorDetail(id: $id, email: $email, nickname: $nickname, avatarUrl: $avatarUrl, isActive: $isActive, pointsBalance: $pointsBalance, completedSessionsCount: $completedSessionsCount, createdAt: $createdAt, gender: $gender, quote: $quote, isAnonymous: $isAnonymous, moodStreakDays: $moodStreakDays, lastMoodCheckinDate: $lastMoodCheckinDate)';
}


}

/// @nodoc
abstract mixin class _$VentorDetailCopyWith<$Res> implements $VentorDetailCopyWith<$Res> {
  factory _$VentorDetailCopyWith(_VentorDetail value, $Res Function(_VentorDetail) _then) = __$VentorDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String email, String nickname,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'points_balance') int pointsBalance,@JsonKey(name: 'completed_sessions_count') int completedSessionsCount,@JsonKey(name: 'created_at') DateTime createdAt, String gender, String? quote,@JsonKey(name: 'is_anonymous') bool isAnonymous,@JsonKey(name: 'mood_streak_days') int moodStreakDays,@JsonKey(name: 'last_mood_checkin_date') String? lastMoodCheckinDate
});




}
/// @nodoc
class __$VentorDetailCopyWithImpl<$Res>
    implements _$VentorDetailCopyWith<$Res> {
  __$VentorDetailCopyWithImpl(this._self, this._then);

  final _VentorDetail _self;
  final $Res Function(_VentorDetail) _then;

/// Create a copy of VentorDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? nickname = null,Object? avatarUrl = freezed,Object? isActive = null,Object? pointsBalance = null,Object? completedSessionsCount = null,Object? createdAt = null,Object? gender = null,Object? quote = freezed,Object? isAnonymous = null,Object? moodStreakDays = null,Object? lastMoodCheckinDate = freezed,}) {
  return _then(_VentorDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,pointsBalance: null == pointsBalance ? _self.pointsBalance : pointsBalance // ignore: cast_nullable_to_non_nullable
as int,completedSessionsCount: null == completedSessionsCount ? _self.completedSessionsCount : completedSessionsCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String,quote: freezed == quote ? _self.quote : quote // ignore: cast_nullable_to_non_nullable
as String?,isAnonymous: null == isAnonymous ? _self.isAnonymous : isAnonymous // ignore: cast_nullable_to_non_nullable
as bool,moodStreakDays: null == moodStreakDays ? _self.moodStreakDays : moodStreakDays // ignore: cast_nullable_to_non_nullable
as int,lastMoodCheckinDate: freezed == lastMoodCheckinDate ? _self.lastMoodCheckinDate : lastMoodCheckinDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ListenerSummary {

 String get id; String get email;@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'is_online') bool get isOnline;@JsonKey(name: 'is_verified') bool get isVerified;@JsonKey(name: 'profile_status') String get profileStatus; double get rating;@JsonKey(name: 'rating_count') int get ratingCount;@JsonKey(name: 'rate_per_minute') double get ratePerMinute;@JsonKey(name: 'session_count') int get sessionCount;@JsonKey(name: 'favorite_count') int get favoriteCount;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of ListenerSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerSummaryCopyWith<ListenerSummary> get copyWith => _$ListenerSummaryCopyWithImpl<ListenerSummary>(this as ListenerSummary, _$identity);

  /// Serializes this ListenerSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.ratePerMinute, ratePerMinute) || other.ratePerMinute == ratePerMinute)&&(identical(other.sessionCount, sessionCount) || other.sessionCount == sessionCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,avatarUrl,isActive,isOnline,isVerified,profileStatus,rating,ratingCount,ratePerMinute,sessionCount,favoriteCount,createdAt);

@override
String toString() {
  return 'ListenerSummary(id: $id, email: $email, fullName: $fullName, avatarUrl: $avatarUrl, isActive: $isActive, isOnline: $isOnline, isVerified: $isVerified, profileStatus: $profileStatus, rating: $rating, ratingCount: $ratingCount, ratePerMinute: $ratePerMinute, sessionCount: $sessionCount, favoriteCount: $favoriteCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ListenerSummaryCopyWith<$Res>  {
  factory $ListenerSummaryCopyWith(ListenerSummary value, $Res Function(ListenerSummary) _then) = _$ListenerSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'is_online') bool isOnline,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'profile_status') String profileStatus, double rating,@JsonKey(name: 'rating_count') int ratingCount,@JsonKey(name: 'rate_per_minute') double ratePerMinute,@JsonKey(name: 'session_count') int sessionCount,@JsonKey(name: 'favorite_count') int favoriteCount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$ListenerSummaryCopyWithImpl<$Res>
    implements $ListenerSummaryCopyWith<$Res> {
  _$ListenerSummaryCopyWithImpl(this._self, this._then);

  final ListenerSummary _self;
  final $Res Function(ListenerSummary) _then;

/// Create a copy of ListenerSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? avatarUrl = freezed,Object? isActive = null,Object? isOnline = null,Object? isVerified = null,Object? profileStatus = null,Object? rating = null,Object? ratingCount = null,Object? ratePerMinute = null,Object? sessionCount = null,Object? favoriteCount = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,ratePerMinute: null == ratePerMinute ? _self.ratePerMinute : ratePerMinute // ignore: cast_nullable_to_non_nullable
as double,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenerSummary].
extension ListenerSummaryPatterns on ListenerSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerSummary value)  $default,){
final _that = this;
switch (_that) {
case _ListenerSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'is_online')  bool isOnline, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'profile_status')  String profileStatus,  double rating, @JsonKey(name: 'rating_count')  int ratingCount, @JsonKey(name: 'rate_per_minute')  double ratePerMinute, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerSummary() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.isActive,_that.isOnline,_that.isVerified,_that.profileStatus,_that.rating,_that.ratingCount,_that.ratePerMinute,_that.sessionCount,_that.favoriteCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'is_online')  bool isOnline, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'profile_status')  String profileStatus,  double rating, @JsonKey(name: 'rating_count')  int ratingCount, @JsonKey(name: 'rate_per_minute')  double ratePerMinute, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ListenerSummary():
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.isActive,_that.isOnline,_that.isVerified,_that.profileStatus,_that.rating,_that.ratingCount,_that.ratePerMinute,_that.sessionCount,_that.favoriteCount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'is_online')  bool isOnline, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'profile_status')  String profileStatus,  double rating, @JsonKey(name: 'rating_count')  int ratingCount, @JsonKey(name: 'rate_per_minute')  double ratePerMinute, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ListenerSummary() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.isActive,_that.isOnline,_that.isVerified,_that.profileStatus,_that.rating,_that.ratingCount,_that.ratePerMinute,_that.sessionCount,_that.favoriteCount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerSummary extends ListenerSummary {
  const _ListenerSummary({required this.id, required this.email, @JsonKey(name: 'full_name') required this.fullName, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'is_active') required this.isActive, @JsonKey(name: 'is_online') this.isOnline = false, @JsonKey(name: 'is_verified') this.isVerified = false, @JsonKey(name: 'profile_status') required this.profileStatus, this.rating = 0, @JsonKey(name: 'rating_count') this.ratingCount = 0, @JsonKey(name: 'rate_per_minute') this.ratePerMinute = 0, @JsonKey(name: 'session_count') this.sessionCount = 0, @JsonKey(name: 'favorite_count') this.favoriteCount = 0, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _ListenerSummary.fromJson(Map<String, dynamic> json) => _$ListenerSummaryFromJson(json);

@override final  String id;
@override final  String email;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'is_online') final  bool isOnline;
@override@JsonKey(name: 'is_verified') final  bool isVerified;
@override@JsonKey(name: 'profile_status') final  String profileStatus;
@override@JsonKey() final  double rating;
@override@JsonKey(name: 'rating_count') final  int ratingCount;
@override@JsonKey(name: 'rate_per_minute') final  double ratePerMinute;
@override@JsonKey(name: 'session_count') final  int sessionCount;
@override@JsonKey(name: 'favorite_count') final  int favoriteCount;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of ListenerSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerSummaryCopyWith<_ListenerSummary> get copyWith => __$ListenerSummaryCopyWithImpl<_ListenerSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.ratePerMinute, ratePerMinute) || other.ratePerMinute == ratePerMinute)&&(identical(other.sessionCount, sessionCount) || other.sessionCount == sessionCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,avatarUrl,isActive,isOnline,isVerified,profileStatus,rating,ratingCount,ratePerMinute,sessionCount,favoriteCount,createdAt);

@override
String toString() {
  return 'ListenerSummary(id: $id, email: $email, fullName: $fullName, avatarUrl: $avatarUrl, isActive: $isActive, isOnline: $isOnline, isVerified: $isVerified, profileStatus: $profileStatus, rating: $rating, ratingCount: $ratingCount, ratePerMinute: $ratePerMinute, sessionCount: $sessionCount, favoriteCount: $favoriteCount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ListenerSummaryCopyWith<$Res> implements $ListenerSummaryCopyWith<$Res> {
  factory _$ListenerSummaryCopyWith(_ListenerSummary value, $Res Function(_ListenerSummary) _then) = __$ListenerSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'is_online') bool isOnline,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'profile_status') String profileStatus, double rating,@JsonKey(name: 'rating_count') int ratingCount,@JsonKey(name: 'rate_per_minute') double ratePerMinute,@JsonKey(name: 'session_count') int sessionCount,@JsonKey(name: 'favorite_count') int favoriteCount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$ListenerSummaryCopyWithImpl<$Res>
    implements _$ListenerSummaryCopyWith<$Res> {
  __$ListenerSummaryCopyWithImpl(this._self, this._then);

  final _ListenerSummary _self;
  final $Res Function(_ListenerSummary) _then;

/// Create a copy of ListenerSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? avatarUrl = freezed,Object? isActive = null,Object? isOnline = null,Object? isVerified = null,Object? profileStatus = null,Object? rating = null,Object? ratingCount = null,Object? ratePerMinute = null,Object? sessionCount = null,Object? favoriteCount = null,Object? createdAt = null,}) {
  return _then(_ListenerSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,ratePerMinute: null == ratePerMinute ? _self.ratePerMinute : ratePerMinute // ignore: cast_nullable_to_non_nullable
as double,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$ListenerDetail {

 String get id; String get email;@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'avatar_url') String? get avatarUrl;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'is_online') bool get isOnline;@JsonKey(name: 'is_verified') bool get isVerified;@JsonKey(name: 'profile_status') String get profileStatus; double get rating;@JsonKey(name: 'rating_count') int get ratingCount;@JsonKey(name: 'session_count') int get sessionCount;@JsonKey(name: 'favorite_count') int get favoriteCount;@JsonKey(name: 'rate_per_minute') double get ratePerMinute;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of ListenerDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerDetailCopyWith<ListenerDetail> get copyWith => _$ListenerDetailCopyWithImpl<ListenerDetail>(this as ListenerDetail, _$identity);

  /// Serializes this ListenerDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.sessionCount, sessionCount) || other.sessionCount == sessionCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.ratePerMinute, ratePerMinute) || other.ratePerMinute == ratePerMinute)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,avatarUrl,isActive,isOnline,isVerified,profileStatus,rating,ratingCount,sessionCount,favoriteCount,ratePerMinute,createdAt);

@override
String toString() {
  return 'ListenerDetail(id: $id, email: $email, fullName: $fullName, avatarUrl: $avatarUrl, isActive: $isActive, isOnline: $isOnline, isVerified: $isVerified, profileStatus: $profileStatus, rating: $rating, ratingCount: $ratingCount, sessionCount: $sessionCount, favoriteCount: $favoriteCount, ratePerMinute: $ratePerMinute, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $ListenerDetailCopyWith<$Res>  {
  factory $ListenerDetailCopyWith(ListenerDetail value, $Res Function(ListenerDetail) _then) = _$ListenerDetailCopyWithImpl;
@useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'is_online') bool isOnline,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'profile_status') String profileStatus, double rating,@JsonKey(name: 'rating_count') int ratingCount,@JsonKey(name: 'session_count') int sessionCount,@JsonKey(name: 'favorite_count') int favoriteCount,@JsonKey(name: 'rate_per_minute') double ratePerMinute,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$ListenerDetailCopyWithImpl<$Res>
    implements $ListenerDetailCopyWith<$Res> {
  _$ListenerDetailCopyWithImpl(this._self, this._then);

  final ListenerDetail _self;
  final $Res Function(ListenerDetail) _then;

/// Create a copy of ListenerDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? avatarUrl = freezed,Object? isActive = null,Object? isOnline = null,Object? isVerified = null,Object? profileStatus = null,Object? rating = null,Object? ratingCount = null,Object? sessionCount = null,Object? favoriteCount = null,Object? ratePerMinute = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,ratePerMinute: null == ratePerMinute ? _self.ratePerMinute : ratePerMinute // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenerDetail].
extension ListenerDetailPatterns on ListenerDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerDetail value)  $default,){
final _that = this;
switch (_that) {
case _ListenerDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'is_online')  bool isOnline, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'profile_status')  String profileStatus,  double rating, @JsonKey(name: 'rating_count')  int ratingCount, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'rate_per_minute')  double ratePerMinute, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerDetail() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.isActive,_that.isOnline,_that.isVerified,_that.profileStatus,_that.rating,_that.ratingCount,_that.sessionCount,_that.favoriteCount,_that.ratePerMinute,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'is_online')  bool isOnline, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'profile_status')  String profileStatus,  double rating, @JsonKey(name: 'rating_count')  int ratingCount, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'rate_per_minute')  double ratePerMinute, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _ListenerDetail():
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.isActive,_that.isOnline,_that.isVerified,_that.profileStatus,_that.rating,_that.ratingCount,_that.sessionCount,_that.favoriteCount,_that.ratePerMinute,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'is_online')  bool isOnline, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'profile_status')  String profileStatus,  double rating, @JsonKey(name: 'rating_count')  int ratingCount, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'favorite_count')  int favoriteCount, @JsonKey(name: 'rate_per_minute')  double ratePerMinute, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _ListenerDetail() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.isActive,_that.isOnline,_that.isVerified,_that.profileStatus,_that.rating,_that.ratingCount,_that.sessionCount,_that.favoriteCount,_that.ratePerMinute,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerDetail extends ListenerDetail {
  const _ListenerDetail({required this.id, required this.email, @JsonKey(name: 'full_name') required this.fullName, @JsonKey(name: 'avatar_url') this.avatarUrl, @JsonKey(name: 'is_active') required this.isActive, @JsonKey(name: 'is_online') this.isOnline = false, @JsonKey(name: 'is_verified') this.isVerified = false, @JsonKey(name: 'profile_status') required this.profileStatus, this.rating = 0, @JsonKey(name: 'rating_count') this.ratingCount = 0, @JsonKey(name: 'session_count') this.sessionCount = 0, @JsonKey(name: 'favorite_count') this.favoriteCount = 0, @JsonKey(name: 'rate_per_minute') this.ratePerMinute = 0, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _ListenerDetail.fromJson(Map<String, dynamic> json) => _$ListenerDetailFromJson(json);

@override final  String id;
@override final  String email;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'is_online') final  bool isOnline;
@override@JsonKey(name: 'is_verified') final  bool isVerified;
@override@JsonKey(name: 'profile_status') final  String profileStatus;
@override@JsonKey() final  double rating;
@override@JsonKey(name: 'rating_count') final  int ratingCount;
@override@JsonKey(name: 'session_count') final  int sessionCount;
@override@JsonKey(name: 'favorite_count') final  int favoriteCount;
@override@JsonKey(name: 'rate_per_minute') final  double ratePerMinute;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of ListenerDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerDetailCopyWith<_ListenerDetail> get copyWith => __$ListenerDetailCopyWithImpl<_ListenerDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.sessionCount, sessionCount) || other.sessionCount == sessionCount)&&(identical(other.favoriteCount, favoriteCount) || other.favoriteCount == favoriteCount)&&(identical(other.ratePerMinute, ratePerMinute) || other.ratePerMinute == ratePerMinute)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,avatarUrl,isActive,isOnline,isVerified,profileStatus,rating,ratingCount,sessionCount,favoriteCount,ratePerMinute,createdAt);

@override
String toString() {
  return 'ListenerDetail(id: $id, email: $email, fullName: $fullName, avatarUrl: $avatarUrl, isActive: $isActive, isOnline: $isOnline, isVerified: $isVerified, profileStatus: $profileStatus, rating: $rating, ratingCount: $ratingCount, sessionCount: $sessionCount, favoriteCount: $favoriteCount, ratePerMinute: $ratePerMinute, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$ListenerDetailCopyWith<$Res> implements $ListenerDetailCopyWith<$Res> {
  factory _$ListenerDetailCopyWith(_ListenerDetail value, $Res Function(_ListenerDetail) _then) = __$ListenerDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'avatar_url') String? avatarUrl,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'is_online') bool isOnline,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'profile_status') String profileStatus, double rating,@JsonKey(name: 'rating_count') int ratingCount,@JsonKey(name: 'session_count') int sessionCount,@JsonKey(name: 'favorite_count') int favoriteCount,@JsonKey(name: 'rate_per_minute') double ratePerMinute,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$ListenerDetailCopyWithImpl<$Res>
    implements _$ListenerDetailCopyWith<$Res> {
  __$ListenerDetailCopyWithImpl(this._self, this._then);

  final _ListenerDetail _self;
  final $Res Function(_ListenerDetail) _then;

/// Create a copy of ListenerDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? avatarUrl = freezed,Object? isActive = null,Object? isOnline = null,Object? isVerified = null,Object? profileStatus = null,Object? rating = null,Object? ratingCount = null,Object? sessionCount = null,Object? favoriteCount = null,Object? ratePerMinute = null,Object? createdAt = null,}) {
  return _then(_ListenerDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,favoriteCount: null == favoriteCount ? _self.favoriteCount : favoriteCount // ignore: cast_nullable_to_non_nullable
as int,ratePerMinute: null == ratePerMinute ? _self.ratePerMinute : ratePerMinute // ignore: cast_nullable_to_non_nullable
as double,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$AdminNote {

 String get id;@JsonKey(name: 'admin_user_id') String get adminUserId;@JsonKey(name: 'entity_type') String get entityType;@JsonKey(name: 'entity_id') String get entityId; String get body;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'updated_at') DateTime get updatedAt;
/// Create a copy of AdminNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminNoteCopyWith<AdminNote> get copyWith => _$AdminNoteCopyWithImpl<AdminNote>(this as AdminNote, _$identity);

  /// Serializes this AdminNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminNote&&(identical(other.id, id) || other.id == id)&&(identical(other.adminUserId, adminUserId) || other.adminUserId == adminUserId)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,adminUserId,entityType,entityId,body,createdAt,updatedAt);

@override
String toString() {
  return 'AdminNote(id: $id, adminUserId: $adminUserId, entityType: $entityType, entityId: $entityId, body: $body, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $AdminNoteCopyWith<$Res>  {
  factory $AdminNoteCopyWith(AdminNote value, $Res Function(AdminNote) _then) = _$AdminNoteCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'admin_user_id') String adminUserId,@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'entity_id') String entityId, String body,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class _$AdminNoteCopyWithImpl<$Res>
    implements $AdminNoteCopyWith<$Res> {
  _$AdminNoteCopyWithImpl(this._self, this._then);

  final AdminNote _self;
  final $Res Function(AdminNote) _then;

/// Create a copy of AdminNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? adminUserId = null,Object? entityType = null,Object? entityId = null,Object? body = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,adminUserId: null == adminUserId ? _self.adminUserId : adminUserId // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminNote].
extension AdminNotePatterns on AdminNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminNote value)  $default,){
final _that = this;
switch (_that) {
case _AdminNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminNote value)?  $default,){
final _that = this;
switch (_that) {
case _AdminNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'admin_user_id')  String adminUserId, @JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'entity_id')  String entityId,  String body, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminNote() when $default != null:
return $default(_that.id,_that.adminUserId,_that.entityType,_that.entityId,_that.body,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'admin_user_id')  String adminUserId, @JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'entity_id')  String entityId,  String body, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _AdminNote():
return $default(_that.id,_that.adminUserId,_that.entityType,_that.entityId,_that.body,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'admin_user_id')  String adminUserId, @JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'entity_id')  String entityId,  String body, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'updated_at')  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _AdminNote() when $default != null:
return $default(_that.id,_that.adminUserId,_that.entityType,_that.entityId,_that.body,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminNote implements AdminNote {
  const _AdminNote({required this.id, @JsonKey(name: 'admin_user_id') required this.adminUserId, @JsonKey(name: 'entity_type') required this.entityType, @JsonKey(name: 'entity_id') required this.entityId, required this.body, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _AdminNote.fromJson(Map<String, dynamic> json) => _$AdminNoteFromJson(json);

@override final  String id;
@override@JsonKey(name: 'admin_user_id') final  String adminUserId;
@override@JsonKey(name: 'entity_type') final  String entityType;
@override@JsonKey(name: 'entity_id') final  String entityId;
@override final  String body;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'updated_at') final  DateTime updatedAt;

/// Create a copy of AdminNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminNoteCopyWith<_AdminNote> get copyWith => __$AdminNoteCopyWithImpl<_AdminNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminNoteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminNote&&(identical(other.id, id) || other.id == id)&&(identical(other.adminUserId, adminUserId) || other.adminUserId == adminUserId)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.body, body) || other.body == body)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,adminUserId,entityType,entityId,body,createdAt,updatedAt);

@override
String toString() {
  return 'AdminNote(id: $id, adminUserId: $adminUserId, entityType: $entityType, entityId: $entityId, body: $body, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$AdminNoteCopyWith<$Res> implements $AdminNoteCopyWith<$Res> {
  factory _$AdminNoteCopyWith(_AdminNote value, $Res Function(_AdminNote) _then) = __$AdminNoteCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'admin_user_id') String adminUserId,@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'entity_id') String entityId, String body,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'updated_at') DateTime updatedAt
});




}
/// @nodoc
class __$AdminNoteCopyWithImpl<$Res>
    implements _$AdminNoteCopyWith<$Res> {
  __$AdminNoteCopyWithImpl(this._self, this._then);

  final _AdminNote _self;
  final $Res Function(_AdminNote) _then;

/// Create a copy of AdminNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? adminUserId = null,Object? entityType = null,Object? entityId = null,Object? body = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_AdminNote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,adminUserId: null == adminUserId ? _self.adminUserId : adminUserId // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
