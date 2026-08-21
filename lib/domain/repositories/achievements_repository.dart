import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/achievement.dart';
import 'package:venting_portal/domain/entities/ventor_achievement.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class AchievementsRepository {
  TaskEither<PortalApiException, List<Achievement>> list();

  TaskEither<PortalApiException, List<Achievement>> upsert({
    required String id,
    required String titleKey,
    required String subtitleKey,
    required String descriptionKey,
    required int sortOrder,
    required bool isActive,
  });

  TaskEither<PortalApiException, VentorAchievement> grant({
    required String ventorId,
    required String achievementId,
  });
}
