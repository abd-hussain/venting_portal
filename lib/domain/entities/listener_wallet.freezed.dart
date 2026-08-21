// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listener_wallet.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WalletLedgerEntry {

 String get id; String get type;@JsonKey(fromJson: _moneyFromJson) String get amount;@JsonKey(name: 'balance_after', fromJson: _moneyFromJson) String get balanceAfter;@JsonKey(name: 'session_id') String? get sessionId;@JsonKey(name: 'payout_id') String? get payoutId;@JsonKey(name: 'idempotency_key') String get idempotencyKey; String? get note;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of WalletLedgerEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WalletLedgerEntryCopyWith<WalletLedgerEntry> get copyWith => _$WalletLedgerEntryCopyWithImpl<WalletLedgerEntry>(this as WalletLedgerEntry, _$identity);

  /// Serializes this WalletLedgerEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WalletLedgerEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.payoutId, payoutId) || other.payoutId == payoutId)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,amount,balanceAfter,sessionId,payoutId,idempotencyKey,note,createdAt);

@override
String toString() {
  return 'WalletLedgerEntry(id: $id, type: $type, amount: $amount, balanceAfter: $balanceAfter, sessionId: $sessionId, payoutId: $payoutId, idempotencyKey: $idempotencyKey, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $WalletLedgerEntryCopyWith<$Res>  {
  factory $WalletLedgerEntryCopyWith(WalletLedgerEntry value, $Res Function(WalletLedgerEntry) _then) = _$WalletLedgerEntryCopyWithImpl;
@useResult
$Res call({
 String id, String type,@JsonKey(fromJson: _moneyFromJson) String amount,@JsonKey(name: 'balance_after', fromJson: _moneyFromJson) String balanceAfter,@JsonKey(name: 'session_id') String? sessionId,@JsonKey(name: 'payout_id') String? payoutId,@JsonKey(name: 'idempotency_key') String idempotencyKey, String? note,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$WalletLedgerEntryCopyWithImpl<$Res>
    implements $WalletLedgerEntryCopyWith<$Res> {
  _$WalletLedgerEntryCopyWithImpl(this._self, this._then);

  final WalletLedgerEntry _self;
  final $Res Function(WalletLedgerEntry) _then;

/// Create a copy of WalletLedgerEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? balanceAfter = null,Object? sessionId = freezed,Object? payoutId = freezed,Object? idempotencyKey = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,balanceAfter: null == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as String,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,payoutId: freezed == payoutId ? _self.payoutId : payoutId // ignore: cast_nullable_to_non_nullable
as String?,idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [WalletLedgerEntry].
extension WalletLedgerEntryPatterns on WalletLedgerEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WalletLedgerEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WalletLedgerEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WalletLedgerEntry value)  $default,){
final _that = this;
switch (_that) {
case _WalletLedgerEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WalletLedgerEntry value)?  $default,){
final _that = this;
switch (_that) {
case _WalletLedgerEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type, @JsonKey(fromJson: _moneyFromJson)  String amount, @JsonKey(name: 'balance_after', fromJson: _moneyFromJson)  String balanceAfter, @JsonKey(name: 'session_id')  String? sessionId, @JsonKey(name: 'payout_id')  String? payoutId, @JsonKey(name: 'idempotency_key')  String idempotencyKey,  String? note, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WalletLedgerEntry() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.balanceAfter,_that.sessionId,_that.payoutId,_that.idempotencyKey,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type, @JsonKey(fromJson: _moneyFromJson)  String amount, @JsonKey(name: 'balance_after', fromJson: _moneyFromJson)  String balanceAfter, @JsonKey(name: 'session_id')  String? sessionId, @JsonKey(name: 'payout_id')  String? payoutId, @JsonKey(name: 'idempotency_key')  String idempotencyKey,  String? note, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _WalletLedgerEntry():
return $default(_that.id,_that.type,_that.amount,_that.balanceAfter,_that.sessionId,_that.payoutId,_that.idempotencyKey,_that.note,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type, @JsonKey(fromJson: _moneyFromJson)  String amount, @JsonKey(name: 'balance_after', fromJson: _moneyFromJson)  String balanceAfter, @JsonKey(name: 'session_id')  String? sessionId, @JsonKey(name: 'payout_id')  String? payoutId, @JsonKey(name: 'idempotency_key')  String idempotencyKey,  String? note, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _WalletLedgerEntry() when $default != null:
return $default(_that.id,_that.type,_that.amount,_that.balanceAfter,_that.sessionId,_that.payoutId,_that.idempotencyKey,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WalletLedgerEntry extends WalletLedgerEntry {
  const _WalletLedgerEntry({required this.id, required this.type, @JsonKey(fromJson: _moneyFromJson) required this.amount, @JsonKey(name: 'balance_after', fromJson: _moneyFromJson) required this.balanceAfter, @JsonKey(name: 'session_id') this.sessionId, @JsonKey(name: 'payout_id') this.payoutId, @JsonKey(name: 'idempotency_key') required this.idempotencyKey, this.note, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _WalletLedgerEntry.fromJson(Map<String, dynamic> json) => _$WalletLedgerEntryFromJson(json);

@override final  String id;
@override final  String type;
@override@JsonKey(fromJson: _moneyFromJson) final  String amount;
@override@JsonKey(name: 'balance_after', fromJson: _moneyFromJson) final  String balanceAfter;
@override@JsonKey(name: 'session_id') final  String? sessionId;
@override@JsonKey(name: 'payout_id') final  String? payoutId;
@override@JsonKey(name: 'idempotency_key') final  String idempotencyKey;
@override final  String? note;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of WalletLedgerEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WalletLedgerEntryCopyWith<_WalletLedgerEntry> get copyWith => __$WalletLedgerEntryCopyWithImpl<_WalletLedgerEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WalletLedgerEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WalletLedgerEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.payoutId, payoutId) || other.payoutId == payoutId)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,amount,balanceAfter,sessionId,payoutId,idempotencyKey,note,createdAt);

@override
String toString() {
  return 'WalletLedgerEntry(id: $id, type: $type, amount: $amount, balanceAfter: $balanceAfter, sessionId: $sessionId, payoutId: $payoutId, idempotencyKey: $idempotencyKey, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$WalletLedgerEntryCopyWith<$Res> implements $WalletLedgerEntryCopyWith<$Res> {
  factory _$WalletLedgerEntryCopyWith(_WalletLedgerEntry value, $Res Function(_WalletLedgerEntry) _then) = __$WalletLedgerEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String type,@JsonKey(fromJson: _moneyFromJson) String amount,@JsonKey(name: 'balance_after', fromJson: _moneyFromJson) String balanceAfter,@JsonKey(name: 'session_id') String? sessionId,@JsonKey(name: 'payout_id') String? payoutId,@JsonKey(name: 'idempotency_key') String idempotencyKey, String? note,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$WalletLedgerEntryCopyWithImpl<$Res>
    implements _$WalletLedgerEntryCopyWith<$Res> {
  __$WalletLedgerEntryCopyWithImpl(this._self, this._then);

  final _WalletLedgerEntry _self;
  final $Res Function(_WalletLedgerEntry) _then;

/// Create a copy of WalletLedgerEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? amount = null,Object? balanceAfter = null,Object? sessionId = freezed,Object? payoutId = freezed,Object? idempotencyKey = null,Object? note = freezed,Object? createdAt = null,}) {
  return _then(_WalletLedgerEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,balanceAfter: null == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as String,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,payoutId: freezed == payoutId ? _self.payoutId : payoutId // ignore: cast_nullable_to_non_nullable
as String?,idempotencyKey: null == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
