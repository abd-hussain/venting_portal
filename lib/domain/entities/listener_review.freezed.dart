// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listener_review.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListenerQueueItem {

 String get id; String get email;@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'avatar_url') String? get avatarUrl; String? get country;@JsonKey(name: 'profile_status') String get profileStatus;@JsonKey(name: 'submitted_at') DateTime get submittedAt;
/// Create a copy of ListenerQueueItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerQueueItemCopyWith<ListenerQueueItem> get copyWith => _$ListenerQueueItemCopyWithImpl<ListenerQueueItem>(this as ListenerQueueItem, _$identity);

  /// Serializes this ListenerQueueItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerQueueItem&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.country, country) || other.country == country)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,avatarUrl,country,profileStatus,submittedAt);

@override
String toString() {
  return 'ListenerQueueItem(id: $id, email: $email, fullName: $fullName, avatarUrl: $avatarUrl, country: $country, profileStatus: $profileStatus, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class $ListenerQueueItemCopyWith<$Res>  {
  factory $ListenerQueueItemCopyWith(ListenerQueueItem value, $Res Function(ListenerQueueItem) _then) = _$ListenerQueueItemCopyWithImpl;
@useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'avatar_url') String? avatarUrl, String? country,@JsonKey(name: 'profile_status') String profileStatus,@JsonKey(name: 'submitted_at') DateTime submittedAt
});




}
/// @nodoc
class _$ListenerQueueItemCopyWithImpl<$Res>
    implements $ListenerQueueItemCopyWith<$Res> {
  _$ListenerQueueItemCopyWithImpl(this._self, this._then);

  final ListenerQueueItem _self;
  final $Res Function(ListenerQueueItem) _then;

/// Create a copy of ListenerQueueItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? avatarUrl = freezed,Object? country = freezed,Object? profileStatus = null,Object? submittedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenerQueueItem].
extension ListenerQueueItemPatterns on ListenerQueueItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerQueueItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerQueueItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerQueueItem value)  $default,){
final _that = this;
switch (_that) {
case _ListenerQueueItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerQueueItem value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerQueueItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl,  String? country, @JsonKey(name: 'profile_status')  String profileStatus, @JsonKey(name: 'submitted_at')  DateTime submittedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerQueueItem() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.country,_that.profileStatus,_that.submittedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl,  String? country, @JsonKey(name: 'profile_status')  String profileStatus, @JsonKey(name: 'submitted_at')  DateTime submittedAt)  $default,) {final _that = this;
switch (_that) {
case _ListenerQueueItem():
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.country,_that.profileStatus,_that.submittedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl,  String? country, @JsonKey(name: 'profile_status')  String profileStatus, @JsonKey(name: 'submitted_at')  DateTime submittedAt)?  $default,) {final _that = this;
switch (_that) {
case _ListenerQueueItem() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.country,_that.profileStatus,_that.submittedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerQueueItem extends ListenerQueueItem {
  const _ListenerQueueItem({required this.id, required this.email, @JsonKey(name: 'full_name') required this.fullName, @JsonKey(name: 'avatar_url') this.avatarUrl, this.country, @JsonKey(name: 'profile_status') required this.profileStatus, @JsonKey(name: 'submitted_at') required this.submittedAt}): super._();
  factory _ListenerQueueItem.fromJson(Map<String, dynamic> json) => _$ListenerQueueItemFromJson(json);

@override final  String id;
@override final  String email;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override final  String? country;
@override@JsonKey(name: 'profile_status') final  String profileStatus;
@override@JsonKey(name: 'submitted_at') final  DateTime submittedAt;

/// Create a copy of ListenerQueueItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerQueueItemCopyWith<_ListenerQueueItem> get copyWith => __$ListenerQueueItemCopyWithImpl<_ListenerQueueItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerQueueItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerQueueItem&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.country, country) || other.country == country)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,email,fullName,avatarUrl,country,profileStatus,submittedAt);

@override
String toString() {
  return 'ListenerQueueItem(id: $id, email: $email, fullName: $fullName, avatarUrl: $avatarUrl, country: $country, profileStatus: $profileStatus, submittedAt: $submittedAt)';
}


}

/// @nodoc
abstract mixin class _$ListenerQueueItemCopyWith<$Res> implements $ListenerQueueItemCopyWith<$Res> {
  factory _$ListenerQueueItemCopyWith(_ListenerQueueItem value, $Res Function(_ListenerQueueItem) _then) = __$ListenerQueueItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'avatar_url') String? avatarUrl, String? country,@JsonKey(name: 'profile_status') String profileStatus,@JsonKey(name: 'submitted_at') DateTime submittedAt
});




}
/// @nodoc
class __$ListenerQueueItemCopyWithImpl<$Res>
    implements _$ListenerQueueItemCopyWith<$Res> {
  __$ListenerQueueItemCopyWithImpl(this._self, this._then);

  final _ListenerQueueItem _self;
  final $Res Function(_ListenerQueueItem) _then;

/// Create a copy of ListenerQueueItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? avatarUrl = freezed,Object? country = freezed,Object? profileStatus = null,Object? submittedAt = null,}) {
  return _then(_ListenerQueueItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$ListenerReviewDetail {

 String get id; String get email;@JsonKey(name: 'full_name') String get fullName;@JsonKey(name: 'avatar_url') String? get avatarUrl; String? get country;@JsonKey(name: 'profile_status') String get profileStatus;@JsonKey(name: 'submitted_at') DateTime get submittedAt;@JsonKey(name: 'phone_e164') String? get phoneE164;@JsonKey(name: 'date_of_birth') String? get dateOfBirth; String? get city; String? get gender;@JsonKey(name: 'about_me') String? get aboutMe; String? get bio;@JsonKey(name: 'voice_intro_url') String? get voiceIntroUrl;@JsonKey(name: 'voice_intro_seconds') int? get voiceIntroSeconds;@JsonKey(name: 'is_verified') bool get isVerified;@JsonKey(name: 'rate_per_minute') double get ratePerMinute; double get rating;@JsonKey(name: 'rating_count') int get ratingCount;@JsonKey(name: 'session_count') int get sessionCount;@JsonKey(name: 'rejection_reason') String? get rejectionReason;@JsonKey(name: 'steps_to_refill') List<String> get stepsToRefill;@JsonKey(name: 'reviewed_at') DateTime? get reviewedAt; List<String> get languages;@JsonKey(name: 'comfort_areas') List<String> get comfortAreas;@JsonKey(name: 'life_experiences', fromJson: _lifeExperiencesFromJson) List<Map<String, dynamic>> get lifeExperiences; List<String> get boundaries;
/// Create a copy of ListenerReviewDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerReviewDetailCopyWith<ListenerReviewDetail> get copyWith => _$ListenerReviewDetailCopyWithImpl<ListenerReviewDetail>(this as ListenerReviewDetail, _$identity);

  /// Serializes this ListenerReviewDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerReviewDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.country, country) || other.country == country)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.phoneE164, phoneE164) || other.phoneE164 == phoneE164)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.city, city) || other.city == city)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.aboutMe, aboutMe) || other.aboutMe == aboutMe)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.voiceIntroUrl, voiceIntroUrl) || other.voiceIntroUrl == voiceIntroUrl)&&(identical(other.voiceIntroSeconds, voiceIntroSeconds) || other.voiceIntroSeconds == voiceIntroSeconds)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.ratePerMinute, ratePerMinute) || other.ratePerMinute == ratePerMinute)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.sessionCount, sessionCount) || other.sessionCount == sessionCount)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&const DeepCollectionEquality().equals(other.stepsToRefill, stepsToRefill)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&const DeepCollectionEquality().equals(other.languages, languages)&&const DeepCollectionEquality().equals(other.comfortAreas, comfortAreas)&&const DeepCollectionEquality().equals(other.lifeExperiences, lifeExperiences)&&const DeepCollectionEquality().equals(other.boundaries, boundaries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,email,fullName,avatarUrl,country,profileStatus,submittedAt,phoneE164,dateOfBirth,city,gender,aboutMe,bio,voiceIntroUrl,voiceIntroSeconds,isVerified,ratePerMinute,rating,ratingCount,sessionCount,rejectionReason,const DeepCollectionEquality().hash(stepsToRefill),reviewedAt,const DeepCollectionEquality().hash(languages),const DeepCollectionEquality().hash(comfortAreas),const DeepCollectionEquality().hash(lifeExperiences),const DeepCollectionEquality().hash(boundaries)]);

@override
String toString() {
  return 'ListenerReviewDetail(id: $id, email: $email, fullName: $fullName, avatarUrl: $avatarUrl, country: $country, profileStatus: $profileStatus, submittedAt: $submittedAt, phoneE164: $phoneE164, dateOfBirth: $dateOfBirth, city: $city, gender: $gender, aboutMe: $aboutMe, bio: $bio, voiceIntroUrl: $voiceIntroUrl, voiceIntroSeconds: $voiceIntroSeconds, isVerified: $isVerified, ratePerMinute: $ratePerMinute, rating: $rating, ratingCount: $ratingCount, sessionCount: $sessionCount, rejectionReason: $rejectionReason, stepsToRefill: $stepsToRefill, reviewedAt: $reviewedAt, languages: $languages, comfortAreas: $comfortAreas, lifeExperiences: $lifeExperiences, boundaries: $boundaries)';
}


}

/// @nodoc
abstract mixin class $ListenerReviewDetailCopyWith<$Res>  {
  factory $ListenerReviewDetailCopyWith(ListenerReviewDetail value, $Res Function(ListenerReviewDetail) _then) = _$ListenerReviewDetailCopyWithImpl;
@useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'avatar_url') String? avatarUrl, String? country,@JsonKey(name: 'profile_status') String profileStatus,@JsonKey(name: 'submitted_at') DateTime submittedAt,@JsonKey(name: 'phone_e164') String? phoneE164,@JsonKey(name: 'date_of_birth') String? dateOfBirth, String? city, String? gender,@JsonKey(name: 'about_me') String? aboutMe, String? bio,@JsonKey(name: 'voice_intro_url') String? voiceIntroUrl,@JsonKey(name: 'voice_intro_seconds') int? voiceIntroSeconds,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'rate_per_minute') double ratePerMinute, double rating,@JsonKey(name: 'rating_count') int ratingCount,@JsonKey(name: 'session_count') int sessionCount,@JsonKey(name: 'rejection_reason') String? rejectionReason,@JsonKey(name: 'steps_to_refill') List<String> stepsToRefill,@JsonKey(name: 'reviewed_at') DateTime? reviewedAt, List<String> languages,@JsonKey(name: 'comfort_areas') List<String> comfortAreas,@JsonKey(name: 'life_experiences', fromJson: _lifeExperiencesFromJson) List<Map<String, dynamic>> lifeExperiences, List<String> boundaries
});




}
/// @nodoc
class _$ListenerReviewDetailCopyWithImpl<$Res>
    implements $ListenerReviewDetailCopyWith<$Res> {
  _$ListenerReviewDetailCopyWithImpl(this._self, this._then);

  final ListenerReviewDetail _self;
  final $Res Function(ListenerReviewDetail) _then;

/// Create a copy of ListenerReviewDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? avatarUrl = freezed,Object? country = freezed,Object? profileStatus = null,Object? submittedAt = null,Object? phoneE164 = freezed,Object? dateOfBirth = freezed,Object? city = freezed,Object? gender = freezed,Object? aboutMe = freezed,Object? bio = freezed,Object? voiceIntroUrl = freezed,Object? voiceIntroSeconds = freezed,Object? isVerified = null,Object? ratePerMinute = null,Object? rating = null,Object? ratingCount = null,Object? sessionCount = null,Object? rejectionReason = freezed,Object? stepsToRefill = null,Object? reviewedAt = freezed,Object? languages = null,Object? comfortAreas = null,Object? lifeExperiences = null,Object? boundaries = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,phoneE164: freezed == phoneE164 ? _self.phoneE164 : phoneE164 // ignore: cast_nullable_to_non_nullable
as String?,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,aboutMe: freezed == aboutMe ? _self.aboutMe : aboutMe // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,voiceIntroUrl: freezed == voiceIntroUrl ? _self.voiceIntroUrl : voiceIntroUrl // ignore: cast_nullable_to_non_nullable
as String?,voiceIntroSeconds: freezed == voiceIntroSeconds ? _self.voiceIntroSeconds : voiceIntroSeconds // ignore: cast_nullable_to_non_nullable
as int?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,ratePerMinute: null == ratePerMinute ? _self.ratePerMinute : ratePerMinute // ignore: cast_nullable_to_non_nullable
as double,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,stepsToRefill: null == stepsToRefill ? _self.stepsToRefill : stepsToRefill // ignore: cast_nullable_to_non_nullable
as List<String>,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,languages: null == languages ? _self.languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,comfortAreas: null == comfortAreas ? _self.comfortAreas : comfortAreas // ignore: cast_nullable_to_non_nullable
as List<String>,lifeExperiences: null == lifeExperiences ? _self.lifeExperiences : lifeExperiences // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,boundaries: null == boundaries ? _self.boundaries : boundaries // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenerReviewDetail].
extension ListenerReviewDetailPatterns on ListenerReviewDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerReviewDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerReviewDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerReviewDetail value)  $default,){
final _that = this;
switch (_that) {
case _ListenerReviewDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerReviewDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerReviewDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl,  String? country, @JsonKey(name: 'profile_status')  String profileStatus, @JsonKey(name: 'submitted_at')  DateTime submittedAt, @JsonKey(name: 'phone_e164')  String? phoneE164, @JsonKey(name: 'date_of_birth')  String? dateOfBirth,  String? city,  String? gender, @JsonKey(name: 'about_me')  String? aboutMe,  String? bio, @JsonKey(name: 'voice_intro_url')  String? voiceIntroUrl, @JsonKey(name: 'voice_intro_seconds')  int? voiceIntroSeconds, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'rate_per_minute')  double ratePerMinute,  double rating, @JsonKey(name: 'rating_count')  int ratingCount, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'rejection_reason')  String? rejectionReason, @JsonKey(name: 'steps_to_refill')  List<String> stepsToRefill, @JsonKey(name: 'reviewed_at')  DateTime? reviewedAt,  List<String> languages, @JsonKey(name: 'comfort_areas')  List<String> comfortAreas, @JsonKey(name: 'life_experiences', fromJson: _lifeExperiencesFromJson)  List<Map<String, dynamic>> lifeExperiences,  List<String> boundaries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerReviewDetail() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.country,_that.profileStatus,_that.submittedAt,_that.phoneE164,_that.dateOfBirth,_that.city,_that.gender,_that.aboutMe,_that.bio,_that.voiceIntroUrl,_that.voiceIntroSeconds,_that.isVerified,_that.ratePerMinute,_that.rating,_that.ratingCount,_that.sessionCount,_that.rejectionReason,_that.stepsToRefill,_that.reviewedAt,_that.languages,_that.comfortAreas,_that.lifeExperiences,_that.boundaries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl,  String? country, @JsonKey(name: 'profile_status')  String profileStatus, @JsonKey(name: 'submitted_at')  DateTime submittedAt, @JsonKey(name: 'phone_e164')  String? phoneE164, @JsonKey(name: 'date_of_birth')  String? dateOfBirth,  String? city,  String? gender, @JsonKey(name: 'about_me')  String? aboutMe,  String? bio, @JsonKey(name: 'voice_intro_url')  String? voiceIntroUrl, @JsonKey(name: 'voice_intro_seconds')  int? voiceIntroSeconds, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'rate_per_minute')  double ratePerMinute,  double rating, @JsonKey(name: 'rating_count')  int ratingCount, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'rejection_reason')  String? rejectionReason, @JsonKey(name: 'steps_to_refill')  List<String> stepsToRefill, @JsonKey(name: 'reviewed_at')  DateTime? reviewedAt,  List<String> languages, @JsonKey(name: 'comfort_areas')  List<String> comfortAreas, @JsonKey(name: 'life_experiences', fromJson: _lifeExperiencesFromJson)  List<Map<String, dynamic>> lifeExperiences,  List<String> boundaries)  $default,) {final _that = this;
switch (_that) {
case _ListenerReviewDetail():
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.country,_that.profileStatus,_that.submittedAt,_that.phoneE164,_that.dateOfBirth,_that.city,_that.gender,_that.aboutMe,_that.bio,_that.voiceIntroUrl,_that.voiceIntroSeconds,_that.isVerified,_that.ratePerMinute,_that.rating,_that.ratingCount,_that.sessionCount,_that.rejectionReason,_that.stepsToRefill,_that.reviewedAt,_that.languages,_that.comfortAreas,_that.lifeExperiences,_that.boundaries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String email, @JsonKey(name: 'full_name')  String fullName, @JsonKey(name: 'avatar_url')  String? avatarUrl,  String? country, @JsonKey(name: 'profile_status')  String profileStatus, @JsonKey(name: 'submitted_at')  DateTime submittedAt, @JsonKey(name: 'phone_e164')  String? phoneE164, @JsonKey(name: 'date_of_birth')  String? dateOfBirth,  String? city,  String? gender, @JsonKey(name: 'about_me')  String? aboutMe,  String? bio, @JsonKey(name: 'voice_intro_url')  String? voiceIntroUrl, @JsonKey(name: 'voice_intro_seconds')  int? voiceIntroSeconds, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'rate_per_minute')  double ratePerMinute,  double rating, @JsonKey(name: 'rating_count')  int ratingCount, @JsonKey(name: 'session_count')  int sessionCount, @JsonKey(name: 'rejection_reason')  String? rejectionReason, @JsonKey(name: 'steps_to_refill')  List<String> stepsToRefill, @JsonKey(name: 'reviewed_at')  DateTime? reviewedAt,  List<String> languages, @JsonKey(name: 'comfort_areas')  List<String> comfortAreas, @JsonKey(name: 'life_experiences', fromJson: _lifeExperiencesFromJson)  List<Map<String, dynamic>> lifeExperiences,  List<String> boundaries)?  $default,) {final _that = this;
switch (_that) {
case _ListenerReviewDetail() when $default != null:
return $default(_that.id,_that.email,_that.fullName,_that.avatarUrl,_that.country,_that.profileStatus,_that.submittedAt,_that.phoneE164,_that.dateOfBirth,_that.city,_that.gender,_that.aboutMe,_that.bio,_that.voiceIntroUrl,_that.voiceIntroSeconds,_that.isVerified,_that.ratePerMinute,_that.rating,_that.ratingCount,_that.sessionCount,_that.rejectionReason,_that.stepsToRefill,_that.reviewedAt,_that.languages,_that.comfortAreas,_that.lifeExperiences,_that.boundaries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerReviewDetail extends ListenerReviewDetail {
  const _ListenerReviewDetail({required this.id, required this.email, @JsonKey(name: 'full_name') required this.fullName, @JsonKey(name: 'avatar_url') this.avatarUrl, this.country, @JsonKey(name: 'profile_status') required this.profileStatus, @JsonKey(name: 'submitted_at') required this.submittedAt, @JsonKey(name: 'phone_e164') this.phoneE164, @JsonKey(name: 'date_of_birth') this.dateOfBirth, this.city, this.gender, @JsonKey(name: 'about_me') this.aboutMe, this.bio, @JsonKey(name: 'voice_intro_url') this.voiceIntroUrl, @JsonKey(name: 'voice_intro_seconds') this.voiceIntroSeconds, @JsonKey(name: 'is_verified') this.isVerified = false, @JsonKey(name: 'rate_per_minute') this.ratePerMinute = 0, this.rating = 0, @JsonKey(name: 'rating_count') this.ratingCount = 0, @JsonKey(name: 'session_count') this.sessionCount = 0, @JsonKey(name: 'rejection_reason') this.rejectionReason, @JsonKey(name: 'steps_to_refill') final  List<String> stepsToRefill = const <String>[], @JsonKey(name: 'reviewed_at') this.reviewedAt, final  List<String> languages = const <String>[], @JsonKey(name: 'comfort_areas') final  List<String> comfortAreas = const <String>[], @JsonKey(name: 'life_experiences', fromJson: _lifeExperiencesFromJson) final  List<Map<String, dynamic>> lifeExperiences = const <Map<String, dynamic>>[], final  List<String> boundaries = const <String>[]}): _stepsToRefill = stepsToRefill,_languages = languages,_comfortAreas = comfortAreas,_lifeExperiences = lifeExperiences,_boundaries = boundaries,super._();
  factory _ListenerReviewDetail.fromJson(Map<String, dynamic> json) => _$ListenerReviewDetailFromJson(json);

@override final  String id;
@override final  String email;
@override@JsonKey(name: 'full_name') final  String fullName;
@override@JsonKey(name: 'avatar_url') final  String? avatarUrl;
@override final  String? country;
@override@JsonKey(name: 'profile_status') final  String profileStatus;
@override@JsonKey(name: 'submitted_at') final  DateTime submittedAt;
@override@JsonKey(name: 'phone_e164') final  String? phoneE164;
@override@JsonKey(name: 'date_of_birth') final  String? dateOfBirth;
@override final  String? city;
@override final  String? gender;
@override@JsonKey(name: 'about_me') final  String? aboutMe;
@override final  String? bio;
@override@JsonKey(name: 'voice_intro_url') final  String? voiceIntroUrl;
@override@JsonKey(name: 'voice_intro_seconds') final  int? voiceIntroSeconds;
@override@JsonKey(name: 'is_verified') final  bool isVerified;
@override@JsonKey(name: 'rate_per_minute') final  double ratePerMinute;
@override@JsonKey() final  double rating;
@override@JsonKey(name: 'rating_count') final  int ratingCount;
@override@JsonKey(name: 'session_count') final  int sessionCount;
@override@JsonKey(name: 'rejection_reason') final  String? rejectionReason;
 final  List<String> _stepsToRefill;
@override@JsonKey(name: 'steps_to_refill') List<String> get stepsToRefill {
  if (_stepsToRefill is EqualUnmodifiableListView) return _stepsToRefill;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stepsToRefill);
}

@override@JsonKey(name: 'reviewed_at') final  DateTime? reviewedAt;
 final  List<String> _languages;
@override@JsonKey() List<String> get languages {
  if (_languages is EqualUnmodifiableListView) return _languages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_languages);
}

 final  List<String> _comfortAreas;
@override@JsonKey(name: 'comfort_areas') List<String> get comfortAreas {
  if (_comfortAreas is EqualUnmodifiableListView) return _comfortAreas;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comfortAreas);
}

 final  List<Map<String, dynamic>> _lifeExperiences;
@override@JsonKey(name: 'life_experiences', fromJson: _lifeExperiencesFromJson) List<Map<String, dynamic>> get lifeExperiences {
  if (_lifeExperiences is EqualUnmodifiableListView) return _lifeExperiences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lifeExperiences);
}

 final  List<String> _boundaries;
@override@JsonKey() List<String> get boundaries {
  if (_boundaries is EqualUnmodifiableListView) return _boundaries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_boundaries);
}


/// Create a copy of ListenerReviewDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerReviewDetailCopyWith<_ListenerReviewDetail> get copyWith => __$ListenerReviewDetailCopyWithImpl<_ListenerReviewDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerReviewDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerReviewDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.email, email) || other.email == email)&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.country, country) || other.country == country)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.submittedAt, submittedAt) || other.submittedAt == submittedAt)&&(identical(other.phoneE164, phoneE164) || other.phoneE164 == phoneE164)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.city, city) || other.city == city)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.aboutMe, aboutMe) || other.aboutMe == aboutMe)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.voiceIntroUrl, voiceIntroUrl) || other.voiceIntroUrl == voiceIntroUrl)&&(identical(other.voiceIntroSeconds, voiceIntroSeconds) || other.voiceIntroSeconds == voiceIntroSeconds)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.ratePerMinute, ratePerMinute) || other.ratePerMinute == ratePerMinute)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.ratingCount, ratingCount) || other.ratingCount == ratingCount)&&(identical(other.sessionCount, sessionCount) || other.sessionCount == sessionCount)&&(identical(other.rejectionReason, rejectionReason) || other.rejectionReason == rejectionReason)&&const DeepCollectionEquality().equals(other._stepsToRefill, _stepsToRefill)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&const DeepCollectionEquality().equals(other._languages, _languages)&&const DeepCollectionEquality().equals(other._comfortAreas, _comfortAreas)&&const DeepCollectionEquality().equals(other._lifeExperiences, _lifeExperiences)&&const DeepCollectionEquality().equals(other._boundaries, _boundaries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,email,fullName,avatarUrl,country,profileStatus,submittedAt,phoneE164,dateOfBirth,city,gender,aboutMe,bio,voiceIntroUrl,voiceIntroSeconds,isVerified,ratePerMinute,rating,ratingCount,sessionCount,rejectionReason,const DeepCollectionEquality().hash(_stepsToRefill),reviewedAt,const DeepCollectionEquality().hash(_languages),const DeepCollectionEquality().hash(_comfortAreas),const DeepCollectionEquality().hash(_lifeExperiences),const DeepCollectionEquality().hash(_boundaries)]);

@override
String toString() {
  return 'ListenerReviewDetail(id: $id, email: $email, fullName: $fullName, avatarUrl: $avatarUrl, country: $country, profileStatus: $profileStatus, submittedAt: $submittedAt, phoneE164: $phoneE164, dateOfBirth: $dateOfBirth, city: $city, gender: $gender, aboutMe: $aboutMe, bio: $bio, voiceIntroUrl: $voiceIntroUrl, voiceIntroSeconds: $voiceIntroSeconds, isVerified: $isVerified, ratePerMinute: $ratePerMinute, rating: $rating, ratingCount: $ratingCount, sessionCount: $sessionCount, rejectionReason: $rejectionReason, stepsToRefill: $stepsToRefill, reviewedAt: $reviewedAt, languages: $languages, comfortAreas: $comfortAreas, lifeExperiences: $lifeExperiences, boundaries: $boundaries)';
}


}

/// @nodoc
abstract mixin class _$ListenerReviewDetailCopyWith<$Res> implements $ListenerReviewDetailCopyWith<$Res> {
  factory _$ListenerReviewDetailCopyWith(_ListenerReviewDetail value, $Res Function(_ListenerReviewDetail) _then) = __$ListenerReviewDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String email,@JsonKey(name: 'full_name') String fullName,@JsonKey(name: 'avatar_url') String? avatarUrl, String? country,@JsonKey(name: 'profile_status') String profileStatus,@JsonKey(name: 'submitted_at') DateTime submittedAt,@JsonKey(name: 'phone_e164') String? phoneE164,@JsonKey(name: 'date_of_birth') String? dateOfBirth, String? city, String? gender,@JsonKey(name: 'about_me') String? aboutMe, String? bio,@JsonKey(name: 'voice_intro_url') String? voiceIntroUrl,@JsonKey(name: 'voice_intro_seconds') int? voiceIntroSeconds,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'rate_per_minute') double ratePerMinute, double rating,@JsonKey(name: 'rating_count') int ratingCount,@JsonKey(name: 'session_count') int sessionCount,@JsonKey(name: 'rejection_reason') String? rejectionReason,@JsonKey(name: 'steps_to_refill') List<String> stepsToRefill,@JsonKey(name: 'reviewed_at') DateTime? reviewedAt, List<String> languages,@JsonKey(name: 'comfort_areas') List<String> comfortAreas,@JsonKey(name: 'life_experiences', fromJson: _lifeExperiencesFromJson) List<Map<String, dynamic>> lifeExperiences, List<String> boundaries
});




}
/// @nodoc
class __$ListenerReviewDetailCopyWithImpl<$Res>
    implements _$ListenerReviewDetailCopyWith<$Res> {
  __$ListenerReviewDetailCopyWithImpl(this._self, this._then);

  final _ListenerReviewDetail _self;
  final $Res Function(_ListenerReviewDetail) _then;

/// Create a copy of ListenerReviewDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? email = null,Object? fullName = null,Object? avatarUrl = freezed,Object? country = freezed,Object? profileStatus = null,Object? submittedAt = null,Object? phoneE164 = freezed,Object? dateOfBirth = freezed,Object? city = freezed,Object? gender = freezed,Object? aboutMe = freezed,Object? bio = freezed,Object? voiceIntroUrl = freezed,Object? voiceIntroSeconds = freezed,Object? isVerified = null,Object? ratePerMinute = null,Object? rating = null,Object? ratingCount = null,Object? sessionCount = null,Object? rejectionReason = freezed,Object? stepsToRefill = null,Object? reviewedAt = freezed,Object? languages = null,Object? comfortAreas = null,Object? lifeExperiences = null,Object? boundaries = null,}) {
  return _then(_ListenerReviewDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,submittedAt: null == submittedAt ? _self.submittedAt : submittedAt // ignore: cast_nullable_to_non_nullable
as DateTime,phoneE164: freezed == phoneE164 ? _self.phoneE164 : phoneE164 // ignore: cast_nullable_to_non_nullable
as String?,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as String?,city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,gender: freezed == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as String?,aboutMe: freezed == aboutMe ? _self.aboutMe : aboutMe // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,voiceIntroUrl: freezed == voiceIntroUrl ? _self.voiceIntroUrl : voiceIntroUrl // ignore: cast_nullable_to_non_nullable
as String?,voiceIntroSeconds: freezed == voiceIntroSeconds ? _self.voiceIntroSeconds : voiceIntroSeconds // ignore: cast_nullable_to_non_nullable
as int?,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,ratePerMinute: null == ratePerMinute ? _self.ratePerMinute : ratePerMinute // ignore: cast_nullable_to_non_nullable
as double,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,ratingCount: null == ratingCount ? _self.ratingCount : ratingCount // ignore: cast_nullable_to_non_nullable
as int,sessionCount: null == sessionCount ? _self.sessionCount : sessionCount // ignore: cast_nullable_to_non_nullable
as int,rejectionReason: freezed == rejectionReason ? _self.rejectionReason : rejectionReason // ignore: cast_nullable_to_non_nullable
as String?,stepsToRefill: null == stepsToRefill ? _self._stepsToRefill : stepsToRefill // ignore: cast_nullable_to_non_nullable
as List<String>,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,languages: null == languages ? _self._languages : languages // ignore: cast_nullable_to_non_nullable
as List<String>,comfortAreas: null == comfortAreas ? _self._comfortAreas : comfortAreas // ignore: cast_nullable_to_non_nullable
as List<String>,lifeExperiences: null == lifeExperiences ? _self._lifeExperiences : lifeExperiences // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,boundaries: null == boundaries ? _self._boundaries : boundaries // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$IdentityVerification {

 String get id;@JsonKey(name: 'listener_id') String get listenerId;@JsonKey(name: 'identity_document_url') String? get identityDocumentUrl;@JsonKey(name: 'document_front_url') String? get documentFrontUrl;@JsonKey(name: 'document_back_url') String? get documentBackUrl;@JsonKey(name: 'selfie_url') String get selfieUrl; String get status;@JsonKey(name: 'reviewer_note') String? get reviewerNote;@JsonKey(name: 'reviewed_by_admin_id') String? get reviewedByAdminId;@JsonKey(name: 'reviewed_at') DateTime? get reviewedAt;@JsonKey(name: 'created_at') DateTime get createdAt;
/// Create a copy of IdentityVerification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdentityVerificationCopyWith<IdentityVerification> get copyWith => _$IdentityVerificationCopyWithImpl<IdentityVerification>(this as IdentityVerification, _$identity);

  /// Serializes this IdentityVerification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IdentityVerification&&(identical(other.id, id) || other.id == id)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.identityDocumentUrl, identityDocumentUrl) || other.identityDocumentUrl == identityDocumentUrl)&&(identical(other.documentFrontUrl, documentFrontUrl) || other.documentFrontUrl == documentFrontUrl)&&(identical(other.documentBackUrl, documentBackUrl) || other.documentBackUrl == documentBackUrl)&&(identical(other.selfieUrl, selfieUrl) || other.selfieUrl == selfieUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.reviewerNote, reviewerNote) || other.reviewerNote == reviewerNote)&&(identical(other.reviewedByAdminId, reviewedByAdminId) || other.reviewedByAdminId == reviewedByAdminId)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listenerId,identityDocumentUrl,documentFrontUrl,documentBackUrl,selfieUrl,status,reviewerNote,reviewedByAdminId,reviewedAt,createdAt);

@override
String toString() {
  return 'IdentityVerification(id: $id, listenerId: $listenerId, identityDocumentUrl: $identityDocumentUrl, documentFrontUrl: $documentFrontUrl, documentBackUrl: $documentBackUrl, selfieUrl: $selfieUrl, status: $status, reviewerNote: $reviewerNote, reviewedByAdminId: $reviewedByAdminId, reviewedAt: $reviewedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $IdentityVerificationCopyWith<$Res>  {
  factory $IdentityVerificationCopyWith(IdentityVerification value, $Res Function(IdentityVerification) _then) = _$IdentityVerificationCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'listener_id') String listenerId,@JsonKey(name: 'identity_document_url') String? identityDocumentUrl,@JsonKey(name: 'document_front_url') String? documentFrontUrl,@JsonKey(name: 'document_back_url') String? documentBackUrl,@JsonKey(name: 'selfie_url') String selfieUrl, String status,@JsonKey(name: 'reviewer_note') String? reviewerNote,@JsonKey(name: 'reviewed_by_admin_id') String? reviewedByAdminId,@JsonKey(name: 'reviewed_at') DateTime? reviewedAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class _$IdentityVerificationCopyWithImpl<$Res>
    implements $IdentityVerificationCopyWith<$Res> {
  _$IdentityVerificationCopyWithImpl(this._self, this._then);

  final IdentityVerification _self;
  final $Res Function(IdentityVerification) _then;

/// Create a copy of IdentityVerification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? listenerId = null,Object? identityDocumentUrl = freezed,Object? documentFrontUrl = freezed,Object? documentBackUrl = freezed,Object? selfieUrl = null,Object? status = null,Object? reviewerNote = freezed,Object? reviewedByAdminId = freezed,Object? reviewedAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,identityDocumentUrl: freezed == identityDocumentUrl ? _self.identityDocumentUrl : identityDocumentUrl // ignore: cast_nullable_to_non_nullable
as String?,documentFrontUrl: freezed == documentFrontUrl ? _self.documentFrontUrl : documentFrontUrl // ignore: cast_nullable_to_non_nullable
as String?,documentBackUrl: freezed == documentBackUrl ? _self.documentBackUrl : documentBackUrl // ignore: cast_nullable_to_non_nullable
as String?,selfieUrl: null == selfieUrl ? _self.selfieUrl : selfieUrl // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,reviewerNote: freezed == reviewerNote ? _self.reviewerNote : reviewerNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedByAdminId: freezed == reviewedByAdminId ? _self.reviewedByAdminId : reviewedByAdminId // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [IdentityVerification].
extension IdentityVerificationPatterns on IdentityVerification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IdentityVerification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IdentityVerification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IdentityVerification value)  $default,){
final _that = this;
switch (_that) {
case _IdentityVerification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IdentityVerification value)?  $default,){
final _that = this;
switch (_that) {
case _IdentityVerification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'listener_id')  String listenerId, @JsonKey(name: 'identity_document_url')  String? identityDocumentUrl, @JsonKey(name: 'document_front_url')  String? documentFrontUrl, @JsonKey(name: 'document_back_url')  String? documentBackUrl, @JsonKey(name: 'selfie_url')  String selfieUrl,  String status, @JsonKey(name: 'reviewer_note')  String? reviewerNote, @JsonKey(name: 'reviewed_by_admin_id')  String? reviewedByAdminId, @JsonKey(name: 'reviewed_at')  DateTime? reviewedAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IdentityVerification() when $default != null:
return $default(_that.id,_that.listenerId,_that.identityDocumentUrl,_that.documentFrontUrl,_that.documentBackUrl,_that.selfieUrl,_that.status,_that.reviewerNote,_that.reviewedByAdminId,_that.reviewedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'listener_id')  String listenerId, @JsonKey(name: 'identity_document_url')  String? identityDocumentUrl, @JsonKey(name: 'document_front_url')  String? documentFrontUrl, @JsonKey(name: 'document_back_url')  String? documentBackUrl, @JsonKey(name: 'selfie_url')  String selfieUrl,  String status, @JsonKey(name: 'reviewer_note')  String? reviewerNote, @JsonKey(name: 'reviewed_by_admin_id')  String? reviewedByAdminId, @JsonKey(name: 'reviewed_at')  DateTime? reviewedAt, @JsonKey(name: 'created_at')  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _IdentityVerification():
return $default(_that.id,_that.listenerId,_that.identityDocumentUrl,_that.documentFrontUrl,_that.documentBackUrl,_that.selfieUrl,_that.status,_that.reviewerNote,_that.reviewedByAdminId,_that.reviewedAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'listener_id')  String listenerId, @JsonKey(name: 'identity_document_url')  String? identityDocumentUrl, @JsonKey(name: 'document_front_url')  String? documentFrontUrl, @JsonKey(name: 'document_back_url')  String? documentBackUrl, @JsonKey(name: 'selfie_url')  String selfieUrl,  String status, @JsonKey(name: 'reviewer_note')  String? reviewerNote, @JsonKey(name: 'reviewed_by_admin_id')  String? reviewedByAdminId, @JsonKey(name: 'reviewed_at')  DateTime? reviewedAt, @JsonKey(name: 'created_at')  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _IdentityVerification() when $default != null:
return $default(_that.id,_that.listenerId,_that.identityDocumentUrl,_that.documentFrontUrl,_that.documentBackUrl,_that.selfieUrl,_that.status,_that.reviewerNote,_that.reviewedByAdminId,_that.reviewedAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IdentityVerification extends IdentityVerification {
  const _IdentityVerification({required this.id, @JsonKey(name: 'listener_id') required this.listenerId, @JsonKey(name: 'identity_document_url') this.identityDocumentUrl, @JsonKey(name: 'document_front_url') this.documentFrontUrl, @JsonKey(name: 'document_back_url') this.documentBackUrl, @JsonKey(name: 'selfie_url') required this.selfieUrl, required this.status, @JsonKey(name: 'reviewer_note') this.reviewerNote, @JsonKey(name: 'reviewed_by_admin_id') this.reviewedByAdminId, @JsonKey(name: 'reviewed_at') this.reviewedAt, @JsonKey(name: 'created_at') required this.createdAt}): super._();
  factory _IdentityVerification.fromJson(Map<String, dynamic> json) => _$IdentityVerificationFromJson(json);

@override final  String id;
@override@JsonKey(name: 'listener_id') final  String listenerId;
@override@JsonKey(name: 'identity_document_url') final  String? identityDocumentUrl;
@override@JsonKey(name: 'document_front_url') final  String? documentFrontUrl;
@override@JsonKey(name: 'document_back_url') final  String? documentBackUrl;
@override@JsonKey(name: 'selfie_url') final  String selfieUrl;
@override final  String status;
@override@JsonKey(name: 'reviewer_note') final  String? reviewerNote;
@override@JsonKey(name: 'reviewed_by_admin_id') final  String? reviewedByAdminId;
@override@JsonKey(name: 'reviewed_at') final  DateTime? reviewedAt;
@override@JsonKey(name: 'created_at') final  DateTime createdAt;

/// Create a copy of IdentityVerification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdentityVerificationCopyWith<_IdentityVerification> get copyWith => __$IdentityVerificationCopyWithImpl<_IdentityVerification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IdentityVerificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IdentityVerification&&(identical(other.id, id) || other.id == id)&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&(identical(other.identityDocumentUrl, identityDocumentUrl) || other.identityDocumentUrl == identityDocumentUrl)&&(identical(other.documentFrontUrl, documentFrontUrl) || other.documentFrontUrl == documentFrontUrl)&&(identical(other.documentBackUrl, documentBackUrl) || other.documentBackUrl == documentBackUrl)&&(identical(other.selfieUrl, selfieUrl) || other.selfieUrl == selfieUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.reviewerNote, reviewerNote) || other.reviewerNote == reviewerNote)&&(identical(other.reviewedByAdminId, reviewedByAdminId) || other.reviewedByAdminId == reviewedByAdminId)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,listenerId,identityDocumentUrl,documentFrontUrl,documentBackUrl,selfieUrl,status,reviewerNote,reviewedByAdminId,reviewedAt,createdAt);

@override
String toString() {
  return 'IdentityVerification(id: $id, listenerId: $listenerId, identityDocumentUrl: $identityDocumentUrl, documentFrontUrl: $documentFrontUrl, documentBackUrl: $documentBackUrl, selfieUrl: $selfieUrl, status: $status, reviewerNote: $reviewerNote, reviewedByAdminId: $reviewedByAdminId, reviewedAt: $reviewedAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$IdentityVerificationCopyWith<$Res> implements $IdentityVerificationCopyWith<$Res> {
  factory _$IdentityVerificationCopyWith(_IdentityVerification value, $Res Function(_IdentityVerification) _then) = __$IdentityVerificationCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'listener_id') String listenerId,@JsonKey(name: 'identity_document_url') String? identityDocumentUrl,@JsonKey(name: 'document_front_url') String? documentFrontUrl,@JsonKey(name: 'document_back_url') String? documentBackUrl,@JsonKey(name: 'selfie_url') String selfieUrl, String status,@JsonKey(name: 'reviewer_note') String? reviewerNote,@JsonKey(name: 'reviewed_by_admin_id') String? reviewedByAdminId,@JsonKey(name: 'reviewed_at') DateTime? reviewedAt,@JsonKey(name: 'created_at') DateTime createdAt
});




}
/// @nodoc
class __$IdentityVerificationCopyWithImpl<$Res>
    implements _$IdentityVerificationCopyWith<$Res> {
  __$IdentityVerificationCopyWithImpl(this._self, this._then);

  final _IdentityVerification _self;
  final $Res Function(_IdentityVerification) _then;

/// Create a copy of IdentityVerification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? listenerId = null,Object? identityDocumentUrl = freezed,Object? documentFrontUrl = freezed,Object? documentBackUrl = freezed,Object? selfieUrl = null,Object? status = null,Object? reviewerNote = freezed,Object? reviewedByAdminId = freezed,Object? reviewedAt = freezed,Object? createdAt = null,}) {
  return _then(_IdentityVerification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,identityDocumentUrl: freezed == identityDocumentUrl ? _self.identityDocumentUrl : identityDocumentUrl // ignore: cast_nullable_to_non_nullable
as String?,documentFrontUrl: freezed == documentFrontUrl ? _self.documentFrontUrl : documentFrontUrl // ignore: cast_nullable_to_non_nullable
as String?,documentBackUrl: freezed == documentBackUrl ? _self.documentBackUrl : documentBackUrl // ignore: cast_nullable_to_non_nullable
as String?,selfieUrl: null == selfieUrl ? _self.selfieUrl : selfieUrl // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,reviewerNote: freezed == reviewerNote ? _self.reviewerNote : reviewerNote // ignore: cast_nullable_to_non_nullable
as String?,reviewedByAdminId: freezed == reviewedByAdminId ? _self.reviewedByAdminId : reviewedByAdminId // ignore: cast_nullable_to_non_nullable
as String?,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$ListenerReviewActionResult {

 String get id;@JsonKey(name: 'profile_status') String get profileStatus;@JsonKey(name: 'is_verified') bool get isVerified;@JsonKey(name: 'reviewed_at') DateTime? get reviewedAt;
/// Create a copy of ListenerReviewActionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerReviewActionResultCopyWith<ListenerReviewActionResult> get copyWith => _$ListenerReviewActionResultCopyWithImpl<ListenerReviewActionResult>(this as ListenerReviewActionResult, _$identity);

  /// Serializes this ListenerReviewActionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerReviewActionResult&&(identical(other.id, id) || other.id == id)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,profileStatus,isVerified,reviewedAt);

@override
String toString() {
  return 'ListenerReviewActionResult(id: $id, profileStatus: $profileStatus, isVerified: $isVerified, reviewedAt: $reviewedAt)';
}


}

/// @nodoc
abstract mixin class $ListenerReviewActionResultCopyWith<$Res>  {
  factory $ListenerReviewActionResultCopyWith(ListenerReviewActionResult value, $Res Function(ListenerReviewActionResult) _then) = _$ListenerReviewActionResultCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'profile_status') String profileStatus,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'reviewed_at') DateTime? reviewedAt
});




}
/// @nodoc
class _$ListenerReviewActionResultCopyWithImpl<$Res>
    implements $ListenerReviewActionResultCopyWith<$Res> {
  _$ListenerReviewActionResultCopyWithImpl(this._self, this._then);

  final ListenerReviewActionResult _self;
  final $Res Function(ListenerReviewActionResult) _then;

/// Create a copy of ListenerReviewActionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? profileStatus = null,Object? isVerified = null,Object? reviewedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenerReviewActionResult].
extension ListenerReviewActionResultPatterns on ListenerReviewActionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerReviewActionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerReviewActionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerReviewActionResult value)  $default,){
final _that = this;
switch (_that) {
case _ListenerReviewActionResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerReviewActionResult value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerReviewActionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'profile_status')  String profileStatus, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'reviewed_at')  DateTime? reviewedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerReviewActionResult() when $default != null:
return $default(_that.id,_that.profileStatus,_that.isVerified,_that.reviewedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'profile_status')  String profileStatus, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'reviewed_at')  DateTime? reviewedAt)  $default,) {final _that = this;
switch (_that) {
case _ListenerReviewActionResult():
return $default(_that.id,_that.profileStatus,_that.isVerified,_that.reviewedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'profile_status')  String profileStatus, @JsonKey(name: 'is_verified')  bool isVerified, @JsonKey(name: 'reviewed_at')  DateTime? reviewedAt)?  $default,) {final _that = this;
switch (_that) {
case _ListenerReviewActionResult() when $default != null:
return $default(_that.id,_that.profileStatus,_that.isVerified,_that.reviewedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerReviewActionResult implements ListenerReviewActionResult {
  const _ListenerReviewActionResult({required this.id, @JsonKey(name: 'profile_status') required this.profileStatus, @JsonKey(name: 'is_verified') this.isVerified = false, @JsonKey(name: 'reviewed_at') this.reviewedAt});
  factory _ListenerReviewActionResult.fromJson(Map<String, dynamic> json) => _$ListenerReviewActionResultFromJson(json);

@override final  String id;
@override@JsonKey(name: 'profile_status') final  String profileStatus;
@override@JsonKey(name: 'is_verified') final  bool isVerified;
@override@JsonKey(name: 'reviewed_at') final  DateTime? reviewedAt;

/// Create a copy of ListenerReviewActionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerReviewActionResultCopyWith<_ListenerReviewActionResult> get copyWith => __$ListenerReviewActionResultCopyWithImpl<_ListenerReviewActionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerReviewActionResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerReviewActionResult&&(identical(other.id, id) || other.id == id)&&(identical(other.profileStatus, profileStatus) || other.profileStatus == profileStatus)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.reviewedAt, reviewedAt) || other.reviewedAt == reviewedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,profileStatus,isVerified,reviewedAt);

@override
String toString() {
  return 'ListenerReviewActionResult(id: $id, profileStatus: $profileStatus, isVerified: $isVerified, reviewedAt: $reviewedAt)';
}


}

/// @nodoc
abstract mixin class _$ListenerReviewActionResultCopyWith<$Res> implements $ListenerReviewActionResultCopyWith<$Res> {
  factory _$ListenerReviewActionResultCopyWith(_ListenerReviewActionResult value, $Res Function(_ListenerReviewActionResult) _then) = __$ListenerReviewActionResultCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'profile_status') String profileStatus,@JsonKey(name: 'is_verified') bool isVerified,@JsonKey(name: 'reviewed_at') DateTime? reviewedAt
});




}
/// @nodoc
class __$ListenerReviewActionResultCopyWithImpl<$Res>
    implements _$ListenerReviewActionResultCopyWith<$Res> {
  __$ListenerReviewActionResultCopyWithImpl(this._self, this._then);

  final _ListenerReviewActionResult _self;
  final $Res Function(_ListenerReviewActionResult) _then;

/// Create a copy of ListenerReviewActionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? profileStatus = null,Object? isVerified = null,Object? reviewedAt = freezed,}) {
  return _then(_ListenerReviewActionResult(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,profileStatus: null == profileStatus ? _self.profileStatus : profileStatus // ignore: cast_nullable_to_non_nullable
as String,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,reviewedAt: freezed == reviewedAt ? _self.reviewedAt : reviewedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
