enum RewardOfferKind {
  percentOff('percent_off', 'Percent off'),
  freeMinutes('free_minutes', 'Free minutes'),
  priorityMatch('priority_match', 'Priority match');

  const RewardOfferKind(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static RewardOfferKind fromApi(String value) {
    return RewardOfferKind.values.firstWhere(
      (kind) => kind.apiValue == value,
      orElse: () => RewardOfferKind.percentOff,
    );
  }
}

enum EarningsTier {
  starter('starter', 'Starter'),
  rising('rising', 'Rising'),
  trusted('trusted', 'Trusted'),
  expert('expert', 'Expert'),
  elite('elite', 'Elite');

  const EarningsTier(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static EarningsTier? fromApi(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    for (final tier in EarningsTier.values) {
      if (tier.apiValue == value) {
        return tier;
      }
    }
    return null;
  }
}
