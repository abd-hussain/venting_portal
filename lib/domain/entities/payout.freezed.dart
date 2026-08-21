// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PayoutMethod {

 String get id; String get type; String get label;@JsonKey(name: 'account_holder_name') String? get accountHolderName;@JsonKey(name: 'bank_name') String? get bankName;@JsonKey(name: 'iban_or_account') String? get ibanOrAccount;@JsonKey(name: 'swift_code') String? get swiftCode;@JsonKey(name: 'paypal_email') String? get paypalEmail;
/// Create a copy of PayoutMethod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayoutMethodCopyWith<PayoutMethod> get copyWith => _$PayoutMethodCopyWithImpl<PayoutMethod>(this as PayoutMethod, _$identity);

  /// Serializes this PayoutMethod to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayoutMethod&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.label, label) || other.label == label)&&(identical(other.accountHolderName, accountHolderName) || other.accountHolderName == accountHolderName)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.ibanOrAccount, ibanOrAccount) || other.ibanOrAccount == ibanOrAccount)&&(identical(other.swiftCode, swiftCode) || other.swiftCode == swiftCode)&&(identical(other.paypalEmail, paypalEmail) || other.paypalEmail == paypalEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,label,accountHolderName,bankName,ibanOrAccount,swiftCode,paypalEmail);

@override
String toString() {
  return 'PayoutMethod(id: $id, type: $type, label: $label, accountHolderName: $accountHolderName, bankName: $bankName, ibanOrAccount: $ibanOrAccount, swiftCode: $swiftCode, paypalEmail: $paypalEmail)';
}


}

/// @nodoc
abstract mixin class $PayoutMethodCopyWith<$Res>  {
  factory $PayoutMethodCopyWith(PayoutMethod value, $Res Function(PayoutMethod) _then) = _$PayoutMethodCopyWithImpl;
@useResult
$Res call({
 String id, String type, String label,@JsonKey(name: 'account_holder_name') String? accountHolderName,@JsonKey(name: 'bank_name') String? bankName,@JsonKey(name: 'iban_or_account') String? ibanOrAccount,@JsonKey(name: 'swift_code') String? swiftCode,@JsonKey(name: 'paypal_email') String? paypalEmail
});




}
/// @nodoc
class _$PayoutMethodCopyWithImpl<$Res>
    implements $PayoutMethodCopyWith<$Res> {
  _$PayoutMethodCopyWithImpl(this._self, this._then);

  final PayoutMethod _self;
  final $Res Function(PayoutMethod) _then;

/// Create a copy of PayoutMethod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? label = null,Object? accountHolderName = freezed,Object? bankName = freezed,Object? ibanOrAccount = freezed,Object? swiftCode = freezed,Object? paypalEmail = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,accountHolderName: freezed == accountHolderName ? _self.accountHolderName : accountHolderName // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,ibanOrAccount: freezed == ibanOrAccount ? _self.ibanOrAccount : ibanOrAccount // ignore: cast_nullable_to_non_nullable
as String?,swiftCode: freezed == swiftCode ? _self.swiftCode : swiftCode // ignore: cast_nullable_to_non_nullable
as String?,paypalEmail: freezed == paypalEmail ? _self.paypalEmail : paypalEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PayoutMethod].
extension PayoutMethodPatterns on PayoutMethod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayoutMethod value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayoutMethod() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayoutMethod value)  $default,){
final _that = this;
switch (_that) {
case _PayoutMethod():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayoutMethod value)?  $default,){
final _that = this;
switch (_that) {
case _PayoutMethod() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String label, @JsonKey(name: 'account_holder_name')  String? accountHolderName, @JsonKey(name: 'bank_name')  String? bankName, @JsonKey(name: 'iban_or_account')  String? ibanOrAccount, @JsonKey(name: 'swift_code')  String? swiftCode, @JsonKey(name: 'paypal_email')  String? paypalEmail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayoutMethod() when $default != null:
return $default(_that.id,_that.type,_that.label,_that.accountHolderName,_that.bankName,_that.ibanOrAccount,_that.swiftCode,_that.paypalEmail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String label, @JsonKey(name: 'account_holder_name')  String? accountHolderName, @JsonKey(name: 'bank_name')  String? bankName, @JsonKey(name: 'iban_or_account')  String? ibanOrAccount, @JsonKey(name: 'swift_code')  String? swiftCode, @JsonKey(name: 'paypal_email')  String? paypalEmail)  $default,) {final _that = this;
switch (_that) {
case _PayoutMethod():
return $default(_that.id,_that.type,_that.label,_that.accountHolderName,_that.bankName,_that.ibanOrAccount,_that.swiftCode,_that.paypalEmail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String label, @JsonKey(name: 'account_holder_name')  String? accountHolderName, @JsonKey(name: 'bank_name')  String? bankName, @JsonKey(name: 'iban_or_account')  String? ibanOrAccount, @JsonKey(name: 'swift_code')  String? swiftCode, @JsonKey(name: 'paypal_email')  String? paypalEmail)?  $default,) {final _that = this;
switch (_that) {
case _PayoutMethod() when $default != null:
return $default(_that.id,_that.type,_that.label,_that.accountHolderName,_that.bankName,_that.ibanOrAccount,_that.swiftCode,_that.paypalEmail);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PayoutMethod extends PayoutMethod {
  const _PayoutMethod({required this.id, required this.type, required this.label, @JsonKey(name: 'account_holder_name') this.accountHolderName, @JsonKey(name: 'bank_name') this.bankName, @JsonKey(name: 'iban_or_account') this.ibanOrAccount, @JsonKey(name: 'swift_code') this.swiftCode, @JsonKey(name: 'paypal_email') this.paypalEmail}): super._();
  factory _PayoutMethod.fromJson(Map<String, dynamic> json) => _$PayoutMethodFromJson(json);

@override final  String id;
@override final  String type;
@override final  String label;
@override@JsonKey(name: 'account_holder_name') final  String? accountHolderName;
@override@JsonKey(name: 'bank_name') final  String? bankName;
@override@JsonKey(name: 'iban_or_account') final  String? ibanOrAccount;
@override@JsonKey(name: 'swift_code') final  String? swiftCode;
@override@JsonKey(name: 'paypal_email') final  String? paypalEmail;

/// Create a copy of PayoutMethod
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayoutMethodCopyWith<_PayoutMethod> get copyWith => __$PayoutMethodCopyWithImpl<_PayoutMethod>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PayoutMethodToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayoutMethod&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.label, label) || other.label == label)&&(identical(other.accountHolderName, accountHolderName) || other.accountHolderName == accountHolderName)&&(identical(other.bankName, bankName) || other.bankName == bankName)&&(identical(other.ibanOrAccount, ibanOrAccount) || other.ibanOrAccount == ibanOrAccount)&&(identical(other.swiftCode, swiftCode) || other.swiftCode == swiftCode)&&(identical(other.paypalEmail, paypalEmail) || other.paypalEmail == paypalEmail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,label,accountHolderName,bankName,ibanOrAccount,swiftCode,paypalEmail);

@override
String toString() {
  return 'PayoutMethod(id: $id, type: $type, label: $label, accountHolderName: $accountHolderName, bankName: $bankName, ibanOrAccount: $ibanOrAccount, swiftCode: $swiftCode, paypalEmail: $paypalEmail)';
}


}

/// @nodoc
abstract mixin class _$PayoutMethodCopyWith<$Res> implements $PayoutMethodCopyWith<$Res> {
  factory _$PayoutMethodCopyWith(_PayoutMethod value, $Res Function(_PayoutMethod) _then) = __$PayoutMethodCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String label,@JsonKey(name: 'account_holder_name') String? accountHolderName,@JsonKey(name: 'bank_name') String? bankName,@JsonKey(name: 'iban_or_account') String? ibanOrAccount,@JsonKey(name: 'swift_code') String? swiftCode,@JsonKey(name: 'paypal_email') String? paypalEmail
});




}
/// @nodoc
class __$PayoutMethodCopyWithImpl<$Res>
    implements _$PayoutMethodCopyWith<$Res> {
  __$PayoutMethodCopyWithImpl(this._self, this._then);

  final _PayoutMethod _self;
  final $Res Function(_PayoutMethod) _then;

/// Create a copy of PayoutMethod
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? label = null,Object? accountHolderName = freezed,Object? bankName = freezed,Object? ibanOrAccount = freezed,Object? swiftCode = freezed,Object? paypalEmail = freezed,}) {
  return _then(_PayoutMethod(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,accountHolderName: freezed == accountHolderName ? _self.accountHolderName : accountHolderName // ignore: cast_nullable_to_non_nullable
as String?,bankName: freezed == bankName ? _self.bankName : bankName // ignore: cast_nullable_to_non_nullable
as String?,ibanOrAccount: freezed == ibanOrAccount ? _self.ibanOrAccount : ibanOrAccount // ignore: cast_nullable_to_non_nullable
as String?,swiftCode: freezed == swiftCode ? _self.swiftCode : swiftCode // ignore: cast_nullable_to_non_nullable
as String?,paypalEmail: freezed == paypalEmail ? _self.paypalEmail : paypalEmail // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Payout {

 String get id;@JsonKey(name: 'listener_id') String get listenerId;@JsonKey(fromJson: _moneyFromJson) String get amount; String get status;@JsonKey(name: 'method_label') String get methodLabel; String? get reference;@JsonKey(name: 'requested_at') DateTime get requestedAt;@JsonKey(name: 'processed_at') DateTime? get processedAt;@JsonKey(name: 'failure_reason') String? get failureReason;@JsonKey(name: 'reviewed_by_admin_id') String? get reviewedByAdminId; PayoutMethod? get method;
/// Create a copy of Payout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayoutCopyWith<Payout> get copyWith => _$PayoutCopyWithImpl<Payout>(this as Payout, _$identity);

  /// Serializes this Payout to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Payout&&(identical(other.id, id) || other.id == id)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.methodLabel, methodLabel) || other.methodLabel == methodLabel)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.processedAt, processedAt) || other.processedAt == processedAt)&&(identical(other.failureReason, failureReason) || other.failureReason == failureReason)&&(identical(other.reviewedByAdminId, reviewedByAdminId) || other.reviewedByAdminId == reviewedByAdminId)&&(identical(other.method, method) || other.method == method));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listenerId,amount,status,methodLabel,reference,requestedAt,processedAt,failureReason,reviewedByAdminId,method);

@override
String toString() {
  return 'Payout(id: $id, listenerId: $listenerId, amount: $amount, status: $status, methodLabel: $methodLabel, reference: $reference, requestedAt: $requestedAt, processedAt: $processedAt, failureReason: $failureReason, reviewedByAdminId: $reviewedByAdminId, method: $method)';
}


}

/// @nodoc
abstract mixin class $PayoutCopyWith<$Res>  {
  factory $PayoutCopyWith(Payout value, $Res Function(Payout) _then) = _$PayoutCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'listener_id') String listenerId,@JsonKey(fromJson: _moneyFromJson) String amount, String status,@JsonKey(name: 'method_label') String methodLabel, String? reference,@JsonKey(name: 'requested_at') DateTime requestedAt,@JsonKey(name: 'processed_at') DateTime? processedAt,@JsonKey(name: 'failure_reason') String? failureReason,@JsonKey(name: 'reviewed_by_admin_id') String? reviewedByAdminId, PayoutMethod? method
});


$PayoutMethodCopyWith<$Res>? get method;

}
/// @nodoc
class _$PayoutCopyWithImpl<$Res>
    implements $PayoutCopyWith<$Res> {
  _$PayoutCopyWithImpl(this._self, this._then);

  final Payout _self;
  final $Res Function(Payout) _then;

/// Create a copy of Payout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listenerId = null,Object? amount = null,Object? status = null,Object? methodLabel = null,Object? reference = freezed,Object? requestedAt = null,Object? processedAt = freezed,Object? failureReason = freezed,Object? reviewedByAdminId = freezed,Object? method = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,methodLabel: null == methodLabel ? _self.methodLabel : methodLabel // ignore: cast_nullable_to_non_nullable
as String,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,requestedAt: null == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime,processedAt: freezed == processedAt ? _self.processedAt : processedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,reviewedByAdminId: freezed == reviewedByAdminId ? _self.reviewedByAdminId : reviewedByAdminId // ignore: cast_nullable_to_non_nullable
as String?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PayoutMethod?,
  ));
}
/// Create a copy of Payout
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoutMethodCopyWith<$Res>? get method {
    if (_self.method == null) {
    return null;
  }

  return $PayoutMethodCopyWith<$Res>(_self.method!, (value) {
    return _then(_self.copyWith(method: value));
  });
}
}


/// Adds pattern-matching-related methods to [Payout].
extension PayoutPatterns on Payout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Payout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Payout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Payout value)  $default,){
final _that = this;
switch (_that) {
case _Payout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Payout value)?  $default,){
final _that = this;
switch (_that) {
case _Payout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'listener_id')  String listenerId, @JsonKey(fromJson: _moneyFromJson)  String amount,  String status, @JsonKey(name: 'method_label')  String methodLabel,  String? reference, @JsonKey(name: 'requested_at')  DateTime requestedAt, @JsonKey(name: 'processed_at')  DateTime? processedAt, @JsonKey(name: 'failure_reason')  String? failureReason, @JsonKey(name: 'reviewed_by_admin_id')  String? reviewedByAdminId,  PayoutMethod? method)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Payout() when $default != null:
return $default(_that.id,_that.listenerId,_that.amount,_that.status,_that.methodLabel,_that.reference,_that.requestedAt,_that.processedAt,_that.failureReason,_that.reviewedByAdminId,_that.method);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'listener_id')  String listenerId, @JsonKey(fromJson: _moneyFromJson)  String amount,  String status, @JsonKey(name: 'method_label')  String methodLabel,  String? reference, @JsonKey(name: 'requested_at')  DateTime requestedAt, @JsonKey(name: 'processed_at')  DateTime? processedAt, @JsonKey(name: 'failure_reason')  String? failureReason, @JsonKey(name: 'reviewed_by_admin_id')  String? reviewedByAdminId,  PayoutMethod? method)  $default,) {final _that = this;
switch (_that) {
case _Payout():
return $default(_that.id,_that.listenerId,_that.amount,_that.status,_that.methodLabel,_that.reference,_that.requestedAt,_that.processedAt,_that.failureReason,_that.reviewedByAdminId,_that.method);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'listener_id')  String listenerId, @JsonKey(fromJson: _moneyFromJson)  String amount,  String status, @JsonKey(name: 'method_label')  String methodLabel,  String? reference, @JsonKey(name: 'requested_at')  DateTime requestedAt, @JsonKey(name: 'processed_at')  DateTime? processedAt, @JsonKey(name: 'failure_reason')  String? failureReason, @JsonKey(name: 'reviewed_by_admin_id')  String? reviewedByAdminId,  PayoutMethod? method)?  $default,) {final _that = this;
switch (_that) {
case _Payout() when $default != null:
return $default(_that.id,_that.listenerId,_that.amount,_that.status,_that.methodLabel,_that.reference,_that.requestedAt,_that.processedAt,_that.failureReason,_that.reviewedByAdminId,_that.method);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Payout extends Payout {
  const _Payout({required this.id, @JsonKey(name: 'listener_id') required this.listenerId, @JsonKey(fromJson: _moneyFromJson) required this.amount, required this.status, @JsonKey(name: 'method_label') required this.methodLabel, this.reference, @JsonKey(name: 'requested_at') required this.requestedAt, @JsonKey(name: 'processed_at') this.processedAt, @JsonKey(name: 'failure_reason') this.failureReason, @JsonKey(name: 'reviewed_by_admin_id') this.reviewedByAdminId, this.method}): super._();
  factory _Payout.fromJson(Map<String, dynamic> json) => _$PayoutFromJson(json);

@override final  String id;
@override@JsonKey(name: 'listener_id') final  String listenerId;
@override@JsonKey(fromJson: _moneyFromJson) final  String amount;
@override final  String status;
@override@JsonKey(name: 'method_label') final  String methodLabel;
@override final  String? reference;
@override@JsonKey(name: 'requested_at') final  DateTime requestedAt;
@override@JsonKey(name: 'processed_at') final  DateTime? processedAt;
@override@JsonKey(name: 'failure_reason') final  String? failureReason;
@override@JsonKey(name: 'reviewed_by_admin_id') final  String? reviewedByAdminId;
@override final  PayoutMethod? method;

/// Create a copy of Payout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayoutCopyWith<_Payout> get copyWith => __$PayoutCopyWithImpl<_Payout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PayoutToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Payout&&(identical(other.id, id) || other.id == id)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.methodLabel, methodLabel) || other.methodLabel == methodLabel)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.processedAt, processedAt) || other.processedAt == processedAt)&&(identical(other.failureReason, failureReason) || other.failureReason == failureReason)&&(identical(other.reviewedByAdminId, reviewedByAdminId) || other.reviewedByAdminId == reviewedByAdminId)&&(identical(other.method, method) || other.method == method));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listenerId,amount,status,methodLabel,reference,requestedAt,processedAt,failureReason,reviewedByAdminId,method);

@override
String toString() {
  return 'Payout(id: $id, listenerId: $listenerId, amount: $amount, status: $status, methodLabel: $methodLabel, reference: $reference, requestedAt: $requestedAt, processedAt: $processedAt, failureReason: $failureReason, reviewedByAdminId: $reviewedByAdminId, method: $method)';
}


}

/// @nodoc
abstract mixin class _$PayoutCopyWith<$Res> implements $PayoutCopyWith<$Res> {
  factory _$PayoutCopyWith(_Payout value, $Res Function(_Payout) _then) = __$PayoutCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'listener_id') String listenerId,@JsonKey(fromJson: _moneyFromJson) String amount, String status,@JsonKey(name: 'method_label') String methodLabel, String? reference,@JsonKey(name: 'requested_at') DateTime requestedAt,@JsonKey(name: 'processed_at') DateTime? processedAt,@JsonKey(name: 'failure_reason') String? failureReason,@JsonKey(name: 'reviewed_by_admin_id') String? reviewedByAdminId, PayoutMethod? method
});


@override $PayoutMethodCopyWith<$Res>? get method;

}
/// @nodoc
class __$PayoutCopyWithImpl<$Res>
    implements _$PayoutCopyWith<$Res> {
  __$PayoutCopyWithImpl(this._self, this._then);

  final _Payout _self;
  final $Res Function(_Payout) _then;

/// Create a copy of Payout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listenerId = null,Object? amount = null,Object? status = null,Object? methodLabel = null,Object? reference = freezed,Object? requestedAt = null,Object? processedAt = freezed,Object? failureReason = freezed,Object? reviewedByAdminId = freezed,Object? method = freezed,}) {
  return _then(_Payout(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,methodLabel: null == methodLabel ? _self.methodLabel : methodLabel // ignore: cast_nullable_to_non_nullable
as String,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,requestedAt: null == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime,processedAt: freezed == processedAt ? _self.processedAt : processedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,failureReason: freezed == failureReason ? _self.failureReason : failureReason // ignore: cast_nullable_to_non_nullable
as String?,reviewedByAdminId: freezed == reviewedByAdminId ? _self.reviewedByAdminId : reviewedByAdminId // ignore: cast_nullable_to_non_nullable
as String?,method: freezed == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as PayoutMethod?,
  ));
}

/// Create a copy of Payout
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PayoutMethodCopyWith<$Res>? get method {
    if (_self.method == null) {
    return null;
  }

  return $PayoutMethodCopyWith<$Res>(_self.method!, (value) {
    return _then(_self.copyWith(method: value));
  });
}
}

// dart format on
