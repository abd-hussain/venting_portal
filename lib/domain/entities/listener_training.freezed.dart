// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'listener_training.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListenerTrainingItem {

 TrainingModule get module; String get status;@JsonKey(name: 'completed_at') DateTime? get completedAt;
/// Create a copy of ListenerTrainingItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerTrainingItemCopyWith<ListenerTrainingItem> get copyWith => _$ListenerTrainingItemCopyWithImpl<ListenerTrainingItem>(this as ListenerTrainingItem, _$identity);

  /// Serializes this ListenerTrainingItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerTrainingItem&&(identical(other.module, module) || other.module == module)&&(identical(other.status, status) || other.status == status)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,module,status,completedAt);

@override
String toString() {
  return 'ListenerTrainingItem(module: $module, status: $status, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class $ListenerTrainingItemCopyWith<$Res>  {
  factory $ListenerTrainingItemCopyWith(ListenerTrainingItem value, $Res Function(ListenerTrainingItem) _then) = _$ListenerTrainingItemCopyWithImpl;
@useResult
$Res call({
 TrainingModule module, String status,@JsonKey(name: 'completed_at') DateTime? completedAt
});


$TrainingModuleCopyWith<$Res> get module;

}
/// @nodoc
class _$ListenerTrainingItemCopyWithImpl<$Res>
    implements $ListenerTrainingItemCopyWith<$Res> {
  _$ListenerTrainingItemCopyWithImpl(this._self, this._then);

  final ListenerTrainingItem _self;
  final $Res Function(ListenerTrainingItem) _then;

/// Create a copy of ListenerTrainingItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? module = null,Object? status = null,Object? completedAt = freezed,}) {
  return _then(_self.copyWith(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as TrainingModule,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of ListenerTrainingItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrainingModuleCopyWith<$Res> get module {
  
  return $TrainingModuleCopyWith<$Res>(_self.module, (value) {
    return _then(_self.copyWith(module: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListenerTrainingItem].
extension ListenerTrainingItemPatterns on ListenerTrainingItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerTrainingItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerTrainingItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerTrainingItem value)  $default,){
final _that = this;
switch (_that) {
case _ListenerTrainingItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerTrainingItem value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerTrainingItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( TrainingModule module,  String status, @JsonKey(name: 'completed_at')  DateTime? completedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerTrainingItem() when $default != null:
return $default(_that.module,_that.status,_that.completedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( TrainingModule module,  String status, @JsonKey(name: 'completed_at')  DateTime? completedAt)  $default,) {final _that = this;
switch (_that) {
case _ListenerTrainingItem():
return $default(_that.module,_that.status,_that.completedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( TrainingModule module,  String status, @JsonKey(name: 'completed_at')  DateTime? completedAt)?  $default,) {final _that = this;
switch (_that) {
case _ListenerTrainingItem() when $default != null:
return $default(_that.module,_that.status,_that.completedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerTrainingItem extends ListenerTrainingItem {
  const _ListenerTrainingItem({required this.module, required this.status, @JsonKey(name: 'completed_at') this.completedAt}): super._();
  factory _ListenerTrainingItem.fromJson(Map<String, dynamic> json) => _$ListenerTrainingItemFromJson(json);

@override final  TrainingModule module;
@override final  String status;
@override@JsonKey(name: 'completed_at') final  DateTime? completedAt;

/// Create a copy of ListenerTrainingItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerTrainingItemCopyWith<_ListenerTrainingItem> get copyWith => __$ListenerTrainingItemCopyWithImpl<_ListenerTrainingItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerTrainingItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerTrainingItem&&(identical(other.module, module) || other.module == module)&&(identical(other.status, status) || other.status == status)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,module,status,completedAt);

@override
String toString() {
  return 'ListenerTrainingItem(module: $module, status: $status, completedAt: $completedAt)';
}


}

/// @nodoc
abstract mixin class _$ListenerTrainingItemCopyWith<$Res> implements $ListenerTrainingItemCopyWith<$Res> {
  factory _$ListenerTrainingItemCopyWith(_ListenerTrainingItem value, $Res Function(_ListenerTrainingItem) _then) = __$ListenerTrainingItemCopyWithImpl;
@override @useResult
$Res call({
 TrainingModule module, String status,@JsonKey(name: 'completed_at') DateTime? completedAt
});


@override $TrainingModuleCopyWith<$Res> get module;

}
/// @nodoc
class __$ListenerTrainingItemCopyWithImpl<$Res>
    implements _$ListenerTrainingItemCopyWith<$Res> {
  __$ListenerTrainingItemCopyWithImpl(this._self, this._then);

  final _ListenerTrainingItem _self;
  final $Res Function(_ListenerTrainingItem) _then;

/// Create a copy of ListenerTrainingItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? module = null,Object? status = null,Object? completedAt = freezed,}) {
  return _then(_ListenerTrainingItem(
module: null == module ? _self.module : module // ignore: cast_nullable_to_non_nullable
as TrainingModule,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of ListenerTrainingItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TrainingModuleCopyWith<$Res> get module {
  
  return $TrainingModuleCopyWith<$Res>(_self.module, (value) {
    return _then(_self.copyWith(module: value));
  });
}
}


/// @nodoc
mixin _$ListenerTraining {

@JsonKey(name: 'listener_id') String get listenerId; List<ListenerTrainingItem> get items;@JsonKey(name: 'completed_count') int get completedCount;@JsonKey(name: 'total_count') int get totalCount;@JsonKey(name: 'all_completed') bool get allCompleted;
/// Create a copy of ListenerTraining
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerTrainingCopyWith<ListenerTraining> get copyWith => _$ListenerTrainingCopyWithImpl<ListenerTraining>(this as ListenerTraining, _$identity);

  /// Serializes this ListenerTraining to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerTraining&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.allCompleted, allCompleted) || other.allCompleted == allCompleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,listenerId,const DeepCollectionEquality().hash(items),completedCount,totalCount,allCompleted);

@override
String toString() {
  return 'ListenerTraining(listenerId: $listenerId, items: $items, completedCount: $completedCount, totalCount: $totalCount, allCompleted: $allCompleted)';
}


}

/// @nodoc
abstract mixin class $ListenerTrainingCopyWith<$Res>  {
  factory $ListenerTrainingCopyWith(ListenerTraining value, $Res Function(ListenerTraining) _then) = _$ListenerTrainingCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'listener_id') String listenerId, List<ListenerTrainingItem> items,@JsonKey(name: 'completed_count') int completedCount,@JsonKey(name: 'total_count') int totalCount,@JsonKey(name: 'all_completed') bool allCompleted
});




}
/// @nodoc
class _$ListenerTrainingCopyWithImpl<$Res>
    implements $ListenerTrainingCopyWith<$Res> {
  _$ListenerTrainingCopyWithImpl(this._self, this._then);

  final ListenerTraining _self;
  final $Res Function(ListenerTraining) _then;

/// Create a copy of ListenerTraining
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? listenerId = null,Object? items = null,Object? completedCount = null,Object? totalCount = null,Object? allCompleted = null,}) {
  return _then(_self.copyWith(
listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ListenerTrainingItem>,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,allCompleted: null == allCompleted ? _self.allCompleted : allCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenerTraining].
extension ListenerTrainingPatterns on ListenerTraining {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerTraining value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerTraining() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerTraining value)  $default,){
final _that = this;
switch (_that) {
case _ListenerTraining():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerTraining value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerTraining() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'listener_id')  String listenerId,  List<ListenerTrainingItem> items, @JsonKey(name: 'completed_count')  int completedCount, @JsonKey(name: 'total_count')  int totalCount, @JsonKey(name: 'all_completed')  bool allCompleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerTraining() when $default != null:
return $default(_that.listenerId,_that.items,_that.completedCount,_that.totalCount,_that.allCompleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'listener_id')  String listenerId,  List<ListenerTrainingItem> items, @JsonKey(name: 'completed_count')  int completedCount, @JsonKey(name: 'total_count')  int totalCount, @JsonKey(name: 'all_completed')  bool allCompleted)  $default,) {final _that = this;
switch (_that) {
case _ListenerTraining():
return $default(_that.listenerId,_that.items,_that.completedCount,_that.totalCount,_that.allCompleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'listener_id')  String listenerId,  List<ListenerTrainingItem> items, @JsonKey(name: 'completed_count')  int completedCount, @JsonKey(name: 'total_count')  int totalCount, @JsonKey(name: 'all_completed')  bool allCompleted)?  $default,) {final _that = this;
switch (_that) {
case _ListenerTraining() when $default != null:
return $default(_that.listenerId,_that.items,_that.completedCount,_that.totalCount,_that.allCompleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerTraining implements ListenerTraining {
  const _ListenerTraining({@JsonKey(name: 'listener_id') required this.listenerId, final  List<ListenerTrainingItem> items = const <ListenerTrainingItem>[], @JsonKey(name: 'completed_count') this.completedCount = 0, @JsonKey(name: 'total_count') this.totalCount = 0, @JsonKey(name: 'all_completed') this.allCompleted = false}): _items = items;
  factory _ListenerTraining.fromJson(Map<String, dynamic> json) => _$ListenerTrainingFromJson(json);

@override@JsonKey(name: 'listener_id') final  String listenerId;
 final  List<ListenerTrainingItem> _items;
@override@JsonKey() List<ListenerTrainingItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(name: 'completed_count') final  int completedCount;
@override@JsonKey(name: 'total_count') final  int totalCount;
@override@JsonKey(name: 'all_completed') final  bool allCompleted;

/// Create a copy of ListenerTraining
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerTrainingCopyWith<_ListenerTraining> get copyWith => __$ListenerTrainingCopyWithImpl<_ListenerTraining>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerTrainingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerTraining&&(identical(other.listenerId, listenerId) || other.listenerId == listenerId)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.allCompleted, allCompleted) || other.allCompleted == allCompleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,listenerId,const DeepCollectionEquality().hash(_items),completedCount,totalCount,allCompleted);

@override
String toString() {
  return 'ListenerTraining(listenerId: $listenerId, items: $items, completedCount: $completedCount, totalCount: $totalCount, allCompleted: $allCompleted)';
}


}

/// @nodoc
abstract mixin class _$ListenerTrainingCopyWith<$Res> implements $ListenerTrainingCopyWith<$Res> {
  factory _$ListenerTrainingCopyWith(_ListenerTraining value, $Res Function(_ListenerTraining) _then) = __$ListenerTrainingCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'listener_id') String listenerId, List<ListenerTrainingItem> items,@JsonKey(name: 'completed_count') int completedCount,@JsonKey(name: 'total_count') int totalCount,@JsonKey(name: 'all_completed') bool allCompleted
});




}
/// @nodoc
class __$ListenerTrainingCopyWithImpl<$Res>
    implements _$ListenerTrainingCopyWith<$Res> {
  __$ListenerTrainingCopyWithImpl(this._self, this._then);

  final _ListenerTraining _self;
  final $Res Function(_ListenerTraining) _then;

/// Create a copy of ListenerTraining
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? listenerId = null,Object? items = null,Object? completedCount = null,Object? totalCount = null,Object? allCompleted = null,}) {
  return _then(_ListenerTraining(
listenerId: null == listenerId ? _self.listenerId : listenerId // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ListenerTrainingItem>,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,allCompleted: null == allCompleted ? _self.allCompleted : allCompleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
