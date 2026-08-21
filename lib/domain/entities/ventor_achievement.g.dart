// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ventor_achievement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VentorAchievement _$VentorAchievementFromJson(Map<String, dynamic> json) =>
    _VentorAchievement(
      ventorId: json['ventor_id'] as String,
      achievementId: json['achievement_id'] as String,
      unlockedAt: DateTime.parse(json['unlocked_at'] as String),
    );

Map<String, dynamic> _$VentorAchievementToJson(_VentorAchievement instance) =>
    <String, dynamic>{
      'ventor_id': instance.ventorId,
      'achievement_id': instance.achievementId,
      'unlocked_at': instance.unlockedAt.toIso8601String(),
    };
