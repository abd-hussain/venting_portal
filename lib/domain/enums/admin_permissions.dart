/// Permission keys from the Admin CMS RBAC matrix.
abstract final class AdminPermissions {
  static const usersRead = 'users:read';
  static const usersWrite = 'users:write';
  static const listenersApprove = 'listeners:approve';
  static const identityRead = 'identity:read';
  static const sessionsWrite = 'sessions:write';
  static const reportsTriage = 'reports:triage';
  static const payoutsApprove = 'payouts:approve';
  static const walletAdjust = 'wallet:adjust';
  static const catalogsWrite = 'catalogs:write';
  static const rewardsWrite = 'rewards:write';
  static const promoWrite = 'promo:write';
  static const cmsWrite = 'cms:write';
  static const configWrite = 'config:write';
  static const adminsManage = 'admins:manage';
  static const auditRead = 'audit:read';
  static const analyticsRead = 'analytics:read';

  static const List<String> all = [
    usersRead,
    usersWrite,
    listenersApprove,
    identityRead,
    sessionsWrite,
    reportsTriage,
    payoutsApprove,
    walletAdjust,
    catalogsWrite,
    rewardsWrite,
    promoWrite,
    cmsWrite,
    configWrite,
    adminsManage,
    auditRead,
    analyticsRead,
  ];

  static const List<String> ops = [
    usersRead,
    usersWrite,
    listenersApprove,
    identityRead,
    sessionsWrite,
    reportsTriage,
    rewardsWrite,
    promoWrite,
    configWrite,
    auditRead,
    analyticsRead,
  ];

  static const List<String> support = [
    usersRead,
    reportsTriage,
    auditRead,
    analyticsRead,
  ];

  static const List<String> finance = [
    payoutsApprove,
    walletAdjust,
    sessionsWrite,
    auditRead,
    analyticsRead,
  ];

  static const List<String> content = [
    catalogsWrite,
    rewardsWrite,
    promoWrite,
    cmsWrite,
    auditRead,
    analyticsRead,
  ];

  static const List<String> analyst = [auditRead, analyticsRead];
}
