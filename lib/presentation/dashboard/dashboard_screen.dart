import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/dashboard_stats.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/stats_enums.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/dashboard/bloc/dashboard_bloc.dart';
import 'package:venting_portal/presentation/dashboard/bloc/dashboard_event.dart';
import 'package:venting_portal/presentation/dashboard/bloc/dashboard_state.dart';
import 'package:venting_portal/theme/app_colors.dart';
import 'package:venting_portal/utils/app_routes.dart';

String _formatDate(DateTime value) {
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

String _formatShortDate(DateTime value) {
  final local = value.toLocal();
  return '${local.month}/${local.day}';
}

String _money(double value) => '\$${value.toStringAsFixed(2)}';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canRead = session.hasPermission(AdminPermissions.analyticsRead);
    final name = session.user?.fullName;

    if (!canRead) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            name == null
                ? 'You do not have permission to view dashboard analytics.'
                : 'Welcome, $name. Analytics permission is required for KPIs.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<DashboardBloc>()..add(const DashboardEvent.started()),
      child: _DashboardView(welcomeName: name),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView({this.welcomeName});

  final String? welcomeName;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        final loading =
            state.status == ProcessStatus.loading && state.overview == null;

        return ColoredBox(
          color: AppColors.background,
          child: loading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: () async {
                    context.read<DashboardBloc>().add(
                      const DashboardEvent.refreshRequested(),
                    );
                    await context.read<DashboardBloc>().stream.firstWhere(
                      (s) => s.status != ProcessStatus.loading,
                    );
                  },
                  child: ListView(
                    padding: const EdgeInsets.all(24),
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  welcomeName == null
                                      ? 'Dashboard'
                                      : 'Welcome, $welcomeName',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineSmall,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Ops KPIs from Postgres (A6–A11). Deep funnels live under Analytics.',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          if (state.status == ProcessStatus.loading)
                            const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          else
                            IconButton(
                              tooltip: 'Refresh',
                              onPressed: () => context
                                  .read<DashboardBloc>()
                                  .add(const DashboardEvent.refreshRequested()),
                              icon: const Icon(Icons.refresh),
                            ),
                        ],
                      ),
                      if (state.status == ProcessStatus.error &&
                          state.overview == null) ...[
                        const SizedBox(height: 24),
                        _ErrorBanner(
                          message: state.errorMessage ?? 'Failed to load.',
                          onRetry: () => context.read<DashboardBloc>().add(
                            const DashboardEvent.refreshRequested(),
                          ),
                        ),
                      ] else ...[
                        if (state.errorMessage != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            'Partial load: ${state.errorMessage}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.primaryDark),
                          ),
                        ],
                        const SizedBox(height: 20),
                        if (state.overview != null)
                          _KpiGrid(overview: state.overview!),
                        const SizedBox(height: 16),
                        _FiltersBar(state: state),
                        const SizedBox(height: 16),
                        _QuickLinks(overview: state.overview),
                        const SizedBox(height: 20),
                        if (state.users != null) ...[
                          _SectionCard(
                            title: 'User signups',
                            subtitle:
                                'Active ${state.users!.active} · Suspended ${state.users!.suspended}',
                            child: _UsersTrend(stats: state.users!),
                          ),
                          const SizedBox(height: 16),
                        ],
                        if (state.sessions != null) ...[
                          _SectionCard(
                            title: 'Sessions',
                            subtitle: 'Booked outcomes over the selected range',
                            child: _SessionsTrend(stats: state.sessions!),
                          ),
                          const SizedBox(height: 16),
                        ],
                        if (state.revenue != null) ...[
                          _SectionCard(
                            title: 'Revenue',
                            subtitle:
                                'Payments ${_money(state.revenue!.payments)} · Tips ${_money(state.revenue!.tips)} · Refunds ${_money(state.revenue!.refunds)} · Discounts ${_money(state.revenue!.discounts)}',
                            child: _RevenueTrend(stats: state.revenue!),
                          ),
                          const SizedBox(height: 16),
                        ],
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final wide = constraints.maxWidth >= 900;
                            final listeners = state.listeners == null
                                ? null
                                : _SectionCard(
                                    title: 'Listeners',
                                    subtitle:
                                        '${state.listeners!.online} online now',
                                    child: _ListenerPanels(
                                      stats: state.listeners!,
                                    ),
                                  );
                            final wellness = state.wellness == null
                                ? null
                                : _SectionCard(
                                    title: 'Wellness check-ins',
                                    subtitle:
                                        '${state.wellness!.total} aggregated responses',
                                    child: _NamedBars(
                                      items: state.wellness!.distribution,
                                    ),
                                  );

                            if (!wide) {
                              return Column(
                                children: [
                                  ?listeners,
                                  if (listeners != null && wellness != null)
                                    const SizedBox(height: 16),
                                  ?wellness,
                                ],
                              );
                            }

                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (listeners != null)
                                  Expanded(child: listeners),
                                if (listeners != null && wellness != null)
                                  const SizedBox(width: 16),
                                if (wellness != null) Expanded(child: wellness),
                              ],
                            );
                          },
                        ),
                      ],
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class _FiltersBar extends StatelessWidget {
  const _FiltersBar({required this.state});

  final DashboardState state;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        OutlinedButton.icon(
          onPressed: () => _pickRange(context),
          icon: const Icon(Icons.date_range),
          label: Text('${_formatDate(state.from)} → ${_formatDate(state.to)}'),
        ),
        SegmentedButton<StatsGranularity>(
          segments: [
            for (final g in StatsGranularity.values)
              ButtonSegment(value: g, label: Text(g.label)),
          ],
          selected: {state.granularity},
          onSelectionChanged: (values) {
            context.read<DashboardBloc>().add(
              DashboardEvent.granularityChanged(values.first),
            );
          },
        ),
      ],
    );
  }

  Future<void> _pickRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 1)),
      initialDateRange: DateTimeRange(start: state.from, end: state.to),
    );
    if (picked == null || !context.mounted) {
      return;
    }
    context.read<DashboardBloc>().add(
      DashboardEvent.rangeChanged(from: picked.start, to: picked.end),
    );
  }
}

class _QuickLinks extends StatelessWidget {
  const _QuickLinks({this.overview});

  final OverviewStats? overview;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ActionChip(
          avatar: const Icon(Icons.how_to_reg_outlined, size: 18),
          label: Text(
            'Reviews${overview == null ? '' : ' (${overview!.pendingReviews})'}',
          ),
          onPressed: () => context.go(AppRoutes.reviews),
        ),
        ActionChip(
          avatar: const Icon(Icons.shield_outlined, size: 18),
          label: Text(
            'Reports${overview == null ? '' : ' (${overview!.openReports})'}',
          ),
          onPressed: () => context.go(AppRoutes.reports),
        ),
        ActionChip(
          avatar: const Icon(Icons.people_outline, size: 18),
          label: const Text('Users'),
          onPressed: () => context.go(AppRoutes.users),
        ),
        ActionChip(
          avatar: const Icon(Icons.event_note_outlined, size: 18),
          label: const Text('Sessions'),
          onPressed: () => context.go(AppRoutes.sessions),
        ),
      ],
    );
  }
}

class _KpiGrid extends StatelessWidget {
  const _KpiGrid({required this.overview});

  final OverviewStats overview;

  @override
  Widget build(BuildContext context) {
    final lifecycle = overview.userLifecycle;
    final cards = [
      if (lifecycle != null) ...[
        _KpiCard(
          label: 'Registrations',
          value: '${lifecycle.registrations.allTime}',
          subtitle: 'This month: ${lifecycle.registrations.thisMonth}',
          icon: Icons.person_add_alt_1_outlined,
        ),
        _KpiCard(
          label: 'Account deletions',
          value: '${lifecycle.accountDeletions.allTime}',
          subtitle: 'This month: ${lifecycle.accountDeletions.thisMonth}',
          icon: Icons.person_off_outlined,
          accent: lifecycle.accountDeletions.thisMonth > 0
              ? AppColors.error
              : null,
        ),
        _KpiCard(
          label: 'Net growth (month)',
          value: '${lifecycle.netThisMonth}',
          subtitle: 'Registrations − deletions',
          icon: Icons.trending_up,
          accent: lifecycle.netThisMonth >= 0
              ? AppColors.success
              : AppColors.error,
        ),
      ],
      _KpiCard(
        label: 'Users',
        value: '${overview.users}',
        icon: Icons.people_outline,
      ),
      _KpiCard(
        label: 'Sessions today',
        value: '${overview.sessionsToday}',
        icon: Icons.event_note_outlined,
      ),
      _KpiCard(
        label: 'GMV',
        value: _money(overview.gmv),
        icon: Icons.payments_outlined,
      ),
      _KpiCard(
        label: 'Pending reviews',
        value: '${overview.pendingReviews}',
        icon: Icons.how_to_reg_outlined,
        accent: overview.pendingReviews > 0 ? AppColors.primaryDark : null,
      ),
      _KpiCard(
        label: 'Open reports',
        value: '${overview.openReports}',
        icon: Icons.shield_outlined,
        accent: overview.openReports > 0 ? AppColors.error : null,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final crossAxisCount = width >= 1100
            ? 4
            : width >= 800
            ? 3
            : width >= 520
            ? 2
            : 1;
        return GridView.count(
          crossAxisCount: crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: lifecycle != null ? 2.0 : 2.2,
          children: cards,
        );
      },
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.icon,
    this.subtitle,
    this.accent,
  });

  final String label;
  final String value;
  final IconData icon;
  final String? subtitle;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final color = accent ?? AppColors.primary;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child, this.subtitle});

  final String title;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle!,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ],
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _UsersTrend extends StatelessWidget {
  const _UsersTrend({required this.stats});

  final UsersStats stats;

  @override
  Widget build(BuildContext context) {
    if (stats.items.isEmpty) {
      return const Text('No signup data in this range.');
    }
    final max = stats.items
        .map((e) => e.total)
        .fold<int>(0, (a, b) => a > b ? a : b)
        .clamp(1, 1 << 30);
    return Column(
      children: [
        for (final item in stats.items)
          _StackedBarRow(
            label: _formatShortDate(item.period),
            segments: [
              _BarSegment(
                value: item.ventors / max,
                color: AppColors.primary,
                tooltip: 'Ventors ${item.ventors}',
              ),
              _BarSegment(
                value: item.listeners / max,
                color: AppColors.primaryDark,
                tooltip: 'Listeners ${item.listeners}',
              ),
            ],
            trailing: '${item.total}',
          ),
        const SizedBox(height: 8),
        const _Legend(
          items: [
            (AppColors.primary, 'Ventors'),
            (AppColors.primaryDark, 'Listeners'),
          ],
        ),
      ],
    );
  }
}

class _SessionsTrend extends StatelessWidget {
  const _SessionsTrend({required this.stats});

  final SessionsStats stats;

  @override
  Widget build(BuildContext context) {
    if (stats.items.isEmpty) {
      return const Text('No session data in this range.');
    }
    final max = stats.items
        .map((e) => e.total)
        .fold<int>(0, (a, b) => a > b ? a : b)
        .clamp(1, 1 << 30);
    return Column(
      children: [
        for (final item in stats.items)
          _StackedBarRow(
            label: _formatShortDate(item.period),
            segments: [
              _BarSegment(
                value: item.completed / max,
                color: AppColors.success,
                tooltip: 'Completed ${item.completed}',
              ),
              _BarSegment(
                value: item.cancelled / max,
                color: AppColors.error,
                tooltip: 'Cancelled ${item.cancelled}',
              ),
              _BarSegment(
                value: item.missed / max,
                color: AppColors.primaryDark,
                tooltip: 'Missed ${item.missed}',
              ),
              _BarSegment(
                value: (item.upcoming + item.live) / max,
                color: AppColors.primaryLight,
                tooltip: 'Upcoming/live ${item.upcoming + item.live}',
              ),
            ],
            trailing: '${item.total}',
          ),
        const SizedBox(height: 8),
        const _Legend(
          items: [
            (AppColors.success, 'Completed'),
            (AppColors.error, 'Cancelled'),
            (AppColors.primaryDark, 'Missed'),
            (AppColors.primaryLight, 'Upcoming/live'),
          ],
        ),
      ],
    );
  }
}

class _RevenueTrend extends StatelessWidget {
  const _RevenueTrend({required this.stats});

  final RevenueStats stats;

  @override
  Widget build(BuildContext context) {
    if (stats.items.isEmpty) {
      return const Text('No revenue data in this range.');
    }
    final max = stats.items
        .map((e) => e.payments + e.tips)
        .fold<double>(0, (a, b) => a > b ? a : b)
        .clamp(1, double.maxFinite);
    return Column(
      children: [
        for (final item in stats.items)
          _StackedBarRow(
            label: _formatShortDate(item.period),
            segments: [
              _BarSegment(
                value: item.payments / max,
                color: AppColors.primary,
                tooltip: 'Payments ${_money(item.payments)}',
              ),
              _BarSegment(
                value: item.tips / max,
                color: AppColors.success,
                tooltip: 'Tips ${_money(item.tips)}',
              ),
            ],
            trailing: _money(item.payments + item.tips),
          ),
        const SizedBox(height: 8),
        const _Legend(
          items: [(AppColors.primary, 'Payments'), (AppColors.success, 'Tips')],
        ),
      ],
    );
  }
}

class _ListenerPanels extends StatelessWidget {
  const _ListenerPanels({required this.stats});

  final ListenerStats stats;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Approval funnel', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        _NamedBars(items: stats.approvalFunnel),
        const SizedBox(height: 16),
        Text('By tier', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        _NamedBars(items: stats.byTier),
        const SizedBox(height: 16),
        Text('By country', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        _NamedBars(items: stats.byCountry),
      ],
    );
  }
}

class _NamedBars extends StatelessWidget {
  const _NamedBars({required this.items});

  final List<StatNamedCount> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Text(
        'No data.',
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
      );
    }
    final max = items
        .map((e) => e.count)
        .fold<int>(0, (a, b) => a > b ? a : b)
        .clamp(1, 1 << 30);
    return Column(
      children: [
        for (final item in items)
          _StackedBarRow(
            label: item.name,
            segments: [
              _BarSegment(
                value: item.count / max,
                color: AppColors.primary,
                tooltip: '${item.name} ${item.count}',
              ),
            ],
            trailing: '${item.count}',
          ),
      ],
    );
  }
}

class _BarSegment {
  const _BarSegment({
    required this.value,
    required this.color,
    required this.tooltip,
  });

  final double value;
  final Color color;
  final String tooltip;
}

class _StackedBarRow extends StatelessWidget {
  const _StackedBarRow({
    required this.label,
    required this.segments,
    required this.trailing,
  });

  final String label;
  final List<_BarSegment> segments;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                height: 14,
                child: Row(
                  children: [
                    for (final segment in segments)
                      if (segment.value > 0)
                        Flexible(
                          flex: (segment.value * 1000).round().clamp(1, 1000),
                          child: Tooltip(
                            message: segment.tooltip,
                            child: ColoredBox(color: segment.color),
                          ),
                        ),
                    Flexible(
                      flex:
                          (1000 -
                                  segments
                                      .map((e) => (e.value * 1000).round())
                                      .fold<int>(0, (a, b) => a + b))
                              .clamp(0, 1000),
                      child: const ColoredBox(color: Color(0xFFEDE7F5)),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 64,
            child: Text(
              trailing,
              textAlign: TextAlign.end,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.items});

  final List<(Color, String)> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 4,
      children: [
        for (final item in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: item.$1,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 4),
              Text(item.$2, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
      ],
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(message),
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
