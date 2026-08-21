import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/stats_enums.dart';

part 'dashboard_event.freezed.dart';

@freezed
sealed class DashboardEvent with _$DashboardEvent {
  const factory DashboardEvent.started() = _Started;

  const factory DashboardEvent.refreshRequested() = _RefreshRequested;

  const factory DashboardEvent.granularityChanged(
    StatsGranularity granularity,
  ) = _GranularityChanged;

  const factory DashboardEvent.rangeChanged({
    required DateTime from,
    required DateTime to,
  }) = _RangeChanged;
}
