import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/dashboard_stats.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/stats_enums.dart';

part 'dashboard_state.freezed.dart';

@freezed
abstract class DashboardState with _$DashboardState {
  const factory DashboardState({
    @Default(ProcessStatus.idle) ProcessStatus status,
    required DateTime from,
    required DateTime to,
    @Default(StatsGranularity.day) StatsGranularity granularity,
    OverviewStats? overview,
    UsersStats? users,
    SessionsStats? sessions,
    RevenueStats? revenue,
    ListenerStats? listeners,
    WellnessStats? wellness,
    String? errorMessage,
  }) = _DashboardState;
}
