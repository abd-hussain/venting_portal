import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/enums/payout_enums.dart';

part 'listener_wallet.freezed.dart';
part 'listener_wallet.g.dart';

String _moneyFromJson(Object? value) {
  if (value == null) {
    return '0';
  }
  return value.toString();
}

@freezed
abstract class WalletLedgerEntry with _$WalletLedgerEntry {
  const WalletLedgerEntry._();

  const factory WalletLedgerEntry({
    required String id,
    required String type,
    @JsonKey(fromJson: _moneyFromJson) required String amount,
    @JsonKey(name: 'balance_after', fromJson: _moneyFromJson)
    required String balanceAfter,
    @JsonKey(name: 'session_id') String? sessionId,
    @JsonKey(name: 'payout_id') String? payoutId,
    @JsonKey(name: 'idempotency_key') required String idempotencyKey,
    String? note,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _WalletLedgerEntry;

  LedgerEntryType get entryType => LedgerEntryType.fromApi(type);

  factory WalletLedgerEntry.fromJson(Map<String, dynamic> json) =>
      _$WalletLedgerEntryFromJson(json);
}

class ListenerWallet {
  const ListenerWallet({
    required this.listenerId,
    required this.availableBalance,
    required this.pendingBalance,
    required this.lifetimeEarned,
    required this.ledger,
  });

  final String listenerId;
  final String availableBalance;
  final String pendingBalance;
  final String lifetimeEarned;
  final PaginatedResult<WalletLedgerEntry> ledger;

  factory ListenerWallet.fromJson(Map<String, dynamic> json) {
    final ledgerJson = json['ledger'];
    final Map<String, dynamic> ledgerMap;
    if (ledgerJson is Map<String, dynamic>) {
      ledgerMap = ledgerJson;
    } else if (ledgerJson is Map) {
      ledgerMap = Map<String, dynamic>.from(ledgerJson);
    } else {
      ledgerMap = const {
        'items': <dynamic>[],
        'total': 0,
        'page': 1,
        'page_size': 20,
      };
    }

    return ListenerWallet(
      listenerId: json['listener_id']?.toString() ?? '',
      availableBalance: _moneyFromJson(json['available_balance']),
      pendingBalance: _moneyFromJson(json['pending_balance']),
      lifetimeEarned: _moneyFromJson(json['lifetime_earned']),
      ledger: PaginatedResult.fromJson(ledgerMap, WalletLedgerEntry.fromJson),
    );
  }
}
