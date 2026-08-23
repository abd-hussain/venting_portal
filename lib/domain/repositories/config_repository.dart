import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/app_feature_flag.dart';
import 'package:venting_portal/domain/entities/earnings_tier_config.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class ConfigRepository {
  TaskEither<PortalApiException, List<AppFeatureFlag>> listFeatureFlags();

  TaskEither<PortalApiException, AppFeatureFlag> upsertFeatureFlag({
    required String key,
    String? description,
    required bool enabled,
    required int rolloutPercent,
    required String audience,
  });

  TaskEither<PortalApiException, List<AppConfigEntry>> listConfig();

  TaskEither<PortalApiException, AppConfigEntry> upsertConfig({
    required String key,
    required Object? value,
  });

  TaskEither<PortalApiException, List<EarningsTierConfig>> listEarningsTiers();

  TaskEither<PortalApiException, List<EarningsTierConfig>> saveEarningsTiers(
    List<EarningsTierConfig> tiers,
  );
}
