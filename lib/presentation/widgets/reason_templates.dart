import 'package:venting_portal/domain/enums/report_enums.dart';

/// Canned reasons for consistent moderation / review audit trails.
abstract final class ReasonTemplates {
  static const rejectListener = <String>[
    'Identity document is unclear or unreadable',
    'Selfie does not match ID photo',
    'Profile information incomplete or inconsistent',
    'Suspected fake or altered documents',
    'Does not meet listener eligibility requirements',
    'Needs more information before approval',
  ];

  static const suspendUser = <String>[
    'Multiple safety reports',
    'Policy violation during sessions',
    'Abusive or harassing behavior',
    'Payment / refund abuse under investigation',
    'Temporary hold pending identity re-check',
  ];

  static const banUser = <String>[
    'Severe safety violation',
    'Confirmed fraud or chargeback abuse',
    'Impersonation or fake identity',
    'Repeated policy violations after warnings',
    'Illegal or prohibited content',
  ];

  static const forceLogout = <String>[
    'Compromised account suspected',
    'User requested session revoke',
    'Security incident response',
  ];

  static const rejectPayout = <String>[
    'Incomplete or invalid payout method',
    'Identity verification required',
    'Suspicious earning pattern under review',
    'Duplicate or erroneous request',
  ];

  static const cancelSession = <String>[
    'Admin cancel — listener no-show',
    'Admin cancel — ventor request',
    'Admin cancel — safety concern',
    'Admin cancel — technical failure',
  ];

  static const warnUser = <String>[
    'First-time policy reminder',
    'Session conduct warning',
    'Content / communication guideline reminder',
  ];

  static const liftRestriction = <String>[
    'Restriction period completed',
    'Appeal approved after review',
    'Issue resolved with user',
  ];

  static List<String> forModeration(ModerationActionType action) {
    return switch (action) {
      ModerationActionType.warn => warnUser,
      ModerationActionType.suspend => suspendUser,
      ModerationActionType.unsuspend => liftRestriction,
      ModerationActionType.ban => banUser,
      ModerationActionType.unban => liftRestriction,
      ModerationActionType.forceLogout => forceLogout,
    };
  }
}
