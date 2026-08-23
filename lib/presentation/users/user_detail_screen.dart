import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/portal_user.dart';
import 'package:venting_portal/domain/entities/session_rating.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/users/bloc/user_detail_bloc.dart';
import 'package:venting_portal/presentation/users/bloc/user_detail_event.dart';
import 'package:venting_portal/presentation/users/bloc/user_detail_state.dart';
import 'package:venting_portal/presentation/users/widgets/user_dialogs.dart';
import 'package:venting_portal/presentation/widgets/risk_signals_strip.dart';
import 'package:venting_portal/theme/app_colors.dart';
import 'package:venting_portal/utils/app_routes.dart';

String _formatDateTime(DateTime value) {
  final local = value.toLocal();
  final y = local.year.toString().padLeft(4, '0');
  final m = local.month.toString().padLeft(2, '0');
  final d = local.day.toString().padLeft(2, '0');
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  return '$y-$m-$d $hh:$mm';
}

String _formatFavoriteCount(int count) {
  if (count == 0) {
    return 'Not favorited by any ventor yet';
  }
  if (count == 1) {
    return 'Favorited by 1 ventor';
  }
  return 'Favorited by $count ventors';
}

class UserDetailScreen extends StatelessWidget {
  const UserDetailScreen({required this.userId, super.key});

  final String userId;

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canRead = session.hasPermission(AdminPermissions.usersRead);
    final canWrite = session.hasPermission(AdminPermissions.usersWrite);

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view this user.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<UserDetailBloc>()..add(UserDetailEvent.started(userId)),
      child: _UserDetailView(canWrite: canWrite),
    );
  }
}

class _UserDetailView extends StatelessWidget {
  const _UserDetailView({required this.canWrite});

  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserDetailBloc, UserDetailState>(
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
          context.read<UserDetailBloc>().add(
            const UserDetailEvent.clearMessages(),
          );
          return;
        }
        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<UserDetailBloc>().add(
            const UserDetailEvent.clearMessages(),
          );
        }
      },
      builder: (context, state) {
        final isBusy =
            state.actionStatus == ProcessStatus.loading ||
            state.notesStatus == ProcessStatus.loading;

        return ColoredBox(
          color: AppColors.background,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton(
                      tooltip: 'Back to users',
                      onPressed: () => context.go(AppRoutes.users),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        state.dossier?.email ?? 'User dossier',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy
                          ? null
                          : () => context.read<UserDetailBloc>().add(
                              const UserDetailEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                    if (canWrite && state.dossier != null) ...[
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: isBusy ? null : () => _edit(context, state),
                        icon: const Icon(Icons.edit_outlined),
                        label: const Text('Edit'),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(child: _buildBody(context, state, isBusy)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, UserDetailState state, bool isBusy) {
    if (state.status == ProcessStatus.loading && state.dossier == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.status == ProcessStatus.error && state.dossier == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load user.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<UserDetailBloc>().add(
                const UserDetailEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final dossier = state.dossier;
    if (dossier == null) {
      return const SizedBox.shrink();
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 980;
        final overview = _OverviewColumn(
          state: state,
          canWrite: canWrite,
          isBusy: isBusy,
        );
        final side = _SideColumn(
          state: state,
          canWrite: canWrite,
          isBusy: isBusy,
        );

        if (wide) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: SingleChildScrollView(child: overview)),
              const SizedBox(width: 16),
              Expanded(flex: 2, child: SingleChildScrollView(child: side)),
            ],
          );
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [overview, const SizedBox(height: 16), side],
          ),
        );
      },
    );
  }

  Future<void> _edit(BuildContext context, UserDetailState state) async {
    final dossier = state.dossier!;
    final result = await showEditUserDialog(
      context: context,
      email: dossier.email,
      isActive: dossier.isActive,
      registrationComplete: dossier.registrationComplete,
    );
    if (result == null || !context.mounted) {
      return;
    }
    if (result.email == null &&
        result.isActive == null &&
        result.registrationComplete == null) {
      return;
    }
    context.read<UserDetailBloc>().add(
      UserDetailEvent.updateRequested(
        email: result.email,
        isActive: result.isActive,
        registrationComplete: result.registrationComplete,
      ),
    );
  }
}

class _OverviewColumn extends StatelessWidget {
  const _OverviewColumn({
    required this.state,
    required this.canWrite,
    required this.isBusy,
  });

  final UserDetailState state;
  final bool canWrite;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final dossier = state.dossier!;
    final profile = dossier.profile ?? const <String, dynamic>{};

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        RiskSignalsStrip(signals: buildDossierRiskSignals(dossier)),
        const SizedBox(height: 12),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Account', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                _DetailRow(
                  label: 'ID',
                  value: dossier.id,
                  mono: true,
                  copyable: true,
                ),
                _DetailRow(
                  label: 'Email',
                  value: dossier.email,
                  copyable: true,
                ),
                _DetailRow(
                  label: 'Role',
                  value: dossier.userRole?.label ?? dossier.role,
                ),
                _DetailRow(
                  label: 'Active',
                  value: dossier.isActive ? 'Yes' : 'No',
                ),
                _DetailRow(
                  label: 'Registration',
                  value: dossier.registrationComplete
                      ? 'Complete'
                      : 'Incomplete',
                ),
                if (dossier.suspendedUntil != null)
                  _DetailRow(
                    label: 'Suspended until',
                    value: _formatDateTime(dossier.suspendedUntil!),
                  ),
                _DetailRow(
                  label: 'Created',
                  value: _formatDateTime(dossier.createdAt),
                ),
                if (dossier.lastLoginAt != null)
                  _DetailRow(
                    label: 'Last login',
                    value: _formatDateTime(dossier.lastLoginAt!),
                  ),
                _DetailRow(label: 'Sessions', value: '${dossier.sessionCount}'),
                _DetailRow(
                  label: 'Active refresh tokens',
                  value: '${dossier.refreshTokenCount}',
                ),
                if (canWrite) ...[
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      OutlinedButton(
                        onPressed: isBusy ? null : () => _suspend(context),
                        child: const Text('Suspend'),
                      ),
                      OutlinedButton(
                        onPressed: isBusy ? null : () => _unsuspend(context),
                        child: const Text('Unsuspend'),
                      ),
                      OutlinedButton(
                        onPressed: isBusy ? null : () => _forceLogout(context),
                        child: const Text('Force logout'),
                      ),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.error,
                        ),
                        onPressed: isBusy ? null : () => _ban(context),
                        child: const Text('Ban'),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
        if (profile.isNotEmpty) ...[
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Profile',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  for (final entry in profile.entries)
                    _DetailRow(label: entry.key, value: '${entry.value}'),
                ],
              ),
            ),
          ),
        ],
        if (state.ventorDetail != null) ...[
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Ventor extras',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(
                    label: 'Gender',
                    value: state.ventorDetail!.gender,
                  ),
                  if (state.ventorDetail!.quote != null)
                    _DetailRow(
                      label: 'Quote',
                      value: state.ventorDetail!.quote!,
                    ),
                  _DetailRow(
                    label: 'Anonymous',
                    value: state.ventorDetail!.isAnonymous ? 'Yes' : 'No',
                  ),
                  _DetailRow(
                    label: 'Mood streak',
                    value: '${state.ventorDetail!.moodStreakDays} days',
                  ),
                  if (state.ventorDetail!.lastMoodCheckinDate != null)
                    _DetailRow(
                      label: 'Last mood check-in',
                      value: state.ventorDetail!.lastMoodCheckinDate!,
                    ),
                ],
              ),
            ),
          ),
        ],
        if (state.listenerDetail != null) ...[
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Listener extras',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(
                    label: 'Full name',
                    value: state.listenerDetail!.fullName,
                  ),
                  _DetailRow(
                    label: 'Profile status',
                    value:
                        state.listenerDetail!.status?.label ??
                        state.listenerDetail!.profileStatus,
                  ),
                  _DetailRow(
                    label: 'Verified',
                    value: state.listenerDetail!.isVerified ? 'Yes' : 'No',
                  ),
                  _DetailRow(
                    label: 'Online',
                    value: state.listenerDetail!.isOnline ? 'Yes' : 'No',
                  ),
                  _DetailRow(
                    label: 'Sessions',
                    value: '${state.listenerDetail!.sessionCount}',
                  ),
                  _DetailRow(
                    label: 'Ventor favorites',
                    value: _formatFavoriteCount(
                      state.listenerDetail!.favoriteCount,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _ListenerRateReviewsCard(
            state: state,
            canWrite: canWrite,
            isBusy: isBusy,
          ),
        ],
      ],
    );
  }

  Future<void> _suspend(BuildContext context) async {
    final result = await showSuspendUserDialog(context: context);
    if (result == null || !context.mounted) {
      return;
    }
    context.read<UserDetailBloc>().add(
      UserDetailEvent.suspendRequested(
        reason: result.reason,
        suspendedUntil: result.suspendedUntil,
      ),
    );
  }

  Future<void> _unsuspend(BuildContext context) async {
    final reason = await showUnsuspendUserDialog(context: context);
    if (reason == null || !context.mounted) {
      return;
    }
    context.read<UserDetailBloc>().add(
      UserDetailEvent.unsuspendRequested(reason: reason),
    );
  }

  Future<void> _ban(BuildContext context) async {
    final reason = await showBanUserDialog(context: context);
    if (reason == null || !context.mounted) {
      return;
    }
    context.read<UserDetailBloc>().add(
      UserDetailEvent.banRequested(reason: reason),
    );
  }

  Future<void> _forceLogout(BuildContext context) async {
    final reason = await showForceLogoutDialog(context: context);
    if (reason == null || !context.mounted) {
      return;
    }
    context.read<UserDetailBloc>().add(
      UserDetailEvent.forceLogoutRequested(reason: reason),
    );
  }
}

class _ListenerRateReviewsCard extends StatelessWidget {
  const _ListenerRateReviewsCard({
    required this.state,
    required this.canWrite,
    required this.isBusy,
  });

  final UserDetailState state;
  final bool canWrite;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final listener = state.listenerDetail!;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Rate & reviews',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                if (canWrite)
                  TextButton.icon(
                    onPressed: isBusy
                        ? null
                        : () => _editMetrics(context, listener),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Edit rate & rating'),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            _DetailRow(
              label: 'Rate',
              value: '\$${listener.ratePerMinute.toStringAsFixed(2)}/min',
            ),
            _DetailRow(
              label: 'Average rating',
              value: listener.rating.toStringAsFixed(1),
            ),
            _DetailRow(label: 'Review count', value: '${listener.ratingCount}'),
            const SizedBox(height: 16),
            Text(
              'Ventor reviews',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            if (state.listenerRatingsStatus == ProcessStatus.loading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (state.listenerRatings.isEmpty)
              Text(
                'No ventor reviews yet.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              )
            else
              for (final rating in state.listenerRatings)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${rating.stars}★ · ${_formatDateTime(rating.createdAt)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              if (canWrite)
                                IconButton(
                                  tooltip: 'Edit review',
                                  onPressed: isBusy
                                      ? null
                                      : () => _editReview(context, rating),
                                  icon: const Icon(Icons.edit_outlined),
                                ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          SelectableText(
                            rating.review?.trim().isNotEmpty == true
                                ? rating.review!
                                : 'No review text',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color:
                                      rating.review?.trim().isNotEmpty == true
                                      ? null
                                      : AppColors.textSecondary,
                                ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Session ${rating.sessionId}',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                  fontFamily: 'monospace',
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Future<void> _editMetrics(
    BuildContext context,
    ListenerDetail listener,
  ) async {
    final result = await showEditListenerMetricsDialog(
      context: context,
      ratePerMinute: listener.ratePerMinute,
      rating: listener.rating,
      ratingCount: listener.ratingCount,
    );
    if (result == null || !context.mounted) {
      return;
    }
    context.read<UserDetailBloc>().add(
      UserDetailEvent.updateListenerMetricsRequested(
        ratePerMinute: result.ratePerMinute,
        rating: result.rating,
        ratingCount: result.ratingCount,
      ),
    );
  }

  Future<void> _editReview(BuildContext context, SessionRating rating) async {
    final result = await showEditSessionRatingDialog(
      context: context,
      stars: rating.stars,
      review: rating.review,
    );
    if (result == null || !context.mounted) {
      return;
    }
    context.read<UserDetailBloc>().add(
      UserDetailEvent.updateSessionRatingRequested(
        ratingId: rating.id,
        stars: result.stars,
        review: result.review,
        clearReview: result.clearReview,
      ),
    );
  }
}

class _SideColumn extends StatelessWidget {
  const _SideColumn({
    required this.state,
    required this.canWrite,
    required this.isBusy,
  });

  final UserDetailState state;
  final bool canWrite;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Internal notes',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    if (canWrite)
                      IconButton(
                        tooltip: 'Add note',
                        onPressed: isBusy ? null : () => _addNote(context),
                        icon: const Icon(Icons.add),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                if (state.notesStatus == ProcessStatus.loading &&
                    state.notes.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state.notes.isEmpty)
                  Text(
                    'No notes yet.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  )
                else
                  for (final note in state.notes)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.border),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(note.body),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      _formatDateTime(note.updatedAt),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: AppColors.textSecondary,
                                          ),
                                    ),
                                  ),
                                  if (canWrite)
                                    TextButton(
                                      onPressed: isBusy
                                          ? null
                                          : () => _editNote(
                                              context,
                                              note.id,
                                              note.body,
                                            ),
                                      child: const Text('Edit'),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Moderation history',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                if (state.dossier!.moderationActions.isEmpty)
                  Text(
                    'No moderation actions.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  )
                else
                  for (final action in state.dossier!.moderationActions)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            action.action.toUpperCase(),
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(action.reason),
                          Text(
                            _formatDateTime(action.createdAt),
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _addNote(BuildContext context) async {
    final body = await showNoteDialog(context: context);
    if (body == null || !context.mounted) {
      return;
    }
    context.read<UserDetailBloc>().add(UserDetailEvent.addNoteRequested(body));
  }

  Future<void> _editNote(
    BuildContext context,
    String noteId,
    String initialBody,
  ) async {
    final body = await showNoteDialog(
      context: context,
      initialBody: initialBody,
      title: 'Edit note',
    );
    if (body == null || !context.mounted) {
      return;
    }
    context.read<UserDetailBloc>().add(
      UserDetailEvent.updateNoteRequested(noteId: noteId, body: body),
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
            width: 150,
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
