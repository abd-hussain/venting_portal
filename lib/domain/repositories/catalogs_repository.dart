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
    int sortOrder = 0,
    String? topicGroup,
    String? nameNative,
    String? flagEmoji,
    String? flagUrl,
    String? iconEmoji,
    String? iconUrl,
    bool? allowsCustomText,
    String? audience,
    List<int>? imageBytes,
    String? imageFileName,
  });
}
