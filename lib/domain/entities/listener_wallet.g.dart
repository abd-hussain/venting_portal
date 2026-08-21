// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listener_wallet.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WalletLedgerEntry _$WalletLedgerEntryFromJson(Map<String, dynamic> json) =>
    _WalletLedgerEntry(
      id: json['id'] as String,
      type: json['type'] as String,
      amount: _moneyFromJson(json['amount']),
      balanceAfter: _moneyFromJson(json['balance_after']),
      sessionId: json['session_id'] as String?,
      payoutId: json['payout_id'] as String?,
      idempotencyKey: json['idempotency_key'] as String,
      note: json['note'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$WalletLedgerEntryToJson(_WalletLedgerEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'amount': instance.amount,
      'balance_after': instance.balanceAfter,
      'session_id': instance.sessionId,
      'payout_id': instance.payoutId,
      'idempotency_key': instance.idempotencyKey,
      'note': instance.note,
      'created_at': instance.createdAt.toIso8601String(),
    };
