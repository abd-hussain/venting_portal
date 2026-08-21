// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayoutMethod _$PayoutMethodFromJson(Map<String, dynamic> json) =>
    _PayoutMethod(
      id: json['id'] as String,
      type: json['type'] as String,
      label: json['label'] as String,
      accountHolderName: json['account_holder_name'] as String?,
      bankName: json['bank_name'] as String?,
      ibanOrAccount: json['iban_or_account'] as String?,
      swiftCode: json['swift_code'] as String?,
      paypalEmail: json['paypal_email'] as String?,
    );

Map<String, dynamic> _$PayoutMethodToJson(_PayoutMethod instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'label': instance.label,
      'account_holder_name': instance.accountHolderName,
      'bank_name': instance.bankName,
      'iban_or_account': instance.ibanOrAccount,
      'swift_code': instance.swiftCode,
      'paypal_email': instance.paypalEmail,
    };

_Payout _$PayoutFromJson(Map<String, dynamic> json) => _Payout(
  id: json['id'] as String,
  listenerId: json['listener_id'] as String,
  amount: _moneyFromJson(json['amount']),
  status: json['status'] as String,
  methodLabel: json['method_label'] as String,
  reference: json['reference'] as String?,
  requestedAt: DateTime.parse(json['requested_at'] as String),
  processedAt: json['processed_at'] == null
      ? null
      : DateTime.parse(json['processed_at'] as String),
  failureReason: json['failure_reason'] as String?,
  reviewedByAdminId: json['reviewed_by_admin_id'] as String?,
  method: json['method'] == null
      ? null
      : PayoutMethod.fromJson(json['method'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PayoutToJson(_Payout instance) => <String, dynamic>{
  'id': instance.id,
  'listener_id': instance.listenerId,
  'amount': instance.amount,
  'status': instance.status,
  'method_label': instance.methodLabel,
  'reference': instance.reference,
  'requested_at': instance.requestedAt.toIso8601String(),
  'processed_at': instance.processedAt?.toIso8601String(),
  'failure_reason': instance.failureReason,
  'reviewed_by_admin_id': instance.reviewedByAdminId,
  'method': instance.method,
};
