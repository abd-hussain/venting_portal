import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/analytics_insights.dart';
import 'package:venting_portal/domain/entities/dashboard_stats.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/analytics/bloc/analytics_bloc.dart';
import 'package:venting_portal/presentation/analytics/bloc/analytics_event.dart';
import 'package:venting_portal/presentation/analytics/bloc/analytics_state.dart';
import 'package:venting_portal/presentation/widgets/looker_studio_panel.dart';
import 'package:venting_portal/theme/app_colors.dart';
import 'package:venting_portal/utils/app_routes.dart';

String _money(double value) => '\$${value.toStringAsFixed(2)}';

String _funnelLabel(String key) {
  return switch (key) {
    'registered_listeners' => 'Registered listeners',
    'approved_listeners' => 'Approved listeners',
    'first_session' => 'Completed a session',
    _ => key.replaceAll('_', ' '),
  };
}

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canRead = session.hasPermission(AdminPermissions.analyticsRead);

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view analytics.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<AnalyticsBloc>()..add(const AnalyticsEvent.started()),
      child: const _AnalyticsView(),
    );
  }
}

class _AnalyticsView extends StatelessWidget {
  const _AnalyticsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnalyticsBloc, AnalyticsState>(
      builder: (context, state) {
        final loading =
            state.status == ProcessStatus.loading &&
            state.summary == null &&
            state.funnels == null &&
            state.inviteStats == null &&
            state.gaConfig == null;

        return ColoredBox(
          color: AppColors.background,
          child: loading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: () async {
                    context.read<AnalyticsBloc>().add(
                      const AnalyticsEvent.refreshRequested(),
                    );
                    await context.read<AnalyticsBloc>().stream.firstWhere(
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
                                  'Analytics',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineSmall,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Server KPIs, listener funnel, invite stats, and GA4 (A66, A95–A97).',
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => context.go(AppRoutes.dashboard),
                            child: const Text('Ops dashboard'),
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
                                  .read<AnalyticsBloc>()
                                  .add(const AnalyticsEvent.refreshRequested()),
                              icon: const Icon(Icons.refresh),
                            ),
                        ],
                      ),
                      if (state.status == ProcessStatus.error &&
                          state.summary == null &&
                          state.funnels == null) ...[
                        const SizedBox(height: 24),
                        _ErrorBanner(
                          message: state.errorMessage ?? 'Failed to load.',
                          onRetry: () => context.read<AnalyticsBloc>().add(
                            const AnalyticsEvent.refreshRequested(),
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
                        if (state.summary != null) ...[
                          const SizedBox(height: 20),
                          _KpiGrid(summary: state.summary!),
                        ],
                        if (state.funnels != null) ...[
                          const SizedBox(height: 16),
                          _SectionCard(
                            title: 'Listener funnel',
                            subtitle:
                                'Registration → approved → first completed session',
                            child: _FunnelPanel(funnels: state.funnels!),
                          ),
                        ],
                        if (state.inviteStats != null) ...[
                          const SizedBox(height: 16),
                          _SectionCard(
                            title: 'Invite program',
                            subtitle:
                                'Invite codes and conversion funnel (A66)',
                            child: _InviteStatsPanel(stats: state.inviteStats!),
                          ),
                        ],
                        if (state.gaConfig != null) ...[
                          const SizedBox(height: 16),
                          _SectionCard(
                            title: 'Google Analytics 4',
                            subtitle:
                                'Measurement ID from A97 (env or app config)',
                            child: _GaPanel(config: state.gaConfig!),
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class _KpiGrid extends StatelessWidget {
  const _KpiGrid({required this.summary});

  final OverviewStats summary;

  @override
  Widget build(BuildContext context) {
    final items = [
      (label: 'Users', value: '${summary.users}', icon: Icons.people_outline),
      (
        label: 'Sessions today',
        value: '${summary.sessionsToday}',
        icon: Icons.event_available_outlined,
      ),
      (label: 'GMV', value: _money(summary.gmv), icon: Icons.payments_outlined),
      (
        label: 'Pending reviews',
        value: '${summary.pendingReviews}',
        icon: Icons.how_to_reg_outlined,
      ),
      (
        label: 'Open reports',
        value: '${summary.openReports}',
        icon: Icons.shield_outlined,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1100
            ? 5
            : width >= 800
            ? 3
            : width >= 520
            ? 2
            : 1;
        final tileWidth = (width - (12.0 * (columns - 1))) / columns;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final item in items)
              SizedBox(
                width: tileWidth,
                child: Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(item.icon, color: AppColors.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.label,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: AppColors.textSecondary),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.value,
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _FunnelPanel extends StatelessWidget {
  const _FunnelPanel({required this.funnels});

  final AnalyticsFunnels funnels;

  @override
  Widget build(BuildContext context) {
    final stages = funnels.stages;
    if (stages.isEmpty) {
      return Text(
        'No funnel data.',
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
      );
    }

    final maxCount = stages
        .map((s) => s.count)
        .fold<int>(1, (a, b) => a > b ? a : b);

    return Column(
      children: [
        for (var i = 0; i < stages.length; i++) ...[
          if (i > 0)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  const SizedBox(width: 8),
                  Icon(
                    Icons.arrow_downward,
                    size: 16,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    stages[i].conversionFromPrevious == null
                        ? 'Next stage'
                        : '${stages[i].conversionFromPrevious!.toStringAsFixed(1)}% from previous',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          _FunnelStageRow(stage: stages[i], maxCount: maxCount),
        ],
      ],
    );
  }
}

class _FunnelStageRow extends StatelessWidget {
  const _FunnelStageRow({required this.stage, required this.maxCount});

  final FunnelStage stage;
  final int maxCount;

  @override
  Widget build(BuildContext context) {
    final fraction = maxCount == 0 ? 0.0 : stage.count / maxCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                _funnelLabel(stage.key),
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              '${stage.count}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: fraction.clamp(0.0, 1.0),
            minHeight: 12,
            backgroundColor: AppColors.primarySoft,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}

class _InviteStatsPanel extends StatelessWidget {
  const _InviteStatsPanel({required this.stats});

  final InviteStats stats;

  @override
  Widget build(BuildContext context) {
    final conversionPct = (stats.conversionRate * 100).toStringAsFixed(1);
    final tiles = [
      ('Invite codes', '${stats.inviteCodes}'),
      ('Total invites', '${stats.totalInvites}'),
      ('Pending', '${stats.pending}'),
      ('Joined', '${stats.joined}'),
      ('First session', '${stats.firstSession}'),
      ('Booked call', '${stats.bookedCall}'),
      ('Converted', '${stats.convertedInvites}'),
      ('Points earned', '${stats.pointsEarned}'),
      ('Conversion', '$conversionPct%'),
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        for (final tile in tiles)
          SizedBox(
            width: 160,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.primarySoft.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tile.$1,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      tile.$2,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _GaPanel extends StatelessWidget {
  const _GaPanel({required this.config});

  final GaEmbedConfig config;

  @override
  Widget build(BuildContext context) {
    final id = config.measurementId.trim();
    final configured = id.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(
              configured ? Icons.check_circle_outline : Icons.info_outline,
              color: configured ? AppColors.success : AppColors.textSecondary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                configured
                    ? 'GA4 measurement ID is configured for this environment.'
                    : 'No measurement ID yet. Set GA4_MEASUREMENT_ID or app config key ga4_measurement_id.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (configured)
          InputDecorator(
            decoration: const InputDecoration(
              labelText: 'Measurement ID',
              border: OutlineInputBorder(),
            ),
            child: Row(
              children: [
                Expanded(
                  child: SelectableText(
                    id,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Copy',
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: id));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Measurement ID copied')),
                      );
                    }
                  },
                  icon: const Icon(Icons.copy, size: 18),
                ),
              ],
            ),
          )
        else
          Text(
            'Deep product trends stay on the ops dashboard. GA4 powers portal page views once the web tag is injected.',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
          ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () async {
                const url = 'https://analytics.google.com/';
                await Clipboard.setData(const ClipboardData(text: url));
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('GA4 URL copied — open in a new tab'),
                    ),
                  );
                }
              },
              icon: const Icon(Icons.link, size: 18),
              label: const Text('Copy GA4 link'),
            ),
            OutlinedButton.icon(
              onPressed: () => context.go(AppRoutes.dashboard),
              icon: const Icon(Icons.dashboard_outlined, size: 18),
              label: const Text('Ops KPIs'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        LookerStudioPanel(embedUrl: config.lookerStudioUrl, measurementId: id),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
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
      color: AppColors.error.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.error_outline, color: AppColors.error),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
            FilledButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
