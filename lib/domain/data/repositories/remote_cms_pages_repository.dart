import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/cms_page.dart';
import 'package:venting_portal/domain/enums/cms_page_status.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/cms_pages_repository.dart';

class RemoteCmsPagesRepository implements CmsPagesRepository {
  RemoteCmsPagesRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, List<CmsPage>> list() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.cmsPages);
      return ApiEnvelope.requireDataList(
        response,
      ).map(CmsPage.fromJson).toList();
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, CmsPage> create({
    required String slug,
    required String title,
    required String locale,
    required String bodyMarkdown,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.cmsPages,
        data: {
          'slug': slug.trim(),
          'title': title.trim(),
          'locale': locale.trim(),
          'body_markdown': bodyMarkdown,
        },
      );
      return CmsPage.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, CmsPage> update({
    required String pageId,
    String? slug,
    String? title,
    String? locale,
    String? bodyMarkdown,
    CmsPageStatus? status,
  }) {
    return TaskEither.tryCatch(() async {
      final body = <String, dynamic>{};
      if (slug != null) {
        body['slug'] = slug.trim();
      }
      if (title != null) {
        body['title'] = title.trim();
      }
      if (locale != null) {
        body['locale'] = locale.trim();
      }
      if (bodyMarkdown != null) {
        body['body_markdown'] = bodyMarkdown;
      }
      if (status != null) {
        body['status'] = status.apiValue;
      }
      if (body.isEmpty) {
        throw const PortalApiException(
          message: 'At least one field is required.',
          code: 'validation_error',
        );
      }

      final response = await _dio.patch<dynamic>(
        AdminApiEndpoints.cmsPageById(pageId),
        data: body,
      );
      return CmsPage.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, CmsPage> publish(String pageId) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.cmsPagePublish(pageId),
      );
      return CmsPage.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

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
