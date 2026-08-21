import 'package:freezed_annotation/freezed_annotation.dart';

part 'ventor_achievement.freezed.dart';
part 'ventor_achievement.g.dart';

@freezed
abstract class VentorAchievement with _$VentorAchievement {
  const factory VentorAchievement({
    @JsonKey(name: 'ventor_id') required String ventorId,
    @JsonKey(name: 'achievement_id') required String achievementId,
    @JsonKey(name: 'unlocked_at') required DateTime unlockedAt,
  }) = _VentorAchievement;

  factory VentorAchievement.fromJson(Map<String, dynamic> json) =>
      _$VentorAchievementFromJson(json);
}
