import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/catalog_item.dart';
import 'package:venting_portal/domain/enums/catalog_type.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class CatalogsRepository {
  TaskEither<PortalApiException, List<CatalogItem>> list(CatalogType type);

  TaskEither<PortalApiException, CatalogItem> upsert({
    required CatalogType type,
    required String id,
    required String nameEn,
    required String nameAr,
    required bool isActive,
    String? topicGroup,
    List<int>? imageBytes,
    String? imageFileName,
  });
}
