import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/repositories/auth_repository.dart';
import 'package:venting_portal/domain/services/admin_session_storage_service.dart';
import 'package:venting_portal/domain/services/portal_ga_service.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/auth/login/widgets/venting_logo_mark.dart';
import 'package:venting_portal/presentation/shell/change_password_dialog.dart';
import 'package:venting_portal/presentation/shell/portal_nav_items.dart';
import 'package:venting_portal/theme/app_colors.dart';
import 'package:venting_portal/utils/app_routes.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({required this.child, super.key});

  final Widget child;

  static const _wideBreakpoint = 1000.0;

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      diContainer<PortalGaService>().ensureInitialized();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isWide =
        MediaQuery.sizeOf(context).width >= AdminShell._wideBreakpoint;
    final location = GoRouterState.of(context).uri.path;
    final sessionService = diContainer<SessionService>();
    final visibleItems = PortalNavItems.all
        .where(
          (item) =>
              item.anyOfPermissions.isEmpty ||
              sessionService.hasAnyPermission(item.anyOfPermissions),
        )
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: isWide
          ? null
          : _PortalDrawer(items: visibleItems, location: location),
      body: Row(
        children: [
          if (isWide) _PortalSidebar(items: visibleItems, location: location),
          Expanded(
            child: Column(
              children: [
                _GaRouteTracker(location: location),
                _PortalTopBar(location: location, showMenuButton: !isWide),
                Expanded(child: widget.child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GaRouteTracker extends StatefulWidget {
  const _GaRouteTracker({required this.location});

  final String location;

  @override
  State<_GaRouteTracker> createState() => _GaRouteTrackerState();
}

class _GaRouteTrackerState extends State<_GaRouteTracker> {
  @override
  void initState() {
    super.initState();
    _track(widget.location);
  }

  @override
  void didUpdateWidget(covariant _GaRouteTracker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.location != widget.location) {
      _track(widget.location);
    }
  }

  Future<void> _track(String path) async {
    final ga = diContainer<PortalGaService>();
    await ga.ensureInitialized();
    ga.logPageView(path);
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _PortalSidebar extends StatelessWidget {
  const _PortalSidebar({required this.items, required this.location});

  final List<PortalNavItem> items;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 268,
      color: AppColors.sidebar,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _SidebarBrand(),
          Expanded(
            child: _NavList(items: items, location: location, dark: true),
          ),
        ],
      ),
    );
  }
}

class _PortalDrawer extends StatelessWidget {
  const _PortalDrawer({required this.items, required this.location});

  final List<PortalNavItem> items;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.sidebar,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _SidebarBrand(),
            Expanded(
              child: _NavList(
                items: items,
                location: location,
                dark: true,
                onItemTap: () => Navigator.of(context).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarBrand extends StatelessWidget {
  const _SidebarBrand();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: const VentingLogoMark(size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Venting',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Admin Portal',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavList extends StatelessWidget {
  const _NavList({
    required this.items,
    required this.location,
    required this.dark,
    this.onItemTap,
  });

  final List<PortalNavItem> items;
  final String location;
  final bool dark;
  final VoidCallback? onItemTap;

  @override
  Widget build(BuildContext context) {
    final grouped = <PortalNavGroup, List<PortalNavItem>>{};
    for (final item in items) {
      grouped.putIfAbsent(item.group, () => []).add(item);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
      children: [
        for (final group in PortalNavGroup.values)
          if (grouped[group]?.isNotEmpty ?? false) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 16, 12, 8),
              child: Text(
                group.label.toUpperCase(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: dark ? Colors.white54 : AppColors.textSecondary,
                  letterSpacing: 0.8,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            for (final item in grouped[group]!)
              _NavTile(
                item: item,
                selected: _isSelected(item.route, location),
                dark: dark,
                onTap: () {
                  onItemTap?.call();
                  context.go(item.route);
                },
              ),
          ],
      ],
    );
  }

  bool _isSelected(String route, String location) {
    if (route == AppRoutes.dashboard) {
      return location == AppRoutes.dashboard;
    }
    return location == route || location.startsWith('$route/');
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.item,
    required this.selected,
    required this.dark,
    required this.onTap,
  });

  final PortalNavItem item;
  final bool selected;
  final bool dark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected
        ? Colors.white
        : (dark ? Colors.white70 : AppColors.textSecondary);

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: selected
            ? AppColors.sidebarActive.withValues(alpha: 0.28)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              children: [
                Icon(
                  selected ? item.selectedIcon : item.icon,
                  size: 20,
                  color: selected ? AppColors.primaryLight : foreground,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: foreground,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PortalTopBar extends StatelessWidget {
  const _PortalTopBar({required this.location, required this.showMenuButton});

  final String location;
  final bool showMenuButton;

  Future<void> _signOut(BuildContext context) async {
    final sessionService = diContainer<SessionService>();
    final sessionStorage = diContainer<AdminSessionStorageService>();
    final authRepository = diContainer<AuthRepository>();
    final refreshToken = sessionService.session?.refreshToken;

    await authRepository.logout(refreshToken: refreshToken).run();
    diContainer<PortalGaService>().clearUser();
    sessionService.clearSession();
    await sessionStorage.clearSession();

    if (context.mounted) {
      context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = diContainer<SessionService>().user;
    final navItem = PortalNavItems.byRoute(location);
    final title = location.startsWith('/users/') && location != AppRoutes.users
        ? 'User dossier'
        : (navItem?.pageTitle ?? 'Venting Admin');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          if (showMenuButton) ...[
            IconButton(
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Icons.menu),
              tooltip: 'Menu',
            ),
            const SizedBox(width: 4),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (navItem?.subtitle != null)
                  Text(
                    navItem!.subtitle!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          if (user != null) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  user.fullName,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  user.roles.isEmpty ? user.email : user.roles.join(' · '),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            PopupMenuButton<String>(
              tooltip: 'Account',
              onSelected: (value) async {
                if (value == 'password') {
                  await showChangePasswordDialog(context: context);
                } else if (value == 'signout') {
                  await _signOut(context);
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'password',
                  child: Text('Change password'),
                ),
                PopupMenuItem(value: 'signout', child: Text('Sign out')),
              ],
              child: const Padding(
                padding: EdgeInsets.all(8),
                child: Icon(Icons.account_circle_outlined),
              ),
            ),
            const SizedBox(width: 8),
          ],
          OutlinedButton.icon(
            onPressed: () => _signOut(context),
            icon: const Icon(Icons.logout, size: 18),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}
