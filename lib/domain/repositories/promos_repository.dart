import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/promo_code.dart';
import 'package:venting_portal/domain/entities/promo_redemption.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class PromosRepository {
  TaskEither<PortalApiException, PaginatedResult<PromoCode>> listCodes({
    int page = 1,
    int pageSize = 20,
  });

  TaskEither<PortalApiException, PromoCode> createCode({
    required String code,
    int? percentOff,
    double? fixedAmount,
    int? maxRedemptions,
    DateTime? validFrom,
    DateTime? validTo,
    bool isActive = true,
  });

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
  });

  TaskEither<PortalApiException, PaginatedResult<PromoRedemption>>
  listRedemptions({
    required String promoId,
    int page = 1,
    int pageSize = 20,
  });
}
