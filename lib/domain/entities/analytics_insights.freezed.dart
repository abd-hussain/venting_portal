// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_insights.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FunnelStage {

 String get key; int get count;@JsonKey(name: 'conversion_from_previous') double? get conversionFromPrevious;
/// Create a copy of FunnelStage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FunnelStageCopyWith<FunnelStage> get copyWith => _$FunnelStageCopyWithImpl<FunnelStage>(this as FunnelStage, _$identity);

  /// Serializes this FunnelStage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FunnelStage&&(identical(other.key, key) || other.key == key)&&(identical(other.count, count) || other.count == count)&&(identical(other.conversionFromPrevious, conversionFromPrevious) || other.conversionFromPrevious == conversionFromPrevious));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,count,conversionFromPrevious);

@override
String toString() {
  return 'FunnelStage(key: $key, count: $count, conversionFromPrevious: $conversionFromPrevious)';
}


}

/// @nodoc
abstract mixin class $FunnelStageCopyWith<$Res>  {
  factory $FunnelStageCopyWith(FunnelStage value, $Res Function(FunnelStage) _then) = _$FunnelStageCopyWithImpl;
@useResult
$Res call({
 String key, int count,@JsonKey(name: 'conversion_from_previous') double? conversionFromPrevious
});




}
/// @nodoc
class _$FunnelStageCopyWithImpl<$Res>
    implements $FunnelStageCopyWith<$Res> {
  _$FunnelStageCopyWithImpl(this._self, this._then);

  final FunnelStage _self;
  final $Res Function(FunnelStage) _then;

/// Create a copy of FunnelStage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? count = null,Object? conversionFromPrevious = freezed,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,conversionFromPrevious: freezed == conversionFromPrevious ? _self.conversionFromPrevious : conversionFromPrevious // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [FunnelStage].
extension FunnelStagePatterns on FunnelStage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FunnelStage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FunnelStage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FunnelStage value)  $default,){
final _that = this;
switch (_that) {
case _FunnelStage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FunnelStage value)?  $default,){
final _that = this;
switch (_that) {
case _FunnelStage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  int count, @JsonKey(name: 'conversion_from_previous')  double? conversionFromPrevious)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FunnelStage() when $default != null:
return $default(_that.key,_that.count,_that.conversionFromPrevious);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  int count, @JsonKey(name: 'conversion_from_previous')  double? conversionFromPrevious)  $default,) {final _that = this;
switch (_that) {
case _FunnelStage():
return $default(_that.key,_that.count,_that.conversionFromPrevious);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  int count, @JsonKey(name: 'conversion_from_previous')  double? conversionFromPrevious)?  $default,) {final _that = this;
switch (_that) {
case _FunnelStage() when $default != null:
return $default(_that.key,_that.count,_that.conversionFromPrevious);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FunnelStage implements FunnelStage {
  const _FunnelStage({required this.key, this.count = 0, @JsonKey(name: 'conversion_from_previous') this.conversionFromPrevious});
  factory _FunnelStage.fromJson(Map<String, dynamic> json) => _$FunnelStageFromJson(json);

@override final  String key;
@override@JsonKey() final  int count;
@override@JsonKey(name: 'conversion_from_previous') final  double? conversionFromPrevious;

/// Create a copy of FunnelStage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FunnelStageCopyWith<_FunnelStage> get copyWith => __$FunnelStageCopyWithImpl<_FunnelStage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FunnelStageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FunnelStage&&(identical(other.key, key) || other.key == key)&&(identical(other.count, count) || other.count == count)&&(identical(other.conversionFromPrevious, conversionFromPrevious) || other.conversionFromPrevious == conversionFromPrevious));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,count,conversionFromPrevious);

@override
String toString() {
  return 'FunnelStage(key: $key, count: $count, conversionFromPrevious: $conversionFromPrevious)';
}


}

/// @nodoc
abstract mixin class _$FunnelStageCopyWith<$Res> implements $FunnelStageCopyWith<$Res> {
  factory _$FunnelStageCopyWith(_FunnelStage value, $Res Function(_FunnelStage) _then) = __$FunnelStageCopyWithImpl;
@override @useResult
$Res call({
 String key, int count,@JsonKey(name: 'conversion_from_previous') double? conversionFromPrevious
});




}
/// @nodoc
class __$FunnelStageCopyWithImpl<$Res>
    implements _$FunnelStageCopyWith<$Res> {
  __$FunnelStageCopyWithImpl(this._self, this._then);

  final _FunnelStage _self;
  final $Res Function(_FunnelStage) _then;

/// Create a copy of FunnelStage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? count = null,Object? conversionFromPrevious = freezed,}) {
  return _then(_FunnelStage(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,conversionFromPrevious: freezed == conversionFromPrevious ? _self.conversionFromPrevious : conversionFromPrevious // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$AnalyticsFunnels {

 List<FunnelStage> get stages;
/// Create a copy of AnalyticsFunnels
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalyticsFunnelsCopyWith<AnalyticsFunnels> get copyWith => _$AnalyticsFunnelsCopyWithImpl<AnalyticsFunnels>(this as AnalyticsFunnels, _$identity);

  /// Serializes this AnalyticsFunnels to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsFunnels&&const DeepCollectionEquality().equals(other.stages, stages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(stages));

@override
String toString() {
  return 'AnalyticsFunnels(stages: $stages)';
}


}

/// @nodoc
abstract mixin class $AnalyticsFunnelsCopyWith<$Res>  {
  factory $AnalyticsFunnelsCopyWith(AnalyticsFunnels value, $Res Function(AnalyticsFunnels) _then) = _$AnalyticsFunnelsCopyWithImpl;
@useResult
$Res call({
 List<FunnelStage> stages
});




}
/// @nodoc
class _$AnalyticsFunnelsCopyWithImpl<$Res>
    implements $AnalyticsFunnelsCopyWith<$Res> {
  _$AnalyticsFunnelsCopyWithImpl(this._self, this._then);

  final AnalyticsFunnels _self;
  final $Res Function(AnalyticsFunnels) _then;

/// Create a copy of AnalyticsFunnels
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stages = null,}) {
  return _then(_self.copyWith(
stages: null == stages ? _self.stages : stages // ignore: cast_nullable_to_non_nullable
as List<FunnelStage>,
  ));
}

}


/// Adds pattern-matching-related methods to [AnalyticsFunnels].
extension AnalyticsFunnelsPatterns on AnalyticsFunnels {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalyticsFunnels value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalyticsFunnels() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalyticsFunnels value)  $default,){
final _that = this;
switch (_that) {
case _AnalyticsFunnels():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalyticsFunnels value)?  $default,){
final _that = this;
switch (_that) {
case _AnalyticsFunnels() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<FunnelStage> stages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalyticsFunnels() when $default != null:
return $default(_that.stages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<FunnelStage> stages)  $default,) {final _that = this;
switch (_that) {
case _AnalyticsFunnels():
return $default(_that.stages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<FunnelStage> stages)?  $default,) {final _that = this;
switch (_that) {
case _AnalyticsFunnels() when $default != null:
return $default(_that.stages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnalyticsFunnels implements AnalyticsFunnels {
  const _AnalyticsFunnels({final  List<FunnelStage> stages = const <FunnelStage>[]}): _stages = stages;
  factory _AnalyticsFunnels.fromJson(Map<String, dynamic> json) => _$AnalyticsFunnelsFromJson(json);

 final  List<FunnelStage> _stages;
@override@JsonKey() List<FunnelStage> get stages {
  if (_stages is EqualUnmodifiableListView) return _stages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stages);
}


/// Create a copy of AnalyticsFunnels
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalyticsFunnelsCopyWith<_AnalyticsFunnels> get copyWith => __$AnalyticsFunnelsCopyWithImpl<_AnalyticsFunnels>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnalyticsFunnelsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalyticsFunnels&&const DeepCollectionEquality().equals(other._stages, _stages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_stages));

@override
String toString() {
  return 'AnalyticsFunnels(stages: $stages)';
}


}

/// @nodoc
abstract mixin class _$AnalyticsFunnelsCopyWith<$Res> implements $AnalyticsFunnelsCopyWith<$Res> {
  factory _$AnalyticsFunnelsCopyWith(_AnalyticsFunnels value, $Res Function(_AnalyticsFunnels) _then) = __$AnalyticsFunnelsCopyWithImpl;
@override @useResult
$Res call({
 List<FunnelStage> stages
});




}
/// @nodoc
class __$AnalyticsFunnelsCopyWithImpl<$Res>
    implements _$AnalyticsFunnelsCopyWith<$Res> {
  __$AnalyticsFunnelsCopyWithImpl(this._self, this._then);

  final _AnalyticsFunnels _self;
  final $Res Function(_AnalyticsFunnels) _then;

/// Create a copy of AnalyticsFunnels
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stages = null,}) {
  return _then(_AnalyticsFunnels(
stages: null == stages ? _self._stages : stages // ignore: cast_nullable_to_non_nullable
as List<FunnelStage>,
  ));
}


}


/// @nodoc
mixin _$GaEmbedConfig {

@JsonKey(name: 'measurement_id') String get measurementId;/// Looker Studio / GA dashboard embed URL (optional; also via app config).
@JsonKey(name: 'looker_studio_url') String get lookerStudioUrl;
/// Create a copy of GaEmbedConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GaEmbedConfigCopyWith<GaEmbedConfig> get copyWith => _$GaEmbedConfigCopyWithImpl<GaEmbedConfig>(this as GaEmbedConfig, _$identity);

  /// Serializes this GaEmbedConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GaEmbedConfig&&(identical(other.measurementId, measurementId) || other.measurementId == measurementId)&&(identical(other.lookerStudioUrl, lookerStudioUrl) || other.lookerStudioUrl == lookerStudioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,measurementId,lookerStudioUrl);

@override
String toString() {
  return 'GaEmbedConfig(measurementId: $measurementId, lookerStudioUrl: $lookerStudioUrl)';
}


}

/// @nodoc
abstract mixin class $GaEmbedConfigCopyWith<$Res>  {
  factory $GaEmbedConfigCopyWith(GaEmbedConfig value, $Res Function(GaEmbedConfig) _then) = _$GaEmbedConfigCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'measurement_id') String measurementId,@JsonKey(name: 'looker_studio_url') String lookerStudioUrl
});




}
/// @nodoc
class _$GaEmbedConfigCopyWithImpl<$Res>
    implements $GaEmbedConfigCopyWith<$Res> {
  _$GaEmbedConfigCopyWithImpl(this._self, this._then);

  final GaEmbedConfig _self;
  final $Res Function(GaEmbedConfig) _then;

/// Create a copy of GaEmbedConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? measurementId = null,Object? lookerStudioUrl = null,}) {
  return _then(_self.copyWith(
measurementId: null == measurementId ? _self.measurementId : measurementId // ignore: cast_nullable_to_non_nullable
as String,lookerStudioUrl: null == lookerStudioUrl ? _self.lookerStudioUrl : lookerStudioUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GaEmbedConfig].
extension GaEmbedConfigPatterns on GaEmbedConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GaEmbedConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GaEmbedConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GaEmbedConfig value)  $default,){
final _that = this;
switch (_that) {
case _GaEmbedConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GaEmbedConfig value)?  $default,){
final _that = this;
switch (_that) {
case _GaEmbedConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'measurement_id')  String measurementId, @JsonKey(name: 'looker_studio_url')  String lookerStudioUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GaEmbedConfig() when $default != null:
return $default(_that.measurementId,_that.lookerStudioUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'measurement_id')  String measurementId, @JsonKey(name: 'looker_studio_url')  String lookerStudioUrl)  $default,) {final _that = this;
switch (_that) {
case _GaEmbedConfig():
return $default(_that.measurementId,_that.lookerStudioUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'measurement_id')  String measurementId, @JsonKey(name: 'looker_studio_url')  String lookerStudioUrl)?  $default,) {final _that = this;
switch (_that) {
case _GaEmbedConfig() when $default != null:
return $default(_that.measurementId,_that.lookerStudioUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GaEmbedConfig implements GaEmbedConfig {
  const _GaEmbedConfig({@JsonKey(name: 'measurement_id') this.measurementId = '', @JsonKey(name: 'looker_studio_url') this.lookerStudioUrl = ''});
  factory _GaEmbedConfig.fromJson(Map<String, dynamic> json) => _$GaEmbedConfigFromJson(json);

@override@JsonKey(name: 'measurement_id') final  String measurementId;
/// Looker Studio / GA dashboard embed URL (optional; also via app config).
@override@JsonKey(name: 'looker_studio_url') final  String lookerStudioUrl;

/// Create a copy of GaEmbedConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GaEmbedConfigCopyWith<_GaEmbedConfig> get copyWith => __$GaEmbedConfigCopyWithImpl<_GaEmbedConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GaEmbedConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GaEmbedConfig&&(identical(other.measurementId, measurementId) || other.measurementId == measurementId)&&(identical(other.lookerStudioUrl, lookerStudioUrl) || other.lookerStudioUrl == lookerStudioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,measurementId,lookerStudioUrl);

@override
String toString() {
  return 'GaEmbedConfig(measurementId: $measurementId, lookerStudioUrl: $lookerStudioUrl)';
}


}

/// @nodoc
abstract mixin class _$GaEmbedConfigCopyWith<$Res> implements $GaEmbedConfigCopyWith<$Res> {
  factory _$GaEmbedConfigCopyWith(_GaEmbedConfig value, $Res Function(_GaEmbedConfig) _then) = __$GaEmbedConfigCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'measurement_id') String measurementId,@JsonKey(name: 'looker_studio_url') String lookerStudioUrl
});




}
/// @nodoc
class __$GaEmbedConfigCopyWithImpl<$Res>
    implements _$GaEmbedConfigCopyWith<$Res> {
  __$GaEmbedConfigCopyWithImpl(this._self, this._then);

  final _GaEmbedConfig _self;
  final $Res Function(_GaEmbedConfig) _then;

/// Create a copy of GaEmbedConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? measurementId = null,Object? lookerStudioUrl = null,}) {
  return _then(_GaEmbedConfig(
measurementId: null == measurementId ? _self.measurementId : measurementId // ignore: cast_nullable_to_non_nullable
as String,lookerStudioUrl: null == lookerStudioUrl ? _self.lookerStudioUrl : lookerStudioUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$InviteStats {

@JsonKey(name: 'invite_codes') int get inviteCodes;@JsonKey(name: 'total_invites') int get totalInvites; int get pending; int get joined;@JsonKey(name: 'first_session') int get firstSession;@JsonKey(name: 'booked_call') int get bookedCall;@JsonKey(name: 'points_earned') int get pointsEarned;@JsonKey(name: 'converted_invites') int get convertedInvites;@JsonKey(name: 'conversion_rate') double get conversionRate;
/// Create a copy of InviteStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteStatsCopyWith<InviteStats> get copyWith => _$InviteStatsCopyWithImpl<InviteStats>(this as InviteStats, _$identity);

  /// Serializes this InviteStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteStats&&(identical(other.inviteCodes, inviteCodes) || other.inviteCodes == inviteCodes)&&(identical(other.totalInvites, totalInvites) || other.totalInvites == totalInvites)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.joined, joined) || other.joined == joined)&&(identical(other.firstSession, firstSession) || other.firstSession == firstSession)&&(identical(other.bookedCall, bookedCall) || other.bookedCall == bookedCall)&&(identical(other.pointsEarned, pointsEarned) || other.pointsEarned == pointsEarned)&&(identical(other.convertedInvites, convertedInvites) || other.convertedInvites == convertedInvites)&&(identical(other.conversionRate, conversionRate) || other.conversionRate == conversionRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,inviteCodes,totalInvites,pending,joined,firstSession,bookedCall,pointsEarned,convertedInvites,conversionRate);

@override
String toString() {
  return 'InviteStats(inviteCodes: $inviteCodes, totalInvites: $totalInvites, pending: $pending, joined: $joined, firstSession: $firstSession, bookedCall: $bookedCall, pointsEarned: $pointsEarned, convertedInvites: $convertedInvites, conversionRate: $conversionRate)';
}


}

/// @nodoc
abstract mixin class $InviteStatsCopyWith<$Res>  {
  factory $InviteStatsCopyWith(InviteStats value, $Res Function(InviteStats) _then) = _$InviteStatsCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'invite_codes') int inviteCodes,@JsonKey(name: 'total_invites') int totalInvites, int pending, int joined,@JsonKey(name: 'first_session') int firstSession,@JsonKey(name: 'booked_call') int bookedCall,@JsonKey(name: 'points_earned') int pointsEarned,@JsonKey(name: 'converted_invites') int convertedInvites,@JsonKey(name: 'conversion_rate') double conversionRate
});




}
/// @nodoc
class _$InviteStatsCopyWithImpl<$Res>
    implements $InviteStatsCopyWith<$Res> {
  _$InviteStatsCopyWithImpl(this._self, this._then);

  final InviteStats _self;
  final $Res Function(InviteStats) _then;

/// Create a copy of InviteStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? inviteCodes = null,Object? totalInvites = null,Object? pending = null,Object? joined = null,Object? firstSession = null,Object? bookedCall = null,Object? pointsEarned = null,Object? convertedInvites = null,Object? conversionRate = null,}) {
  return _then(_self.copyWith(
inviteCodes: null == inviteCodes ? _self.inviteCodes : inviteCodes // ignore: cast_nullable_to_non_nullable
as int,totalInvites: null == totalInvites ? _self.totalInvites : totalInvites // ignore: cast_nullable_to_non_nullable
as int,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as int,joined: null == joined ? _self.joined : joined // ignore: cast_nullable_to_non_nullable
as int,firstSession: null == firstSession ? _self.firstSession : firstSession // ignore: cast_nullable_to_non_nullable
as int,bookedCall: null == bookedCall ? _self.bookedCall : bookedCall // ignore: cast_nullable_to_non_nullable
as int,pointsEarned: null == pointsEarned ? _self.pointsEarned : pointsEarned // ignore: cast_nullable_to_non_nullable
as int,convertedInvites: null == convertedInvites ? _self.convertedInvites : convertedInvites // ignore: cast_nullable_to_non_nullable
as int,conversionRate: null == conversionRate ? _self.conversionRate : conversionRate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [InviteStats].
extension InviteStatsPatterns on InviteStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InviteStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InviteStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InviteStats value)  $default,){
final _that = this;
switch (_that) {
case _InviteStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InviteStats value)?  $default,){
final _that = this;
switch (_that) {
case _InviteStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'invite_codes')  int inviteCodes, @JsonKey(name: 'total_invites')  int totalInvites,  int pending,  int joined, @JsonKey(name: 'first_session')  int firstSession, @JsonKey(name: 'booked_call')  int bookedCall, @JsonKey(name: 'points_earned')  int pointsEarned, @JsonKey(name: 'converted_invites')  int convertedInvites, @JsonKey(name: 'conversion_rate')  double conversionRate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InviteStats() when $default != null:
return $default(_that.inviteCodes,_that.totalInvites,_that.pending,_that.joined,_that.firstSession,_that.bookedCall,_that.pointsEarned,_that.convertedInvites,_that.conversionRate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'invite_codes')  int inviteCodes, @JsonKey(name: 'total_invites')  int totalInvites,  int pending,  int joined, @JsonKey(name: 'first_session')  int firstSession, @JsonKey(name: 'booked_call')  int bookedCall, @JsonKey(name: 'points_earned')  int pointsEarned, @JsonKey(name: 'converted_invites')  int convertedInvites, @JsonKey(name: 'conversion_rate')  double conversionRate)  $default,) {final _that = this;
switch (_that) {
case _InviteStats():
return $default(_that.inviteCodes,_that.totalInvites,_that.pending,_that.joined,_that.firstSession,_that.bookedCall,_that.pointsEarned,_that.convertedInvites,_that.conversionRate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'invite_codes')  int inviteCodes, @JsonKey(name: 'total_invites')  int totalInvites,  int pending,  int joined, @JsonKey(name: 'first_session')  int firstSession, @JsonKey(name: 'booked_call')  int bookedCall, @JsonKey(name: 'points_earned')  int pointsEarned, @JsonKey(name: 'converted_invites')  int convertedInvites, @JsonKey(name: 'conversion_rate')  double conversionRate)?  $default,) {final _that = this;
switch (_that) {
case _InviteStats() when $default != null:
return $default(_that.inviteCodes,_that.totalInvites,_that.pending,_that.joined,_that.firstSession,_that.bookedCall,_that.pointsEarned,_that.convertedInvites,_that.conversionRate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InviteStats implements InviteStats {
  const _InviteStats({@JsonKey(name: 'invite_codes') this.inviteCodes = 0, @JsonKey(name: 'total_invites') this.totalInvites = 0, this.pending = 0, this.joined = 0, @JsonKey(name: 'first_session') this.firstSession = 0, @JsonKey(name: 'booked_call') this.bookedCall = 0, @JsonKey(name: 'points_earned') this.pointsEarned = 0, @JsonKey(name: 'converted_invites') this.convertedInvites = 0, @JsonKey(name: 'conversion_rate') this.conversionRate = 0});
  factory _InviteStats.fromJson(Map<String, dynamic> json) => _$InviteStatsFromJson(json);

@override@JsonKey(name: 'invite_codes') final  int inviteCodes;
@override@JsonKey(name: 'total_invites') final  int totalInvites;
@override@JsonKey() final  int pending;
@override@JsonKey() final  int joined;
@override@JsonKey(name: 'first_session') final  int firstSession;
@override@JsonKey(name: 'booked_call') final  int bookedCall;
@override@JsonKey(name: 'points_earned') final  int pointsEarned;
@override@JsonKey(name: 'converted_invites') final  int convertedInvites;
@override@JsonKey(name: 'conversion_rate') final  double conversionRate;

/// Create a copy of InviteStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InviteStatsCopyWith<_InviteStats> get copyWith => __$InviteStatsCopyWithImpl<_InviteStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InviteStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InviteStats&&(identical(other.inviteCodes, inviteCodes) || other.inviteCodes == inviteCodes)&&(identical(other.totalInvites, totalInvites) || other.totalInvites == totalInvites)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.joined, joined) || other.joined == joined)&&(identical(other.firstSession, firstSession) || other.firstSession == firstSession)&&(identical(other.bookedCall, bookedCall) || other.bookedCall == bookedCall)&&(identical(other.pointsEarned, pointsEarned) || other.pointsEarned == pointsEarned)&&(identical(other.convertedInvites, convertedInvites) || other.convertedInvites == convertedInvites)&&(identical(other.conversionRate, conversionRate) || other.conversionRate == conversionRate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,inviteCodes,totalInvites,pending,joined,firstSession,bookedCall,pointsEarned,convertedInvites,conversionRate);

@override
String toString() {
  return 'InviteStats(inviteCodes: $inviteCodes, totalInvites: $totalInvites, pending: $pending, joined: $joined, firstSession: $firstSession, bookedCall: $bookedCall, pointsEarned: $pointsEarned, convertedInvites: $convertedInvites, conversionRate: $conversionRate)';
}


}

/// @nodoc
abstract mixin class _$InviteStatsCopyWith<$Res> implements $InviteStatsCopyWith<$Res> {
  factory _$InviteStatsCopyWith(_InviteStats value, $Res Function(_InviteStats) _then) = __$InviteStatsCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'invite_codes') int inviteCodes,@JsonKey(name: 'total_invites') int totalInvites, int pending, int joined,@JsonKey(name: 'first_session') int firstSession,@JsonKey(name: 'booked_call') int bookedCall,@JsonKey(name: 'points_earned') int pointsEarned,@JsonKey(name: 'converted_invites') int convertedInvites,@JsonKey(name: 'conversion_rate') double conversionRate
});




}
/// @nodoc
class __$InviteStatsCopyWithImpl<$Res>
    implements _$InviteStatsCopyWith<$Res> {
  __$InviteStatsCopyWithImpl(this._self, this._then);

  final _InviteStats _self;
  final $Res Function(_InviteStats) _then;

/// Create a copy of InviteStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? inviteCodes = null,Object? totalInvites = null,Object? pending = null,Object? joined = null,Object? firstSession = null,Object? bookedCall = null,Object? pointsEarned = null,Object? convertedInvites = null,Object? conversionRate = null,}) {
  return _then(_InviteStats(
inviteCodes: null == inviteCodes ? _self.inviteCodes : inviteCodes // ignore: cast_nullable_to_non_nullable
as int,totalInvites: null == totalInvites ? _self.totalInvites : totalInvites // ignore: cast_nullable_to_non_nullable
as int,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as int,joined: null == joined ? _self.joined : joined // ignore: cast_nullable_to_non_nullable
as int,firstSession: null == firstSession ? _self.firstSession : firstSession // ignore: cast_nullable_to_non_nullable
as int,bookedCall: null == bookedCall ? _self.bookedCall : bookedCall // ignore: cast_nullable_to_non_nullable
as int,pointsEarned: null == pointsEarned ? _self.pointsEarned : pointsEarned // ignore: cast_nullable_to_non_nullable
as int,convertedInvites: null == convertedInvites ? _self.convertedInvites : convertedInvites // ignore: cast_nullable_to_non_nullable
as int,conversionRate: null == conversionRate ? _self.conversionRate : conversionRate // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
