import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/achievement.dart';
import 'package:venting_portal/domain/enums/process_status.dart';

part 'achievements_state.freezed.dart';

@freezed
abstract class AchievementsState with _$AchievementsState {
  const factory AchievementsState({
    @Default(ProcessStatus.idle) ProcessStatus status,
    @Default(ProcessStatus.idle) ProcessStatus actionStatus,
    @Default(<Achievement>[]) List<Achievement> achievements,
    String? errorMessage,
    String? actionErrorMessage,
    String? successMessage,
  }) = _AchievementsState;
}
