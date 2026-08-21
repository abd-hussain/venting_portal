// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AuditLogEntry {

 String get id;@JsonKey(name: 'admin_user_id') String get adminUserId; String get action;@JsonKey(name: 'entity_type') String get entityType;@JsonKey(name: 'entity_id') String get entityId;@JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) Map<String, dynamic>? get before;@JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) Map<String, dynamic>? get after; String? get ip;@JsonKey(name: 'user_agent') String? get userAgent;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of AuditLogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditLogEntryCopyWith<AuditLogEntry> get copyWith => _$AuditLogEntryCopyWithImpl<AuditLogEntry>(this as AuditLogEntry, _$identity);

  /// Serializes this AuditLogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditLogEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.adminUserId, adminUserId) || other.adminUserId == adminUserId)&&(identical(other.action, action) || other.action == action)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&const DeepCollectionEquality().equals(other.before, before)&&const DeepCollectionEquality().equals(other.after, after)&&(identical(other.ip, ip) || other.ip == ip)&&(identical(other.userAgent, userAgent) || other.userAgent == userAgent)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,adminUserId,action,entityType,entityId,const DeepCollectionEquality().hash(before),const DeepCollectionEquality().hash(after),ip,userAgent,createdAt);

@override
String toString() {
  return 'AuditLogEntry(id: $id, adminUserId: $adminUserId, action: $action, entityType: $entityType, entityId: $entityId, before: $before, after: $after, ip: $ip, userAgent: $userAgent, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $AuditLogEntryCopyWith<$Res>  {
  factory $AuditLogEntryCopyWith(AuditLogEntry value, $Res Function(AuditLogEntry) _then) = _$AuditLogEntryCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'admin_user_id') String adminUserId, String action,@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'entity_id') String entityId,@JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) Map<String, dynamic>? before,@JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) Map<String, dynamic>? after, String? ip,@JsonKey(name: 'user_agent') String? userAgent,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$AuditLogEntryCopyWithImpl<$Res>
    implements $AuditLogEntryCopyWith<$Res> {
  _$AuditLogEntryCopyWithImpl(this._self, this._then);

  final AuditLogEntry _self;
  final $Res Function(AuditLogEntry) _then;

/// Create a copy of AuditLogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? adminUserId = null,Object? action = null,Object? entityType = null,Object? entityId = null,Object? before = freezed,Object? after = freezed,Object? ip = freezed,Object? userAgent = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,adminUserId: null == adminUserId ? _self.adminUserId : adminUserId // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,after: freezed == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,ip: freezed == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String?,userAgent: freezed == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditLogEntry].
extension AuditLogEntryPatterns on AuditLogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditLogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditLogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditLogEntry value)  $default,){
final _that = this;
switch (_that) {
case _AuditLogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditLogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _AuditLogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'admin_user_id')  String adminUserId,  String action, @JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'entity_id')  String entityId, @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson)  Map<String, dynamic>? before, @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson)  Map<String, dynamic>? after,  String? ip, @JsonKey(name: 'user_agent')  String? userAgent, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditLogEntry() when $default != null:
return $default(_that.id,_that.adminUserId,_that.action,_that.entityType,_that.entityId,_that.before,_that.after,_that.ip,_that.userAgent,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'admin_user_id')  String adminUserId,  String action, @JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'entity_id')  String entityId, @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson)  Map<String, dynamic>? before, @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson)  Map<String, dynamic>? after,  String? ip, @JsonKey(name: 'user_agent')  String? userAgent, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _AuditLogEntry():
return $default(_that.id,_that.adminUserId,_that.action,_that.entityType,_that.entityId,_that.before,_that.after,_that.ip,_that.userAgent,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'admin_user_id')  String adminUserId,  String action, @JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'entity_id')  String entityId, @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson)  Map<String, dynamic>? before, @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson)  Map<String, dynamic>? after,  String? ip, @JsonKey(name: 'user_agent')  String? userAgent, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AuditLogEntry() when $default != null:
return $default(_that.id,_that.adminUserId,_that.action,_that.entityType,_that.entityId,_that.before,_that.after,_that.ip,_that.userAgent,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditLogEntry implements AuditLogEntry {
  const _AuditLogEntry({required this.id, @JsonKey(name: 'admin_user_id') required this.adminUserId, required this.action, @JsonKey(name: 'entity_type') required this.entityType, @JsonKey(name: 'entity_id') required this.entityId, @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) final  Map<String, dynamic>? before, @JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) final  Map<String, dynamic>? after, this.ip, @JsonKey(name: 'user_agent') this.userAgent, @JsonKey(name: 'created_at') required this.createdAt}): _before = before,_after = after;
  factory _AuditLogEntry.fromJson(Map<String, dynamic> json) => _$AuditLogEntryFromJson(json);

@override final  String id;
@override@JsonKey(name: 'admin_user_id') final  String adminUserId;
@override final  String action;
@override@JsonKey(name: 'entity_type') final  String entityType;
@override@JsonKey(name: 'entity_id') final  String entityId;
 final  Map<String, dynamic>? _before;
@override@JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) Map<String, dynamic>? get before {
  final value = _before;
  if (value == null) return null;
  if (_before is EqualUnmodifiableMapView) return _before;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _after;
@override@JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) Map<String, dynamic>? get after {
  final value = _after;
  if (value == null) return null;
  if (_after is EqualUnmodifiableMapView) return _after;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? ip;
@override@JsonKey(name: 'user_agent') final  String? userAgent;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of AuditLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditLogEntryCopyWith<_AuditLogEntry> get copyWith => __$AuditLogEntryCopyWithImpl<_AuditLogEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditLogEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditLogEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.adminUserId, adminUserId) || other.adminUserId == adminUserId)&&(identical(other.action, action) || other.action == action)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&const DeepCollectionEquality().equals(other._before, _before)&&const DeepCollectionEquality().equals(other._after, _after)&&(identical(other.ip, ip) || other.ip == ip)&&(identical(other.userAgent, userAgent) || other.userAgent == userAgent)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,adminUserId,action,entityType,entityId,const DeepCollectionEquality().hash(_before),const DeepCollectionEquality().hash(_after),ip,userAgent,createdAt);

@override
String toString() {
  return 'AuditLogEntry(id: $id, adminUserId: $adminUserId, action: $action, entityType: $entityType, entityId: $entityId, before: $before, after: $after, ip: $ip, userAgent: $userAgent, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AuditLogEntryCopyWith<$Res> implements $AuditLogEntryCopyWith<$Res> {
  factory _$AuditLogEntryCopyWith(_AuditLogEntry value, $Res Function(_AuditLogEntry) _then) = __$AuditLogEntryCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'admin_user_id') String adminUserId, String action,@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'entity_id') String entityId,@JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) Map<String, dynamic>? before,@JsonKey(fromJson: _jsonMapFromJson, toJson: _jsonMapToJson) Map<String, dynamic>? after, String? ip,@JsonKey(name: 'user_agent') String? userAgent,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$AuditLogEntryCopyWithImpl<$Res>
    implements _$AuditLogEntryCopyWith<$Res> {
  __$AuditLogEntryCopyWithImpl(this._self, this._then);

  final _AuditLogEntry _self;
  final $Res Function(_AuditLogEntry) _then;

/// Create a copy of AuditLogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? adminUserId = null,Object? action = null,Object? entityType = null,Object? entityId = null,Object? before = freezed,Object? after = freezed,Object? ip = freezed,Object? userAgent = freezed,Object? createdAt = null,}) {
  return _then(_AuditLogEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,adminUserId: null == adminUserId ? _self.adminUserId : adminUserId // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String,before: freezed == before ? _self._before : before // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,after: freezed == after ? _self._after : after // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,ip: freezed == ip ? _self.ip : ip // ignore: cast_nullable_to_non_nullable
as String?,userAgent: freezed == userAgent ? _self.userAgent : userAgent // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
