enum IdentityDecision {
  approved('approved', 'Approve'),
  rejected('rejected', 'Reject'),
  needsMoreInfo('needs_more_info', 'Needs more info');

  const IdentityDecision(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static IdentityDecision? fromApi(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    for (final decision in IdentityDecision.values) {
      if (decision.apiValue == value) {
        return decision;
      }
    }
    return null;
  }
}
