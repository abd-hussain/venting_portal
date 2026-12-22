import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/point_package.dart';
import 'package:venting_portal/domain/entities/reward_offer.dart';
import 'package:venting_portal/domain/entities/reward_trade.dart';
import 'package:venting_portal/domain/enums/reward_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/rewards_repository.dart';

class RemoteRewardsRepository implements RewardsRepository {
  RemoteRewardsRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, PaginatedResult<RewardOffer>> listOffers({
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.rewardOffers,
        queryParameters: {'page': page, 'page_size': pageSize},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        RewardOffer.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, RewardOffer> createOffer({
    required String code,
    required RewardOfferKind kind,
    required int pointsCost,
    int? percentOff,
    int? freeMinutes,
    EarningsTier? minTier,
    EarningsTier? maxTier,
    bool isWelcomeGift = false,
    bool isActive = true,
    DateTime? expiresAt,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.rewardOffers,
        data: {
          'code': code.trim().toLowerCase(),
          'kind': kind.apiValue,
          'points_cost': pointsCost,
          'percent_off': percentOff,
          'free_minutes': freeMinutes,
          'min_tier': minTier?.apiValue,
          'max_tier': maxTier?.apiValue,
          'is_welcome_gift': isWelcomeGift,
          'is_active': isActive,
          'expires_at': expiresAt?.toUtc().toIso8601String(),
        },
      );
      return RewardOffer.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, RewardOffer> updateOffer({
    required String offerId,
    String? code,
    RewardOfferKind? kind,
    int? pointsCost,
    int? percentOff,
    bool clearPercentOff = false,
    int? freeMinutes,
    bool clearFreeMinutes = false,
    EarningsTier? minTier,
    bool clearMinTier = false,
    EarningsTier? maxTier,
    bool clearMaxTier = false,
    bool? isWelcomeGift,
    bool? isActive,
    DateTime? expiresAt,
    bool clearExpiresAt = false,
  }) {
    return TaskEither.tryCatch(() async {
      final body = <String, dynamic>{};
      if (code != null) {
        body['code'] = code.trim().toLowerCase();
      }
      if (kind != null) {
        body['kind'] = kind.apiValue;
      }
      if (pointsCost != null) {
        body['points_cost'] = pointsCost;
      }
      if (clearPercentOff) {
        body['percent_off'] = null;
      } else if (percentOff != null) {
        body['percent_off'] = percentOff;
      }
      if (clearFreeMinutes) {
        body['free_minutes'] = null;
      } else if (freeMinutes != null) {
        body['free_minutes'] = freeMinutes;
      }
      if (clearMinTier) {
        body['min_tier'] = null;
      } else if (minTier != null) {
        body['min_tier'] = minTier.apiValue;
      }
      if (clearMaxTier) {
        body['max_tier'] = null;
      } else if (maxTier != null) {
        body['max_tier'] = maxTier.apiValue;
      }
      if (isWelcomeGift != null) {
        body['is_welcome_gift'] = isWelcomeGift;
      }
      if (isActive != null) {
        body['is_active'] = isActive;
      }
      if (clearExpiresAt) {
        body['expires_at'] = null;
      } else if (expiresAt != null) {
        body['expires_at'] = expiresAt.toUtc().toIso8601String();
      }
      if (body.isEmpty) {
        throw const PortalApiException(
          message: 'At least one field is required.',
          code: 'validation_error',
        );
      }

      final response = await _dio.patch<dynamic>(
        AdminApiEndpoints.rewardOfferById(offerId),
        data: body,
      );
      return RewardOffer.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<RewardTrade>> listTrades({
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.rewardTrades,
        queryParameters: {'page': page, 'page_size': pageSize},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        RewardTrade.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<PointPackage>> listPackages({
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.pointPackages,
        queryParameters: {'page': page, 'page_size': pageSize},
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        PointPackage.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PointPackage> createPackage({
    required String code,
    required int points,
    required double priceUsd,
    int? bonusPercent,
    int sortOrder = 0,
    bool isActive = true,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.pointPackages,
        data: {
          'code': code.trim().toLowerCase(),
          'points': points,
          'price_usd': priceUsd,
          'bonus_percent': bonusPercent,
          'sort_order': sortOrder,
          'is_active': isActive,
        },
      );
      return PointPackage.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PointPackage> updatePackage({
    required String packageId,
    int? points,
    double? priceUsd,
    int? bonusPercent,
    bool clearBonusPercent = false,
    int? sortOrder,
    bool? isActive,
  }) {
    return TaskEither.tryCatch(() async {
      final body = <String, dynamic>{};
      if (points != null) {
        body['points'] = points;
      }
      if (priceUsd != null) {
        body['price_usd'] = priceUsd;
      }
      if (clearBonusPercent) {
        body['bonus_percent'] = null;
      } else if (bonusPercent != null) {
        body['bonus_percent'] = bonusPercent;
      }
      if (sortOrder != null) {
        body['sort_order'] = sortOrder;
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
        AdminApiEndpoints.pointPackageById(packageId),
        data: body,
      );
      return PointPackage.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, PaginatedResult<PointPurchase>> listPurchases({
    int page = 1,
    int pageSize = 20,
    String? ventorId,
    DateTime? from,
    DateTime? to,
  }) {
    return TaskEither.tryCatch(() async {
      final query = <String, dynamic>{'page': page, 'page_size': pageSize};
      final trimmedVentor = ventorId?.trim();
      if (trimmedVentor != null && trimmedVentor.isNotEmpty) {
        query['ventor_id'] = trimmedVentor;
      }
      if (from != null) {
        query['from'] = from.toUtc().toIso8601String();
      }
      if (to != null) {
        query['to'] = to.toUtc().toIso8601String();
      }

      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.pointPurchases,
        queryParameters: query,
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        PointPurchase.fromJson,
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
