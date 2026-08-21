import 'package:flutter/material.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/utils/app_routes.dart';

enum PortalNavGroup {
  operations('Operations'),
  finance('Finance'),
  content('Content & growth'),
  system('System');

  const PortalNavGroup(this.label);

  final String label;
}

class PortalNavItem {
  const PortalNavItem({
    required this.route,
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.group,
    this.anyOfPermissions = const [],
    this.title,
    this.subtitle,
  });

  final String route;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final PortalNavGroup group;

  /// Empty = visible to every authenticated admin.
  final List<String> anyOfPermissions;

  final String? title;
  final String? subtitle;

  String get pageTitle => title ?? label;
}

/// Sidebar destinations from CMS screen map + RBAC matrix.
abstract final class PortalNavItems {
  static const List<PortalNavItem> all = [
    PortalNavItem(
      route: AppRoutes.dashboard,
      label: 'Dashboard',
      icon: Icons.dashboard_outlined,
      selectedIcon: Icons.dashboard,
      group: PortalNavGroup.operations,
      anyOfPermissions: [AdminPermissions.analyticsRead],
      subtitle: 'KPIs, charts, and alerts queue',
    ),
    PortalNavItem(
      route: AppRoutes.reviews,
      label: 'Listener review',
      icon: Icons.how_to_reg_outlined,
      selectedIcon: Icons.how_to_reg,
      group: PortalNavGroup.operations,
      anyOfPermissions: [AdminPermissions.listenersApprove],
      subtitle: 'Approve or reject listener profiles & identity docs',
    ),
    PortalNavItem(
      route: AppRoutes.users,
      label: 'Users',
      icon: Icons.people_outline,
      selectedIcon: Icons.people,
      group: PortalNavGroup.operations,
      anyOfPermissions: [AdminPermissions.usersRead],
      subtitle: 'Search ventors and listeners',
    ),
    PortalNavItem(
      route: AppRoutes.sessions,
      label: 'Sessions',
      icon: Icons.event_note_outlined,
      selectedIcon: Icons.event_note,
      group: PortalNavGroup.operations,
      anyOfPermissions: [
        AdminPermissions.sessionsWrite,
        AdminPermissions.usersRead,
      ],
      subtitle: 'Inspect bookings, cancel, and refund edge cases',
    ),
    PortalNavItem(
      route: AppRoutes.reports,
      label: 'Reports & safety',
      icon: Icons.shield_outlined,
      selectedIcon: Icons.shield,
      group: PortalNavGroup.operations,
      anyOfPermissions: [AdminPermissions.reportsTriage],
      subtitle: 'Triage session reports and moderation',
    ),
    PortalNavItem(
      route: AppRoutes.payouts,
      label: 'Earnings & payouts',
      icon: Icons.payments_outlined,
      selectedIcon: Icons.payments,
      group: PortalNavGroup.finance,
      anyOfPermissions: [
        AdminPermissions.payoutsApprove,
        AdminPermissions.walletAdjust,
      ],
      subtitle: 'Approve payouts and adjust wallets',
    ),
    PortalNavItem(
      route: AppRoutes.catalogs,
      label: 'Catalogs',
      icon: Icons.category_outlined,
      selectedIcon: Icons.category,
      group: PortalNavGroup.content,
      anyOfPermissions: [
        AdminPermissions.catalogsWrite,
        AdminPermissions.usersRead,
      ],
      subtitle: 'Languages, comfort areas, experiences, boundaries',
    ),
    PortalNavItem(
      route: AppRoutes.rewards,
      label: 'Rewards',
      icon: Icons.card_giftcard_outlined,
      selectedIcon: Icons.card_giftcard,
      group: PortalNavGroup.content,
      anyOfPermissions: [
        AdminPermissions.rewardsWrite,
        AdminPermissions.usersRead,
      ],
      subtitle: 'Reward offers for the mobile rewards tab',
    ),
    PortalNavItem(
      route: AppRoutes.promos,
      label: 'Promo codes',
      icon: Icons.local_offer_outlined,
      selectedIcon: Icons.local_offer,
      group: PortalNavGroup.content,
      anyOfPermissions: [
        AdminPermissions.promoWrite,
        AdminPermissions.usersRead,
      ],
      subtitle: 'Create and manage checkout promo codes',
    ),
    PortalNavItem(
      route: AppRoutes.training,
      label: 'Training',
      icon: Icons.school_outlined,
      selectedIcon: Icons.school,
      group: PortalNavGroup.content,
      anyOfPermissions: [
        AdminPermissions.catalogsWrite,
        AdminPermissions.usersRead,
      ],
      subtitle: 'Listener training modules and progress',
    ),
    PortalNavItem(
      route: AppRoutes.achievements,
      label: 'Achievements',
      icon: Icons.emoji_events_outlined,
      selectedIcon: Icons.emoji_events,
      group: PortalNavGroup.content,
      anyOfPermissions: [
        AdminPermissions.catalogsWrite,
        AdminPermissions.usersRead,
      ],
      subtitle: 'Ventor achievement catalog',
    ),
    PortalNavItem(
      route: AppRoutes.cmsPages,
      label: 'CMS pages',
      icon: Icons.article_outlined,
      selectedIcon: Icons.article,
      group: PortalNavGroup.content,
      anyOfPermissions: [AdminPermissions.cmsWrite, AdminPermissions.usersRead],
      subtitle: 'Help, legal, and marketing content',
    ),
    PortalNavItem(
      route: AppRoutes.cmsBanners,
      label: 'CMS banners',
      icon: Icons.view_carousel_outlined,
      selectedIcon: Icons.view_carousel,
      group: PortalNavGroup.content,
      anyOfPermissions: [AdminPermissions.cmsWrite, AdminPermissions.usersRead],
      subtitle: 'In-app and portal promo banners',
    ),
    PortalNavItem(
      route: AppRoutes.notifications,
      label: 'Notifications',
      icon: Icons.notifications_outlined,
      selectedIcon: Icons.notifications,
      group: PortalNavGroup.system,
      anyOfPermissions: [
        AdminPermissions.usersWrite,
        AdminPermissions.usersRead,
      ],
      subtitle: 'Broadcast system pushes',
    ),
    PortalNavItem(
      route: AppRoutes.config,
      label: 'App config',
      icon: Icons.tune_outlined,
      selectedIcon: Icons.tune,
      group: PortalNavGroup.system,
      anyOfPermissions: [AdminPermissions.configWrite],
      subtitle: 'Feature flags, tier rates, support links',
    ),
    PortalNavItem(
      route: AppRoutes.staff,
      label: 'Admins & roles',
      icon: Icons.admin_panel_settings_outlined,
      selectedIcon: Icons.admin_panel_settings,
      group: PortalNavGroup.system,
      anyOfPermissions: [AdminPermissions.adminsManage],
      subtitle: 'Invite staff and manage RBAC',
    ),
    PortalNavItem(
      route: AppRoutes.audit,
      label: 'Audit log',
      icon: Icons.history_outlined,
      selectedIcon: Icons.history,
      group: PortalNavGroup.system,
      anyOfPermissions: [AdminPermissions.auditRead],
      subtitle: 'Who changed what',
    ),
    PortalNavItem(
      route: AppRoutes.analytics,
      label: 'Analytics',
      icon: Icons.insights_outlined,
      selectedIcon: Icons.insights,
      group: PortalNavGroup.system,
      anyOfPermissions: [AdminPermissions.analyticsRead],
      subtitle: 'GA4 embed and product funnels',
    ),
  ];

  static PortalNavItem? byRoute(String location) {
    for (final item in all) {
      if (item.route == location) {
        return item;
      }
      if (item.route != AppRoutes.dashboard &&
          location.startsWith('${item.route}/')) {
        return item;
      }
    }
    if (location.startsWith('/users/')) {
      return all.firstWhere((item) => item.route == AppRoutes.users);
    }
    return null;
  }
}
