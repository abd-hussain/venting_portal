import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/data/network/admin_api_endpoints.dart';
import 'package:venting_portal/domain/data/network/api_envelope.dart';
import 'package:venting_portal/domain/entities/listener_wallet.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/payout.dart';
import 'package:venting_portal/domain/enums/payout_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';
import 'package:venting_portal/domain/repositories/payouts_repository.dart';

class RemotePayoutsRepository implements PayoutsRepository {
  RemotePayoutsRepository(this._dio);

  final Dio _dio;

  @override
  TaskEither<PortalApiException, PaginatedResult<Payout>> listPayouts({
    PayoutStatus status = PayoutStatus.pending,
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.payouts,
        queryParameters: {
          'status': status.apiValue,
          'page': page,
          'page_size': pageSize,
        },
      );
      return PaginatedResult.fromJson(
        ApiEnvelope.requireData(response),
        Payout.fromJson,
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, Payout> getPayout(String payoutId) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.payoutById(payoutId),
      );
      return Payout.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, Payout> approvePayout({
    required String payoutId,
    String? reference,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.payoutApprove(payoutId),
        data: {
          'reference': reference?.trim().isEmpty == true
              ? null
              : reference?.trim(),
        },
      );
      return Payout.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, Payout> rejectPayout({
    required String payoutId,
    required String reason,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.payoutReject(payoutId),
        data: {'reason': reason.trim()},
      );
      return Payout.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, ListenerWallet> getWallet({
    required String listenerId,
    int page = 1,
    int pageSize = 20,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(
        AdminApiEndpoints.listenerWallet(listenerId.trim()),
        queryParameters: {'page': page, 'page_size': pageSize},
      );
      return ListenerWallet.fromJson(ApiEnvelope.requireData(response));
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, ListenerWallet> adjustWallet({
    required String listenerId,
    required String amount,
    required String note,
    required String idempotencyKey,
  }) {
    return TaskEither.tryCatch(() async {
      final response = await _dio.post<dynamic>(
        AdminApiEndpoints.listenerWalletAdjust(listenerId.trim()),
        data: {
          'amount': amount.trim(),
          'note': note.trim(),
          'idempotency_key': idempotencyKey.trim(),
        },
      );
      final data = ApiEnvelope.requireData(response);
      final walletJson = data['wallet'];
      if (walletJson is Map<String, dynamic>) {
        return ListenerWallet.fromJson(walletJson);
      }
      if (walletJson is Map) {
        return ListenerWallet.fromJson(Map<String, dynamic>.from(walletJson));
      }
      throw const PortalApiException(
        message: 'Unexpected wallet adjustment response.',
        code: 'invalid_response',
      );
    }, _mapError);
  }

  @override
  TaskEither<PortalApiException, Map<String, Map<String, num>>>
  getEarningsTiers() {
    return TaskEither.tryCatch(() async {
      final response = await _dio.get<dynamic>(AdminApiEndpoints.earningsTiers);
      final data = ApiEnvelope.requireData(response);
      final tiers = data['tiers'];
      if (tiers is! Map) {
        return <String, Map<String, num>>{};
      }
      final result = <String, Map<String, num>>{};
      for (final entry in tiers.entries) {
        final value = entry.value;
        if (value is Map) {
          result[entry.key.toString()] = {
            for (final nested in value.entries)
              nested.key.toString(): nested.value is num
                  ? nested.value as num
                  : num.tryParse(nested.value.toString()) ?? 0,
          };
        }
      }
      return result;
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
