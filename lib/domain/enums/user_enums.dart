enum PortalUserRole {
  ventor('ventor', 'Ventor'),
  listener('listener', 'Listener');

  const PortalUserRole(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static PortalUserRole? fromApi(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    for (final role in PortalUserRole.values) {
      if (role.apiValue == value) {
        return role;
      }
    }
    return null;
  }
}

enum ListenerProfileStatus {
  incomplete('incomplete', 'Incomplete'),
  underReview('under_review', 'Under review'),
  approved('approved', 'Approved'),
  rejected('rejected', 'Rejected');

  const ListenerProfileStatus(this.apiValue, this.label);

  final String apiValue;
  final String label;

  static ListenerProfileStatus? fromApi(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    for (final status in ListenerProfileStatus.values) {
      if (status.apiValue == value) {
        return status;
      }
    }
    return null;
  }
}
