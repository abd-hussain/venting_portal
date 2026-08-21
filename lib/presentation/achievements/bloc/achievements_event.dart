import 'package:freezed_annotation/freezed_annotation.dart';

part 'achievements_event.freezed.dart';

@freezed
sealed class AchievementsEvent with _$AchievementsEvent {
  const factory AchievementsEvent.started() = _Started;

  const factory AchievementsEvent.refreshRequested() = _RefreshRequested;

  const factory AchievementsEvent.upsertRequested({
    required String id,
    required String titleKey,
    required String subtitleKey,
    required String descriptionKey,
    required int sortOrder,
    required bool isActive,
  }) = _UpsertRequested;

  const factory AchievementsEvent.grantRequested({
    required String ventorId,
    required String achievementId,
  }) = _GrantRequested;

  const factory AchievementsEvent.clearMessages() = _ClearMessages;
}
