import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/theme/app_colors.dart';
import 'package:venting_portal/utils/app_routes.dart';

class RoleEmptyState extends StatelessWidget {
  const RoleEmptyState({
    required this.module,
    this.message,
    this.icon = Icons.inbox_outlined,
    super.key,
  });

  /// Logical module key: reviews, reports, payouts, users, sessions, etc.
  final String module;
  final String? message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final roles = session.user?.roles ?? const <String>[];
    final guidance = _guidanceFor(
      module: module,
      roles: roles,
      permissions: session.user?.permissions ?? const [],
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: AppColors.textSecondary),
              const SizedBox(height: 12),
              Text(
                message ?? guidance.title,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                guidance.body,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              if (guidance.ctaRoute != null && guidance.ctaLabel != null) ...[
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () => context.go(guidance.ctaRoute!),
                  child: Text(guidance.ctaLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static ({String title, String body, String? ctaLabel, String? ctaRoute})
  _guidanceFor({
    required String module,
    required List<String> roles,
    required List<String> permissions,
  }) {
    final isFinance =
        roles.any((r) => r.contains('finance')) ||
        permissions.contains(AdminPermissions.payoutsApprove) ||
        permissions.contains(AdminPermissions.walletAdjust);
    final isOps =
        roles.any((r) => r.contains('ops') || r.contains('super')) ||
        permissions.contains(AdminPermissions.listenersApprove) ||
        permissions.contains(AdminPermissions.reportsTriage);
    final isSupport = roles.any((r) => r.contains('support'));
    final isAnalyst =
        roles.any((r) => r.contains('analyst')) ||
        permissions.contains(AdminPermissions.analyticsRead);

    if (module == 'payouts') {
      if (isFinance) {
        return (
          title: 'No payouts in this queue',
          body:
              'Next: verify pending payouts against listener wallets, then approve with a bank reference or reject with a template reason.',
          ctaLabel: 'Open wallet lookup',
          ctaRoute: AppRoutes.payouts,
        );
      }
      return (
        title: 'Nothing to show',
        body:
            'Finance staff handle payout approvals. Check reports or users if you are on ops/support.',
        ctaLabel: isOps ? 'Open reports' : null,
        ctaRoute: isOps ? AppRoutes.reports : null,
      );
    }

    if (module == 'reviews') {
      return (
        title: 'Review queue is clear',
        body: isOps
            ? 'Next: triage open reports or spot-check recently approved listeners in Users.'
            : 'Listener approvals are handled by ops. Use Analytics if you only need read access.',
        ctaLabel: isOps
            ? 'Open reports'
            : (isAnalyst ? 'Open analytics' : null),
        ctaRoute: isOps
            ? AppRoutes.reports
            : (isAnalyst ? AppRoutes.analytics : null),
      );
    }

    if (module == 'reports') {
      return (
        title: 'No reports match these filters',
        body: isOps || isSupport
            ? 'Next: clear older open reports first, then check low ratings for emerging issues.'
            : 'Safety triage is limited for your role. Use the dashboard for overall health.',
        ctaLabel: 'Open dashboard',
        ctaRoute: AppRoutes.dashboard,
      );
    }

    if (module == 'users') {
      return (
        title: 'No users match',
        body: isSupport
            ? 'Try email search, then add an internal note before any suspension.'
            : 'Broaden filters or open the listener review queue.',
        ctaLabel: isOps ? 'Listener review' : null,
        ctaRoute: isOps ? AppRoutes.reviews : null,
      );
    }

    if (module == 'sessions') {
      return (
        title: 'No sessions found',
        body: isFinance
            ? 'For refunds, search by ventor/listener ID and confirm paid vs already refunded before acting.'
            : 'Adjust status filters or date range, then inspect timeline before cancel/refund.',
        ctaLabel: null,
        ctaRoute: null,
      );
    }

    return (
      title: 'Nothing here yet',
      body: 'Try refreshing or changing filters.',
      ctaLabel: 'Dashboard',
      ctaRoute: AppRoutes.dashboard,
    );
  }
}
