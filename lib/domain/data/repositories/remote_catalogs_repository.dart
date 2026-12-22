import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/catalog_item.dart';
import 'package:venting_portal/domain/enums/catalog_type.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/catalogs_repository.dart';

class RemoteCatalogsRepository implements CatalogsRepository {
  RemoteCatalogsRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, List<CatalogItem>> list(CatalogType type) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(_listPath(type));
      return ApiEnvelope.requireDataList(
        response,
      ).map(CatalogItem.fromJson).toList();
    }, _mapError);
  }

  @override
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
  }) {
    return TaskEither.tryCatch(() async {
      final fields = <String, dynamic>{
        'name_en': nameEn.trim(),
        'name_ar': nameAr.trim(),
        'is_active': isActive,
        'sort_order': sortOrder,
      };

      switch (type) {
        case CatalogType.languages:
          fields['name_native'] = _emptyToNull(nameNative);
          fields['flag_emoji'] = _emptyToNull(flagEmoji);
          if (imageBytes == null && _nonEmpty(flagUrl)) {
            fields['flag_url'] = flagUrl!.trim();
          }
        case CatalogType.comfortAreas:
          fields['topic_group'] = _emptyToNull(topicGroup);
          fields['icon_emoji'] = _emptyToNull(iconEmoji);
          fields['allows_custom_text'] = allowsCustomText ?? false;
          fields['audience'] = _emptyToNull(audience);
          if (imageBytes == null && _nonEmpty(iconUrl)) {
            fields['icon_url'] = iconUrl!.trim();
          }
        case CatalogType.boundaries:
          fields['icon_emoji'] = _emptyToNull(iconEmoji);
          fields['allows_custom_text'] = allowsCustomText ?? false;
          if (imageBytes == null && _nonEmpty(iconUrl)) {
            fields['icon_url'] = iconUrl!.trim();
          }
        case CatalogType.lifeExperiences:
          break;
      }

      final dynamic data;
      if (imageBytes != null && imageFileName != null) {
        data = FormData.fromMap({
          ...fields,
          'image': MultipartFile.fromBytes(imageBytes, filename: imageFileName),
        });
      } else {
        data = fields;
      }

      final response = await _dio.put<dynamic>(
        _itemPath(type, id.trim()),
        data: data,
      );
      return CatalogItem.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  String? _emptyToNull(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }
    return trimmed;
  }

  bool _nonEmpty(String? value) => value != null && value.trim().isNotEmpty;

  String _listPath(CatalogType type) => switch (type) {
    CatalogType.languages => AdminApiEndpoints.catalogLanguages,
    CatalogType.comfortAreas => AdminApiEndpoints.catalogComfortAreas,
    CatalogType.lifeExperiences => AdminApiEndpoints.catalogLifeExperiences,
    CatalogType.boundaries => AdminApiEndpoints.catalogBoundaries,
  };

  String _itemPath(CatalogType type, String id) => switch (type) {
    CatalogType.languages => AdminApiEndpoints.catalogLanguage(id),
    CatalogType.comfortAreas => AdminApiEndpoints.catalogComfortArea(id),
    CatalogType.lifeExperiences => AdminApiEndpoints.catalogLifeExperience(id),
    CatalogType.boundaries => AdminApiEndpoints.catalogBoundary(id),
  };

  PortalApiException _mapError(Object error, StackTrace _) {
    if (error is PortalApiException) {
      return error;
    }
    if (error is DioException) {
      return ApiEnvelope.fromDio(error);
    }
    return PortalApiException(message: error.toString());
  }
}
