import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/promo_code.dart';
import 'package:venting_portal/domain/entities/promo_redemption.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/promos_repository.dart';

class RemotePromosRepository implements PromosRepository {
  RemotePromosRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, PaginatedResult<PromoCode>> listCodes({
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.promoCodes,
        queryParameters: {'page': page, 'page_size': pageSize},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        PromoCode.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PromoCode> createCode({
    required String code,
    int? percentOff,
    double? fixedAmount,
    int? maxRedemptions,
    DateTime? validFrom,
    DateTime? validTo,
    bool isActive = true,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.promoCodes,
        data: {
          'code': code.trim().toUpperCase(),
          'percent_off': percentOff,
          'fixed_amount': fixedAmount,
          'max_redemptions': maxRedemptions,
          'valid_from': validFrom?.toUtc().toIso8601String(),
          'valid_to': validTo?.toUtc().toIso8601String(),
          'is_active': isActive,
        },
      );
      return PromoCode.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PromoCode> updateCode({
    required String promoId,
    String? code,
    int? percentOff,
    bool clearPercentOff = false,
    double? fixedAmount,
    bool clearFixedAmount = false,
    int? maxRedemptions,
    bool clearMaxRedemptions = false,
    DateTime? validFrom,
    bool clearValidFrom = false,
    DateTime? validTo,
    bool clearValidTo = false,
    bool? isActive,
  }) {
    return TaskEither.tryCatch(() async {
      final body = <String, dynamic>{};
      if (code != null) {
        body['code'] = code.trim().toUpperCase();
      }
      if (clearPercentOff) {
        body['percent_off'] = null;
      } else if (percentOff != null) {
        body['percent_off'] = percentOff;
      }
      if (clearFixedAmount) {
        body['fixed_amount'] = null;
      } else if (fixedAmount != null) {
        body['fixed_amount'] = fixedAmount;
      }
      if (clearMaxRedemptions) {
        body['max_redemptions'] = null;
      } else if (maxRedemptions != null) {
        body['max_redemptions'] = maxRedemptions;
      }
      if (clearValidFrom) {
        body['valid_from'] = null;
      } else if (validFrom != null) {
        body['valid_from'] = validFrom.toUtc().toIso8601String();
      }
      if (clearValidTo) {
        body['valid_to'] = null;
      } else if (validTo != null) {
        body['valid_to'] = validTo.toUtc().toIso8601String();
      }
      if (isActive != null) {
        body['is_active'] = isActive;
      }
      if (body.isEmpty) {
        throw const PortalApiException(
          message: 'At least one field is required.',
          code: 'validation_error',
        );
      }

      final response = await _dio.patch<dynamic>(
        AdminApiEndpoints.promoCodeById(promoId),
        data: body,
      );
      return PromoCode.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<PromoRedemption>>
  listRedemptions({required String promoId, int page = 1, int pageSize = 20}) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.promoCodeRedemptions(promoId),
        queryParameters: {'page': page, 'page_size': pageSize},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        PromoRedemption.fromJson,
      );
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
