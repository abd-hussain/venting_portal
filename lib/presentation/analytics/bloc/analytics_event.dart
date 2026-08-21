import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_event.freezed.dart';

@freezed
sealed class AnalyticsEvent with _$AnalyticsEvent {
  const factory AnalyticsEvent.started() = _Started;

  const factory AnalyticsEvent.refreshRequested() = _RefreshRequested;
}
