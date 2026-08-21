import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/achievements/achievements_screen.dart';
import 'package:venting_portal/presentation/analytics/analytics_screen.dart';
import 'package:venting_portal/presentation/audit/audit_screen.dart';
import 'package:venting_portal/presentation/auth/login/login_screen.dart';
import 'package:venting_portal/presentation/catalogs/catalogs_screen.dart';
import 'package:venting_portal/presentation/cms/cms_banners_screen.dart';
import 'package:venting_portal/presentation/cms/cms_pages_screen.dart';
import 'package:venting_portal/presentation/config/config_screen.dart';
import 'package:venting_portal/presentation/dashboard/dashboard_screen.dart';
import 'package:venting_portal/presentation/notifications/notifications_screen.dart';
import 'package:venting_portal/presentation/payouts/payouts_screen.dart';
import 'package:venting_portal/presentation/promos/promos_screen.dart';
import 'package:venting_portal/presentation/reports/reports_screen.dart';
import 'package:venting_portal/presentation/reviews/reviews_screen.dart';
import 'package:venting_portal/presentation/rewards/rewards_screen.dart';
import 'package:venting_portal/presentation/sessions/sessions_screen.dart';
import 'package:venting_portal/presentation/shell/admin_shell.dart';
import 'package:venting_portal/presentation/shell/portal_nav_items.dart';
import 'package:venting_portal/presentation/staff/staff_screen.dart';
import 'package:venting_portal/presentation/training/training_screen.dart';
import 'package:venting_portal/presentation/users/user_detail_screen.dart';
import 'package:venting_portal/presentation/users/users_screen.dart';
import 'package:venting_portal/utils/app_routes.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

GoRouter createRouter() {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.login,
    redirect: (context, state) {
      final sessionService = diContainer<SessionService>();
      final isAuthenticated = sessionService.isAuthenticated;
      final location = state.matchedLocation;
      final isLoginRoute = location == AppRoutes.login;

      if (!isAuthenticated && !isLoginRoute) {
        return AppRoutes.login;
      }

      if (isAuthenticated && isLoginRoute) {
        return AppRoutes.dashboard;
      }

      if (isAuthenticated && location != AppRoutes.login) {
        final denied = _permissionDeniedRedirect(sessionService, location);
        if (denied != null) {
          return denied;
        }
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: LoginScreen()),
      ),
      ShellRoute(
        builder: (context, state, child) => AdminShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.dashboard,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: DashboardScreen()),
          ),
          GoRoute(
            path: AppRoutes.reviews,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ReviewsScreen()),
          ),
          GoRoute(
            path: AppRoutes.users,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: UsersScreen()),
            routes: [
              GoRoute(
                path: ':id',
                pageBuilder: (context, state) => NoTransitionPage(
                  child: UserDetailScreen(userId: state.pathParameters['id']!),
                ),
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.sessions,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: SessionsScreen()),
          ),
          GoRoute(
            path: AppRoutes.reports,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ReportsScreen()),
          ),
          GoRoute(
            path: AppRoutes.payouts,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: PayoutsScreen()),
          ),
          GoRoute(
            path: AppRoutes.catalogs,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: CatalogsScreen()),
          ),
          GoRoute(
            path: AppRoutes.rewards,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: RewardsScreen()),
          ),
          GoRoute(
            path: AppRoutes.promos,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: PromosScreen()),
          ),
          GoRoute(
            path: AppRoutes.training,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: TrainingScreen()),
          ),
          GoRoute(
            path: AppRoutes.achievements,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: AchievementsScreen()),
          ),
          GoRoute(
            path: AppRoutes.notifications,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: NotificationsScreen()),
          ),
          GoRoute(
            path: AppRoutes.config,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: ConfigScreen()),
          ),
          GoRoute(
            path: AppRoutes.cmsPages,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: CmsPagesScreen()),
          ),
          GoRoute(
            path: AppRoutes.cmsBanners,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: CmsBannersScreen()),
          ),
          GoRoute(
            path: AppRoutes.staff,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: StaffScreen()),
          ),
          GoRoute(
            path: AppRoutes.audit,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: AuditScreen()),
          ),
          GoRoute(
            path: AppRoutes.analytics,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: AnalyticsScreen()),
          ),
        ],
      ),
    ],
  );
}

String? _permissionDeniedRedirect(
  SessionService sessionService,
  String location,
) {
  final item = PortalNavItems.byRoute(location);
  if (item == null || item.anyOfPermissions.isEmpty) {
    return null;
  }

  if (sessionService.hasAnyPermission(item.anyOfPermissions)) {
    return null;
  }

  return AppRoutes.dashboard;
}
