import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/cms_banner.dart';
import 'package:venting_portal/domain/enums/banner_placement.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class CmsBannersRepository {
  TaskEither<PortalApiException, List<CmsBanner>> list();

  TaskEither<PortalApiException, CmsBanner> create({
    required String title,
    required String body,
    String? ctaLabel,
    String? ctaUrl,
    required BannerPlacement placement,
    required String audience,
    required DateTime startsAt,
    DateTime? endsAt,
    required bool isActive,
  });

  TaskEither<PortalApiException, CmsBanner> update({
    required String bannerId,
    required String title,
    required String body,
    String? ctaLabel,
    String? ctaUrl,
    required BannerPlacement placement,
    required String audience,
    required DateTime startsAt,
    DateTime? endsAt,
    required bool isActive,
  });

  TaskEither<PortalApiException, CmsBanner> deactivate(String bannerId);
}
