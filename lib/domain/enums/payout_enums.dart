enum PayoutStatus {
  pending('pending', 'Pending'),
  completed('completed', 'Completed'),
  failed('failed', 'Failed');

  const PayoutStatus(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static PayoutStatus fromApi(String value) {
    return PayoutStatus.values.firstWhere(
      (status) => status.apiValue == value,
      orElse: () => PayoutStatus.pending,
    );
  }
}

enum PayoutMethodType {
  bank('bank', 'Bank'),
  paypal('paypal', 'PayPal');

  const PayoutMethodType(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static PayoutMethodType fromApi(String value) {
    return PayoutMethodType.values.firstWhere(
      (type) => type.apiValue == value,
      orElse: () => PayoutMethodType.bank,
    );
  }
}

enum LedgerEntryType {
  sessionEarning('session_earning', 'Session earning'),
  tip('tip', 'Tip'),
  penalty('penalty', 'Penalty'),
  payout('payout', 'Payout'),
  payoutReversal('payout_reversal', 'Payout reversal'),
  adjustment('adjustment', 'Adjustment');

  const LedgerEntryType(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static LedgerEntryType fromApi(String value) {
    return LedgerEntryType.values.firstWhere(
      (type) => type.apiValue == value,
      orElse: () => LedgerEntryType.adjustment,
    );
  }
}
