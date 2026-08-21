import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/analytics_insights.dart';
import 'package:venting_portal/domain/entities/dashboard_stats.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'analytics_state.freezed.dart';

@freezed
abstract class AnalyticsState with _$AnalyticsState {
  const factory AnalyticsState({
    @Default(ProcessStatus.idle) ProcessStatus status,
    OverviewStats? summary,
    AnalyticsFunnels? funnels,
    InviteStats? inviteStats,
    GaEmbedConfig? gaConfig,
    String? errorMessage,
  }) = _AnalyticsState;
}
