/// Admin auth + staff paths (A1–A5, A84–A90).
abstract final class AdminApiEndpoints {
  static const login = '/v1/admin/auth/login';
  static const refresh = '/v1/admin/auth/refresh';
  static const logout = '/v1/admin/auth/logout';
  static const me = '/v1/admin/auth/me';
  static const changePassword = '/v1/admin/auth/change-password';

  static const staff = '/v1/admin/staff';
  static String staffById(String id) => '/v1/admin/staff/$id';
  static String staffResetPassword(String id) =>
      '/v1/admin/staff/$id/reset-password';

  static const roles = '/v1/admin/roles';
  static String rolePermissions(String roleId) =>
      '/v1/admin/roles/$roleId/permissions';

  static const permissions = '/v1/admin/permissions';

  static const reports = '/v1/admin/reports';
  static String reportById(String id) => '/v1/admin/reports/$id';
  static const moderation = '/v1/admin/moderation';
  static const ratings = '/v1/admin/ratings';
  static String ratingById(String id) => '/v1/admin/ratings/$id';
  static const feedback = '/v1/admin/feedback';

  static const catalogLanguages = '/v1/admin/catalog/languages';
  static String catalogLanguage(String id) => '/v1/admin/catalog/languages/$id';
  static const catalogComfortAreas = '/v1/admin/catalog/comfort-areas';
  static String catalogComfortArea(String id) =>
      '/v1/admin/catalog/comfort-areas/$id';
  static const catalogLifeExperiences = '/v1/admin/catalog/life-experiences';
  static String catalogLifeExperience(String id) =>
      '/v1/admin/catalog/life-experiences/$id';
  static const catalogBoundaries = '/v1/admin/catalog/boundaries';
  static String catalogBoundary(String id) =>
      '/v1/admin/catalog/boundaries/$id';

  static const rewardOffers = '/v1/admin/reward-offers';
  static String rewardOfferById(String id) => '/v1/admin/reward-offers/$id';
  static const rewardTrades = '/v1/admin/reward-trades';

  static const pointPackages = '/v1/admin/point-packages';
  static String pointPackageById(String id) => '/v1/admin/point-packages/$id';
  static const pointPurchases = '/v1/admin/point-purchases';

  static const promoCodes = '/v1/admin/promo-codes';
  static String promoCodeById(String id) => '/v1/admin/promo-codes/$id';
  static String promoCodeRedemptions(String id) =>
      '/v1/admin/promo-codes/$id/redemptions';

  static const trainingModules = '/v1/admin/training-modules';
  static String listenerTraining(String listenerId) =>
      '/v1/admin/listeners/$listenerId/training';
  static String listenerTrainingComplete(String listenerId, String moduleId) =>
      '/v1/admin/listeners/$listenerId/training/$moduleId/complete';

  static const achievements = '/v1/admin/achievements';
  static String ventorAchievement(String ventorId, String achievementId) =>
      '/v1/admin/ventors/$ventorId/achievements/$achievementId';

  static const cmsPages = '/v1/admin/cms/pages';
  static String cmsPageById(String id) => '/v1/admin/cms/pages/$id';
  static String cmsPagePublish(String id) => '/v1/admin/cms/pages/$id/publish';

  static const cmsBanners = '/v1/admin/cms/banners';
  static String cmsBannerById(String id) => '/v1/admin/cms/banners/$id';

  static const payouts = '/v1/admin/payouts';
  static String payoutById(String id) => '/v1/admin/payouts/$id';
  static String payoutApprove(String id) => '/v1/admin/payouts/$id/approve';
  static String payoutReject(String id) => '/v1/admin/payouts/$id/reject';
  static String listenerWallet(String listenerId) =>
      '/v1/admin/listeners/$listenerId/wallet';
  static String listenerWalletAdjust(String listenerId) =>
      '/v1/admin/listeners/$listenerId/wallet/adjust';
  static const earningsTiers = '/v1/admin/earnings/tiers';

  static const sessions = '/v1/admin/sessions';
  static String sessionById(String id) => '/v1/admin/sessions/$id';
  static String sessionCancel(String id) => '/v1/admin/sessions/$id/cancel';
  static String sessionRefund(String id) => '/v1/admin/sessions/$id/refund';
  static String sessionTimeline(String id) => '/v1/admin/sessions/$id/timeline';
  static const sessionRequests = '/v1/admin/session-requests';

  static const users = '/v1/admin/users';
  static String userById(String id) => '/v1/admin/users/$id';
  static String userSuspend(String id) => '/v1/admin/users/$id/suspend';
  static String userUnsuspend(String id) => '/v1/admin/users/$id/unsuspend';
  static String userBan(String id) => '/v1/admin/users/$id/ban';
  static String userForceLogout(String id) =>
      '/v1/admin/users/$id/force-logout';

  static const ventors = '/v1/admin/ventors';
  static String ventorById(String id) => '/v1/admin/ventors/$id';

  static const listeners = '/v1/admin/listeners';
  static const listenersQueue = '/v1/admin/listeners/queue';
  static String listenerById(String id) => '/v1/admin/listeners/$id';
  static String listenerRatings(String id) => '/v1/admin/listeners/$id/ratings';
  static String listenerIdentity(String id) =>
      '/v1/admin/listeners/$id/identity';
  static String listenerApprove(String id) => '/v1/admin/listeners/$id/approve';
  static String listenerReject(String id) => '/v1/admin/listeners/$id/reject';
  static String identityDecide(String verificationId) =>
      '/v1/admin/identity/$verificationId/decide';

  static const notes = '/v1/admin/notes';
  static String noteById(String id) => '/v1/admin/notes/$id';

  static const statsOverview = '/v1/admin/stats/overview';
  static const statsUsers = '/v1/admin/stats/users';
  static const statsSessions = '/v1/admin/stats/sessions';
  static const statsRevenue = '/v1/admin/stats/revenue';
  static const statsListeners = '/v1/admin/stats/listeners';
  static const statsWellness = '/v1/admin/stats/wellness';
  static const analyticsSummary = '/v1/admin/analytics/summary';
  static const analyticsFunnels = '/v1/admin/analytics/funnels';
  static const analyticsGaEmbedConfig = '/v1/admin/analytics/ga-embed-config';
  static const inviteStats = '/v1/admin/invite-stats';

  static const auditLogs = '/v1/admin/audit-logs';

  static const featureFlags = '/v1/admin/feature-flags';
  static String featureFlagByKey(String key) => '/v1/admin/feature-flags/$key';
  static const appConfig = '/v1/admin/config';
  static String appConfigByKey(String key) => '/v1/admin/config/$key';
  static const configEarningsTiers = '/v1/admin/config/earnings-tiers';

  static const notifications = '/v1/admin/notifications';
  static const notificationsBroadcast = '/v1/admin/notifications/broadcast';
  static String notificationToUser(String userId) =>
      '/v1/admin/notifications/user/$userId';
}
