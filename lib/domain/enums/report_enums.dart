enum ReportStatus {
  open,
  reviewed,
  closed;

  static ReportStatus fromApi(String value) {
    return ReportStatus.values.firstWhere(
      (status) => status.name == value,
      orElse: () => ReportStatus.open,
    );
  }

  String get apiValue => name;

  String get label => switch (this) {
    ReportStatus.open => 'Open',
    ReportStatus.reviewed => 'Reviewed',
    ReportStatus.closed => 'Closed',
  };
}

enum ModerationActionType {
  warn,
  suspend,
  unsuspend,
  ban,
  unban,
  forceLogout;

  static ModerationActionType fromApi(String value) {
    return switch (value) {
      'force_logout' => ModerationActionType.forceLogout,
      _ => ModerationActionType.values.firstWhere(
        (action) => action.apiValue == value,
        orElse: () => ModerationActionType.warn,
      ),
    };
  }

  String get apiValue => switch (this) {
    ModerationActionType.forceLogout => 'force_logout',
    _ => name,
  };

  String get label => switch (this) {
    ModerationActionType.warn => 'Warn',
    ModerationActionType.suspend => 'Suspend',
    ModerationActionType.unsuspend => 'Unsuspend',
    ModerationActionType.ban => 'Ban',
    ModerationActionType.unban => 'Unban',
    ModerationActionType.forceLogout => 'Force logout',
  };
}
