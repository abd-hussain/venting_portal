import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/cms_banner.dart';
import 'package:venting_portal/domain/enums/banner_placement.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/cms_banners_repository.dart';

class RemoteCmsBannersRepository implements CmsBannersRepository {
  RemoteCmsBannersRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, List<CmsBanner>> list() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.cmsBanners);
      return ApiEnvelope.requireDataList(
        response,
      ).map(CmsBanner.fromJson).toList();
    }, _mapError);
  }

  @override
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
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.cmsBanners,
        data: {
          'title': title.trim(),
          'body': body.trim(),
          'cta_label': _nullableTrim(ctaLabel),
          'cta_url': _nullableTrim(ctaUrl),
          'placement': placement.apiValue,
          'audience': audience.trim(),
          'starts_at': startsAt.toUtc().toIso8601String(),
          'ends_at': endsAt?.toUtc().toIso8601String(),
          'is_active': isActive,
        },
      );
      return CmsBanner.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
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
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.patch<dynamic>(
        AdminApiEndpoints.cmsBannerById(bannerId),
        data: {
          'title': title.trim(),
          'body': body.trim(),
          'cta_label': _nullableTrim(ctaLabel),
          'cta_url': _nullableTrim(ctaUrl),
          'placement': placement.apiValue,
          'audience': audience.trim(),
          'starts_at': startsAt.toUtc().toIso8601String(),
          'ends_at': endsAt?.toUtc().toIso8601String(),
          'is_active': isActive,
        },
      );
      return CmsBanner.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, CmsBanner> deactivate(String bannerId) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.delete<dynamic>(
        AdminApiEndpoints.cmsBannerById(bannerId),
      );
      return CmsBanner.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  String? _nullableTrim(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) {
      return null;
    }
    return trimmed;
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
