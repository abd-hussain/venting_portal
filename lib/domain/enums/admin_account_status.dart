enum AdminAccountStatus {
  active,
  invited,
  disabled;

  static AdminAccountStatus fromApi(String value) {
    return AdminAccountStatus.values.firstWhere(
      (status) => status.name == value,
      orElse: () => AdminAccountStatus.disabled,
    );
  }

  String get apiValue => name;

  String get label => switch (this) {
    AdminAccountStatus.active => 'Active',
    AdminAccountStatus.invited => 'Invited',
    AdminAccountStatus.disabled => 'Disabled',
  };
}
