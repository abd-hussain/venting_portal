// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_notification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdminNotification {

 String get id;@JsonKey(name: 'user_id') String get userId; String get type; String get title; String get body;@JsonKey(name: 'is_read') bool get isRead;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of AdminNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminNotificationCopyWith<AdminNotification> get copyWith => _$AdminNotificationCopyWithImpl<AdminNotification>(this as AdminNotification, _$identity);

  /// Serializes this AdminNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,type,title,body,isRead,createdAt);

@override
String toString() {
  return 'AdminNotification(id: $id, userId: $userId, type: $type, title: $title, body: $body, isRead: $isRead, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $AdminNotificationCopyWith<$Res>  {
  factory $AdminNotificationCopyWith(AdminNotification value, $Res Function(AdminNotification) _then) = _$AdminNotificationCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String type, String title, String body,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$AdminNotificationCopyWithImpl<$Res>
    implements $AdminNotificationCopyWith<$Res> {
  _$AdminNotificationCopyWithImpl(this._self, this._then);

  final AdminNotification _self;
  final $Res Function(AdminNotification) _then;

/// Create a copy of AdminNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? type = null,Object? title = null,Object? body = null,Object? isRead = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminNotification].
extension AdminNotificationPatterns on AdminNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminNotification value)  $default,){
final _that = this;
switch (_that) {
case _AdminNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminNotification value)?  $default,){
final _that = this;
switch (_that) {
case _AdminNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String type,  String title,  String body, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminNotification() when $default != null:
return $default(_that.id,_that.userId,_that.type,_that.title,_that.body,_that.isRead,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id')  String userId,  String type,  String title,  String body, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _AdminNotification():
return $default(_that.id,_that.userId,_that.type,_that.title,_that.body,_that.isRead,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id')  String userId,  String type,  String title,  String body, @JsonKey(name: 'is_read')  bool isRead, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AdminNotification() when $default != null:
return $default(_that.id,_that.userId,_that.type,_that.title,_that.body,_that.isRead,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdminNotification implements AdminNotification {
  const _AdminNotification({required this.id, @JsonKey(name: 'user_id') required this.userId, required this.type, required this.title, required this.body, @JsonKey(name: 'is_read') this.isRead = false, @JsonKey(name: 'created_at') required this.createdAt});
  factory _AdminNotification.fromJson(Map<String, dynamic> json) => _$AdminNotificationFromJson(json);

@override final  String id;
@override@JsonKey(name: 'user_id') final  String userId;
@override final  String type;
@override final  String title;
@override final  String body;
@override@JsonKey(name: 'is_read') final  bool isRead;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of AdminNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminNotificationCopyWith<_AdminNotification> get copyWith => __$AdminNotificationCopyWithImpl<_AdminNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdminNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,type,title,body,isRead,createdAt);

@override
String toString() {
  return 'AdminNotification(id: $id, userId: $userId, type: $type, title: $title, body: $body, isRead: $isRead, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AdminNotificationCopyWith<$Res> implements $AdminNotificationCopyWith<$Res> {
  factory _$AdminNotificationCopyWith(_AdminNotification value, $Res Function(_AdminNotification) _then) = __$AdminNotificationCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id') String userId, String type, String title, String body,@JsonKey(name: 'is_read') bool isRead,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$AdminNotificationCopyWithImpl<$Res>
    implements _$AdminNotificationCopyWith<$Res> {
  __$AdminNotificationCopyWithImpl(this._self, this._then);

  final _AdminNotification _self;
  final $Res Function(_AdminNotification) _then;

/// Create a copy of AdminNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? type = null,Object? title = null,Object? body = null,Object? isRead = null,Object? createdAt = null,}) {
  return _then(_AdminNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$BroadcastResult {

@JsonKey(name: 'created_count') int get createdCount;
/// Create a copy of BroadcastResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastResultCopyWith<BroadcastResult> get copyWith => _$BroadcastResultCopyWithImpl<BroadcastResult>(this as BroadcastResult, _$identity);

  /// Serializes this BroadcastResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcastResult&&(identical(other.createdCount, createdCount) || other.createdCount == createdCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdCount);

@override
String toString() {
  return 'BroadcastResult(createdCount: $createdCount)';
}


}

/// @nodoc
abstract mixin class $BroadcastResultCopyWith<$Res>  {
  factory $BroadcastResultCopyWith(BroadcastResult value, $Res Function(BroadcastResult) _then) = _$BroadcastResultCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'created_count') int createdCount
});




}
/// @nodoc
class _$BroadcastResultCopyWithImpl<$Res>
    implements $BroadcastResultCopyWith<$Res> {
  _$BroadcastResultCopyWithImpl(this._self, this._then);

  final BroadcastResult _self;
  final $Res Function(BroadcastResult) _then;

/// Create a copy of BroadcastResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? createdCount = null,}) {
  return _then(_self.copyWith(
createdCount: null == createdCount ? _self.createdCount : createdCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BroadcastResult].
extension BroadcastResultPatterns on BroadcastResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BroadcastResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BroadcastResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BroadcastResult value)  $default,){
final _that = this;
switch (_that) {
case _BroadcastResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BroadcastResult value)?  $default,){
final _that = this;
switch (_that) {
case _BroadcastResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'created_count')  int createdCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BroadcastResult() when $default != null:
return $default(_that.createdCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'created_count')  int createdCount)  $default,) {final _that = this;
switch (_that) {
case _BroadcastResult():
return $default(_that.createdCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'created_count')  int createdCount)?  $default,) {final _that = this;
switch (_that) {
case _BroadcastResult() when $default != null:
return $default(_that.createdCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BroadcastResult implements BroadcastResult {
  const _BroadcastResult({@JsonKey(name: 'created_count') this.createdCount = 0});
  factory _BroadcastResult.fromJson(Map<String, dynamic> json) => _$BroadcastResultFromJson(json);

@override@JsonKey(name: 'created_count') final  int createdCount;

/// Create a copy of BroadcastResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BroadcastResultCopyWith<_BroadcastResult> get copyWith => __$BroadcastResultCopyWithImpl<_BroadcastResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BroadcastResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BroadcastResult&&(identical(other.createdCount, createdCount) || other.createdCount == createdCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,createdCount);

@override
String toString() {
  return 'BroadcastResult(createdCount: $createdCount)';
}


}

/// @nodoc
abstract mixin class _$BroadcastResultCopyWith<$Res> implements $BroadcastResultCopyWith<$Res> {
  factory _$BroadcastResultCopyWith(_BroadcastResult value, $Res Function(_BroadcastResult) _then) = __$BroadcastResultCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'created_count') int createdCount
});




}
/// @nodoc
class __$BroadcastResultCopyWithImpl<$Res>
    implements _$BroadcastResultCopyWith<$Res> {
  __$BroadcastResultCopyWithImpl(this._self, this._then);

  final _BroadcastResult _self;
  final $Res Function(_BroadcastResult) _then;

/// Create a copy of BroadcastResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? createdCount = null,}) {
  return _then(_BroadcastResult(
createdCount: null == createdCount ? _self.createdCount : createdCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
