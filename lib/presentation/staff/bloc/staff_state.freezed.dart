// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'staff_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffState {

 int get tabIndex; ProcessStatus get status; ProcessStatus get actionStatus; List<StaffMember> get staff; List<AdminRole> get roles; List<AdminPermissionItem> get permissions; String? get errorMessage; String? get actionErrorMessage; String? get successMessage; String? get lastTemporaryPassword; String? get lastInvitedEmail;
/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffStateCopyWith<StaffState> get copyWith => _$StaffStateCopyWithImpl<StaffState>(this as StaffState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other.staff, staff)&&const DeepCollectionEquality().equals(other.roles, roles)&&const DeepCollectionEquality().equals(other.permissions, permissions)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.lastTemporaryPassword, lastTemporaryPassword) || other.lastTemporaryPassword == lastTemporaryPassword)&&(identical(other.lastInvitedEmail, lastInvitedEmail) || other.lastInvitedEmail == lastInvitedEmail));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,status,actionStatus,const DeepCollectionEquality().hash(staff),const DeepCollectionEquality().hash(roles),const DeepCollectionEquality().hash(permissions),errorMessage,actionErrorMessage,successMessage,lastTemporaryPassword,lastInvitedEmail);

@override
String toString() {
  return 'StaffState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, staff: $staff, roles: $roles, permissions: $permissions, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage, lastTemporaryPassword: $lastTemporaryPassword, lastInvitedEmail: $lastInvitedEmail)';
}


}

/// @nodoc
abstract mixin class $StaffStateCopyWith<$Res>  {
  factory $StaffStateCopyWith(StaffState value, $Res Function(StaffState) _then) = _$StaffStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, List<StaffMember> staff, List<AdminRole> roles, List<AdminPermissionItem> permissions, String? errorMessage, String? actionErrorMessage, String? successMessage, String? lastTemporaryPassword, String? lastInvitedEmail
});




}
/// @nodoc
class _$StaffStateCopyWithImpl<$Res>
    implements $StaffStateCopyWith<$Res> {
  _$StaffStateCopyWithImpl(this._self, this._then);

  final StaffState _self;
  final $Res Function(StaffState) _then;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? staff = null,Object? roles = null,Object? permissions = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,Object? lastTemporaryPassword = freezed,Object? lastInvitedEmail = freezed,}) {
  return _then(_self.copyWith(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,staff: null == staff ? _self.staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffMember>,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<AdminRole>,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<AdminPermissionItem>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,lastTemporaryPassword: freezed == lastTemporaryPassword ? _self.lastTemporaryPassword : lastTemporaryPassword // ignore: cast_nullable_to_non_nullable
as String?,lastInvitedEmail: freezed == lastInvitedEmail ? _self.lastInvitedEmail : lastInvitedEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffState].
extension StaffStatePatterns on StaffState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffState value)  $default,){
final _that = this;
switch (_that) {
case _StaffState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffState value)?  $default,){
final _that = this;
switch (_that) {
case _StaffState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<StaffMember> staff,  List<AdminRole> roles,  List<AdminPermissionItem> permissions,  String? errorMessage,  String? actionErrorMessage,  String? successMessage,  String? lastTemporaryPassword,  String? lastInvitedEmail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.staff,_that.roles,_that.permissions,_that.errorMessage,_that.actionErrorMessage,_that.successMessage,_that.lastTemporaryPassword,_that.lastInvitedEmail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<StaffMember> staff,  List<AdminRole> roles,  List<AdminPermissionItem> permissions,  String? errorMessage,  String? actionErrorMessage,  String? successMessage,  String? lastTemporaryPassword,  String? lastInvitedEmail)  $default,) {final _that = this;
switch (_that) {
case _StaffState():
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.staff,_that.roles,_that.permissions,_that.errorMessage,_that.actionErrorMessage,_that.successMessage,_that.lastTemporaryPassword,_that.lastInvitedEmail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  ProcessStatus status,  ProcessStatus actionStatus,  List<StaffMember> staff,  List<AdminRole> roles,  List<AdminPermissionItem> permissions,  String? errorMessage,  String? actionErrorMessage,  String? successMessage,  String? lastTemporaryPassword,  String? lastInvitedEmail)?  $default,) {final _that = this;
switch (_that) {
case _StaffState() when $default != null:
return $default(_that.tabIndex,_that.status,_that.actionStatus,_that.staff,_that.roles,_that.permissions,_that.errorMessage,_that.actionErrorMessage,_that.successMessage,_that.lastTemporaryPassword,_that.lastInvitedEmail);case _:
  return null;

}
}

}

/// @nodoc


class _StaffState implements StaffState {
  const _StaffState({this.tabIndex = 0, this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, final  List<StaffMember> staff = const <StaffMember>[], final  List<AdminRole> roles = const <AdminRole>[], final  List<AdminPermissionItem> permissions = const <AdminPermissionItem>[], this.errorMessage, this.actionErrorMessage, this.successMessage, this.lastTemporaryPassword, this.lastInvitedEmail}): _staff = staff,_roles = roles,_permissions = permissions;
  

@override@JsonKey() final  int tabIndex;
@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
 final  List<StaffMember> _staff;
@override@JsonKey() List<StaffMember> get staff {
  if (_staff is EqualUnmodifiableListView) return _staff;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_staff);
}

 final  List<AdminRole> _roles;
@override@JsonKey() List<AdminRole> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

 final  List<AdminPermissionItem> _permissions;
@override@JsonKey() List<AdminPermissionItem> get permissions {
  if (_permissions is EqualUnmodifiableListView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_permissions);
}

@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? successMessage;
@override final  String? lastTemporaryPassword;
@override final  String? lastInvitedEmail;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffStateCopyWith<_StaffState> get copyWith => __$StaffStateCopyWithImpl<_StaffState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other._staff, _staff)&&const DeepCollectionEquality().equals(other._roles, _roles)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.lastTemporaryPassword, lastTemporaryPassword) || other.lastTemporaryPassword == lastTemporaryPassword)&&(identical(other.lastInvitedEmail, lastInvitedEmail) || other.lastInvitedEmail == lastInvitedEmail));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,status,actionStatus,const DeepCollectionEquality().hash(_staff),const DeepCollectionEquality().hash(_roles),const DeepCollectionEquality().hash(_permissions),errorMessage,actionErrorMessage,successMessage,lastTemporaryPassword,lastInvitedEmail);

@override
String toString() {
  return 'StaffState(tabIndex: $tabIndex, status: $status, actionStatus: $actionStatus, staff: $staff, roles: $roles, permissions: $permissions, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage, lastTemporaryPassword: $lastTemporaryPassword, lastInvitedEmail: $lastInvitedEmail)';
}


}

/// @nodoc
abstract mixin class _$StaffStateCopyWith<$Res> implements $StaffStateCopyWith<$Res> {
  factory _$StaffStateCopyWith(_StaffState value, $Res Function(_StaffState) _then) = __$StaffStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, ProcessStatus status, ProcessStatus actionStatus, List<StaffMember> staff, List<AdminRole> roles, List<AdminPermissionItem> permissions, String? errorMessage, String? actionErrorMessage, String? successMessage, String? lastTemporaryPassword, String? lastInvitedEmail
});




}
/// @nodoc
class __$StaffStateCopyWithImpl<$Res>
    implements _$StaffStateCopyWith<$Res> {
  __$StaffStateCopyWithImpl(this._self, this._then);

  final _StaffState _self;
  final $Res Function(_StaffState) _then;

/// Create a copy of StaffState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? status = null,Object? actionStatus = null,Object? staff = null,Object? roles = null,Object? permissions = null,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,Object? lastTemporaryPassword = freezed,Object? lastInvitedEmail = freezed,}) {
  return _then(_StaffState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,staff: null == staff ? _self._staff : staff // ignore: cast_nullable_to_non_nullable
as List<StaffMember>,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<AdminRole>,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as List<AdminPermissionItem>,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,lastTemporaryPassword: freezed == lastTemporaryPassword ? _self.lastTemporaryPassword : lastTemporaryPassword // ignore: cast_nullable_to_non_nullable
as String?,lastInvitedEmail: freezed == lastInvitedEmail ? _self.lastInvitedEmail : lastInvitedEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
