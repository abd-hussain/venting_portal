// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reports_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReportsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent()';
}


}

/// @nodoc
class $ReportsEventCopyWith<$Res>  {
$ReportsEventCopyWith(ReportsEvent _, $Res Function(ReportsEvent) __);
}


/// Adds pattern-matching-related methods to [ReportsEvent].
extension ReportsEventPatterns on ReportsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _RefreshRequested value)?  refreshRequested,TResult Function( _TabChanged value)?  tabChanged,TResult Function( _StatusFilterChanged value)?  statusFilterChanged,TResult Function( _ReportSelected value)?  reportSelected,TResult Function( _LoadMoreReports value)?  loadMoreReports,TResult Function( _UpdateReportRequested value)?  updateReportRequested,TResult Function( _ModerateRequested value)?  moderateRequested,TResult Function( _LoadModerationHistory value)?  loadModerationHistory,TResult Function( _ClearMessages value)?  clearMessages,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that);case _ReportSelected() when reportSelected != null:
return reportSelected(_that);case _LoadMoreReports() when loadMoreReports != null:
return loadMoreReports(_that);case _UpdateReportRequested() when updateReportRequested != null:
return updateReportRequested(_that);case _ModerateRequested() when moderateRequested != null:
return moderateRequested(_that);case _LoadModerationHistory() when loadModerationHistory != null:
return loadModerationHistory(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _RefreshRequested value)  refreshRequested,required TResult Function( _TabChanged value)  tabChanged,required TResult Function( _StatusFilterChanged value)  statusFilterChanged,required TResult Function( _ReportSelected value)  reportSelected,required TResult Function( _LoadMoreReports value)  loadMoreReports,required TResult Function( _UpdateReportRequested value)  updateReportRequested,required TResult Function( _ModerateRequested value)  moderateRequested,required TResult Function( _LoadModerationHistory value)  loadModerationHistory,required TResult Function( _ClearMessages value)  clearMessages,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _RefreshRequested():
return refreshRequested(_that);case _TabChanged():
return tabChanged(_that);case _StatusFilterChanged():
return statusFilterChanged(_that);case _ReportSelected():
return reportSelected(_that);case _LoadMoreReports():
return loadMoreReports(_that);case _UpdateReportRequested():
return updateReportRequested(_that);case _ModerateRequested():
return moderateRequested(_that);case _LoadModerationHistory():
return loadModerationHistory(_that);case _ClearMessages():
return clearMessages(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _RefreshRequested value)?  refreshRequested,TResult? Function( _TabChanged value)?  tabChanged,TResult? Function( _StatusFilterChanged value)?  statusFilterChanged,TResult? Function( _ReportSelected value)?  reportSelected,TResult? Function( _LoadMoreReports value)?  loadMoreReports,TResult? Function( _UpdateReportRequested value)?  updateReportRequested,TResult? Function( _ModerateRequested value)?  moderateRequested,TResult? Function( _LoadModerationHistory value)?  loadModerationHistory,TResult? Function( _ClearMessages value)?  clearMessages,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _RefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case _TabChanged() when tabChanged != null:
return tabChanged(_that);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that);case _ReportSelected() when reportSelected != null:
return reportSelected(_that);case _LoadMoreReports() when loadMoreReports != null:
return loadMoreReports(_that);case _UpdateReportRequested() when updateReportRequested != null:
return updateReportRequested(_that);case _ModerateRequested() when moderateRequested != null:
return moderateRequested(_that);case _LoadModerationHistory() when loadModerationHistory != null:
return loadModerationHistory(_that);case _ClearMessages() when clearMessages != null:
return clearMessages(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  refreshRequested,TResult Function( int index)?  tabChanged,TResult Function( ReportStatus? status)?  statusFilterChanged,TResult Function( String? reportId)?  reportSelected,TResult Function()?  loadMoreReports,TResult Function( String reportId,  String? assignedAdminId,  bool clearAssignee,  ReportStatus? status,  String? resolutionNote)?  updateReportRequested,TResult Function( String userId,  ModerationActionType action,  String reason,  DateTime? endsAt,  String? relatedReportId)?  moderateRequested,TResult Function( String userId)?  loadModerationHistory,TResult Function()?  clearMessages,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that.status);case _ReportSelected() when reportSelected != null:
return reportSelected(_that.reportId);case _LoadMoreReports() when loadMoreReports != null:
return loadMoreReports();case _UpdateReportRequested() when updateReportRequested != null:
return updateReportRequested(_that.reportId,_that.assignedAdminId,_that.clearAssignee,_that.status,_that.resolutionNote);case _ModerateRequested() when moderateRequested != null:
return moderateRequested(_that.userId,_that.action,_that.reason,_that.endsAt,_that.relatedReportId);case _LoadModerationHistory() when loadModerationHistory != null:
return loadModerationHistory(_that.userId);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  refreshRequested,required TResult Function( int index)  tabChanged,required TResult Function( ReportStatus? status)  statusFilterChanged,required TResult Function( String? reportId)  reportSelected,required TResult Function()  loadMoreReports,required TResult Function( String reportId,  String? assignedAdminId,  bool clearAssignee,  ReportStatus? status,  String? resolutionNote)  updateReportRequested,required TResult Function( String userId,  ModerationActionType action,  String reason,  DateTime? endsAt,  String? relatedReportId)  moderateRequested,required TResult Function( String userId)  loadModerationHistory,required TResult Function()  clearMessages,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _RefreshRequested():
return refreshRequested();case _TabChanged():
return tabChanged(_that.index);case _StatusFilterChanged():
return statusFilterChanged(_that.status);case _ReportSelected():
return reportSelected(_that.reportId);case _LoadMoreReports():
return loadMoreReports();case _UpdateReportRequested():
return updateReportRequested(_that.reportId,_that.assignedAdminId,_that.clearAssignee,_that.status,_that.resolutionNote);case _ModerateRequested():
return moderateRequested(_that.userId,_that.action,_that.reason,_that.endsAt,_that.relatedReportId);case _LoadModerationHistory():
return loadModerationHistory(_that.userId);case _ClearMessages():
return clearMessages();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  refreshRequested,TResult? Function( int index)?  tabChanged,TResult? Function( ReportStatus? status)?  statusFilterChanged,TResult? Function( String? reportId)?  reportSelected,TResult? Function()?  loadMoreReports,TResult? Function( String reportId,  String? assignedAdminId,  bool clearAssignee,  ReportStatus? status,  String? resolutionNote)?  updateReportRequested,TResult? Function( String userId,  ModerationActionType action,  String reason,  DateTime? endsAt,  String? relatedReportId)?  moderateRequested,TResult? Function( String userId)?  loadModerationHistory,TResult? Function()?  clearMessages,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _RefreshRequested() when refreshRequested != null:
return refreshRequested();case _TabChanged() when tabChanged != null:
return tabChanged(_that.index);case _StatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that.status);case _ReportSelected() when reportSelected != null:
return reportSelected(_that.reportId);case _LoadMoreReports() when loadMoreReports != null:
return loadMoreReports();case _UpdateReportRequested() when updateReportRequested != null:
return updateReportRequested(_that.reportId,_that.assignedAdminId,_that.clearAssignee,_that.status,_that.resolutionNote);case _ModerateRequested() when moderateRequested != null:
return moderateRequested(_that.userId,_that.action,_that.reason,_that.endsAt,_that.relatedReportId);case _LoadModerationHistory() when loadModerationHistory != null:
return loadModerationHistory(_that.userId);case _ClearMessages() when clearMessages != null:
return clearMessages();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements ReportsEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent.started()';
}


}




/// @nodoc


class _RefreshRequested implements ReportsEvent {
  const _RefreshRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent.refreshRequested()';
}


}




/// @nodoc


class _TabChanged implements ReportsEvent {
  const _TabChanged(this.index);
  

 final  int index;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TabChangedCopyWith<_TabChanged> get copyWith => __$TabChangedCopyWithImpl<_TabChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TabChanged&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'ReportsEvent.tabChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class _$TabChangedCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory _$TabChangedCopyWith(_TabChanged value, $Res Function(_TabChanged) _then) = __$TabChangedCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class __$TabChangedCopyWithImpl<$Res>
    implements _$TabChangedCopyWith<$Res> {
  __$TabChangedCopyWithImpl(this._self, this._then);

  final _TabChanged _self;
  final $Res Function(_TabChanged) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(_TabChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _StatusFilterChanged implements ReportsEvent {
  const _StatusFilterChanged(this.status);
  

 final  ReportStatus? status;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusFilterChangedCopyWith<_StatusFilterChanged> get copyWith => __$StatusFilterChangedCopyWithImpl<_StatusFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusFilterChanged&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'ReportsEvent.statusFilterChanged(status: $status)';
}


}

/// @nodoc
abstract mixin class _$StatusFilterChangedCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory _$StatusFilterChangedCopyWith(_StatusFilterChanged value, $Res Function(_StatusFilterChanged) _then) = __$StatusFilterChangedCopyWithImpl;
@useResult
$Res call({
 ReportStatus? status
});




}
/// @nodoc
class __$StatusFilterChangedCopyWithImpl<$Res>
    implements _$StatusFilterChangedCopyWith<$Res> {
  __$StatusFilterChangedCopyWithImpl(this._self, this._then);

  final _StatusFilterChanged _self;
  final $Res Function(_StatusFilterChanged) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = freezed,}) {
  return _then(_StatusFilterChanged(
freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReportStatus?,
  ));
}


}

/// @nodoc


class _ReportSelected implements ReportsEvent {
  const _ReportSelected(this.reportId);
  

 final  String? reportId;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportSelectedCopyWith<_ReportSelected> get copyWith => __$ReportSelectedCopyWithImpl<_ReportSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportSelected&&(identical(other.reportId, reportId) || other.reportId == reportId));
}


@override
int get hashCode => Object.hash(runtimeType,reportId);

@override
String toString() {
  return 'ReportsEvent.reportSelected(reportId: $reportId)';
}


}

/// @nodoc
abstract mixin class _$ReportSelectedCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory _$ReportSelectedCopyWith(_ReportSelected value, $Res Function(_ReportSelected) _then) = __$ReportSelectedCopyWithImpl;
@useResult
$Res call({
 String? reportId
});




}
/// @nodoc
class __$ReportSelectedCopyWithImpl<$Res>
    implements _$ReportSelectedCopyWith<$Res> {
  __$ReportSelectedCopyWithImpl(this._self, this._then);

  final _ReportSelected _self;
  final $Res Function(_ReportSelected) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reportId = freezed,}) {
  return _then(_ReportSelected(
freezed == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _LoadMoreReports implements ReportsEvent {
  const _LoadMoreReports();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadMoreReports);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent.loadMoreReports()';
}


}




/// @nodoc


class _UpdateReportRequested implements ReportsEvent {
  const _UpdateReportRequested({required this.reportId, this.assignedAdminId, this.clearAssignee = false, this.status, this.resolutionNote});
  

 final  String reportId;
 final  String? assignedAdminId;
@JsonKey() final  bool clearAssignee;
 final  ReportStatus? status;
 final  String? resolutionNote;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateReportRequestedCopyWith<_UpdateReportRequested> get copyWith => __$UpdateReportRequestedCopyWithImpl<_UpdateReportRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateReportRequested&&(identical(other.reportId, reportId) || other.reportId == reportId)&&(identical(other.assignedAdminId, assignedAdminId) || other.assignedAdminId == assignedAdminId)&&(identical(other.clearAssignee, clearAssignee) || other.clearAssignee == clearAssignee)&&(identical(other.status, status) || other.status == status)&&(identical(other.resolutionNote, resolutionNote) || other.resolutionNote == resolutionNote));
}


@override
int get hashCode => Object.hash(runtimeType,reportId,assignedAdminId,clearAssignee,status,resolutionNote);

@override
String toString() {
  return 'ReportsEvent.updateReportRequested(reportId: $reportId, assignedAdminId: $assignedAdminId, clearAssignee: $clearAssignee, status: $status, resolutionNote: $resolutionNote)';
}


}

/// @nodoc
abstract mixin class _$UpdateReportRequestedCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory _$UpdateReportRequestedCopyWith(_UpdateReportRequested value, $Res Function(_UpdateReportRequested) _then) = __$UpdateReportRequestedCopyWithImpl;
@useResult
$Res call({
 String reportId, String? assignedAdminId, bool clearAssignee, ReportStatus? status, String? resolutionNote
});




}
/// @nodoc
class __$UpdateReportRequestedCopyWithImpl<$Res>
    implements _$UpdateReportRequestedCopyWith<$Res> {
  __$UpdateReportRequestedCopyWithImpl(this._self, this._then);

  final _UpdateReportRequested _self;
  final $Res Function(_UpdateReportRequested) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reportId = null,Object? assignedAdminId = freezed,Object? clearAssignee = null,Object? status = freezed,Object? resolutionNote = freezed,}) {
  return _then(_UpdateReportRequested(
reportId: null == reportId ? _self.reportId : reportId // ignore: cast_nullable_to_non_nullable
as String,assignedAdminId: freezed == assignedAdminId ? _self.assignedAdminId : assignedAdminId // ignore: cast_nullable_to_non_nullable
as String?,clearAssignee: null == clearAssignee ? _self.clearAssignee : clearAssignee // ignore: cast_nullable_to_non_nullable
as bool,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ReportStatus?,resolutionNote: freezed == resolutionNote ? _self.resolutionNote : resolutionNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _ModerateRequested implements ReportsEvent {
  const _ModerateRequested({required this.userId, required this.action, required this.reason, this.endsAt, this.relatedReportId});
  

 final  String userId;
 final  ModerationActionType action;
 final  String reason;
 final  DateTime? endsAt;
 final  String? relatedReportId;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModerateRequestedCopyWith<_ModerateRequested> get copyWith => __$ModerateRequestedCopyWithImpl<_ModerateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModerateRequested&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.action, action) || other.action == action)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.relatedReportId, relatedReportId) || other.relatedReportId == relatedReportId));
}


@override
int get hashCode => Object.hash(runtimeType,userId,action,reason,endsAt,relatedReportId);

@override
String toString() {
  return 'ReportsEvent.moderateRequested(userId: $userId, action: $action, reason: $reason, endsAt: $endsAt, relatedReportId: $relatedReportId)';
}


}

/// @nodoc
abstract mixin class _$ModerateRequestedCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory _$ModerateRequestedCopyWith(_ModerateRequested value, $Res Function(_ModerateRequested) _then) = __$ModerateRequestedCopyWithImpl;
@useResult
$Res call({
 String userId, ModerationActionType action, String reason, DateTime? endsAt, String? relatedReportId
});




}
/// @nodoc
class __$ModerateRequestedCopyWithImpl<$Res>
    implements _$ModerateRequestedCopyWith<$Res> {
  __$ModerateRequestedCopyWithImpl(this._self, this._then);

  final _ModerateRequested _self;
  final $Res Function(_ModerateRequested) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? action = null,Object? reason = null,Object? endsAt = freezed,Object? relatedReportId = freezed,}) {
  return _then(_ModerateRequested(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as ModerationActionType,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,endsAt: freezed == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,relatedReportId: freezed == relatedReportId ? _self.relatedReportId : relatedReportId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class _LoadModerationHistory implements ReportsEvent {
  const _LoadModerationHistory(this.userId);
  

 final  String userId;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoadModerationHistoryCopyWith<_LoadModerationHistory> get copyWith => __$LoadModerationHistoryCopyWithImpl<_LoadModerationHistory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoadModerationHistory&&(identical(other.userId, userId) || other.userId == userId));
}


@override
int get hashCode => Object.hash(runtimeType,userId);

@override
String toString() {
  return 'ReportsEvent.loadModerationHistory(userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$LoadModerationHistoryCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory _$LoadModerationHistoryCopyWith(_LoadModerationHistory value, $Res Function(_LoadModerationHistory) _then) = __$LoadModerationHistoryCopyWithImpl;
@useResult
$Res call({
 String userId
});




}
/// @nodoc
class __$LoadModerationHistoryCopyWithImpl<$Res>
    implements _$LoadModerationHistoryCopyWith<$Res> {
  __$LoadModerationHistoryCopyWithImpl(this._self, this._then);

  final _LoadModerationHistory _self;
  final $Res Function(_LoadModerationHistory) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? userId = null,}) {
  return _then(_LoadModerationHistory(
null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ClearMessages implements ReportsEvent {
  const _ClearMessages();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClearMessages);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReportsEvent.clearMessages()';
}


}




// dart format on
