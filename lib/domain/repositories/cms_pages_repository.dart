import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/cms_page.dart';
import 'package:venting_portal/domain/enums/cms_page_status.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class CmsPagesRepository {
  TaskEither<PortalApiException, List<CmsPage>> list();

  TaskEither<PortalApiException, CmsPage> create({
    required String slug,
    required String title,
    required String locale,
    required String bodyMarkdown,
  });

  TaskEither<PortalApiException, CmsPage> update({
    required String pageId,
    String? slug,
    String? title,
    String? locale,
    String? bodyMarkdown,
    CmsPageStatus? status,
  });

  TaskEither<PortalApiException, CmsPage> publish(String pageId);
}
