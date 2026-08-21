// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audit_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuditState {

 ProcessStatus get status; String get adminUserIdInput; String get entityTypeInput; String get entityIdInput; DateTime? get from; DateTime? get to; List<AuditLogEntry> get entries; int get total; int get page; int get pageSize; AuditLogEntry? get selectedEntry; String? get errorMessage;
/// Create a copy of AuditState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditStateCopyWith<AuditState> get copyWith => _$AuditStateCopyWithImpl<AuditState>(this as AuditState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditState&&(identical(other.status, status) || other.status == status)&&(identical(other.adminUserIdInput, adminUserIdInput) || other.adminUserIdInput == adminUserIdInput)&&(identical(other.entityTypeInput, entityTypeInput) || other.entityTypeInput == entityTypeInput)&&(identical(other.entityIdInput, entityIdInput) || other.entityIdInput == entityIdInput)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&const DeepCollectionEquality().equals(other.entries, entries)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedEntry, selectedEntry) || other.selectedEntry == selectedEntry)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,adminUserIdInput,entityTypeInput,entityIdInput,from,to,const DeepCollectionEquality().hash(entries),total,page,pageSize,selectedEntry,errorMessage);

@override
String toString() {
  return 'AuditState(status: $status, adminUserIdInput: $adminUserIdInput, entityTypeInput: $entityTypeInput, entityIdInput: $entityIdInput, from: $from, to: $to, entries: $entries, total: $total, page: $page, pageSize: $pageSize, selectedEntry: $selectedEntry, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $AuditStateCopyWith<$Res>  {
  factory $AuditStateCopyWith(AuditState value, $Res Function(AuditState) _then) = _$AuditStateCopyWithImpl;
@useResult
$Res call({
 ProcessStatus status, String adminUserIdInput, String entityTypeInput, String entityIdInput, DateTime? from, DateTime? to, List<AuditLogEntry> entries, int total, int page, int pageSize, AuditLogEntry? selectedEntry, String? errorMessage
});


$AuditLogEntryCopyWith<$Res>? get selectedEntry;

}
/// @nodoc
class _$AuditStateCopyWithImpl<$Res>
    implements $AuditStateCopyWith<$Res> {
  _$AuditStateCopyWithImpl(this._self, this._then);

  final AuditState _self;
  final $Res Function(AuditState) _then;

/// Create a copy of AuditState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? adminUserIdInput = null,Object? entityTypeInput = null,Object? entityIdInput = null,Object? from = freezed,Object? to = freezed,Object? entries = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedEntry = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,adminUserIdInput: null == adminUserIdInput ? _self.adminUserIdInput : adminUserIdInput // ignore: cast_nullable_to_non_nullable
as String,entityTypeInput: null == entityTypeInput ? _self.entityTypeInput : entityTypeInput // ignore: cast_nullable_to_non_nullable
as String,entityIdInput: null == entityIdInput ? _self.entityIdInput : entityIdInput // ignore: cast_nullable_to_non_nullable
as String,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as List<AuditLogEntry>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedEntry: freezed == selectedEntry ? _self.selectedEntry : selectedEntry // ignore: cast_nullable_to_non_nullable
as AuditLogEntry?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AuditState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuditLogEntryCopyWith<$Res>? get selectedEntry {
    if (_self.selectedEntry == null) {
    return null;
  }

  return $AuditLogEntryCopyWith<$Res>(_self.selectedEntry!, (value) {
    return _then(_self.copyWith(selectedEntry: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuditState].
extension AuditStatePatterns on AuditState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditState value)  $default,){
final _that = this;
switch (_that) {
case _AuditState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditState value)?  $default,){
final _that = this;
switch (_that) {
case _AuditState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProcessStatus status,  String adminUserIdInput,  String entityTypeInput,  String entityIdInput,  DateTime? from,  DateTime? to,  List<AuditLogEntry> entries,  int total,  int page,  int pageSize,  AuditLogEntry? selectedEntry,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditState() when $default != null:
return $default(_that.status,_that.adminUserIdInput,_that.entityTypeInput,_that.entityIdInput,_that.from,_that.to,_that.entries,_that.total,_that.page,_that.pageSize,_that.selectedEntry,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProcessStatus status,  String adminUserIdInput,  String entityTypeInput,  String entityIdInput,  DateTime? from,  DateTime? to,  List<AuditLogEntry> entries,  int total,  int page,  int pageSize,  AuditLogEntry? selectedEntry,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _AuditState():
return $default(_that.status,_that.adminUserIdInput,_that.entityTypeInput,_that.entityIdInput,_that.from,_that.to,_that.entries,_that.total,_that.page,_that.pageSize,_that.selectedEntry,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProcessStatus status,  String adminUserIdInput,  String entityTypeInput,  String entityIdInput,  DateTime? from,  DateTime? to,  List<AuditLogEntry> entries,  int total,  int page,  int pageSize,  AuditLogEntry? selectedEntry,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _AuditState() when $default != null:
return $default(_that.status,_that.adminUserIdInput,_that.entityTypeInput,_that.entityIdInput,_that.from,_that.to,_that.entries,_that.total,_that.page,_that.pageSize,_that.selectedEntry,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _AuditState implements AuditState {
  const _AuditState({this.status = ProcessStatus.idle, this.adminUserIdInput = '', this.entityTypeInput = '', this.entityIdInput = '', this.from, this.to, final  List<AuditLogEntry> entries = const <AuditLogEntry>[], this.total = 0, this.page = 1, this.pageSize = 20, this.selectedEntry, this.errorMessage}): _entries = entries;
  

@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  String adminUserIdInput;
@override@JsonKey() final  String entityTypeInput;
@override@JsonKey() final  String entityIdInput;
@override final  DateTime? from;
@override final  DateTime? to;
 final  List<AuditLogEntry> _entries;
@override@JsonKey() List<AuditLogEntry> get entries {
  if (_entries is EqualUnmodifiableListView) return _entries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_entries);
}

@override@JsonKey() final  int total;
@override@JsonKey() final  int page;
@override@JsonKey() final  int pageSize;
@override final  AuditLogEntry? selectedEntry;
@override final  String? errorMessage;

/// Create a copy of AuditState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditStateCopyWith<_AuditState> get copyWith => __$AuditStateCopyWithImpl<_AuditState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditState&&(identical(other.status, status) || other.status == status)&&(identical(other.adminUserIdInput, adminUserIdInput) || other.adminUserIdInput == adminUserIdInput)&&(identical(other.entityTypeInput, entityTypeInput) || other.entityTypeInput == entityTypeInput)&&(identical(other.entityIdInput, entityIdInput) || other.entityIdInput == entityIdInput)&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to)&&const DeepCollectionEquality().equals(other._entries, _entries)&&(identical(other.total, total) || other.total == total)&&(identical(other.page, page) || other.page == page)&&(identical(other.pageSize, pageSize) || other.pageSize == pageSize)&&(identical(other.selectedEntry, selectedEntry) || other.selectedEntry == selectedEntry)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,adminUserIdInput,entityTypeInput,entityIdInput,from,to,const DeepCollectionEquality().hash(_entries),total,page,pageSize,selectedEntry,errorMessage);

@override
String toString() {
  return 'AuditState(status: $status, adminUserIdInput: $adminUserIdInput, entityTypeInput: $entityTypeInput, entityIdInput: $entityIdInput, from: $from, to: $to, entries: $entries, total: $total, page: $page, pageSize: $pageSize, selectedEntry: $selectedEntry, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$AuditStateCopyWith<$Res> implements $AuditStateCopyWith<$Res> {
  factory _$AuditStateCopyWith(_AuditState value, $Res Function(_AuditState) _then) = __$AuditStateCopyWithImpl;
@override @useResult
$Res call({
 ProcessStatus status, String adminUserIdInput, String entityTypeInput, String entityIdInput, DateTime? from, DateTime? to, List<AuditLogEntry> entries, int total, int page, int pageSize, AuditLogEntry? selectedEntry, String? errorMessage
});


@override $AuditLogEntryCopyWith<$Res>? get selectedEntry;

}
/// @nodoc
class __$AuditStateCopyWithImpl<$Res>
    implements _$AuditStateCopyWith<$Res> {
  __$AuditStateCopyWithImpl(this._self, this._then);

  final _AuditState _self;
  final $Res Function(_AuditState) _then;

/// Create a copy of AuditState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? adminUserIdInput = null,Object? entityTypeInput = null,Object? entityIdInput = null,Object? from = freezed,Object? to = freezed,Object? entries = null,Object? total = null,Object? page = null,Object? pageSize = null,Object? selectedEntry = freezed,Object? errorMessage = freezed,}) {
  return _then(_AuditState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,adminUserIdInput: null == adminUserIdInput ? _self.adminUserIdInput : adminUserIdInput // ignore: cast_nullable_to_non_nullable
as String,entityTypeInput: null == entityTypeInput ? _self.entityTypeInput : entityTypeInput // ignore: cast_nullable_to_non_nullable
as String,entityIdInput: null == entityIdInput ? _self.entityIdInput : entityIdInput // ignore: cast_nullable_to_non_nullable
as String,from: freezed == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as DateTime?,to: freezed == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as DateTime?,entries: null == entries ? _self._entries : entries // ignore: cast_nullable_to_non_nullable
as List<AuditLogEntry>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,pageSize: null == pageSize ? _self.pageSize : pageSize // ignore: cast_nullable_to_non_nullable
as int,selectedEntry: freezed == selectedEntry ? _self.selectedEntry : selectedEntry // ignore: cast_nullable_to_non_nullable
as AuditLogEntry?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AuditState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AuditLogEntryCopyWith<$Res>? get selectedEntry {
    if (_self.selectedEntry == null) {
    return null;
  }

  return $AuditLogEntryCopyWith<$Res>(_self.selectedEntry!, (value) {
    return _then(_self.copyWith(selectedEntry: value));
  });
}
}

// dart format on
