// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reports_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReportsState {

 int get tabIndex; ReportStatus? get statusFilter; ProcessStatus get status; ProcessStatus get actionStatus; List<SessionReport> get reports; int get reportsPage; int get reportsTotal; bool get reportsHasMore; String? get selectedReportId; SessionReport? get selectedReport; List<SessionRating> get ratings; List<SessionFeedback> get feedback; List<ModerationAction> get moderationHistory; String? get moderationUserId; String? get errorMessage; String? get actionErrorMessage; String? get successMessage;
/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportsStateCopyWith<ReportsState> get copyWith => _$ReportsStateCopyWithImpl<ReportsState>(this as ReportsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other.reports, reports)&&(identical(other.reportsPage, reportsPage) || other.reportsPage == reportsPage)&&(identical(other.reportsTotal, reportsTotal) || other.reportsTotal == reportsTotal)&&(identical(other.reportsHasMore, reportsHasMore) || other.reportsHasMore == reportsHasMore)&&(identical(other.selectedReportId, selectedReportId) || other.selectedReportId == selectedReportId)&&(identical(other.selectedReport, selectedReport) || other.selectedReport == selectedReport)&&const DeepCollectionEquality().equals(other.ratings, ratings)&&const DeepCollectionEquality().equals(other.feedback, feedback)&&const DeepCollectionEquality().equals(other.moderationHistory, moderationHistory)&&(identical(other.moderationUserId, moderationUserId) || other.moderationUserId == moderationUserId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,statusFilter,status,actionStatus,const DeepCollectionEquality().hash(reports),reportsPage,reportsTotal,reportsHasMore,selectedReportId,selectedReport,const DeepCollectionEquality().hash(ratings),const DeepCollectionEquality().hash(feedback),const DeepCollectionEquality().hash(moderationHistory),moderationUserId,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'ReportsState(tabIndex: $tabIndex, statusFilter: $statusFilter, status: $status, actionStatus: $actionStatus, reports: $reports, reportsPage: $reportsPage, reportsTotal: $reportsTotal, reportsHasMore: $reportsHasMore, selectedReportId: $selectedReportId, selectedReport: $selectedReport, ratings: $ratings, feedback: $feedback, moderationHistory: $moderationHistory, moderationUserId: $moderationUserId, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class $ReportsStateCopyWith<$Res>  {
  factory $ReportsStateCopyWith(ReportsState value, $Res Function(ReportsState) _then) = _$ReportsStateCopyWithImpl;
@useResult
$Res call({
 int tabIndex, ReportStatus? statusFilter, ProcessStatus status, ProcessStatus actionStatus, List<SessionReport> reports, int reportsPage, int reportsTotal, bool reportsHasMore, String? selectedReportId, SessionReport? selectedReport, List<SessionRating> ratings, List<SessionFeedback> feedback, List<ModerationAction> moderationHistory, String? moderationUserId, String? errorMessage, String? actionErrorMessage, String? successMessage
});


$SessionReportCopyWith<$Res>? get selectedReport;

}
/// @nodoc
class _$ReportsStateCopyWithImpl<$Res>
    implements $ReportsStateCopyWith<$Res> {
  _$ReportsStateCopyWithImpl(this._self, this._then);

  final ReportsState _self;
  final $Res Function(ReportsState) _then;

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tabIndex = null,Object? statusFilter = freezed,Object? status = null,Object? actionStatus = null,Object? reports = null,Object? reportsPage = null,Object? reportsTotal = null,Object? reportsHasMore = null,Object? selectedReportId = freezed,Object? selectedReport = freezed,Object? ratings = null,Object? feedback = null,Object? moderationHistory = null,Object? moderationUserId = freezed,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_self.copyWith(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as ReportStatus?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,reports: null == reports ? _self.reports : reports // ignore: cast_nullable_to_non_nullable
as List<SessionReport>,reportsPage: null == reportsPage ? _self.reportsPage : reportsPage // ignore: cast_nullable_to_non_nullable
as int,reportsTotal: null == reportsTotal ? _self.reportsTotal : reportsTotal // ignore: cast_nullable_to_non_nullable
as int,reportsHasMore: null == reportsHasMore ? _self.reportsHasMore : reportsHasMore // ignore: cast_nullable_to_non_nullable
as bool,selectedReportId: freezed == selectedReportId ? _self.selectedReportId : selectedReportId // ignore: cast_nullable_to_non_nullable
as String?,selectedReport: freezed == selectedReport ? _self.selectedReport : selectedReport // ignore: cast_nullable_to_non_nullable
as SessionReport?,ratings: null == ratings ? _self.ratings : ratings // ignore: cast_nullable_to_non_nullable
as List<SessionRating>,feedback: null == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as List<SessionFeedback>,moderationHistory: null == moderationHistory ? _self.moderationHistory : moderationHistory // ignore: cast_nullable_to_non_nullable
as List<ModerationAction>,moderationUserId: freezed == moderationUserId ? _self.moderationUserId : moderationUserId // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionReportCopyWith<$Res>? get selectedReport {
    if (_self.selectedReport == null) {
    return null;
  }

  return $SessionReportCopyWith<$Res>(_self.selectedReport!, (value) {
    return _then(_self.copyWith(selectedReport: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReportsState].
extension ReportsStatePatterns on ReportsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportsState value)  $default,){
final _that = this;
switch (_that) {
case _ReportsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportsState value)?  $default,){
final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int tabIndex,  ReportStatus? statusFilter,  ProcessStatus status,  ProcessStatus actionStatus,  List<SessionReport> reports,  int reportsPage,  int reportsTotal,  bool reportsHasMore,  String? selectedReportId,  SessionReport? selectedReport,  List<SessionRating> ratings,  List<SessionFeedback> feedback,  List<ModerationAction> moderationHistory,  String? moderationUserId,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
return $default(_that.tabIndex,_that.statusFilter,_that.status,_that.actionStatus,_that.reports,_that.reportsPage,_that.reportsTotal,_that.reportsHasMore,_that.selectedReportId,_that.selectedReport,_that.ratings,_that.feedback,_that.moderationHistory,_that.moderationUserId,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int tabIndex,  ReportStatus? statusFilter,  ProcessStatus status,  ProcessStatus actionStatus,  List<SessionReport> reports,  int reportsPage,  int reportsTotal,  bool reportsHasMore,  String? selectedReportId,  SessionReport? selectedReport,  List<SessionRating> ratings,  List<SessionFeedback> feedback,  List<ModerationAction> moderationHistory,  String? moderationUserId,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)  $default,) {final _that = this;
switch (_that) {
case _ReportsState():
return $default(_that.tabIndex,_that.statusFilter,_that.status,_that.actionStatus,_that.reports,_that.reportsPage,_that.reportsTotal,_that.reportsHasMore,_that.selectedReportId,_that.selectedReport,_that.ratings,_that.feedback,_that.moderationHistory,_that.moderationUserId,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int tabIndex,  ReportStatus? statusFilter,  ProcessStatus status,  ProcessStatus actionStatus,  List<SessionReport> reports,  int reportsPage,  int reportsTotal,  bool reportsHasMore,  String? selectedReportId,  SessionReport? selectedReport,  List<SessionRating> ratings,  List<SessionFeedback> feedback,  List<ModerationAction> moderationHistory,  String? moderationUserId,  String? errorMessage,  String? actionErrorMessage,  String? successMessage)?  $default,) {final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
return $default(_that.tabIndex,_that.statusFilter,_that.status,_that.actionStatus,_that.reports,_that.reportsPage,_that.reportsTotal,_that.reportsHasMore,_that.selectedReportId,_that.selectedReport,_that.ratings,_that.feedback,_that.moderationHistory,_that.moderationUserId,_that.errorMessage,_that.actionErrorMessage,_that.successMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ReportsState implements ReportsState {
  const _ReportsState({this.tabIndex = 0, this.statusFilter, this.status = ProcessStatus.idle, this.actionStatus = ProcessStatus.idle, final  List<SessionReport> reports = const <SessionReport>[], this.reportsPage = 1, this.reportsTotal = 0, this.reportsHasMore = false, this.selectedReportId, this.selectedReport, final  List<SessionRating> ratings = const <SessionRating>[], final  List<SessionFeedback> feedback = const <SessionFeedback>[], final  List<ModerationAction> moderationHistory = const <ModerationAction>[], this.moderationUserId, this.errorMessage, this.actionErrorMessage, this.successMessage}): _reports = reports,_ratings = ratings,_feedback = feedback,_moderationHistory = moderationHistory;
  

@override@JsonKey() final  int tabIndex;
@override final  ReportStatus? statusFilter;
@override@JsonKey() final  ProcessStatus status;
@override@JsonKey() final  ProcessStatus actionStatus;
 final  List<SessionReport> _reports;
@override@JsonKey() List<SessionReport> get reports {
  if (_reports is EqualUnmodifiableListView) return _reports;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reports);
}

@override@JsonKey() final  int reportsPage;
@override@JsonKey() final  int reportsTotal;
@override@JsonKey() final  bool reportsHasMore;
@override final  String? selectedReportId;
@override final  SessionReport? selectedReport;
 final  List<SessionRating> _ratings;
@override@JsonKey() List<SessionRating> get ratings {
  if (_ratings is EqualUnmodifiableListView) return _ratings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ratings);
}

 final  List<SessionFeedback> _feedback;
@override@JsonKey() List<SessionFeedback> get feedback {
  if (_feedback is EqualUnmodifiableListView) return _feedback;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_feedback);
}

 final  List<ModerationAction> _moderationHistory;
@override@JsonKey() List<ModerationAction> get moderationHistory {
  if (_moderationHistory is EqualUnmodifiableListView) return _moderationHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_moderationHistory);
}

@override final  String? moderationUserId;
@override final  String? errorMessage;
@override final  String? actionErrorMessage;
@override final  String? successMessage;

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportsStateCopyWith<_ReportsState> get copyWith => __$ReportsStateCopyWithImpl<_ReportsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportsState&&(identical(other.tabIndex, tabIndex) || other.tabIndex == tabIndex)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.status, status) || other.status == status)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&const DeepCollectionEquality().equals(other._reports, _reports)&&(identical(other.reportsPage, reportsPage) || other.reportsPage == reportsPage)&&(identical(other.reportsTotal, reportsTotal) || other.reportsTotal == reportsTotal)&&(identical(other.reportsHasMore, reportsHasMore) || other.reportsHasMore == reportsHasMore)&&(identical(other.selectedReportId, selectedReportId) || other.selectedReportId == selectedReportId)&&(identical(other.selectedReport, selectedReport) || other.selectedReport == selectedReport)&&const DeepCollectionEquality().equals(other._ratings, _ratings)&&const DeepCollectionEquality().equals(other._feedback, _feedback)&&const DeepCollectionEquality().equals(other._moderationHistory, _moderationHistory)&&(identical(other.moderationUserId, moderationUserId) || other.moderationUserId == moderationUserId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.actionErrorMessage, actionErrorMessage) || other.actionErrorMessage == actionErrorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage));
}


@override
int get hashCode => Object.hash(runtimeType,tabIndex,statusFilter,status,actionStatus,const DeepCollectionEquality().hash(_reports),reportsPage,reportsTotal,reportsHasMore,selectedReportId,selectedReport,const DeepCollectionEquality().hash(_ratings),const DeepCollectionEquality().hash(_feedback),const DeepCollectionEquality().hash(_moderationHistory),moderationUserId,errorMessage,actionErrorMessage,successMessage);

@override
String toString() {
  return 'ReportsState(tabIndex: $tabIndex, statusFilter: $statusFilter, status: $status, actionStatus: $actionStatus, reports: $reports, reportsPage: $reportsPage, reportsTotal: $reportsTotal, reportsHasMore: $reportsHasMore, selectedReportId: $selectedReportId, selectedReport: $selectedReport, ratings: $ratings, feedback: $feedback, moderationHistory: $moderationHistory, moderationUserId: $moderationUserId, errorMessage: $errorMessage, actionErrorMessage: $actionErrorMessage, successMessage: $successMessage)';
}


}

/// @nodoc
abstract mixin class _$ReportsStateCopyWith<$Res> implements $ReportsStateCopyWith<$Res> {
  factory _$ReportsStateCopyWith(_ReportsState value, $Res Function(_ReportsState) _then) = __$ReportsStateCopyWithImpl;
@override @useResult
$Res call({
 int tabIndex, ReportStatus? statusFilter, ProcessStatus status, ProcessStatus actionStatus, List<SessionReport> reports, int reportsPage, int reportsTotal, bool reportsHasMore, String? selectedReportId, SessionReport? selectedReport, List<SessionRating> ratings, List<SessionFeedback> feedback, List<ModerationAction> moderationHistory, String? moderationUserId, String? errorMessage, String? actionErrorMessage, String? successMessage
});


@override $SessionReportCopyWith<$Res>? get selectedReport;

}
/// @nodoc
class __$ReportsStateCopyWithImpl<$Res>
    implements _$ReportsStateCopyWith<$Res> {
  __$ReportsStateCopyWithImpl(this._self, this._then);

  final _ReportsState _self;
  final $Res Function(_ReportsState) _then;

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tabIndex = null,Object? statusFilter = freezed,Object? status = null,Object? actionStatus = null,Object? reports = null,Object? reportsPage = null,Object? reportsTotal = null,Object? reportsHasMore = null,Object? selectedReportId = freezed,Object? selectedReport = freezed,Object? ratings = null,Object? feedback = null,Object? moderationHistory = null,Object? moderationUserId = freezed,Object? errorMessage = freezed,Object? actionErrorMessage = freezed,Object? successMessage = freezed,}) {
  return _then(_ReportsState(
tabIndex: null == tabIndex ? _self.tabIndex : tabIndex // ignore: cast_nullable_to_non_nullable
as int,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as ReportStatus?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProcessStatus,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ProcessStatus,reports: null == reports ? _self._reports : reports // ignore: cast_nullable_to_non_nullable
as List<SessionReport>,reportsPage: null == reportsPage ? _self.reportsPage : reportsPage // ignore: cast_nullable_to_non_nullable
as int,reportsTotal: null == reportsTotal ? _self.reportsTotal : reportsTotal // ignore: cast_nullable_to_non_nullable
as int,reportsHasMore: null == reportsHasMore ? _self.reportsHasMore : reportsHasMore // ignore: cast_nullable_to_non_nullable
as bool,selectedReportId: freezed == selectedReportId ? _self.selectedReportId : selectedReportId // ignore: cast_nullable_to_non_nullable
as String?,selectedReport: freezed == selectedReport ? _self.selectedReport : selectedReport // ignore: cast_nullable_to_non_nullable
as SessionReport?,ratings: null == ratings ? _self._ratings : ratings // ignore: cast_nullable_to_non_nullable
as List<SessionRating>,feedback: null == feedback ? _self._feedback : feedback // ignore: cast_nullable_to_non_nullable
as List<SessionFeedback>,moderationHistory: null == moderationHistory ? _self._moderationHistory : moderationHistory // ignore: cast_nullable_to_non_nullable
as List<ModerationAction>,moderationUserId: freezed == moderationUserId ? _self.moderationUserId : moderationUserId // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,actionErrorMessage: freezed == actionErrorMessage ? _self.actionErrorMessage : actionErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionReportCopyWith<$Res>? get selectedReport {
    if (_self.selectedReport == null) {
    return null;
  }

  return $SessionReportCopyWith<$Res>(_self.selectedReport!, (value) {
    return _then(_self.copyWith(selectedReport: value));
  });
}
}

// dart format on
