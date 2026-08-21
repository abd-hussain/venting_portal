// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffEvent()';
}


}

/// @nodoc
class $StaffEventCopyWith<$Res>  {
$StaffEventCopyWith(StaffEvent _, $Res Function(StaffEvent) __);
}


/// Adds pattern-matching-related methods to [StaffEvent].
extension StaffEventPatterns on StaffEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _TabChanged value)?  tabChanged,TResult Function( _InviteRequested value)?  inviteRequested,TResult Function( _UpdateRequested value)?  updateRequested,TResult Function( _ResetPasswordRequested value)?  resetPasswordRequested,TResult Function( _RolePermissionsRequested value)?  rolePermissionsRequested,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _InviteRequested() when inviteRequested != null:
return inviteRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _ResetPasswordRequested() when resetPasswordRequested != null:
return resetPasswordRequested(_that);case _RolePermissionsRequested() when rolePermissionsRequested != null:
return rolePermissionsRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _TabChanged value)  tabChanged,required TResult Function( _InviteRequested value)  inviteRequested,required TResult Function( _UpdateRequested value)  updateRequested,required TResult Function( _ResetPasswordRequested value)  resetPasswordRequested,required TResult Function( _RolePermissionsRequested value)  rolePermissionsRequested,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _TabChanged():
return tabChanged(_that);case _InviteRequested():
return inviteRequested(_that);case _UpdateRequested():
return updateRequested(_that);case _ResetPasswordRequested():
return resetPasswordRequested(_that);case _RolePermissionsRequested():
return rolePermissionsRequested(_that);case _ClearMessages():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _TabChanged value)?  tabChanged,TResult? Function( _InviteRequested value)?  inviteRequested,TResult? Function( _UpdateRequested value)?  updateRequested,TResult? Function( _ResetPasswordRequested value)?  resetPasswordRequested,TResult? Function( _RolePermissionsRequested value)?  rolePermissionsRequested,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _InviteRequested() when inviteRequested != null:
return inviteRequested(_that);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that);case _ResetPasswordRequested() when resetPasswordRequested != null:
return resetPasswordRequested(_that);case _RolePermissionsRequested() when rolePermissionsRequested != null:
return rolePermissionsRequested(_that);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int index)?  tabChanged,TResult Function( String email,  String fullName,  List<String> roleKeys,  String? temporaryPassword)?  inviteRequested,TResult Function( String staffId,  List<String>? roleKeys,  AdminAccountStatus? status)?  updateRequested,TResult Function( String staffId,  String newPassword)?  resetPasswordRequested,TResult Function( String roleId,  List<String> permissionKeys)?  rolePermissionsRequested,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _InviteRequested() when inviteRequested != null:
return inviteRequested(_that.email,_that.fullName,_that.roleKeys,_that.temporaryPassword);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.staffId,_that.roleKeys,_that.status);case _ResetPasswordRequested() when resetPasswordRequested != null:
return resetPasswordRequested(_that.staffId,_that.newPassword);case _RolePermissionsRequested() when rolePermissionsRequested != null:
return rolePermissionsRequested(_that.roleId,_that.permissionKeys);case _ClearMessages() when clearMessages != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int index)  tabChanged,required TResult Function( String email,  String fullName,  List<String> roleKeys,  String? temporaryPassword)  inviteRequested,required TResult Function( String staffId,  List<String>? roleKeys,  AdminAccountStatus? status)  updateRequested,required TResult Function( String staffId,  String newPassword)  resetPasswordRequested,required TResult Function( String roleId,  List<String> permissionKeys)  rolePermissionsRequested,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _TabChanged():
return tabChanged(_that.index);case _InviteRequested():
return inviteRequested(_that.email,_that.fullName,_that.roleKeys,_that.temporaryPassword);case _UpdateRequested():
return updateRequested(_that.staffId,_that.roleKeys,_that.status);case _ResetPasswordRequested():
return resetPasswordRequested(_that.staffId,_that.newPassword);case _RolePermissionsRequested():
return rolePermissionsRequested(_that.roleId,_that.permissionKeys);case _ClearMessages():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int index)?  tabChanged,TResult? Function( String email,  String fullName,  List<String> roleKeys,  String? temporaryPassword)?  inviteRequested,TResult? Function( String staffId,  List<String>? roleKeys,  AdminAccountStatus? status)?  updateRequested,TResult? Function( String staffId,  String newPassword)?  resetPasswordRequested,TResult? Function( String roleId,  List<String> permissionKeys)?  rolePermissionsRequested,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _InviteRequested() when inviteRequested != null:
return inviteRequested(_that.email,_that.fullName,_that.roleKeys,_that.temporaryPassword);case _UpdateRequested() when updateRequested != null:
return updateRequested(_that.staffId,_that.roleKeys,_that.status);case _ResetPasswordRequested() when resetPasswordRequested != null:
return resetPasswordRequested(_that.staffId,_that.newPassword);case _RolePermissionsRequested() when rolePermissionsRequested != null:
return rolePermissionsRequested(_that.roleId,_that.permissionKeys);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements StaffEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements StaffEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffEvent.refreshRequested()';
}


}




/// @nodoc


class _TabChanged implements StaffEvent {
  const _TabChanged(this.index);
  

 final  int index;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TabChangedCopyWith<_TabChanged> get copyWith => __$TabChangedCopyWithImpl<_TabChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TabChanged&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'StaffEvent.tabChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class _$TabChangedCopyWith<$Res> implements $StaffEventCopyWith<$Res> {
  factory _$TabChangedCopyWith(_TabChanged value, $Res Function(_TabChanged) _then) = __$TabChangedCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$TabChangedCopyWithImpl<$Res>
    implements _$TabChangedCopyWith<$Res> {
  __$TabChangedCopyWithImpl(this._self, this._then);

  final _TabChanged _self;
  final $Res Function(_TabChanged) _then;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_TabChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _InviteRequested implements StaffEvent {
  const _InviteRequested({required this.email, required this.fullName, required final  List<String> roleKeys, this.temporaryPassword}): _roleKeys = roleKeys;
  

 final  String email;
 final  String fullName;
 final  List<String> _roleKeys;
 List<String> get roleKeys {
  if (_roleKeys is EqualUnmodifiableListView) return _roleKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roleKeys);
}

 final  String? temporaryPassword;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InviteRequestedCopyWith<_InviteRequested> get copyWith => __$InviteRequestedCopyWithImpl<_InviteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InviteRequested&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&const DeepCollectionEquality().equals(other._roleKeys, _roleKeys)&&(identical(other.temporaryPassword, temporaryPassword) || other.temporaryPassword == temporaryPassword));
}


@override
int get hashCode => Object.hash(runtimeType,email,fullName,const DeepCollectionEquality().hash(_roleKeys),temporaryPassword);

@override
String toString() {
  return 'StaffEvent.inviteRequested(email: $email, fullName: $fullName, roleKeys: $roleKeys, temporaryPassword: $temporaryPassword)';
}


}

/// @nodoc
abstract mixin class _$InviteRequestedCopyWith<$Res> implements $StaffEventCopyWith<$Res> {
  factory _$InviteRequestedCopyWith(_InviteRequested value, $Res Function(_InviteRequested) _then) = __$InviteRequestedCopyWithImpl;
@useResult
$Res call({
 String email, String fullName, List<String> roleKeys, String? temporaryPassword
});




}
/// @nodoc
class __$InviteRequestedCopyWithImpl<$Res>
    implements _$InviteRequestedCopyWith<$Res> {
  __$InviteRequestedCopyWithImpl(this._self, this._then);

  final _InviteRequested _self;
  final $Res Function(_InviteRequested) _then;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? fullName = null,Object? roleKeys = null,Object? temporaryPassword = freezed,}) {
  return _then(_InviteRequested(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,roleKeys: null == roleKeys ? _self._roleKeys : roleKeys // ignore: cast_nullable_to_non_nullable
as List<String>,temporaryPassword: freezed == temporaryPassword ? _self.temporaryPassword : temporaryPassword // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _UpdateRequested implements StaffEvent {
  const _UpdateRequested({required this.staffId, final  List<String>? roleKeys, this.status}): _roleKeys = roleKeys;
  

 final  String staffId;
 final  List<String>? _roleKeys;
 List<String>? get roleKeys {
  final value = _roleKeys;
  if (value == null) return null;
  if (_roleKeys is EqualUnmodifiableListView) return _roleKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  AdminAccountStatus? status;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateRequestedCopyWith<_UpdateRequested> get copyWith => __$UpdateRequestedCopyWithImpl<_UpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateRequested&&(identical(other.staffId, staffId) || other.staffId == staffId)&&const DeepCollectionEquality().equals(other._roleKeys, _roleKeys)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,staffId,const DeepCollectionEquality().hash(_roleKeys),status);

@override
String toString() {
  return 'StaffEvent.updateRequested(staffId: $staffId, roleKeys: $roleKeys, status: $status)';
}


}

/// @nodoc
abstract mixin class _$UpdateRequestedCopyWith<$Res> implements $StaffEventCopyWith<$Res> {
  factory _$UpdateRequestedCopyWith(_UpdateRequested value, $Res Function(_UpdateRequested) _then) = __$UpdateRequestedCopyWithImpl;
@useResult
$Res call({
 String staffId, List<String>? roleKeys, AdminAccountStatus? status
});




}
/// @nodoc
class __$UpdateRequestedCopyWithImpl<$Res>
    implements _$UpdateRequestedCopyWith<$Res> {
  __$UpdateRequestedCopyWithImpl(this._self, this._then);

  final _UpdateRequested _self;
  final $Res Function(_UpdateRequested) _then;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? staffId = null,Object? roleKeys = freezed,Object? status = freezed,}) {
  return _then(_UpdateRequested(
staffId: null == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as String,roleKeys: freezed == roleKeys ? _self._roleKeys : roleKeys // ignore: cast_nullable_to_non_nullable
as List<String>?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AdminAccountStatus?,
  ));
}


}

/// @nodoc


class _ResetPasswordRequested implements StaffEvent {
  const _ResetPasswordRequested({required this.staffId, required this.newPassword});
  

 final  String staffId;
 final  String newPassword;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetPasswordRequestedCopyWith<_ResetPasswordRequested> get copyWith => __$ResetPasswordRequestedCopyWithImpl<_ResetPasswordRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetPasswordRequested&&(identical(other.staffId, staffId) || other.staffId == staffId)&&(identical(other.newPassword, newPassword) || other.newPassword == newPassword));
}


@override
int get hashCode => Object.hash(runtimeType,staffId,newPassword);

@override
String toString() {
  return 'StaffEvent.resetPasswordRequested(staffId: $staffId, newPassword: $newPassword)';
}


}

/// @nodoc
abstract mixin class _$ResetPasswordRequestedCopyWith<$Res> implements $StaffEventCopyWith<$Res> {
  factory _$ResetPasswordRequestedCopyWith(_ResetPasswordRequested value, $Res Function(_ResetPasswordRequested) _then) = __$ResetPasswordRequestedCopyWithImpl;
@useResult
$Res call({
 String staffId, String newPassword
});




}
/// @nodoc
class __$ResetPasswordRequestedCopyWithImpl<$Res>
    implements _$ResetPasswordRequestedCopyWith<$Res> {
  __$ResetPasswordRequestedCopyWithImpl(this._self, this._then);

  final _ResetPasswordRequested _self;
  final $Res Function(_ResetPasswordRequested) _then;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? staffId = null,Object? newPassword = null,}) {
  return _then(_ResetPasswordRequested(
staffId: null == staffId ? _self.staffId : staffId // ignore: cast_nullable_to_non_nullable
as String,newPassword: null == newPassword ? _self.newPassword : newPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RolePermissionsRequested implements StaffEvent {
  const _RolePermissionsRequested({required this.roleId, required final  List<String> permissionKeys}): _permissionKeys = permissionKeys;
  

 final  String roleId;
 final  List<String> _permissionKeys;
 List<String> get permissionKeys {
  if (_permissionKeys is EqualUnmodifiableListView) return _permissionKeys;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissionKeys);
}


/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RolePermissionsRequestedCopyWith<_RolePermissionsRequested> get copyWith => __$RolePermissionsRequestedCopyWithImpl<_RolePermissionsRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RolePermissionsRequested&&(identical(other.roleId, roleId) || other.roleId == roleId)&&const DeepCollectionEquality().equals(other._permissionKeys, _permissionKeys));
}


@override
int get hashCode => Object.hash(runtimeType,roleId,const DeepCollectionEquality().hash(_permissionKeys));

@override
String toString() {
  return 'StaffEvent.rolePermissionsRequested(roleId: $roleId, permissionKeys: $permissionKeys)';
}


}

/// @nodoc
abstract mixin class _$RolePermissionsRequestedCopyWith<$Res> implements $StaffEventCopyWith<$Res> {
  factory _$RolePermissionsRequestedCopyWith(_RolePermissionsRequested value, $Res Function(_RolePermissionsRequested) _then) = __$RolePermissionsRequestedCopyWithImpl;
@useResult
$Res call({
 String roleId, List<String> permissionKeys
});




}
/// @nodoc
class __$RolePermissionsRequestedCopyWithImpl<$Res>
    implements _$RolePermissionsRequestedCopyWith<$Res> {
  __$RolePermissionsRequestedCopyWithImpl(this._self, this._then);

  final _RolePermissionsRequested _self;
  final $Res Function(_RolePermissionsRequested) _then;

/// Create a copy of StaffEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? roleId = null,Object? permissionKeys = null,}) {
  return _then(_RolePermissionsRequested(
roleId: null == roleId ? _self.roleId : roleId // ignore: cast_nullable_to_non_nullable
as String,permissionKeys: null == permissionKeys ? _self._permissionKeys : permissionKeys // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class _ClearMessages implements StaffEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StaffEvent.clearMessages()';
}


}




// dart format on
