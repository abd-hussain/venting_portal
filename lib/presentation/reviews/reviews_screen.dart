import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/reviews/bloc/reviews_bloc.dart';
import 'package:venting_portal/presentation/reviews/bloc/reviews_event.dart';
import 'package:venting_portal/presentation/reviews/bloc/reviews_state.dart';
import 'package:venting_portal/presentation/reviews/widgets/review_dialogs.dart';
import 'package:venting_portal/presentation/widgets/identity_doc_viewer.dart';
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

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canApprove = session.hasPermission(AdminPermissions.listenersApprove);
    final canReadIdentity = session.hasPermission(
      AdminPermissions.identityRead,
    );

    if (!canApprove) {
      return const Center(
        child: Text('You do not have permission to review listeners.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<ReviewsBloc>()..add(const ReviewsEvent.started()),
      child: _ReviewsView(canReadIdentity: canReadIdentity),
    );
  }
}

class _ReviewsView extends StatelessWidget {
  const _ReviewsView({required this.canReadIdentity});

  final bool canReadIdentity;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReviewsBloc, ReviewsState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.actionErrorMessage != current.actionErrorMessage ||
          (previous.selectedListener == null &&
              current.selectedListener != null),
      listener: (context, state) async {
        if (state.actionErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.actionErrorMessage!),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<ReviewsBloc>().add(const ReviewsEvent.clearMessages());
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<ReviewsBloc>().add(const ReviewsEvent.clearMessages());
        }

        if (state.selectedListener != null) {
          await showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            backgroundColor: AppColors.surface,
            builder: (sheetContext) {
              return BlocProvider.value(
                value: context.read<ReviewsBloc>(),
                child: _ReviewDetailSheet(canReadIdentity: canReadIdentity),
              );
            },
          );
          if (context.mounted) {
            context.read<ReviewsBloc>().add(
              const ReviewsEvent.clearSelectedListener(),
            );
          }
        }
      },
      builder: (context, state) {
        final isBusy = state.actionStatus == ProcessStatus.loading;
        final totalPages = (state.total / state.pageSize).ceil().clamp(1, 9999);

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
                        'Approve or reject listeners waiting in under_review.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy
                          ? null
                          : () => context.read<ReviewsBloc>().add(
                              const ReviewsEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(child: _buildTable(context, state, isBusy)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text(
                      '${state.total} waiting · page ${state.page} of $totalPages',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: state.page > 1
                          ? () => context.read<ReviewsBloc>().add(
                              ReviewsEvent.pageChanged(state.page - 1),
                            )
                          : null,
                      icon: const Icon(Icons.chevron_left),
                    ),
                    IconButton(
                      onPressed: state.page < totalPages
                          ? () => context.read<ReviewsBloc>().add(
                              ReviewsEvent.pageChanged(state.page + 1),
                            )
                          : null,
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTable(BuildContext context, ReviewsState state, bool isBusy) {
    if (state.status == ProcessStatus.loading && state.queue.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.status == ProcessStatus.error && state.queue.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load review queue.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<ReviewsBloc>().add(
                const ReviewsEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    if (state.queue.isEmpty) {
      return const RoleEmptyState(
        module: 'reviews',
        icon: Icons.how_to_reg_outlined,
      );
    }

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: DataTable(
                headingRowColor: WidgetStatePropertyAll(
                  AppColors.primarySoft.withValues(alpha: 0.4),
                ),
                columns: const [
                  DataColumn(label: Text('Submitted')),
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Email')),
                  DataColumn(label: Text('Country')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('')),
                ],
                rows: [
                  for (final item in state.queue)
                    DataRow(
                      cells: [
                        DataCell(Text(_formatDateTime(item.submittedAt))),
                        DataCell(Text(item.fullName)),
                        DataCell(Text(item.email)),
                        DataCell(Text(item.country ?? '—')),
                        DataCell(
                          Text(item.status?.label ?? item.profileStatus),
                        ),
                        DataCell(
                          IconButton(
                            tooltip: 'Review',
                            onPressed: isBusy
                                ? null
                                : () => context.read<ReviewsBloc>().add(
                                    ReviewsEvent.openListenerRequested(item.id),
                                  ),
                            icon: const Icon(Icons.open_in_new),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ReviewDetailSheet extends StatelessWidget {
  const _ReviewDetailSheet({required this.canReadIdentity});

  final bool canReadIdentity;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReviewsBloc, ReviewsState>(
      listenWhen: (previous, current) =>
          previous.selectedListener != null && current.selectedListener == null,
      listener: (context, state) {
        if (Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
      },
      builder: (context, state) {
        final listener = state.selectedListener;
        if (listener == null) {
          return const SizedBox.shrink();
        }

        final isBusy = state.actionStatus == ProcessStatus.loading;

        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: 16,
              bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * 0.9,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          listener.fullName,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  if (state.detailStatus == ProcessStatus.loading)
                    const LinearProgressIndicator(),
                  if (state.detailErrorMessage != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        state.detailErrorMessage!,
                        style: const TextStyle(color: AppColors.error),
                      ),
                    ),
                  Expanded(
                    child: ListView(
                      children: [
                        _DetailRow(
                          label: 'ID',
                          value: listener.id,
                          mono: true,
                          copyable: true,
                        ),
                        _DetailRow(label: 'Email', value: listener.email),
                        _DetailRow(
                          label: 'Status',
                          value:
                              listener.status?.label ?? listener.profileStatus,
                        ),
                        _DetailRow(
                          label: 'Submitted',
                          value: _formatDateTime(listener.submittedAt),
                        ),
                        if (listener.phoneE164 != null)
                          _DetailRow(
                            label: 'Phone',
                            value: listener.phoneE164!,
                          ),
                        if (listener.dateOfBirth != null)
                          _DetailRow(
                            label: 'Date of birth',
                            value: listener.dateOfBirth!,
                          ),
                        if (listener.city != null || listener.country != null)
                          _DetailRow(
                            label: 'Location',
                            value: [
                              if (listener.city != null) listener.city!,
                              if (listener.country != null) listener.country!,
                            ].join(', '),
                          ),
                        if (listener.gender != null)
                          _DetailRow(label: 'Gender', value: listener.gender!),
                        _DetailRow(
                          label: 'Verified',
                          value: listener.isVerified ? 'Yes' : 'No',
                        ),
                        _DetailRow(
                          label: 'Rate / min',
                          value:
                              '\$${listener.ratePerMinute.toStringAsFixed(2)}',
                        ),
                        _DetailRow(
                          label: 'Rating',
                          value:
                              '${listener.rating.toStringAsFixed(1)} (${listener.ratingCount})',
                        ),
                        _DetailRow(
                          label: 'Sessions',
                          value: '${listener.sessionCount}',
                        ),
                        if (listener.aboutMe != null &&
                            listener.aboutMe!.isNotEmpty)
                          _DetailRow(label: 'About', value: listener.aboutMe!),
                        if (listener.bio != null && listener.bio!.isNotEmpty)
                          _DetailRow(label: 'Bio', value: listener.bio!),
                        if (listener.languages.isNotEmpty)
                          _DetailRow(
                            label: 'Languages',
                            value: listener.languages.join(', '),
                          ),
                        if (listener.comfortAreas.isNotEmpty)
                          _DetailRow(
                            label: 'Comfort areas',
                            value: listener.comfortAreas.join(', '),
                          ),
                        if (listener.boundaries.isNotEmpty)
                          _DetailRow(
                            label: 'Boundaries',
                            value: listener.boundaries.join(', '),
                          ),
                        if (listener.lifeExperiences.isNotEmpty)
                          _DetailRow(
                            label: 'Life experiences',
                            value: listener.lifeExperiences
                                .map((e) {
                                  final custom = e['custom_label'];
                                  final id = e['id'];
                                  if (custom is String && custom.isNotEmpty) {
                                    return custom;
                                  }
                                  return '$id';
                                })
                                .join(', '),
                          ),
                        if (listener.rejectionReason != null)
                          _DetailRow(
                            label: 'Rejection reason',
                            value: listener.rejectionReason!,
                          ),
                        if (listener.stepsToRefill.isNotEmpty)
                          _DetailRow(
                            label: 'Steps to refill',
                            value: listener.stepsToRefill.join(', '),
                          ),
                        if (listener.voiceIntroUrl != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            'Voice intro',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          SelectableText(
                            listener.voiceIntroUrl!,
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                        Text(
                          'Identity',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        if (!canReadIdentity)
                          Text(
                            'Missing identity:read permission.',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.textSecondary),
                          )
                        else if (state.identityStatus == ProcessStatus.loading)
                          const Padding(
                            padding: EdgeInsets.all(12),
                            child: Center(child: CircularProgressIndicator()),
                          )
                        else if (state.identity == null)
                          Text(
                            state.identityErrorMessage ??
                                'No identity verification submitted.',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.textSecondary),
                          )
                        else ...[
                          _DetailRow(
                            label: 'Status',
                            value: state.identity!.status,
                          ),
                          if (state.identity!.reviewerNote != null)
                            _DetailRow(
                              label: 'Reviewer note',
                              value: state.identity!.reviewerNote!,
                            ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              if (state.identity!.documentUrl != null)
                                _DocPreview(
                                  label: 'ID document',
                                  url: state.identity!.documentUrl!,
                                ),
                              if (state.identity!.documentBackUrl != null)
                                _DocPreview(
                                  label: 'Document back (legacy)',
                                  url: state.identity!.documentBackUrl!,
                                ),
                              _DocPreview(
                                label: 'Selfie',
                                url: state.identity!.selfieUrl,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: FilledButton.tonalIcon(
                              onPressed:
                                  isBusy || state.identity!.documentUrl == null
                                  ? null
                                  : () => IdentityDocViewer.show(
                                      context: context,
                                      selfieUrl: state.identity!.selfieUrl,
                                      documentUrl: state.identity!.documentUrl!,
                                      documentBackUrl:
                                          state.identity!.documentBackUrl,
                                      onApprove: () =>
                                          context.read<ReviewsBloc>().add(
                                            ReviewsEvent.approveRequested(
                                              listener.id,
                                            ),
                                          ),
                                      onReject: () =>
                                          _reject(context, listener.id),
                                    ),
                              icon: const Icon(Icons.compare),
                              label: const Text(
                                'Side-by-side review (zoom / shortcuts)',
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: OutlinedButton.icon(
                              onPressed: isBusy
                                  ? null
                                  : () => _decideIdentity(
                                      context,
                                      state.identity!.id,
                                    ),
                              icon: const Icon(Icons.fact_check_outlined),
                              label: const Text('Decide identity'),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: isBusy
                              ? null
                              : () => _reject(context, listener.id),
                          icon: const Icon(Icons.close),
                          label: const Text('Reject'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: isBusy
                              ? null
                              : () => context.read<ReviewsBloc>().add(
                                  ReviewsEvent.approveRequested(listener.id),
                                ),
                          icon: const Icon(Icons.check),
                          label: const Text('Approve'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _reject(BuildContext context, String listenerId) async {
    final result = await showRejectListenerDialog(context: context);
    if (result == null || !context.mounted) {
      return;
    }
    context.read<ReviewsBloc>().add(
      ReviewsEvent.rejectRequested(
        listenerId: listenerId,
        reason: result.reason,
        stepsToRefill: result.stepsToRefill,
      ),
    );
  }

  Future<void> _decideIdentity(
    BuildContext context,
    String verificationId,
  ) async {
    final result = await showIdentityDecisionDialog(context: context);
    if (result == null || !context.mounted) {
      return;
    }
    context.read<ReviewsBloc>().add(
      ReviewsEvent.identityDecideRequested(
        verificationId: verificationId,
        decision: result.decision,
        note: result.note,
      ),
    );
  }
}

class _DocPreview extends StatelessWidget {
  const _DocPreview({required this.label, required this.url});

  final String label;
  final String url;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: ColoredBox(
                color: AppColors.primarySoft.withValues(alpha: 0.35),
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: SelectableText(
                          url,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 10,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: url));
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text('URL copied')));
                }
              },
              icon: const Icon(Icons.copy, size: 14),
              label: const Text('Copy URL'),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.mono = false,
    this.copyable = false,
  });

  final String label;
  final String value;
  final bool mono;
  final bool copyable;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: TextStyle(
                fontFamily: mono ? 'monospace' : null,
                fontSize: mono ? 12 : null,
              ),
            ),
          ),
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
