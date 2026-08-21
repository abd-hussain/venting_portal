import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/enums/payout_enums.dart';

part 'payout.freezed.dart';
part 'payout.g.dart';

String _moneyFromJson(Object? value) {
  if (value == null) {
    return '0';
  }
  return value.toString();
}

@freezed
abstract class PayoutMethod with _$PayoutMethod {
  const PayoutMethod._();

  const factory PayoutMethod({
    required String id,
    required String type,
    required String label,
    @JsonKey(name: 'account_holder_name') String? accountHolderName,
    @JsonKey(name: 'bank_name') String? bankName,
    @JsonKey(name: 'iban_or_account') String? ibanOrAccount,
    @JsonKey(name: 'swift_code') String? swiftCode,
    @JsonKey(name: 'paypal_email') String? paypalEmail,
  }) = _PayoutMethod;

  PayoutMethodType get methodType => PayoutMethodType.fromApi(type);

  factory PayoutMethod.fromJson(Map<String, dynamic> json) =>
      _$PayoutMethodFromJson(json);
}

@freezed
abstract class Payout with _$Payout {
  const Payout._();

  const factory Payout({
    required String id,
    @JsonKey(name: 'listener_id') required String listenerId,
    @JsonKey(fromJson: _moneyFromJson) required String amount,
    required String status,
    @JsonKey(name: 'method_label') required String methodLabel,
    String? reference,
    @JsonKey(name: 'requested_at') required DateTime requestedAt,
    @JsonKey(name: 'processed_at') DateTime? processedAt,
    @JsonKey(name: 'failure_reason') String? failureReason,
    @JsonKey(name: 'reviewed_by_admin_id') String? reviewedByAdminId,
    PayoutMethod? method,
  }) = _Payout;

  PayoutStatus get payoutStatus => PayoutStatus.fromApi(status);

  factory Payout.fromJson(Map<String, dynamic> json) => _$PayoutFromJson(json);
}
