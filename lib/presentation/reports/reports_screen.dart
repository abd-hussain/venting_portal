import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/moderation_action.dart';
import 'package:venting_portal/domain/entities/session_feedback.dart';
import 'package:venting_portal/domain/entities/session_rating.dart';
import 'package:venting_portal/domain/entities/session_report.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/report_enums.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/reports/bloc/reports_bloc.dart';
import 'package:venting_portal/presentation/reports/bloc/reports_event.dart';
import 'package:venting_portal/presentation/reports/bloc/reports_state.dart';
import 'package:venting_portal/presentation/reports/widgets/report_dialogs.dart';
import 'package:venting_portal/presentation/widgets/role_empty_state.dart';
import 'package:venting_portal/theme/app_colors.dart';

String _formatDateTime(DateTime value) {
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  return '$y-$m-$d $hh:$mm';
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final canTriage = diContainer<SessionService>().hasPermission(
      AdminPermissions.reportsTriage,
    );

    if (!canTriage) {
      return const Center(
        child: Text('You do not have permission to triage reports.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<ReportsBloc>()..add(const ReportsEvent.started()),
      child: const _ReportsView(),
    );
  }
}

class _ReportsView extends StatelessWidget {
  const _ReportsView();

  @override
  Widget build(BuildContext context) {
    final canModerate = diContainer<SessionService>().hasPermission(
      AdminPermissions.usersWrite,
    );

    return BlocConsumer<ReportsBloc, ReportsState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.actionErrorMessage != current.actionErrorMessage,
      listener: (context, state) {
        if (state.actionErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.actionErrorMessage!),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<ReportsBloc>().add(const ReportsEvent.clearMessages());
          return;
        }
        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<ReportsBloc>().add(const ReportsEvent.clearMessages());
        }
      },
      builder: (context, state) {
        final isBusy = state.actionStatus == ProcessStatus.loading;

        return ColoredBox(
          color: AppColors.background,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Triage session reports and apply safety actions.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy
                          ? null
                          : () => context.read<ReportsBloc>().add(
                              const ReportsEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    if (canModerate) ...[
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: isBusy
                            ? null
                            : () => _openModeration(context),
                        icon: const Icon(Icons.gavel_outlined),
                        label: const Text('Moderate user'),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 0, label: Text('Reports')),
                      ButtonSegment(value: 1, label: Text('Low ratings')),
                      ButtonSegment(value: 2, label: Text('Feedback')),
                    ],
                    selected: {state.tabIndex},
                    onSelectionChanged: (values) {
                      context.read<ReportsBloc>().add(
                        ReportsEvent.tabChanged(values.first),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: _buildBody(context, state, isBusy, canModerate),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(
    BuildContext context,
    ReportsState state,
    bool isBusy,
    bool canModerate,
  ) {
    if (state.status == ProcessStatus.loading &&
        state.reports.isEmpty &&
        state.ratings.isEmpty &&
        state.feedback.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error &&
        state.reports.isEmpty &&
        state.ratings.isEmpty &&
        state.feedback.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              state.errorMessage ?? 'Failed to load reports.',
              style: const TextStyle(color: AppColors.error),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<ReportsBloc>().add(
                const ReportsEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    return switch (state.tabIndex) {
      1 => _RatingsList(ratings: state.ratings),
      2 => _FeedbackList(feedback: state.feedback),
      _ => _ReportsWorkspace(
        state: state,
        isBusy: isBusy,
        canModerate: canModerate,
      ),
    };
  }

  Future<void> _openModeration(
    BuildContext context, {
    SessionReport? report,
  }) async {
    final result = await showModerationDialog(
      context: context,
      relatedReportId: report?.id,
      suggestedUserId: report?.reporterUserId,
      contextLabel: report == null
          ? null
          : 'Report ${report.id} · reported role: ${report.reportedRole} · '
                'session ${report.sessionId}. Suggested ID is the reporter — '
                'replace with the reported user if needed.',
    );
    if (result == null || !context.mounted) {
      return;
    }

    context.read<ReportsBloc>().add(
      ReportsEvent.moderateRequested(
        userId: result.userId,
        action: result.action,
        reason: result.reason,
        endsAt: result.endsAt,
        relatedReportId: report?.id,
      ),
    );
  }
}

class _ReportsWorkspace extends StatelessWidget {
  const _ReportsWorkspace({
    required this.state,
    required this.isBusy,
    required this.canModerate,
  });

  final ReportsState state;
  final bool isBusy;
  final bool canModerate;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 1100;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              '${state.reportsTotal} report${state.reportsTotal == 1 ? '' : 's'}',
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 8),
            ...[null, ...ReportStatus.values].map((status) {
              final selected = state.statusFilter == status;
              final label = status?.label ?? 'All';
              return FilterChip(
                label: Text(label),
                selected: selected,
                onSelected: (_) {
                  context.read<ReportsBloc>().add(
                    ReportsEvent.statusFilterChanged(status),
                  );
                },
              );
            }),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      flex: 5,
                      child: _ReportsList(
                        reports: state.reports,
                        selectedId: state.selectedReportId,
                        hasMore: state.reportsHasMore,
                        isBusy: isBusy,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 4,
                      child: _ReportDetailPanel(
                        report: state.selectedReport,
                        moderationHistory: state.moderationHistory,
                        moderationUserId: state.moderationUserId,
                        isBusy: isBusy,
                        canModerate: canModerate,
                      ),
                    ),
                  ],
                )
              : _ReportsList(
                  reports: state.reports,
                  selectedId: state.selectedReportId,
                  hasMore: state.reportsHasMore,
                  isBusy: isBusy,
                  onOpenDetail: (report) => _showMobileDetail(
                    context,
                    report,
                    state,
                    isBusy,
                    canModerate,
                  ),
                ),
        ),
      ],
    );
  }

  Future<void> _showMobileDetail(
    BuildContext context,
    SessionReport report,
    ReportsState state,
    bool isBusy,
    bool canModerate,
  ) async {
    context.read<ReportsBloc>().add(ReportsEvent.reportSelected(report.id));
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      builder: (sheetContext) {
        return BlocProvider.value(
          value: context.read<ReportsBloc>(),
          child: SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.85,
            child: BlocBuilder<ReportsBloc, ReportsState>(
              builder: (context, latest) {
                return _ReportDetailPanel(
                  report: latest.selectedReport ?? report,
                  moderationHistory: latest.moderationHistory,
                  moderationUserId: latest.moderationUserId,
                  isBusy: latest.actionStatus == ProcessStatus.loading,
                  canModerate: canModerate,
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _ReportsList extends StatelessWidget {
  const _ReportsList({
    required this.reports,
    required this.selectedId,
    required this.hasMore,
    required this.isBusy,
    this.onOpenDetail,
  });

  final List<SessionReport> reports;
  final String? selectedId;
  final bool hasMore;
  final bool isBusy;
  final ValueChanged<SessionReport>? onOpenDetail;

  @override
  Widget build(BuildContext context) {
    if (reports.isEmpty) {
      return const RoleEmptyState(
        module: 'reports',
        message: 'No reports for this filter.',
        icon: Icons.flag_outlined,
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: ListView.separated(
        itemCount: reports.length + (hasMore ? 1 : 0),
        separatorBuilder: (_, _) =>
            const Divider(height: 1, color: AppColors.border),
        itemBuilder: (context, index) {
          if (index >= reports.length) {
            return TextButton(
              onPressed: isBusy
                  ? null
                  : () => context.read<ReportsBloc>().add(
                      const ReportsEvent.loadMoreReports(),
                    ),
              child: const Text('Load more'),
            );
          }

          final report = reports[index];
          final selected = report.id == selectedId;

          return ListTile(
            selected: selected,
            selectedTileColor: AppColors.primarySoft,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    report.reason,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                _StatusChip(status: report.reportStatus),
              ],
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'Role ${report.reportedRole} · Session ${report.sessionId}\n'
                '${_formatDateTime(report.createdAt)}',
              ),
            ),
            isThreeLine: true,
            onTap: () {
              context.read<ReportsBloc>().add(
                ReportsEvent.reportSelected(report.id),
              );
              onOpenDetail?.call(report);
            },
          );
        },
      ),
    );
  }
}

class _ReportDetailPanel extends StatelessWidget {
  const _ReportDetailPanel({
    required this.report,
    required this.moderationHistory,
    required this.moderationUserId,
    required this.isBusy,
    required this.canModerate,
  });

  final SessionReport? report;
  final List<ModerationAction> moderationHistory;
  final String? moderationUserId;
  final bool isBusy;
  final bool canModerate;

  @override
  Widget build(BuildContext context) {
    if (report == null) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: const Center(child: Text('Select a report to review details.')),
      );
    }

    final item = report!;
    final currentAdminId = diContainer<SessionService>().user?.id;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Report detail',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              _StatusChip(status: item.reportStatus),
            ],
          ),
          const SizedBox(height: 16),
          _DetailRow(label: 'Report ID', value: item.id, copyable: true),
          _DetailRow(label: 'Session', value: item.sessionId, copyable: true),
          _DetailRow(
            label: 'Reporter',
            value: item.reporterUserId,
            copyable: true,
          ),
          _DetailRow(label: 'Reported role', value: item.reportedRole),
          _DetailRow(label: 'Reason', value: item.reason),
          if (item.details != null && item.details!.isNotEmpty)
            _DetailRow(label: 'Details', value: item.details!),
          _DetailRow(
            label: 'Assigned admin',
            value: item.assignedAdminId ?? 'Unassigned',
          ),
          _DetailRow(label: 'Created', value: _formatDateTime(item.createdAt)),
          if (item.resolvedAt != null)
            _DetailRow(
              label: 'Resolved',
              value: _formatDateTime(item.resolvedAt!),
            ),
          if (item.resolutionNote != null && item.resolutionNote!.isNotEmpty)
            _DetailRow(label: 'Resolution note', value: item.resolutionNote!),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: isBusy
                    ? null
                    : () => _update(context, item, currentAdminId),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Update'),
              ),
              if (canModerate)
                OutlinedButton.icon(
                  onPressed: isBusy ? null : () => _moderate(context, item),
                  icon: const Icon(Icons.gavel_outlined),
                  label: const Text('Moderate'),
                ),
              OutlinedButton.icon(
                onPressed: isBusy
                    ? null
                    : () => context.read<ReportsBloc>().add(
                        ReportsEvent.loadModerationHistory(item.reporterUserId),
                      ),
                icon: const Icon(Icons.history),
                label: const Text('Reporter history'),
              ),
              if (currentAdminId != null &&
                  item.assignedAdminId != currentAdminId)
                OutlinedButton.icon(
                  onPressed: isBusy
                      ? null
                      : () => context.read<ReportsBloc>().add(
                          ReportsEvent.updateReportRequested(
                            reportId: item.id,
                            assignedAdminId: currentAdminId,
                          ),
                        ),
                  icon: const Icon(Icons.person_add_alt),
                  label: const Text('Assign to me'),
                ),
            ],
          ),
          if (moderationUserId != null) ...[
            const SizedBox(height: 24),
            Text(
              'Moderation history · $moderationUserId',
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            if (moderationHistory.isEmpty)
              const Text('No moderation actions for this user.')
            else
              ...moderationHistory.map(
                (action) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    title: Text(
                      '${action.actionType.label} · ${_formatDateTime(action.createdAt)}',
                    ),
                    subtitle: Text(action.reason),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Future<void> _update(
    BuildContext context,
    SessionReport report,
    String? currentAdminId,
  ) async {
    final result = await showUpdateReportDialog(
      context: context,
      report: report,
    );
    if (result == null || !context.mounted) {
      return;
    }

    context.read<ReportsBloc>().add(
      ReportsEvent.updateReportRequested(
        reportId: report.id,
        status: result.status,
        resolutionNote: result.resolutionNote,
        assignedAdminId: result.assignToMe ? currentAdminId : null,
      ),
    );
  }

  Future<void> _moderate(BuildContext context, SessionReport report) async {
    final result = await showModerationDialog(
      context: context,
      relatedReportId: report.id,
      suggestedUserId: report.reporterUserId,
      contextLabel:
          'Reported role: ${report.reportedRole}. Suggested ID is the reporter.',
    );
    if (result == null || !context.mounted) {
      return;
    }

    context.read<ReportsBloc>().add(
      ReportsEvent.moderateRequested(
        userId: result.userId,
        action: result.action,
        reason: result.reason,
        endsAt: result.endsAt,
        relatedReportId: report.id,
      ),
    );
  }
}

class _RatingsList extends StatelessWidget {
  const _RatingsList({required this.ratings});

  final List<SessionRating> ratings;

  @override
  Widget build(BuildContext context) {
    if (ratings.isEmpty) {
      return const Center(child: Text('No low ratings (≤ 2 stars).'));
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: ListView.separated(
        itemCount: ratings.length,
        separatorBuilder: (_, _) =>
            const Divider(height: 1, color: AppColors.border),
        itemBuilder: (context, index) {
          final rating = ratings[index];
          return ListTile(
            title: Text('${rating.stars}★ · Session ${rating.sessionId}'),
            subtitle: Text(
              'Ventor ${rating.ventorId} · Listener ${rating.listenerId}\n'
              '${rating.review ?? 'No review'} · ${_formatDateTime(rating.createdAt)}',
            ),
            isThreeLine: true,
          );
        },
      ),
    );
  }
}

class _FeedbackList extends StatelessWidget {
  const _FeedbackList({required this.feedback});

  final List<SessionFeedback> feedback;

  @override
  Widget build(BuildContext context) {
    if (feedback.isEmpty) {
      return const Center(child: Text('No listener feedback yet.'));
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: ListView.separated(
        itemCount: feedback.length,
        separatorBuilder: (_, _) =>
            const Divider(height: 1, color: AppColors.border),
        itemBuilder: (context, index) {
          final item = feedback[index];
          return ListTile(
            title: Text('${item.stars}★ · Session ${item.sessionId}'),
            subtitle: Text(
              'Felt heard: ${item.feltHeard ? 'yes' : 'no'} · '
              'Talk again: ${item.talkAgain ? 'yes' : 'no'}\n'
              '${_formatDateTime(item.createdAt)}',
            ),
            isThreeLine: true,
          );
        },
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.copyable = false,
  });

  final String label;
  final String value;
  final bool copyable;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(child: SelectableText(value)),
          if (copyable)
            IconButton(
              tooltip: 'Copy',
              visualDensity: VisualDensity.compact,
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: value));
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('Copied')));
                }
              },
              icon: const Icon(Icons.copy, size: 16),
            ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final ReportStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      ReportStatus.open => AppColors.error,
      ReportStatus.reviewed => AppColors.primaryDark,
      ReportStatus.closed => AppColors.success,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
