// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionReport {

 String get id;@JsonKey(name: 'session_id') String get sessionId;@JsonKey(name: 'reporter_user_id') String get reporterUserId;@JsonKey(name: 'reported_role') String get reportedRole; String get reason; String? get details; String get status;@JsonKey(name: 'assigned_admin_id') String? get assignedAdminId;@JsonKey(name: 'resolved_at') DateTime? get resolvedAt;@JsonKey(name: 'resolution_note') String? get resolutionNote;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionReportCopyWith<SessionReport> get copyWith => _$SessionReportCopyWithImpl<SessionReport>(this as SessionReport, _$identity);

  /// Serializes this SessionReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionReport&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.reporterUserId, reporterUserId) || other.reporterUserId == reporterUserId)&&(identical(other.reportedRole, reportedRole) || other.reportedRole == reportedRole)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.details, details) || other.details == details)&&(identical(other.status, status) || other.status == status)&&(identical(other.assignedAdminId, assignedAdminId) || other.assignedAdminId == assignedAdminId)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.resolutionNote, resolutionNote) || other.resolutionNote == resolutionNote)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sessionId,reporterUserId,reportedRole,reason,details,status,assignedAdminId,resolvedAt,resolutionNote,createdAt);

@override
String toString() {
  return 'SessionReport(id: $id, sessionId: $sessionId, reporterUserId: $reporterUserId, reportedRole: $reportedRole, reason: $reason, details: $details, status: $status, assignedAdminId: $assignedAdminId, resolvedAt: $resolvedAt, resolutionNote: $resolutionNote, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SessionReportCopyWith<$Res>  {
  factory $SessionReportCopyWith(SessionReport value, $Res Function(SessionReport) _then) = _$SessionReportCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'session_id') String sessionId,@JsonKey(name: 'reporter_user_id') String reporterUserId,@JsonKey(name: 'reported_role') String reportedRole, String reason, String? details, String status,@JsonKey(name: 'assigned_admin_id') String? assignedAdminId,@JsonKey(name: 'resolved_at') DateTime? resolvedAt,@JsonKey(name: 'resolution_note') String? resolutionNote,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$SessionReportCopyWithImpl<$Res>
    implements $SessionReportCopyWith<$Res> {
  _$SessionReportCopyWithImpl(this._self, this._then);

  final SessionReport _self;
  final $Res Function(SessionReport) _then;

/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sessionId = null,Object? reporterUserId = null,Object? reportedRole = null,Object? reason = null,Object? details = freezed,Object? status = null,Object? assignedAdminId = freezed,Object? resolvedAt = freezed,Object? resolutionNote = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,reporterUserId: null == reporterUserId ? _self.reporterUserId : reporterUserId // ignore: cast_nullable_to_non_nullable
as String,reportedRole: null == reportedRole ? _self.reportedRole : reportedRole // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,assignedAdminId: freezed == assignedAdminId ? _self.assignedAdminId : assignedAdminId // ignore: cast_nullable_to_non_nullable
as String?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resolutionNote: freezed == resolutionNote ? _self.resolutionNote : resolutionNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionReport].
extension SessionReportPatterns on SessionReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionReport value)  $default,){
final _that = this;
switch (_that) {
case _SessionReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionReport value)?  $default,){
final _that = this;
switch (_that) {
case _SessionReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'session_id')  String sessionId, @JsonKey(name: 'reporter_user_id')  String reporterUserId, @JsonKey(name: 'reported_role')  String reportedRole,  String reason,  String? details,  String status, @JsonKey(name: 'assigned_admin_id')  String? assignedAdminId, @JsonKey(name: 'resolved_at')  DateTime? resolvedAt, @JsonKey(name: 'resolution_note')  String? resolutionNote, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionReport() when $default != null:
return $default(_that.id,_that.sessionId,_that.reporterUserId,_that.reportedRole,_that.reason,_that.details,_that.status,_that.assignedAdminId,_that.resolvedAt,_that.resolutionNote,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'session_id')  String sessionId, @JsonKey(name: 'reporter_user_id')  String reporterUserId, @JsonKey(name: 'reported_role')  String reportedRole,  String reason,  String? details,  String status, @JsonKey(name: 'assigned_admin_id')  String? assignedAdminId, @JsonKey(name: 'resolved_at')  DateTime? resolvedAt, @JsonKey(name: 'resolution_note')  String? resolutionNote, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SessionReport():
return $default(_that.id,_that.sessionId,_that.reporterUserId,_that.reportedRole,_that.reason,_that.details,_that.status,_that.assignedAdminId,_that.resolvedAt,_that.resolutionNote,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'session_id')  String sessionId, @JsonKey(name: 'reporter_user_id')  String reporterUserId, @JsonKey(name: 'reported_role')  String reportedRole,  String reason,  String? details,  String status, @JsonKey(name: 'assigned_admin_id')  String? assignedAdminId, @JsonKey(name: 'resolved_at')  DateTime? resolvedAt, @JsonKey(name: 'resolution_note')  String? resolutionNote, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SessionReport() when $default != null:
return $default(_that.id,_that.sessionId,_that.reporterUserId,_that.reportedRole,_that.reason,_that.details,_that.status,_that.assignedAdminId,_that.resolvedAt,_that.resolutionNote,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionReport extends SessionReport {
  const _SessionReport({required this.id, @JsonKey(name: 'session_id') required this.sessionId, @JsonKey(name: 'reporter_user_id') required this.reporterUserId, @JsonKey(name: 'reported_role') required this.reportedRole, required this.reason, this.details, required this.status, @JsonKey(name: 'assigned_admin_id') this.assignedAdminId, @JsonKey(name: 'resolved_at') this.resolvedAt, @JsonKey(name: 'resolution_note') this.resolutionNote, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _SessionReport.fromJson(Map<String, dynamic> json) => _$SessionReportFromJson(json);

@override final  String id;
@override@JsonKey(name: 'session_id') final  String sessionId;
@override@JsonKey(name: 'reporter_user_id') final  String reporterUserId;
@override@JsonKey(name: 'reported_role') final  String reportedRole;
@override final  String reason;
@override final  String? details;
@override final  String status;
@override@JsonKey(name: 'assigned_admin_id') final  String? assignedAdminId;
@override@JsonKey(name: 'resolved_at') final  DateTime? resolvedAt;
@override@JsonKey(name: 'resolution_note') final  String? resolutionNote;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionReportCopyWith<_SessionReport> get copyWith => __$SessionReportCopyWithImpl<_SessionReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionReportToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionReport&&(identical(other.id, id) || other.id == id)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.reporterUserId, reporterUserId) || other.reporterUserId == reporterUserId)&&(identical(other.reportedRole, reportedRole) || other.reportedRole == reportedRole)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.details, details) || other.details == details)&&(identical(other.status, status) || other.status == status)&&(identical(other.assignedAdminId, assignedAdminId) || other.assignedAdminId == assignedAdminId)&&(identical(other.resolvedAt, resolvedAt) || other.resolvedAt == resolvedAt)&&(identical(other.resolutionNote, resolutionNote) || other.resolutionNote == resolutionNote)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,sessionId,reporterUserId,reportedRole,reason,details,status,assignedAdminId,resolvedAt,resolutionNote,createdAt);

@override
String toString() {
  return 'SessionReport(id: $id, sessionId: $sessionId, reporterUserId: $reporterUserId, reportedRole: $reportedRole, reason: $reason, details: $details, status: $status, assignedAdminId: $assignedAdminId, resolvedAt: $resolvedAt, resolutionNote: $resolutionNote, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SessionReportCopyWith<$Res> implements $SessionReportCopyWith<$Res> {
  factory _$SessionReportCopyWith(_SessionReport value, $Res Function(_SessionReport) _then) = __$SessionReportCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'session_id') String sessionId,@JsonKey(name: 'reporter_user_id') String reporterUserId,@JsonKey(name: 'reported_role') String reportedRole, String reason, String? details, String status,@JsonKey(name: 'assigned_admin_id') String? assignedAdminId,@JsonKey(name: 'resolved_at') DateTime? resolvedAt,@JsonKey(name: 'resolution_note') String? resolutionNote,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$SessionReportCopyWithImpl<$Res>
    implements _$SessionReportCopyWith<$Res> {
  __$SessionReportCopyWithImpl(this._self, this._then);

  final _SessionReport _self;
  final $Res Function(_SessionReport) _then;

/// Create a copy of SessionReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sessionId = null,Object? reporterUserId = null,Object? reportedRole = null,Object? reason = null,Object? details = freezed,Object? status = null,Object? assignedAdminId = freezed,Object? resolvedAt = freezed,Object? resolutionNote = freezed,Object? createdAt = null,}) {
  return _then(_SessionReport(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,reporterUserId: null == reporterUserId ? _self.reporterUserId : reporterUserId // ignore: cast_nullable_to_non_nullable
as String,reportedRole: null == reportedRole ? _self.reportedRole : reportedRole // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,details: freezed == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,assignedAdminId: freezed == assignedAdminId ? _self.assignedAdminId : assignedAdminId // ignore: cast_nullable_to_non_nullable
as String?,resolvedAt: freezed == resolvedAt ? _self.resolvedAt : resolvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,resolutionNote: freezed == resolutionNote ? _self.resolutionNote : resolutionNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
