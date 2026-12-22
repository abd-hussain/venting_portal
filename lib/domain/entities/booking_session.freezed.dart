// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SessionPaymentDetail {

 String get id; String get status; String get currency;@JsonKey(name: 'session_price') double get sessionPrice;@JsonKey(name: 'voice_change_fee') double get voiceChangeFee;@JsonKey(name: 'discount_amount') double get discountAmount;@JsonKey(name: 'tip_amount') double get tipAmount;@JsonKey(name: 'amount_paid') double get amountPaid;@JsonKey(name: 'refunded_amount') double get refundedAmount; String? get provider;@JsonKey(name: 'provider_payment_id') String? get providerPaymentId;
/// Create a copy of SessionPaymentDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionPaymentDetailCopyWith<SessionPaymentDetail> get copyWith => _$SessionPaymentDetailCopyWithImpl<SessionPaymentDetail>(this as SessionPaymentDetail, _$identity);

  /// Serializes this SessionPaymentDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionPaymentDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.sessionPrice, sessionPrice) || other.sessionPrice == sessionPrice)&&(identical(other.voiceChangeFee, voiceChangeFee) || other.voiceChangeFee == voiceChangeFee)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.tipAmount, tipAmount) || other.tipAmount == tipAmount)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.refundedAmount, refundedAmount) || other.refundedAmount == refundedAmount)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.providerPaymentId, providerPaymentId) || other.providerPaymentId == providerPaymentId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,currency,sessionPrice,voiceChangeFee,discountAmount,tipAmount,amountPaid,refundedAmount,provider,providerPaymentId);

@override
String toString() {
  return 'SessionPaymentDetail(id: $id, status: $status, currency: $currency, sessionPrice: $sessionPrice, voiceChangeFee: $voiceChangeFee, discountAmount: $discountAmount, tipAmount: $tipAmount, amountPaid: $amountPaid, refundedAmount: $refundedAmount, provider: $provider, providerPaymentId: $providerPaymentId)';
}


}

/// @nodoc
abstract mixin class $SessionPaymentDetailCopyWith<$Res>  {
  factory $SessionPaymentDetailCopyWith(SessionPaymentDetail value, $Res Function(SessionPaymentDetail) _then) = _$SessionPaymentDetailCopyWithImpl;
@useResult
$Res call({
 String id, String status, String currency,@JsonKey(name: 'session_price') double sessionPrice,@JsonKey(name: 'voice_change_fee') double voiceChangeFee,@JsonKey(name: 'discount_amount') double discountAmount,@JsonKey(name: 'tip_amount') double tipAmount,@JsonKey(name: 'amount_paid') double amountPaid,@JsonKey(name: 'refunded_amount') double refundedAmount, String? provider,@JsonKey(name: 'provider_payment_id') String? providerPaymentId
});




}
/// @nodoc
class _$SessionPaymentDetailCopyWithImpl<$Res>
    implements $SessionPaymentDetailCopyWith<$Res> {
  _$SessionPaymentDetailCopyWithImpl(this._self, this._then);

  final SessionPaymentDetail _self;
  final $Res Function(SessionPaymentDetail) _then;

/// Create a copy of SessionPaymentDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? currency = null,Object? sessionPrice = null,Object? voiceChangeFee = null,Object? discountAmount = null,Object? tipAmount = null,Object? amountPaid = null,Object? refundedAmount = null,Object? provider = freezed,Object? providerPaymentId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,sessionPrice: null == sessionPrice ? _self.sessionPrice : sessionPrice // ignore: cast_nullable_to_non_nullable
as double,voiceChangeFee: null == voiceChangeFee ? _self.voiceChangeFee : voiceChangeFee // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,tipAmount: null == tipAmount ? _self.tipAmount : tipAmount // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,refundedAmount: null == refundedAmount ? _self.refundedAmount : refundedAmount // ignore: cast_nullable_to_non_nullable
as double,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,providerPaymentId: freezed == providerPaymentId ? _self.providerPaymentId : providerPaymentId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionPaymentDetail].
extension SessionPaymentDetailPatterns on SessionPaymentDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionPaymentDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionPaymentDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionPaymentDetail value)  $default,){
final _that = this;
switch (_that) {
case _SessionPaymentDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionPaymentDetail value)?  $default,){
final _that = this;
switch (_that) {
case _SessionPaymentDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String status,  String currency, @JsonKey(name: 'session_price')  double sessionPrice, @JsonKey(name: 'voice_change_fee')  double voiceChangeFee, @JsonKey(name: 'discount_amount')  double discountAmount, @JsonKey(name: 'tip_amount')  double tipAmount, @JsonKey(name: 'amount_paid')  double amountPaid, @JsonKey(name: 'refunded_amount')  double refundedAmount,  String? provider, @JsonKey(name: 'provider_payment_id')  String? providerPaymentId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionPaymentDetail() when $default != null:
return $default(_that.id,_that.status,_that.currency,_that.sessionPrice,_that.voiceChangeFee,_that.discountAmount,_that.tipAmount,_that.amountPaid,_that.refundedAmount,_that.provider,_that.providerPaymentId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String status,  String currency, @JsonKey(name: 'session_price')  double sessionPrice, @JsonKey(name: 'voice_change_fee')  double voiceChangeFee, @JsonKey(name: 'discount_amount')  double discountAmount, @JsonKey(name: 'tip_amount')  double tipAmount, @JsonKey(name: 'amount_paid')  double amountPaid, @JsonKey(name: 'refunded_amount')  double refundedAmount,  String? provider, @JsonKey(name: 'provider_payment_id')  String? providerPaymentId)  $default,) {final _that = this;
switch (_that) {
case _SessionPaymentDetail():
return $default(_that.id,_that.status,_that.currency,_that.sessionPrice,_that.voiceChangeFee,_that.discountAmount,_that.tipAmount,_that.amountPaid,_that.refundedAmount,_that.provider,_that.providerPaymentId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String status,  String currency, @JsonKey(name: 'session_price')  double sessionPrice, @JsonKey(name: 'voice_change_fee')  double voiceChangeFee, @JsonKey(name: 'discount_amount')  double discountAmount, @JsonKey(name: 'tip_amount')  double tipAmount, @JsonKey(name: 'amount_paid')  double amountPaid, @JsonKey(name: 'refunded_amount')  double refundedAmount,  String? provider, @JsonKey(name: 'provider_payment_id')  String? providerPaymentId)?  $default,) {final _that = this;
switch (_that) {
case _SessionPaymentDetail() when $default != null:
return $default(_that.id,_that.status,_that.currency,_that.sessionPrice,_that.voiceChangeFee,_that.discountAmount,_that.tipAmount,_that.amountPaid,_that.refundedAmount,_that.provider,_that.providerPaymentId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionPaymentDetail implements SessionPaymentDetail {
  const _SessionPaymentDetail({required this.id, required this.status, required this.currency, @JsonKey(name: 'session_price') this.sessionPrice = 0, @JsonKey(name: 'voice_change_fee') this.voiceChangeFee = 0, @JsonKey(name: 'discount_amount') this.discountAmount = 0, @JsonKey(name: 'tip_amount') this.tipAmount = 0, @JsonKey(name: 'amount_paid') this.amountPaid = 0, @JsonKey(name: 'refunded_amount') this.refundedAmount = 0, this.provider, @JsonKey(name: 'provider_payment_id') this.providerPaymentId});
  factory _SessionPaymentDetail.fromJson(Map<String, dynamic> json) => _$SessionPaymentDetailFromJson(json);

@override final  String id;
@override final  String status;
@override final  String currency;
@override@JsonKey(name: 'session_price') final  double sessionPrice;
@override@JsonKey(name: 'voice_change_fee') final  double voiceChangeFee;
@override@JsonKey(name: 'discount_amount') final  double discountAmount;
@override@JsonKey(name: 'tip_amount') final  double tipAmount;
@override@JsonKey(name: 'amount_paid') final  double amountPaid;
@override@JsonKey(name: 'refunded_amount') final  double refundedAmount;
@override final  String? provider;
@override@JsonKey(name: 'provider_payment_id') final  String? providerPaymentId;

/// Create a copy of SessionPaymentDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionPaymentDetailCopyWith<_SessionPaymentDetail> get copyWith => __$SessionPaymentDetailCopyWithImpl<_SessionPaymentDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionPaymentDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionPaymentDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.sessionPrice, sessionPrice) || other.sessionPrice == sessionPrice)&&(identical(other.voiceChangeFee, voiceChangeFee) || other.voiceChangeFee == voiceChangeFee)&&(identical(other.discountAmount, discountAmount) || other.discountAmount == discountAmount)&&(identical(other.tipAmount, tipAmount) || other.tipAmount == tipAmount)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.refundedAmount, refundedAmount) || other.refundedAmount == refundedAmount)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.providerPaymentId, providerPaymentId) || other.providerPaymentId == providerPaymentId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,currency,sessionPrice,voiceChangeFee,discountAmount,tipAmount,amountPaid,refundedAmount,provider,providerPaymentId);

@override
String toString() {
  return 'SessionPaymentDetail(id: $id, status: $status, currency: $currency, sessionPrice: $sessionPrice, voiceChangeFee: $voiceChangeFee, discountAmount: $discountAmount, tipAmount: $tipAmount, amountPaid: $amountPaid, refundedAmount: $refundedAmount, provider: $provider, providerPaymentId: $providerPaymentId)';
}


}

/// @nodoc
abstract mixin class _$SessionPaymentDetailCopyWith<$Res> implements $SessionPaymentDetailCopyWith<$Res> {
  factory _$SessionPaymentDetailCopyWith(_SessionPaymentDetail value, $Res Function(_SessionPaymentDetail) _then) = __$SessionPaymentDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String status, String currency,@JsonKey(name: 'session_price') double sessionPrice,@JsonKey(name: 'voice_change_fee') double voiceChangeFee,@JsonKey(name: 'discount_amount') double discountAmount,@JsonKey(name: 'tip_amount') double tipAmount,@JsonKey(name: 'amount_paid') double amountPaid,@JsonKey(name: 'refunded_amount') double refundedAmount, String? provider,@JsonKey(name: 'provider_payment_id') String? providerPaymentId
});




}
/// @nodoc
class __$SessionPaymentDetailCopyWithImpl<$Res>
    implements _$SessionPaymentDetailCopyWith<$Res> {
  __$SessionPaymentDetailCopyWithImpl(this._self, this._then);

  final _SessionPaymentDetail _self;
  final $Res Function(_SessionPaymentDetail) _then;

/// Create a copy of SessionPaymentDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? currency = null,Object? sessionPrice = null,Object? voiceChangeFee = null,Object? discountAmount = null,Object? tipAmount = null,Object? amountPaid = null,Object? refundedAmount = null,Object? provider = freezed,Object? providerPaymentId = freezed,}) {
  return _then(_SessionPaymentDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,sessionPrice: null == sessionPrice ? _self.sessionPrice : sessionPrice // ignore: cast_nullable_to_non_nullable
as double,voiceChangeFee: null == voiceChangeFee ? _self.voiceChangeFee : voiceChangeFee // ignore: cast_nullable_to_non_nullable
as double,discountAmount: null == discountAmount ? _self.discountAmount : discountAmount // ignore: cast_nullable_to_non_nullable
as double,tipAmount: null == tipAmount ? _self.tipAmount : tipAmount // ignore: cast_nullable_to_non_nullable
as double,amountPaid: null == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double,refundedAmount: null == refundedAmount ? _self.refundedAmount : refundedAmount // ignore: cast_nullable_to_non_nullable
as double,provider: freezed == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String?,providerPaymentId: freezed == providerPaymentId ? _self.providerPaymentId : providerPaymentId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SessionRatingDetail {

 int get stars; String? get review;@JsonKey(name: 'tip_amount') double? get tipAmount;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of SessionRatingDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionRatingDetailCopyWith<SessionRatingDetail> get copyWith => _$SessionRatingDetailCopyWithImpl<SessionRatingDetail>(this as SessionRatingDetail, _$identity);

  /// Serializes this SessionRatingDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionRatingDetail&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.review, review) || other.review == review)&&(identical(other.tipAmount, tipAmount) || other.tipAmount == tipAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stars,review,tipAmount,createdAt);

@override
String toString() {
  return 'SessionRatingDetail(stars: $stars, review: $review, tipAmount: $tipAmount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SessionRatingDetailCopyWith<$Res>  {
  factory $SessionRatingDetailCopyWith(SessionRatingDetail value, $Res Function(SessionRatingDetail) _then) = _$SessionRatingDetailCopyWithImpl;
@useResult
$Res call({
 int stars, String? review,@JsonKey(name: 'tip_amount') double? tipAmount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$SessionRatingDetailCopyWithImpl<$Res>
    implements $SessionRatingDetailCopyWith<$Res> {
  _$SessionRatingDetailCopyWithImpl(this._self, this._then);

  final SessionRatingDetail _self;
  final $Res Function(SessionRatingDetail) _then;

/// Create a copy of SessionRatingDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stars = null,Object? review = freezed,Object? tipAmount = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as String?,tipAmount: freezed == tipAmount ? _self.tipAmount : tipAmount // ignore: cast_nullable_to_non_nullable
as double?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionRatingDetail].
extension SessionRatingDetailPatterns on SessionRatingDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionRatingDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionRatingDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionRatingDetail value)  $default,){
final _that = this;
switch (_that) {
case _SessionRatingDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionRatingDetail value)?  $default,){
final _that = this;
switch (_that) {
case _SessionRatingDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int stars,  String? review, @JsonKey(name: 'tip_amount')  double? tipAmount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionRatingDetail() when $default != null:
return $default(_that.stars,_that.review,_that.tipAmount,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int stars,  String? review, @JsonKey(name: 'tip_amount')  double? tipAmount, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SessionRatingDetail():
return $default(_that.stars,_that.review,_that.tipAmount,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int stars,  String? review, @JsonKey(name: 'tip_amount')  double? tipAmount, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SessionRatingDetail() when $default != null:
return $default(_that.stars,_that.review,_that.tipAmount,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionRatingDetail implements SessionRatingDetail {
  const _SessionRatingDetail({required this.stars, this.review, @JsonKey(name: 'tip_amount') this.tipAmount, @JsonKey(name: 'created_at') required this.createdAt});
  factory _SessionRatingDetail.fromJson(Map<String, dynamic> json) => _$SessionRatingDetailFromJson(json);

@override final  int stars;
@override final  String? review;
@override@JsonKey(name: 'tip_amount') final  double? tipAmount;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of SessionRatingDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionRatingDetailCopyWith<_SessionRatingDetail> get copyWith => __$SessionRatingDetailCopyWithImpl<_SessionRatingDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionRatingDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionRatingDetail&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.review, review) || other.review == review)&&(identical(other.tipAmount, tipAmount) || other.tipAmount == tipAmount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stars,review,tipAmount,createdAt);

@override
String toString() {
  return 'SessionRatingDetail(stars: $stars, review: $review, tipAmount: $tipAmount, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SessionRatingDetailCopyWith<$Res> implements $SessionRatingDetailCopyWith<$Res> {
  factory _$SessionRatingDetailCopyWith(_SessionRatingDetail value, $Res Function(_SessionRatingDetail) _then) = __$SessionRatingDetailCopyWithImpl;
@override @useResult
$Res call({
 int stars, String? review,@JsonKey(name: 'tip_amount') double? tipAmount,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$SessionRatingDetailCopyWithImpl<$Res>
    implements _$SessionRatingDetailCopyWith<$Res> {
  __$SessionRatingDetailCopyWithImpl(this._self, this._then);

  final _SessionRatingDetail _self;
  final $Res Function(_SessionRatingDetail) _then;

/// Create a copy of SessionRatingDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stars = null,Object? review = freezed,Object? tipAmount = freezed,Object? createdAt = null,}) {
  return _then(_SessionRatingDetail(
stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,review: freezed == review ? _self.review : review // ignore: cast_nullable_to_non_nullable
as String?,tipAmount: freezed == tipAmount ? _self.tipAmount : tipAmount // ignore: cast_nullable_to_non_nullable
as double?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$SessionListenerFeedbackDetail {

 int get stars;@JsonKey(name: 'felt_heard') bool get feltHeard;@JsonKey(name: 'talk_again') bool get talkAgain;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of SessionListenerFeedbackDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionListenerFeedbackDetailCopyWith<SessionListenerFeedbackDetail> get copyWith => _$SessionListenerFeedbackDetailCopyWithImpl<SessionListenerFeedbackDetail>(this as SessionListenerFeedbackDetail, _$identity);

  /// Serializes this SessionListenerFeedbackDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionListenerFeedbackDetail&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.feltHeard, feltHeard) || other.feltHeard == feltHeard)&&(identical(other.talkAgain, talkAgain) || other.talkAgain == talkAgain)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stars,feltHeard,talkAgain,createdAt);

@override
String toString() {
  return 'SessionListenerFeedbackDetail(stars: $stars, feltHeard: $feltHeard, talkAgain: $talkAgain, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SessionListenerFeedbackDetailCopyWith<$Res>  {
  factory $SessionListenerFeedbackDetailCopyWith(SessionListenerFeedbackDetail value, $Res Function(SessionListenerFeedbackDetail) _then) = _$SessionListenerFeedbackDetailCopyWithImpl;
@useResult
$Res call({
 int stars,@JsonKey(name: 'felt_heard') bool feltHeard,@JsonKey(name: 'talk_again') bool talkAgain,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$SessionListenerFeedbackDetailCopyWithImpl<$Res>
    implements $SessionListenerFeedbackDetailCopyWith<$Res> {
  _$SessionListenerFeedbackDetailCopyWithImpl(this._self, this._then);

  final SessionListenerFeedbackDetail _self;
  final $Res Function(SessionListenerFeedbackDetail) _then;

/// Create a copy of SessionListenerFeedbackDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stars = null,Object? feltHeard = null,Object? talkAgain = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,feltHeard: null == feltHeard ? _self.feltHeard : feltHeard // ignore: cast_nullable_to_non_nullable
as bool,talkAgain: null == talkAgain ? _self.talkAgain : talkAgain // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionListenerFeedbackDetail].
extension SessionListenerFeedbackDetailPatterns on SessionListenerFeedbackDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionListenerFeedbackDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionListenerFeedbackDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionListenerFeedbackDetail value)  $default,){
final _that = this;
switch (_that) {
case _SessionListenerFeedbackDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionListenerFeedbackDetail value)?  $default,){
final _that = this;
switch (_that) {
case _SessionListenerFeedbackDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int stars, @JsonKey(name: 'felt_heard')  bool feltHeard, @JsonKey(name: 'talk_again')  bool talkAgain, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionListenerFeedbackDetail() when $default != null:
return $default(_that.stars,_that.feltHeard,_that.talkAgain,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int stars, @JsonKey(name: 'felt_heard')  bool feltHeard, @JsonKey(name: 'talk_again')  bool talkAgain, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _SessionListenerFeedbackDetail():
return $default(_that.stars,_that.feltHeard,_that.talkAgain,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int stars, @JsonKey(name: 'felt_heard')  bool feltHeard, @JsonKey(name: 'talk_again')  bool talkAgain, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SessionListenerFeedbackDetail() when $default != null:
return $default(_that.stars,_that.feltHeard,_that.talkAgain,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionListenerFeedbackDetail implements SessionListenerFeedbackDetail {
  const _SessionListenerFeedbackDetail({required this.stars, @JsonKey(name: 'felt_heard') this.feltHeard = false, @JsonKey(name: 'talk_again') this.talkAgain = false, @JsonKey(name: 'created_at') required this.createdAt});
  factory _SessionListenerFeedbackDetail.fromJson(Map<String, dynamic> json) => _$SessionListenerFeedbackDetailFromJson(json);

@override final  int stars;
@override@JsonKey(name: 'felt_heard') final  bool feltHeard;
@override@JsonKey(name: 'talk_again') final  bool talkAgain;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of SessionListenerFeedbackDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionListenerFeedbackDetailCopyWith<_SessionListenerFeedbackDetail> get copyWith => __$SessionListenerFeedbackDetailCopyWithImpl<_SessionListenerFeedbackDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionListenerFeedbackDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionListenerFeedbackDetail&&(identical(other.stars, stars) || other.stars == stars)&&(identical(other.feltHeard, feltHeard) || other.feltHeard == feltHeard)&&(identical(other.talkAgain, talkAgain) || other.talkAgain == talkAgain)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,stars,feltHeard,talkAgain,createdAt);

@override
String toString() {
  return 'SessionListenerFeedbackDetail(stars: $stars, feltHeard: $feltHeard, talkAgain: $talkAgain, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SessionListenerFeedbackDetailCopyWith<$Res> implements $SessionListenerFeedbackDetailCopyWith<$Res> {
  factory _$SessionListenerFeedbackDetailCopyWith(_SessionListenerFeedbackDetail value, $Res Function(_SessionListenerFeedbackDetail) _then) = __$SessionListenerFeedbackDetailCopyWithImpl;
@override @useResult
$Res call({
 int stars,@JsonKey(name: 'felt_heard') bool feltHeard,@JsonKey(name: 'talk_again') bool talkAgain,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$SessionListenerFeedbackDetailCopyWithImpl<$Res>
    implements _$SessionListenerFeedbackDetailCopyWith<$Res> {
  __$SessionListenerFeedbackDetailCopyWithImpl(this._self, this._then);

  final _SessionListenerFeedbackDetail _self;
  final $Res Function(_SessionListenerFeedbackDetail) _then;

/// Create a copy of SessionListenerFeedbackDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stars = null,Object? feltHeard = null,Object? talkAgain = null,Object? createdAt = null,}) {
  return _then(_SessionListenerFeedbackDetail(
stars: null == stars ? _self.stars : stars // ignore: cast_nullable_to_non_nullable
as int,feltHeard: null == feltHeard ? _self.feltHeard : feltHeard // ignore: cast_nullable_to_non_nullable
as bool,talkAgain: null == talkAgain ? _self.talkAgain : talkAgain // ignore: cast_nullable_to_non_nullable
as bool,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$BookingSession {

 String get id;@JsonKey(name: 'request_id') String? get requestId;@JsonKey(name: 'ventor_id') String get ventorId;@JsonKey(name: 'listener_id') String get listenerId; String get status;@JsonKey(name: 'duration_minutes') int get durationMinutes;@JsonKey(name: 'actual_duration_seconds') int? get actualDurationSeconds;@JsonKey(name: 'scheduled_at') DateTime? get scheduledAt;@JsonKey(name: 'started_at') DateTime? get startedAt;@JsonKey(name: 'ended_at') DateTime? get endedAt;@JsonKey(name: 'created_at') DateTime get createdAt;@JsonKey(name: 'amount_paid') double? get amountPaid; String? get currency;@JsonKey(name: 'time_mode') String? get timeMode;@JsonKey(name: 'call_mode') String? get callMode;@JsonKey(name: 'speech_language') String? get speechLanguage;@JsonKey(name: 'voice_change_enabled') bool? get voiceChangeEnabled;@JsonKey(name: 'ended_by') String? get endedBy;@JsonKey(name: 'call_channel_id') String? get callChannelId; String? get message;@JsonKey(name: 'chosen_reason') String? get chosenReason; List<String>? get tags;@JsonKey(name: 'cancelled_at') DateTime? get cancelledAt;@JsonKey(name: 'cancel_reason') String? get cancelReason; SessionPaymentDetail? get payment; SessionRatingDetail? get rating;@JsonKey(name: 'listener_feedback') SessionListenerFeedbackDetail? get listenerFeedback;
/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingSessionCopyWith<BookingSession> get copyWith => _$BookingSessionCopyWithImpl<BookingSession>(this as BookingSession, _$identity);

  /// Serializes this BookingSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingSession&&(identical(other.id, id) || other.id == id)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.actualDurationSeconds, actualDurationSeconds) || other.actualDurationSeconds == actualDurationSeconds)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.timeMode, timeMode) || other.timeMode == timeMode)&&(identical(other.callMode, callMode) || other.callMode == callMode)&&(identical(other.speechLanguage, speechLanguage) || other.speechLanguage == speechLanguage)&&(identical(other.voiceChangeEnabled, voiceChangeEnabled) || other.voiceChangeEnabled == voiceChangeEnabled)&&(identical(other.endedBy, endedBy) || other.endedBy == endedBy)&&(identical(other.callChannelId, callChannelId) || other.callChannelId == callChannelId)&&(identical(other.message, message) || other.message == message)&&(identical(other.chosenReason, chosenReason) || other.chosenReason == chosenReason)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason)&&(identical(other.payment, payment) || other.payment == payment)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.listenerFeedback, listenerFeedback) || other.listenerFeedback == listenerFeedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,requestId,ventorId,listenerId,status,durationMinutes,actualDurationSeconds,scheduledAt,startedAt,endedAt,createdAt,amountPaid,currency,timeMode,callMode,speechLanguage,voiceChangeEnabled,endedBy,callChannelId,message,chosenReason,const DeepCollectionEquality().hash(tags),cancelledAt,cancelReason,payment,rating,listenerFeedback]);

@override
String toString() {
  return 'BookingSession(id: $id, requestId: $requestId, ventorId: $ventorId, listenerId: $listenerId, status: $status, durationMinutes: $durationMinutes, actualDurationSeconds: $actualDurationSeconds, scheduledAt: $scheduledAt, startedAt: $startedAt, endedAt: $endedAt, createdAt: $createdAt, amountPaid: $amountPaid, currency: $currency, timeMode: $timeMode, callMode: $callMode, speechLanguage: $speechLanguage, voiceChangeEnabled: $voiceChangeEnabled, endedBy: $endedBy, callChannelId: $callChannelId, message: $message, chosenReason: $chosenReason, tags: $tags, cancelledAt: $cancelledAt, cancelReason: $cancelReason, payment: $payment, rating: $rating, listenerFeedback: $listenerFeedback)';
}


}

/// @nodoc
abstract mixin class $BookingSessionCopyWith<$Res>  {
  factory $BookingSessionCopyWith(BookingSession value, $Res Function(BookingSession) _then) = _$BookingSessionCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'request_id') String? requestId,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'listener_id') String listenerId, String status,@JsonKey(name: 'duration_minutes') int durationMinutes,@JsonKey(name: 'actual_duration_seconds') int? actualDurationSeconds,@JsonKey(name: 'scheduled_at') DateTime? scheduledAt,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'ended_at') DateTime? endedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'amount_paid') double? amountPaid, String? currency,@JsonKey(name: 'time_mode') String? timeMode,@JsonKey(name: 'call_mode') String? callMode,@JsonKey(name: 'speech_language') String? speechLanguage,@JsonKey(name: 'voice_change_enabled') bool? voiceChangeEnabled,@JsonKey(name: 'ended_by') String? endedBy,@JsonKey(name: 'call_channel_id') String? callChannelId, String? message,@JsonKey(name: 'chosen_reason') String? chosenReason, List<String>? tags,@JsonKey(name: 'cancelled_at') DateTime? cancelledAt,@JsonKey(name: 'cancel_reason') String? cancelReason, SessionPaymentDetail? payment, SessionRatingDetail? rating,@JsonKey(name: 'listener_feedback') SessionListenerFeedbackDetail? listenerFeedback
});


$SessionPaymentDetailCopyWith<$Res>? get payment;$SessionRatingDetailCopyWith<$Res>? get rating;$SessionListenerFeedbackDetailCopyWith<$Res>? get listenerFeedback;

}
/// @nodoc
class _$BookingSessionCopyWithImpl<$Res>
    implements $BookingSessionCopyWith<$Res> {
  _$BookingSessionCopyWithImpl(this._self, this._then);

  final BookingSession _self;
  final $Res Function(BookingSession) _then;

/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? requestId = freezed,Object? ventorId = null,Object? listenerId = null,Object? status = null,Object? durationMinutes = null,Object? actualDurationSeconds = freezed,Object? scheduledAt = freezed,Object? startedAt = freezed,Object? endedAt = freezed,Object? createdAt = null,Object? amountPaid = freezed,Object? currency = freezed,Object? timeMode = freezed,Object? callMode = freezed,Object? speechLanguage = freezed,Object? voiceChangeEnabled = freezed,Object? endedBy = freezed,Object? callChannelId = freezed,Object? message = freezed,Object? chosenReason = freezed,Object? tags = freezed,Object? cancelledAt = freezed,Object? cancelReason = freezed,Object? payment = freezed,Object? rating = freezed,Object? listenerFeedback = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,requestId: freezed == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String?,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,actualDurationSeconds: freezed == actualDurationSeconds ? _self.actualDurationSeconds : actualDurationSeconds // ignore: cast_nullable_to_non_nullable
as int?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,amountPaid: freezed == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,timeMode: freezed == timeMode ? _self.timeMode : timeMode // ignore: cast_nullable_to_non_nullable
as String?,callMode: freezed == callMode ? _self.callMode : callMode // ignore: cast_nullable_to_non_nullable
as String?,speechLanguage: freezed == speechLanguage ? _self.speechLanguage : speechLanguage // ignore: cast_nullable_to_non_nullable
as String?,voiceChangeEnabled: freezed == voiceChangeEnabled ? _self.voiceChangeEnabled : voiceChangeEnabled // ignore: cast_nullable_to_non_nullable
as bool?,endedBy: freezed == endedBy ? _self.endedBy : endedBy // ignore: cast_nullable_to_non_nullable
as String?,callChannelId: freezed == callChannelId ? _self.callChannelId : callChannelId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,chosenReason: freezed == chosenReason ? _self.chosenReason : chosenReason // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,payment: freezed == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as SessionPaymentDetail?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as SessionRatingDetail?,listenerFeedback: freezed == listenerFeedback ? _self.listenerFeedback : listenerFeedback // ignore: cast_nullable_to_non_nullable
as SessionListenerFeedbackDetail?,
  ));
}
/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionPaymentDetailCopyWith<$Res>? get payment {
    if (_self.payment == null) {
    return null;
  }

  return $SessionPaymentDetailCopyWith<$Res>(_self.payment!, (value) {
    return _then(_self.copyWith(payment: value));
  });
}/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionRatingDetailCopyWith<$Res>? get rating {
    if (_self.rating == null) {
    return null;
  }

  return $SessionRatingDetailCopyWith<$Res>(_self.rating!, (value) {
    return _then(_self.copyWith(rating: value));
  });
}/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionListenerFeedbackDetailCopyWith<$Res>? get listenerFeedback {
    if (_self.listenerFeedback == null) {
    return null;
  }

  return $SessionListenerFeedbackDetailCopyWith<$Res>(_self.listenerFeedback!, (value) {
    return _then(_self.copyWith(listenerFeedback: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingSession].
extension BookingSessionPatterns on BookingSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingSession value)  $default,){
final _that = this;
switch (_that) {
case _BookingSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingSession value)?  $default,){
final _that = this;
switch (_that) {
case _BookingSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'request_id')  String? requestId, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'listener_id')  String listenerId,  String status, @JsonKey(name: 'duration_minutes')  int durationMinutes, @JsonKey(name: 'actual_duration_seconds')  int? actualDurationSeconds, @JsonKey(name: 'scheduled_at')  DateTime? scheduledAt, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'ended_at')  DateTime? endedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'amount_paid')  double? amountPaid,  String? currency, @JsonKey(name: 'time_mode')  String? timeMode, @JsonKey(name: 'call_mode')  String? callMode, @JsonKey(name: 'speech_language')  String? speechLanguage, @JsonKey(name: 'voice_change_enabled')  bool? voiceChangeEnabled, @JsonKey(name: 'ended_by')  String? endedBy, @JsonKey(name: 'call_channel_id')  String? callChannelId,  String? message, @JsonKey(name: 'chosen_reason')  String? chosenReason,  List<String>? tags, @JsonKey(name: 'cancelled_at')  DateTime? cancelledAt, @JsonKey(name: 'cancel_reason')  String? cancelReason,  SessionPaymentDetail? payment,  SessionRatingDetail? rating, @JsonKey(name: 'listener_feedback')  SessionListenerFeedbackDetail? listenerFeedback)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingSession() when $default != null:
return $default(_that.id,_that.requestId,_that.ventorId,_that.listenerId,_that.status,_that.durationMinutes,_that.actualDurationSeconds,_that.scheduledAt,_that.startedAt,_that.endedAt,_that.createdAt,_that.amountPaid,_that.currency,_that.timeMode,_that.callMode,_that.speechLanguage,_that.voiceChangeEnabled,_that.endedBy,_that.callChannelId,_that.message,_that.chosenReason,_that.tags,_that.cancelledAt,_that.cancelReason,_that.payment,_that.rating,_that.listenerFeedback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'request_id')  String? requestId, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'listener_id')  String listenerId,  String status, @JsonKey(name: 'duration_minutes')  int durationMinutes, @JsonKey(name: 'actual_duration_seconds')  int? actualDurationSeconds, @JsonKey(name: 'scheduled_at')  DateTime? scheduledAt, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'ended_at')  DateTime? endedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'amount_paid')  double? amountPaid,  String? currency, @JsonKey(name: 'time_mode')  String? timeMode, @JsonKey(name: 'call_mode')  String? callMode, @JsonKey(name: 'speech_language')  String? speechLanguage, @JsonKey(name: 'voice_change_enabled')  bool? voiceChangeEnabled, @JsonKey(name: 'ended_by')  String? endedBy, @JsonKey(name: 'call_channel_id')  String? callChannelId,  String? message, @JsonKey(name: 'chosen_reason')  String? chosenReason,  List<String>? tags, @JsonKey(name: 'cancelled_at')  DateTime? cancelledAt, @JsonKey(name: 'cancel_reason')  String? cancelReason,  SessionPaymentDetail? payment,  SessionRatingDetail? rating, @JsonKey(name: 'listener_feedback')  SessionListenerFeedbackDetail? listenerFeedback)  $default,) {final _that = this;
switch (_that) {
case _BookingSession():
return $default(_that.id,_that.requestId,_that.ventorId,_that.listenerId,_that.status,_that.durationMinutes,_that.actualDurationSeconds,_that.scheduledAt,_that.startedAt,_that.endedAt,_that.createdAt,_that.amountPaid,_that.currency,_that.timeMode,_that.callMode,_that.speechLanguage,_that.voiceChangeEnabled,_that.endedBy,_that.callChannelId,_that.message,_that.chosenReason,_that.tags,_that.cancelledAt,_that.cancelReason,_that.payment,_that.rating,_that.listenerFeedback);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'request_id')  String? requestId, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'listener_id')  String listenerId,  String status, @JsonKey(name: 'duration_minutes')  int durationMinutes, @JsonKey(name: 'actual_duration_seconds')  int? actualDurationSeconds, @JsonKey(name: 'scheduled_at')  DateTime? scheduledAt, @JsonKey(name: 'started_at')  DateTime? startedAt, @JsonKey(name: 'ended_at')  DateTime? endedAt, @JsonKey(name: 'created_at')  DateTime createdAt, @JsonKey(name: 'amount_paid')  double? amountPaid,  String? currency, @JsonKey(name: 'time_mode')  String? timeMode, @JsonKey(name: 'call_mode')  String? callMode, @JsonKey(name: 'speech_language')  String? speechLanguage, @JsonKey(name: 'voice_change_enabled')  bool? voiceChangeEnabled, @JsonKey(name: 'ended_by')  String? endedBy, @JsonKey(name: 'call_channel_id')  String? callChannelId,  String? message, @JsonKey(name: 'chosen_reason')  String? chosenReason,  List<String>? tags, @JsonKey(name: 'cancelled_at')  DateTime? cancelledAt, @JsonKey(name: 'cancel_reason')  String? cancelReason,  SessionPaymentDetail? payment,  SessionRatingDetail? rating, @JsonKey(name: 'listener_feedback')  SessionListenerFeedbackDetail? listenerFeedback)?  $default,) {final _that = this;
switch (_that) {
case _BookingSession() when $default != null:
return $default(_that.id,_that.requestId,_that.ventorId,_that.listenerId,_that.status,_that.durationMinutes,_that.actualDurationSeconds,_that.scheduledAt,_that.startedAt,_that.endedAt,_that.createdAt,_that.amountPaid,_that.currency,_that.timeMode,_that.callMode,_that.speechLanguage,_that.voiceChangeEnabled,_that.endedBy,_that.callChannelId,_that.message,_that.chosenReason,_that.tags,_that.cancelledAt,_that.cancelReason,_that.payment,_that.rating,_that.listenerFeedback);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingSession extends BookingSession {
  const _BookingSession({required this.id, @JsonKey(name: 'request_id') this.requestId, @JsonKey(name: 'ventor_id') required this.ventorId, @JsonKey(name: 'listener_id') required this.listenerId, required this.status, @JsonKey(name: 'duration_minutes') required this.durationMinutes, @JsonKey(name: 'actual_duration_seconds') this.actualDurationSeconds, @JsonKey(name: 'scheduled_at') this.scheduledAt, @JsonKey(name: 'started_at') this.startedAt, @JsonKey(name: 'ended_at') this.endedAt, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'amount_paid') this.amountPaid, this.currency, @JsonKey(name: 'time_mode') this.timeMode, @JsonKey(name: 'call_mode') this.callMode, @JsonKey(name: 'speech_language') this.speechLanguage, @JsonKey(name: 'voice_change_enabled') this.voiceChangeEnabled, @JsonKey(name: 'ended_by') this.endedBy, @JsonKey(name: 'call_channel_id') this.callChannelId, this.message, @JsonKey(name: 'chosen_reason') this.chosenReason, final  List<String>? tags, @JsonKey(name: 'cancelled_at') this.cancelledAt, @JsonKey(name: 'cancel_reason') this.cancelReason, this.payment, this.rating, @JsonKey(name: 'listener_feedback') this.listenerFeedback}): _tags = tags,super._();
  factory _BookingSession.fromJson(Map<String, dynamic> json) => _$BookingSessionFromJson(json);

@override final  String id;
@override@JsonKey(name: 'request_id') final  String? requestId;
@override@JsonKey(name: 'ventor_id') final  String ventorId;
@override@JsonKey(name: 'listener_id') final  String listenerId;
@override final  String status;
@override@JsonKey(name: 'duration_minutes') final  int durationMinutes;
@override@JsonKey(name: 'actual_duration_seconds') final  int? actualDurationSeconds;
@override@JsonKey(name: 'scheduled_at') final  DateTime? scheduledAt;
@override@JsonKey(name: 'started_at') final  DateTime? startedAt;
@override@JsonKey(name: 'ended_at') final  DateTime? endedAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;
@override@JsonKey(name: 'amount_paid') final  double? amountPaid;
@override final  String? currency;
@override@JsonKey(name: 'time_mode') final  String? timeMode;
@override@JsonKey(name: 'call_mode') final  String? callMode;
@override@JsonKey(name: 'speech_language') final  String? speechLanguage;
@override@JsonKey(name: 'voice_change_enabled') final  bool? voiceChangeEnabled;
@override@JsonKey(name: 'ended_by') final  String? endedBy;
@override@JsonKey(name: 'call_channel_id') final  String? callChannelId;
@override final  String? message;
@override@JsonKey(name: 'chosen_reason') final  String? chosenReason;
 final  List<String>? _tags;
@override List<String>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey(name: 'cancelled_at') final  DateTime? cancelledAt;
@override@JsonKey(name: 'cancel_reason') final  String? cancelReason;
@override final  SessionPaymentDetail? payment;
@override final  SessionRatingDetail? rating;
@override@JsonKey(name: 'listener_feedback') final  SessionListenerFeedbackDetail? listenerFeedback;

/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingSessionCopyWith<_BookingSession> get copyWith => __$BookingSessionCopyWithImpl<_BookingSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingSessionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingSession&&(identical(other.id, id) || other.id == id)&&(identical(other.requestId, requestId) || other.requestId == requestId)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.status, status) || other.status == status)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.actualDurationSeconds, actualDurationSeconds) || other.actualDurationSeconds == actualDurationSeconds)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&(identical(other.endedAt, endedAt) || other.endedAt == endedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.amountPaid, amountPaid) || other.amountPaid == amountPaid)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.timeMode, timeMode) || other.timeMode == timeMode)&&(identical(other.callMode, callMode) || other.callMode == callMode)&&(identical(other.speechLanguage, speechLanguage) || other.speechLanguage == speechLanguage)&&(identical(other.voiceChangeEnabled, voiceChangeEnabled) || other.voiceChangeEnabled == voiceChangeEnabled)&&(identical(other.endedBy, endedBy) || other.endedBy == endedBy)&&(identical(other.callChannelId, callChannelId) || other.callChannelId == callChannelId)&&(identical(other.message, message) || other.message == message)&&(identical(other.chosenReason, chosenReason) || other.chosenReason == chosenReason)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.cancelReason, cancelReason) || other.cancelReason == cancelReason)&&(identical(other.payment, payment) || other.payment == payment)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.listenerFeedback, listenerFeedback) || other.listenerFeedback == listenerFeedback));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,requestId,ventorId,listenerId,status,durationMinutes,actualDurationSeconds,scheduledAt,startedAt,endedAt,createdAt,amountPaid,currency,timeMode,callMode,speechLanguage,voiceChangeEnabled,endedBy,callChannelId,message,chosenReason,const DeepCollectionEquality().hash(_tags),cancelledAt,cancelReason,payment,rating,listenerFeedback]);

@override
String toString() {
  return 'BookingSession(id: $id, requestId: $requestId, ventorId: $ventorId, listenerId: $listenerId, status: $status, durationMinutes: $durationMinutes, actualDurationSeconds: $actualDurationSeconds, scheduledAt: $scheduledAt, startedAt: $startedAt, endedAt: $endedAt, createdAt: $createdAt, amountPaid: $amountPaid, currency: $currency, timeMode: $timeMode, callMode: $callMode, speechLanguage: $speechLanguage, voiceChangeEnabled: $voiceChangeEnabled, endedBy: $endedBy, callChannelId: $callChannelId, message: $message, chosenReason: $chosenReason, tags: $tags, cancelledAt: $cancelledAt, cancelReason: $cancelReason, payment: $payment, rating: $rating, listenerFeedback: $listenerFeedback)';
}


}

/// @nodoc
abstract mixin class _$BookingSessionCopyWith<$Res> implements $BookingSessionCopyWith<$Res> {
  factory _$BookingSessionCopyWith(_BookingSession value, $Res Function(_BookingSession) _then) = __$BookingSessionCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'request_id') String? requestId,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'listener_id') String listenerId, String status,@JsonKey(name: 'duration_minutes') int durationMinutes,@JsonKey(name: 'actual_duration_seconds') int? actualDurationSeconds,@JsonKey(name: 'scheduled_at') DateTime? scheduledAt,@JsonKey(name: 'started_at') DateTime? startedAt,@JsonKey(name: 'ended_at') DateTime? endedAt,@JsonKey(name: 'created_at') DateTime createdAt,@JsonKey(name: 'amount_paid') double? amountPaid, String? currency,@JsonKey(name: 'time_mode') String? timeMode,@JsonKey(name: 'call_mode') String? callMode,@JsonKey(name: 'speech_language') String? speechLanguage,@JsonKey(name: 'voice_change_enabled') bool? voiceChangeEnabled,@JsonKey(name: 'ended_by') String? endedBy,@JsonKey(name: 'call_channel_id') String? callChannelId, String? message,@JsonKey(name: 'chosen_reason') String? chosenReason, List<String>? tags,@JsonKey(name: 'cancelled_at') DateTime? cancelledAt,@JsonKey(name: 'cancel_reason') String? cancelReason, SessionPaymentDetail? payment, SessionRatingDetail? rating,@JsonKey(name: 'listener_feedback') SessionListenerFeedbackDetail? listenerFeedback
});


@override $SessionPaymentDetailCopyWith<$Res>? get payment;@override $SessionRatingDetailCopyWith<$Res>? get rating;@override $SessionListenerFeedbackDetailCopyWith<$Res>? get listenerFeedback;

}
/// @nodoc
class __$BookingSessionCopyWithImpl<$Res>
    implements _$BookingSessionCopyWith<$Res> {
  __$BookingSessionCopyWithImpl(this._self, this._then);

  final _BookingSession _self;
  final $Res Function(_BookingSession) _then;

/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? requestId = freezed,Object? ventorId = null,Object? listenerId = null,Object? status = null,Object? durationMinutes = null,Object? actualDurationSeconds = freezed,Object? scheduledAt = freezed,Object? startedAt = freezed,Object? endedAt = freezed,Object? createdAt = null,Object? amountPaid = freezed,Object? currency = freezed,Object? timeMode = freezed,Object? callMode = freezed,Object? speechLanguage = freezed,Object? voiceChangeEnabled = freezed,Object? endedBy = freezed,Object? callChannelId = freezed,Object? message = freezed,Object? chosenReason = freezed,Object? tags = freezed,Object? cancelledAt = freezed,Object? cancelReason = freezed,Object? payment = freezed,Object? rating = freezed,Object? listenerFeedback = freezed,}) {
  return _then(_BookingSession(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,requestId: freezed == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String?,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,actualDurationSeconds: freezed == actualDurationSeconds ? _self.actualDurationSeconds : actualDurationSeconds // ignore: cast_nullable_to_non_nullable
as int?,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,startedAt: freezed == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,endedAt: freezed == endedAt ? _self.endedAt : endedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,amountPaid: freezed == amountPaid ? _self.amountPaid : amountPaid // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,timeMode: freezed == timeMode ? _self.timeMode : timeMode // ignore: cast_nullable_to_non_nullable
as String?,callMode: freezed == callMode ? _self.callMode : callMode // ignore: cast_nullable_to_non_nullable
as String?,speechLanguage: freezed == speechLanguage ? _self.speechLanguage : speechLanguage // ignore: cast_nullable_to_non_nullable
as String?,voiceChangeEnabled: freezed == voiceChangeEnabled ? _self.voiceChangeEnabled : voiceChangeEnabled // ignore: cast_nullable_to_non_nullable
as bool?,endedBy: freezed == endedBy ? _self.endedBy : endedBy // ignore: cast_nullable_to_non_nullable
as String?,callChannelId: freezed == callChannelId ? _self.callChannelId : callChannelId // ignore: cast_nullable_to_non_nullable
as String?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,chosenReason: freezed == chosenReason ? _self.chosenReason : chosenReason // ignore: cast_nullable_to_non_nullable
as String?,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,cancelReason: freezed == cancelReason ? _self.cancelReason : cancelReason // ignore: cast_nullable_to_non_nullable
as String?,payment: freezed == payment ? _self.payment : payment // ignore: cast_nullable_to_non_nullable
as SessionPaymentDetail?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as SessionRatingDetail?,listenerFeedback: freezed == listenerFeedback ? _self.listenerFeedback : listenerFeedback // ignore: cast_nullable_to_non_nullable
as SessionListenerFeedbackDetail?,
  ));
}

/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionPaymentDetailCopyWith<$Res>? get payment {
    if (_self.payment == null) {
    return null;
  }

  return $SessionPaymentDetailCopyWith<$Res>(_self.payment!, (value) {
    return _then(_self.copyWith(payment: value));
  });
}/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionRatingDetailCopyWith<$Res>? get rating {
    if (_self.rating == null) {
    return null;
  }

  return $SessionRatingDetailCopyWith<$Res>(_self.rating!, (value) {
    return _then(_self.copyWith(rating: value));
  });
}/// Create a copy of BookingSession
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionListenerFeedbackDetailCopyWith<$Res>? get listenerFeedback {
    if (_self.listenerFeedback == null) {
    return null;
  }

  return $SessionListenerFeedbackDetailCopyWith<$Res>(_self.listenerFeedback!, (value) {
    return _then(_self.copyWith(listenerFeedback: value));
  });
}
}


/// @nodoc
mixin _$SessionActionResult {

 String get id; String get status;@JsonKey(name: 'refunded_amount') double? get refundedAmount;
/// Create a copy of SessionActionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionActionResultCopyWith<SessionActionResult> get copyWith => _$SessionActionResultCopyWithImpl<SessionActionResult>(this as SessionActionResult, _$identity);

  /// Serializes this SessionActionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionActionResult&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.refundedAmount, refundedAmount) || other.refundedAmount == refundedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,refundedAmount);

@override
String toString() {
  return 'SessionActionResult(id: $id, status: $status, refundedAmount: $refundedAmount)';
}


}

/// @nodoc
abstract mixin class $SessionActionResultCopyWith<$Res>  {
  factory $SessionActionResultCopyWith(SessionActionResult value, $Res Function(SessionActionResult) _then) = _$SessionActionResultCopyWithImpl;
@useResult
$Res call({
 String id, String status,@JsonKey(name: 'refunded_amount') double? refundedAmount
});




}
/// @nodoc
class _$SessionActionResultCopyWithImpl<$Res>
    implements $SessionActionResultCopyWith<$Res> {
  _$SessionActionResultCopyWithImpl(this._self, this._then);

  final SessionActionResult _self;
  final $Res Function(SessionActionResult) _then;

/// Create a copy of SessionActionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? refundedAmount = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,refundedAmount: freezed == refundedAmount ? _self.refundedAmount : refundedAmount // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionActionResult].
extension SessionActionResultPatterns on SessionActionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionActionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionActionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionActionResult value)  $default,){
final _that = this;
switch (_that) {
case _SessionActionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionActionResult value)?  $default,){
final _that = this;
switch (_that) {
case _SessionActionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String status, @JsonKey(name: 'refunded_amount')  double? refundedAmount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionActionResult() when $default != null:
return $default(_that.id,_that.status,_that.refundedAmount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String status, @JsonKey(name: 'refunded_amount')  double? refundedAmount)  $default,) {final _that = this;
switch (_that) {
case _SessionActionResult():
return $default(_that.id,_that.status,_that.refundedAmount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String status, @JsonKey(name: 'refunded_amount')  double? refundedAmount)?  $default,) {final _that = this;
switch (_that) {
case _SessionActionResult() when $default != null:
return $default(_that.id,_that.status,_that.refundedAmount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionActionResult implements SessionActionResult {
  const _SessionActionResult({required this.id, required this.status, @JsonKey(name: 'refunded_amount') this.refundedAmount});
  factory _SessionActionResult.fromJson(Map<String, dynamic> json) => _$SessionActionResultFromJson(json);

@override final  String id;
@override final  String status;
@override@JsonKey(name: 'refunded_amount') final  double? refundedAmount;

/// Create a copy of SessionActionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionActionResultCopyWith<_SessionActionResult> get copyWith => __$SessionActionResultCopyWithImpl<_SessionActionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionActionResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionActionResult&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.refundedAmount, refundedAmount) || other.refundedAmount == refundedAmount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,status,refundedAmount);

@override
String toString() {
  return 'SessionActionResult(id: $id, status: $status, refundedAmount: $refundedAmount)';
}


}

/// @nodoc
abstract mixin class _$SessionActionResultCopyWith<$Res> implements $SessionActionResultCopyWith<$Res> {
  factory _$SessionActionResultCopyWith(_SessionActionResult value, $Res Function(_SessionActionResult) _then) = __$SessionActionResultCopyWithImpl;
@override @useResult
$Res call({
 String id, String status,@JsonKey(name: 'refunded_amount') double? refundedAmount
});




}
/// @nodoc
class __$SessionActionResultCopyWithImpl<$Res>
    implements _$SessionActionResultCopyWith<$Res> {
  __$SessionActionResultCopyWithImpl(this._self, this._then);

  final _SessionActionResult _self;
  final $Res Function(_SessionActionResult) _then;

/// Create a copy of SessionActionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? refundedAmount = freezed,}) {
  return _then(_SessionActionResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,refundedAmount: freezed == refundedAmount ? _self.refundedAmount : refundedAmount // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$SessionTimelineEvent {

 String get key; DateTime get at;
/// Create a copy of SessionTimelineEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionTimelineEventCopyWith<SessionTimelineEvent> get copyWith => _$SessionTimelineEventCopyWithImpl<SessionTimelineEvent>(this as SessionTimelineEvent, _$identity);

  /// Serializes this SessionTimelineEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionTimelineEvent&&(identical(other.key, key) || other.key == key)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,at);

@override
String toString() {
  return 'SessionTimelineEvent(key: $key, at: $at)';
}


}

/// @nodoc
abstract mixin class $SessionTimelineEventCopyWith<$Res>  {
  factory $SessionTimelineEventCopyWith(SessionTimelineEvent value, $Res Function(SessionTimelineEvent) _then) = _$SessionTimelineEventCopyWithImpl;
@useResult
$Res call({
 String key, DateTime at
});




}
/// @nodoc
class _$SessionTimelineEventCopyWithImpl<$Res>
    implements $SessionTimelineEventCopyWith<$Res> {
  _$SessionTimelineEventCopyWithImpl(this._self, this._then);

  final SessionTimelineEvent _self;
  final $Res Function(SessionTimelineEvent) _then;

/// Create a copy of SessionTimelineEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? at = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionTimelineEvent].
extension SessionTimelineEventPatterns on SessionTimelineEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionTimelineEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionTimelineEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionTimelineEvent value)  $default,){
final _that = this;
switch (_that) {
case _SessionTimelineEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionTimelineEvent value)?  $default,){
final _that = this;
switch (_that) {
case _SessionTimelineEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  DateTime at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionTimelineEvent() when $default != null:
return $default(_that.key,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  DateTime at)  $default,) {final _that = this;
switch (_that) {
case _SessionTimelineEvent():
return $default(_that.key,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  DateTime at)?  $default,) {final _that = this;
switch (_that) {
case _SessionTimelineEvent() when $default != null:
return $default(_that.key,_that.at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionTimelineEvent implements SessionTimelineEvent {
  const _SessionTimelineEvent({required this.key, required this.at});
  factory _SessionTimelineEvent.fromJson(Map<String, dynamic> json) => _$SessionTimelineEventFromJson(json);

@override final  String key;
@override final  DateTime at;

/// Create a copy of SessionTimelineEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionTimelineEventCopyWith<_SessionTimelineEvent> get copyWith => __$SessionTimelineEventCopyWithImpl<_SessionTimelineEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionTimelineEventToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionTimelineEvent&&(identical(other.key, key) || other.key == key)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,at);

@override
String toString() {
  return 'SessionTimelineEvent(key: $key, at: $at)';
}


}

/// @nodoc
abstract mixin class _$SessionTimelineEventCopyWith<$Res> implements $SessionTimelineEventCopyWith<$Res> {
  factory _$SessionTimelineEventCopyWith(_SessionTimelineEvent value, $Res Function(_SessionTimelineEvent) _then) = __$SessionTimelineEventCopyWithImpl;
@override @useResult
$Res call({
 String key, DateTime at
});




}
/// @nodoc
class __$SessionTimelineEventCopyWithImpl<$Res>
    implements _$SessionTimelineEventCopyWith<$Res> {
  __$SessionTimelineEventCopyWithImpl(this._self, this._then);

  final _SessionTimelineEvent _self;
  final $Res Function(_SessionTimelineEvent) _then;

/// Create a copy of SessionTimelineEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? at = null,}) {
  return _then(_SessionTimelineEvent(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$SessionTimeline {

@JsonKey(name: 'session_id') String get sessionId; List<SessionTimelineEvent> get items;
/// Create a copy of SessionTimeline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionTimelineCopyWith<SessionTimeline> get copyWith => _$SessionTimelineCopyWithImpl<SessionTimeline>(this as SessionTimeline, _$identity);

  /// Serializes this SessionTimeline to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionTimeline&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sessionId,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'SessionTimeline(sessionId: $sessionId, items: $items)';
}


}

/// @nodoc
abstract mixin class $SessionTimelineCopyWith<$Res>  {
  factory $SessionTimelineCopyWith(SessionTimeline value, $Res Function(SessionTimeline) _then) = _$SessionTimelineCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'session_id') String sessionId, List<SessionTimelineEvent> items
});




}
/// @nodoc
class _$SessionTimelineCopyWithImpl<$Res>
    implements $SessionTimelineCopyWith<$Res> {
  _$SessionTimelineCopyWithImpl(this._self, this._then);

  final SessionTimeline _self;
  final $Res Function(SessionTimeline) _then;

/// Create a copy of SessionTimeline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? items = null,}) {
  return _then(_self.copyWith(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SessionTimelineEvent>,
  ));
}

}


/// Adds pattern-matching-related methods to [SessionTimeline].
extension SessionTimelinePatterns on SessionTimeline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionTimeline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionTimeline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionTimeline value)  $default,){
final _that = this;
switch (_that) {
case _SessionTimeline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionTimeline value)?  $default,){
final _that = this;
switch (_that) {
case _SessionTimeline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'session_id')  String sessionId,  List<SessionTimelineEvent> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionTimeline() when $default != null:
return $default(_that.sessionId,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'session_id')  String sessionId,  List<SessionTimelineEvent> items)  $default,) {final _that = this;
switch (_that) {
case _SessionTimeline():
return $default(_that.sessionId,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'session_id')  String sessionId,  List<SessionTimelineEvent> items)?  $default,) {final _that = this;
switch (_that) {
case _SessionTimeline() when $default != null:
return $default(_that.sessionId,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SessionTimeline implements SessionTimeline {
  const _SessionTimeline({@JsonKey(name: 'session_id') required this.sessionId, final  List<SessionTimelineEvent> items = const <SessionTimelineEvent>[]}): _items = items;
  factory _SessionTimeline.fromJson(Map<String, dynamic> json) => _$SessionTimelineFromJson(json);

@override@JsonKey(name: 'session_id') final  String sessionId;
 final  List<SessionTimelineEvent> _items;
@override@JsonKey() List<SessionTimelineEvent> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of SessionTimeline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionTimelineCopyWith<_SessionTimeline> get copyWith => __$SessionTimelineCopyWithImpl<_SessionTimeline>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SessionTimelineToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SessionTimeline&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,sessionId,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'SessionTimeline(sessionId: $sessionId, items: $items)';
}


}

/// @nodoc
abstract mixin class _$SessionTimelineCopyWith<$Res> implements $SessionTimelineCopyWith<$Res> {
  factory _$SessionTimelineCopyWith(_SessionTimeline value, $Res Function(_SessionTimeline) _then) = __$SessionTimelineCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'session_id') String sessionId, List<SessionTimelineEvent> items
});




}
/// @nodoc
class __$SessionTimelineCopyWithImpl<$Res>
    implements _$SessionTimelineCopyWith<$Res> {
  __$SessionTimelineCopyWithImpl(this._self, this._then);

  final _SessionTimeline _self;
  final $Res Function(_SessionTimeline) _then;

/// Create a copy of SessionTimeline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? items = null,}) {
  return _then(_SessionTimeline(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SessionTimelineEvent>,
  ));
}


}


/// @nodoc
mixin _$BookingSessionRequest {

 String get id;@JsonKey(name: 'ventor_id') String get ventorId;@JsonKey(name: 'listener_id') String? get listenerId;@JsonKey(name: 'session_id') String? get sessionId; String get status;@JsonKey(name: 'duration_minutes') int get durationMinutes;@JsonKey(name: 'scheduled_at') DateTime? get scheduledAt;@JsonKey(name: 'time_mode') String? get timeMode;@JsonKey(name: 'quoted_amount') double get quotedAmount;@JsonKey(name: 'expires_at') DateTime? get expiresAt;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of BookingSessionRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingSessionRequestCopyWith<BookingSessionRequest> get copyWith => _$BookingSessionRequestCopyWithImpl<BookingSessionRequest>(this as BookingSessionRequest, _$identity);

  /// Serializes this BookingSessionRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingSessionRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.status, status) || other.status == status)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.timeMode, timeMode) || other.timeMode == timeMode)&&(identical(other.quotedAmount, quotedAmount) || other.quotedAmount == quotedAmount)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ventorId,listenerId,sessionId,status,durationMinutes,scheduledAt,timeMode,quotedAmount,expiresAt,createdAt);

@override
String toString() {
  return 'BookingSessionRequest(id: $id, ventorId: $ventorId, listenerId: $listenerId, sessionId: $sessionId, status: $status, durationMinutes: $durationMinutes, scheduledAt: $scheduledAt, timeMode: $timeMode, quotedAmount: $quotedAmount, expiresAt: $expiresAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $BookingSessionRequestCopyWith<$Res>  {
  factory $BookingSessionRequestCopyWith(BookingSessionRequest value, $Res Function(BookingSessionRequest) _then) = _$BookingSessionRequestCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'listener_id') String? listenerId,@JsonKey(name: 'session_id') String? sessionId, String status,@JsonKey(name: 'duration_minutes') int durationMinutes,@JsonKey(name: 'scheduled_at') DateTime? scheduledAt,@JsonKey(name: 'time_mode') String? timeMode,@JsonKey(name: 'quoted_amount') double quotedAmount,@JsonKey(name: 'expires_at') DateTime? expiresAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$BookingSessionRequestCopyWithImpl<$Res>
    implements $BookingSessionRequestCopyWith<$Res> {
  _$BookingSessionRequestCopyWithImpl(this._self, this._then);

  final BookingSessionRequest _self;
  final $Res Function(BookingSessionRequest) _then;

/// Create a copy of BookingSessionRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? ventorId = null,Object? listenerId = freezed,Object? sessionId = freezed,Object? status = null,Object? durationMinutes = null,Object? scheduledAt = freezed,Object? timeMode = freezed,Object? quotedAmount = null,Object? expiresAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,listenerId: freezed == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String?,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,timeMode: freezed == timeMode ? _self.timeMode : timeMode // ignore: cast_nullable_to_non_nullable
as String?,quotedAmount: null == quotedAmount ? _self.quotedAmount : quotedAmount // ignore: cast_nullable_to_non_nullable
as double,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingSessionRequest].
extension BookingSessionRequestPatterns on BookingSessionRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingSessionRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingSessionRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingSessionRequest value)  $default,){
final _that = this;
switch (_that) {
case _BookingSessionRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingSessionRequest value)?  $default,){
final _that = this;
switch (_that) {
case _BookingSessionRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'listener_id')  String? listenerId, @JsonKey(name: 'session_id')  String? sessionId,  String status, @JsonKey(name: 'duration_minutes')  int durationMinutes, @JsonKey(name: 'scheduled_at')  DateTime? scheduledAt, @JsonKey(name: 'time_mode')  String? timeMode, @JsonKey(name: 'quoted_amount')  double quotedAmount, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingSessionRequest() when $default != null:
return $default(_that.id,_that.ventorId,_that.listenerId,_that.sessionId,_that.status,_that.durationMinutes,_that.scheduledAt,_that.timeMode,_that.quotedAmount,_that.expiresAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'listener_id')  String? listenerId, @JsonKey(name: 'session_id')  String? sessionId,  String status, @JsonKey(name: 'duration_minutes')  int durationMinutes, @JsonKey(name: 'scheduled_at')  DateTime? scheduledAt, @JsonKey(name: 'time_mode')  String? timeMode, @JsonKey(name: 'quoted_amount')  double quotedAmount, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _BookingSessionRequest():
return $default(_that.id,_that.ventorId,_that.listenerId,_that.sessionId,_that.status,_that.durationMinutes,_that.scheduledAt,_that.timeMode,_that.quotedAmount,_that.expiresAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'ventor_id')  String ventorId, @JsonKey(name: 'listener_id')  String? listenerId, @JsonKey(name: 'session_id')  String? sessionId,  String status, @JsonKey(name: 'duration_minutes')  int durationMinutes, @JsonKey(name: 'scheduled_at')  DateTime? scheduledAt, @JsonKey(name: 'time_mode')  String? timeMode, @JsonKey(name: 'quoted_amount')  double quotedAmount, @JsonKey(name: 'expires_at')  DateTime? expiresAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingSessionRequest() when $default != null:
return $default(_that.id,_that.ventorId,_that.listenerId,_that.sessionId,_that.status,_that.durationMinutes,_that.scheduledAt,_that.timeMode,_that.quotedAmount,_that.expiresAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingSessionRequest extends BookingSessionRequest {
  const _BookingSessionRequest({required this.id, @JsonKey(name: 'ventor_id') required this.ventorId, @JsonKey(name: 'listener_id') this.listenerId, @JsonKey(name: 'session_id') this.sessionId, required this.status, @JsonKey(name: 'duration_minutes') required this.durationMinutes, @JsonKey(name: 'scheduled_at') this.scheduledAt, @JsonKey(name: 'time_mode') this.timeMode, @JsonKey(name: 'quoted_amount') this.quotedAmount = 0, @JsonKey(name: 'expires_at') this.expiresAt, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _BookingSessionRequest.fromJson(Map<String, dynamic> json) => _$BookingSessionRequestFromJson(json);

@override final  String id;
@override@JsonKey(name: 'ventor_id') final  String ventorId;
@override@JsonKey(name: 'listener_id') final  String? listenerId;
@override@JsonKey(name: 'session_id') final  String? sessionId;
@override final  String status;
@override@JsonKey(name: 'duration_minutes') final  int durationMinutes;
@override@JsonKey(name: 'scheduled_at') final  DateTime? scheduledAt;
@override@JsonKey(name: 'time_mode') final  String? timeMode;
@override@JsonKey(name: 'quoted_amount') final  double quotedAmount;
@override@JsonKey(name: 'expires_at') final  DateTime? expiresAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of BookingSessionRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingSessionRequestCopyWith<_BookingSessionRequest> get copyWith => __$BookingSessionRequestCopyWithImpl<_BookingSessionRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingSessionRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingSessionRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.ventorId, ventorId) || other.ventorId == ventorId)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.status, status) || other.status == status)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.timeMode, timeMode) || other.timeMode == timeMode)&&(identical(other.quotedAmount, quotedAmount) || other.quotedAmount == quotedAmount)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,ventorId,listenerId,sessionId,status,durationMinutes,scheduledAt,timeMode,quotedAmount,expiresAt,createdAt);

@override
String toString() {
  return 'BookingSessionRequest(id: $id, ventorId: $ventorId, listenerId: $listenerId, sessionId: $sessionId, status: $status, durationMinutes: $durationMinutes, scheduledAt: $scheduledAt, timeMode: $timeMode, quotedAmount: $quotedAmount, expiresAt: $expiresAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BookingSessionRequestCopyWith<$Res> implements $BookingSessionRequestCopyWith<$Res> {
  factory _$BookingSessionRequestCopyWith(_BookingSessionRequest value, $Res Function(_BookingSessionRequest) _then) = __$BookingSessionRequestCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'ventor_id') String ventorId,@JsonKey(name: 'listener_id') String? listenerId,@JsonKey(name: 'session_id') String? sessionId, String status,@JsonKey(name: 'duration_minutes') int durationMinutes,@JsonKey(name: 'scheduled_at') DateTime? scheduledAt,@JsonKey(name: 'time_mode') String? timeMode,@JsonKey(name: 'quoted_amount') double quotedAmount,@JsonKey(name: 'expires_at') DateTime? expiresAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$BookingSessionRequestCopyWithImpl<$Res>
    implements _$BookingSessionRequestCopyWith<$Res> {
  __$BookingSessionRequestCopyWithImpl(this._self, this._then);

  final _BookingSessionRequest _self;
  final $Res Function(_BookingSessionRequest) _then;

/// Create a copy of BookingSessionRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? ventorId = null,Object? listenerId = freezed,Object? sessionId = freezed,Object? status = null,Object? durationMinutes = null,Object? scheduledAt = freezed,Object? timeMode = freezed,Object? quotedAmount = null,Object? expiresAt = freezed,Object? createdAt = null,}) {
  return _then(_BookingSessionRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,ventorId: null == ventorId ? _self.ventorId : ventorId // ignore: cast_nullable_to_non_nullable
as String,listenerId: freezed == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String?,sessionId: freezed == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,durationMinutes: null == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int,scheduledAt: freezed == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,timeMode: freezed == timeMode ? _self.timeMode : timeMode // ignore: cast_nullable_to_non_nullable
as String?,quotedAmount: null == quotedAmount ? _self.quotedAmount : quotedAmount // ignore: cast_nullable_to_non_nullable
as double,expiresAt: freezed == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
