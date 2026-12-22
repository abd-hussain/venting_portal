import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/entities/booking_session.dart';
import 'package:venting_portal/domain/entities/portal_user.dart';
import 'package:venting_portal/domain/enums/admin_permissions.dart';
import 'package:venting_portal/domain/enums/process_status.dart';
import 'package:venting_portal/domain/enums/session_enums.dart';
import 'package:venting_portal/domain/services/session_service.dart';
import 'package:venting_portal/presentation/sessions/bloc/sessions_bloc.dart';
import 'package:venting_portal/presentation/sessions/bloc/sessions_event.dart';
import 'package:venting_portal/presentation/sessions/bloc/sessions_state.dart';
import 'package:venting_portal/presentation/sessions/widgets/session_dialogs.dart';
import 'package:venting_portal/presentation/widgets/role_empty_state.dart';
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

String _money(double? value, {String? currency}) {
  if (value == null) {
    return '—';
  }
  final code = (currency == null || currency.isEmpty) ? '' : ' $currency';
  return '\$${value.toStringAsFixed(2)}$code';
}

String _shortId(String id) {
  if (id.length <= 12) {
    return id;
  }
  return '${id.substring(0, 8)}…';
}

class SessionsScreen extends StatelessWidget {
  const SessionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final session = diContainer<SessionService>();
    final canRead = session.hasAnyPermission([
      AdminPermissions.usersRead,
      AdminPermissions.sessionsWrite,
    ]);
    final canWrite = session.hasPermission(AdminPermissions.sessionsWrite);

    if (!canRead) {
      return const Center(
        child: Text('You do not have permission to view sessions.'),
      );
    }

    return BlocProvider(
      create: (_) =>
          diContainer<SessionsBloc>()..add(const SessionsEvent.started()),
      child: _SessionsView(canWrite: canWrite),
    );
  }
}

class _SessionsView extends StatelessWidget {
  const _SessionsView({required this.canWrite});

  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SessionsBloc, SessionsState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.actionErrorMessage != current.actionErrorMessage ||
          (previous.selectedSession == null && current.selectedSession != null),
      listener: (context, state) async {
        if (state.actionErrorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.actionErrorMessage!),
              backgroundColor: AppColors.error,
            ),
          );
          context.read<SessionsBloc>().add(const SessionsEvent.clearMessages());
          return;
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          context.read<SessionsBloc>().add(const SessionsEvent.clearMessages());
        }

        if (state.selectedSession != null) {
          await showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            backgroundColor: AppColors.surface,
            builder: (sheetContext) {
              return BlocProvider.value(
                value: context.read<SessionsBloc>(),
                child: _SessionDetailSheet(canWrite: canWrite),
              );
            },
          );
          if (context.mounted) {
            context.read<SessionsBloc>().add(
              const SessionsEvent.clearSelectedSession(),
            );
          }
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
                        'Inspect bookings, debug requests, cancel, and refund.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Refresh',
                      onPressed: isBusy
                          ? null
                          : () => context.read<SessionsBloc>().add(
                              const SessionsEvent.refreshRequested(),
                            ),
                      icon: const Icon(Icons.refresh),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(value: 0, label: Text('Sessions')),
                      ButtonSegment(value: 1, label: Text('Requests')),
                    ],
                    selected: {state.tabIndex},
                    onSelectionChanged: (values) {
                      context.read<SessionsBloc>().add(
                        SessionsEvent.tabChanged(values.first),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: state.tabIndex == 0
                      ? _SessionsQueue(state: state, isBusy: isBusy)
                      : _RequestsQueue(state: state, isBusy: isBusy),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SessionsQueue extends StatelessWidget {
  const _SessionsQueue({required this.state, required this.isBusy});

  final SessionsState state;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final totalPages = (state.total / state.pageSize).ceil().clamp(1, 9999);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            FilterChip(
              label: const Text('All'),
              selected: state.statusFilter == null,
              onSelected: (_) => context.read<SessionsBloc>().add(
                const SessionsEvent.statusFilterChanged(null),
              ),
            ),
            for (final status in BookingSessionStatus.values)
              FilterChip(
                label: Text(status.label),
                selected: state.statusFilter == status,
                onSelected: (_) => context.read<SessionsBloc>().add(
                  SessionsEvent.statusFilterChanged(status),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        _SessionIdFilters(isBusy: isBusy),
        const SizedBox(height: 16),
        Expanded(child: _buildTable(context)),
        const SizedBox(height: 12),
        Row(
          children: [
            Text(
              '${state.total} total · page ${state.page} of $totalPages',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            const Spacer(),
            IconButton(
              onPressed: state.page > 1
                  ? () => context.read<SessionsBloc>().add(
                      SessionsEvent.pageChanged(state.page - 1),
                    )
                  : null,
              icon: const Icon(Icons.chevron_left),
            ),
            IconButton(
              onPressed: state.page < totalPages
                  ? () => context.read<SessionsBloc>().add(
                      SessionsEvent.pageChanged(state.page + 1),
                    )
                  : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable(BuildContext context) {
    if (state.status == ProcessStatus.loading && state.sessions.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == ProcessStatus.error && state.sessions.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.errorMessage ?? 'Failed to load sessions.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<SessionsBloc>().add(
                const SessionsEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.sessions.isEmpty) {
      return const RoleEmptyState(
        module: 'sessions',
        message: 'No sessions found.',
        icon: Icons.event_busy_outlined,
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
                  DataColumn(label: Text('Created')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Ventor')),
                  DataColumn(label: Text('Listener')),
                  DataColumn(label: Text('Duration')),
                  DataColumn(label: Text('Paid')),
                  DataColumn(label: Text('Actions')),
                ],
                rows: [
                  for (final session in state.sessions)
                    DataRow(
                      cells: [
                        DataCell(Text(_formatDateTime(session.createdAt))),
                        DataCell(_SessionStatusChip(status: session.status)),
                        DataCell(
                          SelectableText(
                            _shortId(session.ventorId),
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ),
                        DataCell(
                          SelectableText(
                            _shortId(session.listenerId),
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ),
                        DataCell(Text('${session.durationMinutes}m')),
                        DataCell(
                          Text(
                            _money(
                              session.amountPaid,
                              currency: session.currency,
                            ),
                          ),
                        ),
                        DataCell(
                          IconButton(
                            tooltip: 'Open',
                            onPressed: isBusy
                                ? null
                                : () => context.read<SessionsBloc>().add(
                                    SessionsEvent.openSessionRequested(
                                      session.id,
                                    ),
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

class _SessionIdFilters extends StatefulWidget {
  const _SessionIdFilters({required this.isBusy});

  final bool isBusy;

  @override
  State<_SessionIdFilters> createState() => _SessionIdFiltersState();
}

class _SessionIdFiltersState extends State<_SessionIdFilters> {
  late final TextEditingController _ventorController;
  late final TextEditingController _listenerController;

  @override
  void initState() {
    super.initState();
    final state = context.read<SessionsBloc>().state;
    _ventorController = TextEditingController(text: state.ventorIdInput);
    _listenerController = TextEditingController(text: state.listenerIdInput);
  }

  @override
  void dispose() {
    _ventorController.dispose();
    _listenerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _ventorController,
            decoration: const InputDecoration(
              labelText: 'Ventor ID',
              isDense: true,
            ),
            onChanged: (value) => context.read<SessionsBloc>().add(
              SessionsEvent.ventorIdChanged(value),
            ),
            onSubmitted: (_) => context.read<SessionsBloc>().add(
              const SessionsEvent.applyFiltersRequested(),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: _listenerController,
            decoration: const InputDecoration(
              labelText: 'Listener ID',
              isDense: true,
            ),
            onChanged: (value) => context.read<SessionsBloc>().add(
              SessionsEvent.listenerIdChanged(value),
            ),
            onSubmitted: (_) => context.read<SessionsBloc>().add(
              const SessionsEvent.applyFiltersRequested(),
            ),
          ),
        ),
        const SizedBox(width: 12),
        FilledButton(
          onPressed: widget.isBusy
              ? null
              : () => context.read<SessionsBloc>().add(
                  const SessionsEvent.applyFiltersRequested(),
                ),
          child: const Text('Apply'),
        ),
      ],
    );
  }
}

class _RequestsQueue extends StatelessWidget {
  const _RequestsQueue({required this.state, required this.isBusy});

  final SessionsState state;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final totalPages = (state.requestsTotal / state.requestsPageSize)
        .ceil()
        .clamp(1, 9999);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilterChip(
              label: const Text('All'),
              selected: state.requestStatusFilter == null,
              onSelected: (_) => context.read<SessionsBloc>().add(
                const SessionsEvent.requestStatusFilterChanged(null),
              ),
            ),
            for (final status in BookingSessionRequestStatus.values)
              FilterChip(
                label: Text(status.label),
                selected: state.requestStatusFilter == status,
                onSelected: (_) => context.read<SessionsBloc>().add(
                  SessionsEvent.requestStatusFilterChanged(status),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(child: _buildTable(context)),
        const SizedBox(height: 12),
        Row(
          children: [
            Text(
              '${state.requestsTotal} total · page ${state.requestsPage} of $totalPages',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
            const Spacer(),
            IconButton(
              onPressed: state.requestsPage > 1
                  ? () => context.read<SessionsBloc>().add(
                      SessionsEvent.requestsPageChanged(state.requestsPage - 1),
                    )
                  : null,
              icon: const Icon(Icons.chevron_left),
            ),
            IconButton(
              onPressed: state.requestsPage < totalPages
                  ? () => context.read<SessionsBloc>().add(
                      SessionsEvent.requestsPageChanged(state.requestsPage + 1),
                    )
                  : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTable(BuildContext context) {
    if (state.requestsStatus == ProcessStatus.loading &&
        state.requests.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.requestsStatus == ProcessStatus.error && state.requests.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.requestsErrorMessage ?? 'Failed to load requests.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.read<SessionsBloc>().add(
                const SessionsEvent.refreshRequested(),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.requests.isEmpty) {
      return Center(
        child: Text(
          'No session requests found.',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
        ),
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
                  DataColumn(label: Text('Created')),
                  DataColumn(label: Text('Status')),
                  DataColumn(label: Text('Ventor')),
                  DataColumn(label: Text('Listener')),
                  DataColumn(label: Text('Quoted')),
                  DataColumn(label: Text('Mode')),
                  DataColumn(label: Text('Expires')),
                ],
                rows: [
                  for (final request in state.requests)
                    DataRow(
                      cells: [
                        DataCell(Text(_formatDateTime(request.createdAt))),
                        DataCell(_RequestStatusChip(status: request.status)),
                        DataCell(
                          SelectableText(
                            _shortId(request.ventorId),
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ),
                        DataCell(
                          SelectableText(
                            request.listenerId == null
                                ? '—'
                                : _shortId(request.listenerId!),
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                            ),
                          ),
                        ),
                        DataCell(Text(_money(request.quotedAmount))),
                        DataCell(
                          Text(
                            request.timeMode == null
                                ? '${request.durationMinutes}m'
                                : '${SessionTimeMode.fromApi(request.timeMode)?.label ?? request.timeMode} · ${request.durationMinutes}m',
                          ),
                        ),
                        DataCell(
                          Text(
                            request.expiresAt == null
                                ? '—'
                                : _formatDateTime(request.expiresAt!),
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

class _SessionDetailSheet extends StatelessWidget {
  const _SessionDetailSheet({required this.canWrite});

  final bool canWrite;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SessionsBloc, SessionsState>(
      builder: (context, state) {
        final session = state.selectedSession;
        if (session == null) {
          return const SizedBox.shrink();
        }

        final isBusy = state.actionStatus == ProcessStatus.loading;
        final canCancel =
            canWrite &&
            (session.status == BookingSessionStatus.upcoming.apiValue ||
                session.status == BookingSessionStatus.live.apiValue);
        final paid = session.payment?.amountPaid ?? session.amountPaid ?? 0;
        final refunded = session.payment?.refundedAmount ?? 0;
        final canRefund = canWrite && paid > 0 && refunded < paid;
        final currency = session.payment?.currency ?? session.currency;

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
                maxHeight: MediaQuery.sizeOf(context).height * 0.88,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Session detail',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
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
                        _SessionOverviewHeader(
                          session: session,
                          paid: paid,
                          currency: currency,
                        ),
                        const SizedBox(height: 16),
                        _SessionParticipantsRow(
                          session: session,
                          ventor: state.sessionVentor,
                          listener: state.sessionListener,
                          loading:
                              state.participantsStatus == ProcessStatus.loading,
                        ),
                        const SizedBox(height: 16),
                        _SessionDetailSection(
                          title: 'Identifiers',
                          child: Column(
                            children: [
                              _DetailRow(
                                label: 'Session ID',
                                value: session.id,
                                mono: true,
                                copyable: true,
                              ),
                              if (session.requestId != null)
                                _DetailRow(
                                  label: 'Request ID',
                                  value: session.requestId!,
                                  mono: true,
                                  copyable: true,
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        _SessionDetailSection(
                          title: 'Schedule',
                          child: Column(
                            children: [
                              _DetailRow(
                                label: 'Booked duration',
                                value: '${session.durationMinutes} min',
                              ),
                              if (session.actualDurationSeconds != null)
                                _DetailRow(
                                  label: 'Actual duration',
                                  value:
                                      '${(session.actualDurationSeconds! / 60).toStringAsFixed(1)} min',
                                ),
                              _DetailRow(
                                label: 'Created',
                                value: _formatDateTime(session.createdAt),
                              ),
                              if (session.scheduledAt != null)
                                _DetailRow(
                                  label: 'Scheduled',
                                  value: _formatDateTime(session.scheduledAt!),
                                ),
                              if (session.startedAt != null)
                                _DetailRow(
                                  label: 'Started',
                                  value: _formatDateTime(session.startedAt!),
                                ),
                              if (session.endedAt != null)
                                _DetailRow(
                                  label: 'Ended',
                                  value: _formatDateTime(session.endedAt!),
                                ),
                              if (session.cancelledAt != null)
                                _DetailRow(
                                  label: 'Cancelled',
                                  value: _formatDateTime(session.cancelledAt!),
                                ),
                              if (session.endedBy != null)
                                _DetailRow(
                                  label: 'Ended by',
                                  value: session.endedBy!,
                                ),
                              if (session.callChannelId != null)
                                _DetailRow(
                                  label: 'Call channel',
                                  value: session.callChannelId!,
                                  mono: true,
                                  copyable: true,
                                ),
                              if (session.cancelReason != null &&
                                  session.cancelReason!.isNotEmpty)
                                _DetailRow(
                                  label: 'Cancel reason',
                                  value: session.cancelReason!,
                                ),
                            ],
                          ),
                        ),
                        if (_hasSessionContext(session)) ...[
                          const SizedBox(height: 12),
                          _SessionDetailSection(
                            title: 'Session context',
                            child: Column(
                              children: [
                                if (session.message != null &&
                                    session.message!.isNotEmpty)
                                  _DetailRow(
                                    label: 'Message',
                                    value: session.message!,
                                  ),
                                if (session.chosenReason != null &&
                                    session.chosenReason!.isNotEmpty)
                                  _DetailRow(
                                    label: 'Chosen reason',
                                    value: session.chosenReason!,
                                  ),
                                if (session.tags != null &&
                                    session.tags!.isNotEmpty)
                                  _DetailRow(
                                    label: 'Tags',
                                    value: session.tags!.join(', '),
                                  ),
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 12),
                        _SessionDetailSection(
                          title: 'Call settings',
                          child: Column(
                            children: [
                              if (session.timeMode != null)
                                _DetailRow(
                                  label: 'Time mode',
                                  value:
                                      SessionTimeMode.fromApi(
                                        session.timeMode,
                                      )?.label ??
                                      session.timeMode!,
                                ),
                              if (session.callMode != null)
                                _DetailRow(
                                  label: 'Call mode',
                                  value:
                                      SessionCallMode.fromApi(
                                        session.callMode,
                                      )?.label ??
                                      session.callMode!,
                                ),
                              if (session.speechLanguage != null)
                                _DetailRow(
                                  label: 'Language',
                                  value: session.speechLanguage!,
                                ),
                              if (session.voiceChangeEnabled != null)
                                _DetailRow(
                                  label: 'Voice change',
                                  value: session.voiceChangeEnabled!
                                      ? 'Yes'
                                      : 'No',
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        _SessionDetailSection(
                          title: 'Payment',
                          child: session.payment == null
                              ? _DetailRow(
                                  label: 'Paid',
                                  value: _money(
                                    session.amountPaid,
                                    currency: session.currency,
                                  ),
                                )
                              : Column(
                                  children: [
                                    _DetailRow(
                                      label: 'Status',
                                      value: session.payment!.status,
                                    ),
                                    _DetailRow(
                                      label: 'Session price',
                                      value: _money(
                                        session.payment!.sessionPrice,
                                        currency: session.payment!.currency,
                                      ),
                                    ),
                                    _DetailRow(
                                      label: 'Voice fee',
                                      value: _money(
                                        session.payment!.voiceChangeFee,
                                        currency: session.payment!.currency,
                                      ),
                                    ),
                                    _DetailRow(
                                      label: 'Discount',
                                      value: _money(
                                        session.payment!.discountAmount,
                                        currency: session.payment!.currency,
                                      ),
                                    ),
                                    _DetailRow(
                                      label: 'Tip',
                                      value: _money(
                                        session.payment!.tipAmount,
                                        currency: session.payment!.currency,
                                      ),
                                    ),
                                    _DetailRow(
                                      label: 'Paid',
                                      value: _money(
                                        session.payment!.amountPaid,
                                        currency: session.payment!.currency,
                                      ),
                                    ),
                                    _DetailRow(
                                      label: 'Refunded',
                                      value: _money(
                                        session.payment!.refundedAmount,
                                        currency: session.payment!.currency,
                                      ),
                                    ),
                                    if (session.payment!.provider != null)
                                      _DetailRow(
                                        label: 'Provider',
                                        value: session.payment!.provider!,
                                      ),
                                    if (session.payment!.providerPaymentId !=
                                        null)
                                      _DetailRow(
                                        label: 'Provider payment',
                                        value:
                                            session.payment!.providerPaymentId!,
                                        mono: true,
                                        copyable: true,
                                      ),
                                  ],
                                ),
                        ),
                        if (session.rating != null) ...[
                          const SizedBox(height: 12),
                          _SessionDetailSection(
                            title: 'Ventor rating',
                            subtitle:
                                'Review left by the ventor after the call',
                            child: Column(
                              children: [
                                _DetailRow(
                                  label: 'Stars',
                                  value: '${session.rating!.stars}/5',
                                ),
                                if (session.rating!.review != null &&
                                    session.rating!.review!.isNotEmpty)
                                  _DetailRow(
                                    label: 'Review',
                                    value: session.rating!.review!,
                                  ),
                                if (session.rating!.tipAmount != null)
                                  _DetailRow(
                                    label: 'Tip',
                                    value: _money(session.rating!.tipAmount),
                                  ),
                                _DetailRow(
                                  label: 'Submitted',
                                  value: _formatDateTime(
                                    session.rating!.createdAt,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        if (session.listenerFeedback != null) ...[
                          const SizedBox(height: 12),
                          _SessionDetailSection(
                            title: 'Listener feedback',
                            subtitle:
                                'Feedback left by the listener after the call',
                            child: Column(
                              children: [
                                _DetailRow(
                                  label: 'Stars',
                                  value: '${session.listenerFeedback!.stars}/5',
                                ),
                                _DetailRow(
                                  label: 'Felt heard',
                                  value: session.listenerFeedback!.feltHeard
                                      ? 'Yes'
                                      : 'No',
                                ),
                                _DetailRow(
                                  label: 'Talk again',
                                  value: session.listenerFeedback!.talkAgain
                                      ? 'Yes'
                                      : 'No',
                                ),
                                _DetailRow(
                                  label: 'Submitted',
                                  value: _formatDateTime(
                                    session.listenerFeedback!.createdAt,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        if (state.timeline != null) ...[
                          const SizedBox(height: 12),
                          _SessionDetailSection(
                            title: 'Timeline',
                            child: state.timeline!.items.isEmpty
                                ? Text(
                                    'No timeline events.',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppColors.textSecondary,
                                        ),
                                  )
                                : Column(
                                    children: [
                                      for (final event in state.timeline!.items)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            bottom: 6,
                                          ),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width: 140,
                                                child: Text(
                                                  _formatDateTime(event.at),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodySmall
                                                      ?.copyWith(
                                                        color: AppColors
                                                            .textSecondary,
                                                      ),
                                                ),
                                              ),
                                              Expanded(child: Text(event.key)),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (canCancel || canRefund) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        if (canCancel)
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: isBusy
                                  ? null
                                  : () => _cancel(context, session.id),
                              icon: const Icon(Icons.cancel_outlined),
                              label: const Text('Cancel'),
                            ),
                          ),
                        if (canCancel && canRefund) const SizedBox(width: 12),
                        if (canRefund)
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: isBusy
                                  ? null
                                  : () => _refund(
                                      context,
                                      session: session,
                                      paid: paid,
                                      refunded: refunded,
                                    ),
                              icon: const Icon(Icons.replay),
                              label: const Text('Refund'),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  bool _hasSessionContext(BookingSession session) {
    return (session.message != null && session.message!.isNotEmpty) ||
        (session.chosenReason != null && session.chosenReason!.isNotEmpty) ||
        (session.tags != null && session.tags!.isNotEmpty);
  }

  Future<void> _cancel(BuildContext context, String sessionId) async {
    final reason = await showCancelSessionDialog(context: context);
    if (reason == null || !context.mounted) {
      return;
    }
    context.read<SessionsBloc>().add(
      SessionsEvent.cancelRequested(
        sessionId: sessionId,
        reason: reason.isEmpty ? null : reason,
      ),
    );
  }

  Future<void> _refund(
    BuildContext context, {
    required BookingSession session,
    required double paid,
    required double refunded,
  }) async {
    final amount = await showRefundSessionDialog(
      context: context,
      preview: RefundPreview(
        amountPaid: paid,
        alreadyRefunded: refunded,
        refundable: (paid - refunded).clamp(0, paid),
        currency: session.payment?.currency ?? session.currency ?? 'USD',
        ventorId: session.ventorId,
        listenerId: session.listenerId,
      ),
    );
    if (amount == null || amount < 0 || !context.mounted) {
      return;
    }
    // Dialog uses 0 as sentinel for full refund (null amount to API).
    context.read<SessionsBloc>().add(
      SessionsEvent.refundRequested(
        sessionId: session.id,
        amount: amount == 0 ? null : amount,
      ),
    );
  }
}

class _SessionOverviewHeader extends StatelessWidget {
  const _SessionOverviewHeader({
    required this.session,
    required this.paid,
    this.currency,
  });

  final BookingSession session;
  final double paid;
  final String? currency;

  @override
  Widget build(BuildContext context) {
    final modeParts = <String>[
      if (session.timeMode != null)
        SessionTimeMode.fromApi(session.timeMode)?.label ?? session.timeMode!,
      if (session.callMode != null)
        SessionCallMode.fromApi(session.callMode)?.label ?? session.callMode!,
      '${session.durationMinutes} min',
    ];

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primarySoft.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                _SessionStatusChip(status: session.status),
                Text(
                  _formatDateTime(session.createdAt),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 16,
              runSpacing: 8,
              children: [
                _OverviewMetric(
                  label: 'Paid',
                  value: _money(paid, currency: currency),
                ),
                if (session.actualDurationSeconds != null)
                  _OverviewMetric(
                    label: 'Actual',
                    value:
                        '${(session.actualDurationSeconds! / 60).toStringAsFixed(1)} min',
                  ),
                _OverviewMetric(label: 'Mode', value: modeParts.join(' · ')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewMetric extends StatelessWidget {
  const _OverviewMetric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _SessionParticipantsRow extends StatelessWidget {
  const _SessionParticipantsRow({
    required this.session,
    required this.ventor,
    required this.listener,
    required this.loading,
  });

  final BookingSession session;
  final VentorDetail? ventor;
  final ListenerDetail? listener;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked = constraints.maxWidth < 640;

        final ventorCard = _ParticipantCard(
          role: 'Ventor',
          userId: session.ventorId,
          displayName: ventor?.nickname,
          email: ventor?.email,
          avatarUrl: ventor?.avatarUrl,
          loading: loading,
          subtitle: ventor == null
              ? null
              : '${ventor!.pointsBalance} pts · ${ventor!.completedSessionsCount} sessions',
          trailing: ventor == null
              ? null
              : ventor!.isActive
              ? null
              : 'Inactive',
        );

        final listenerCard = _ParticipantCard(
          role: 'Listener',
          userId: session.listenerId,
          displayName: listener?.fullName,
          email: listener?.email,
          avatarUrl: listener?.avatarUrl,
          loading: loading,
          subtitle: listener == null
              ? null
              : '${listener!.rating.toStringAsFixed(1)} ★ · ${listener!.sessionCount} sessions · \$${listener!.ratePerMinute.toStringAsFixed(2)}/min',
          trailing: listener?.status?.label,
        );

        if (stacked) {
          return Column(
            children: [ventorCard, const SizedBox(height: 12), listenerCard],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: ventorCard),
            const SizedBox(width: 12),
            Expanded(child: listenerCard),
          ],
        );
      },
    );
  }
}

class _ParticipantCard extends StatelessWidget {
  const _ParticipantCard({
    required this.role,
    required this.userId,
    this.displayName,
    this.email,
    this.avatarUrl,
    this.subtitle,
    this.trailing,
    this.loading = false,
  });

  final String role;
  final String userId;
  final String? displayName;
  final String? email;
  final String? avatarUrl;
  final String? subtitle;
  final String? trailing;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final label = displayName ?? email ?? role;
    final initials = label.isEmpty ? '?' : label[0].toUpperCase();

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.primarySoft,
                  backgroundImage: avatarUrl != null && avatarUrl!.isNotEmpty
                      ? NetworkImage(avatarUrl!)
                      : null,
                  child: avatarUrl == null || avatarUrl!.isEmpty
                      ? Text(
                          initials,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        role,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(color: AppColors.textSecondary),
                      ),
                      if (loading && displayName == null && email == null)
                        const Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: LinearProgressIndicator(),
                        )
                      else ...[
                        Text(
                          displayName ?? 'Unknown $role',
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        if (email != null)
                          SelectableText(
                            email!,
                            style: Theme.of(context).textTheme.bodySmall,
                          )
                        else
                          SelectableText(
                            userId,
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 11,
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
                if (trailing != null)
                  Chip(
                    label: Text(trailing!),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 10),
              Text(
                subtitle!,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ],
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  context.push(AppRoutes.userDetailPath(userId));
                },
                icon: const Icon(Icons.open_in_new, size: 16),
                label: const Text('Open dossier'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SessionDetailSection extends StatelessWidget {
  const _SessionDetailSection({
    required this.title,
    required this.child,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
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
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle!,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              ),
            ],
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    this.value,
    this.mono = false,
    this.copyable = false,
  });

  final String label;
  final String? value;
  final bool mono;
  final bool copyable;

  @override
  Widget build(BuildContext context) {
    final text = value;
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
              text ?? '—',
              style: TextStyle(
                fontFamily: mono ? 'monospace' : null,
                fontSize: mono ? 12 : null,
              ),
            ),
          ),
          if (copyable && text != null && text.isNotEmpty)
            IconButton(
              tooltip: 'Copy',
              visualDensity: VisualDensity.compact,
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: text));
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

class _SessionStatusChip extends StatelessWidget {
  const _SessionStatusChip({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final parsed = BookingSessionStatus.fromApi(status);
    final label = parsed?.label ?? status;
    final color = switch (parsed) {
      BookingSessionStatus.live => AppColors.success,
      BookingSessionStatus.completed => AppColors.primary,
      BookingSessionStatus.cancelled => AppColors.error,
      BookingSessionStatus.missed => AppColors.primaryDark,
      BookingSessionStatus.upcoming || null => AppColors.textSecondary,
    };

    return Chip(
      label: Text(label),
      visualDensity: VisualDensity.compact,
      side: BorderSide(color: color.withValues(alpha: 0.4)),
      backgroundColor: color.withValues(alpha: 0.12),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.w600),
    );
  }
}

class _RequestStatusChip extends StatelessWidget {
  const _RequestStatusChip({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final parsed = BookingSessionRequestStatus.fromApi(status);
    final label = parsed?.label ?? status;
    final color = switch (parsed) {
      BookingSessionRequestStatus.pending => AppColors.primaryDark,
      BookingSessionRequestStatus.accepted => AppColors.success,
      BookingSessionRequestStatus.declined ||
      BookingSessionRequestStatus.cancelled => AppColors.error,
      BookingSessionRequestStatus.expired || null => AppColors.textSecondary,
    };

    return Chip(
      label: Text(label),
      visualDensity: VisualDensity.compact,
      side: BorderSide(color: color.withValues(alpha: 0.4)),
      backgroundColor: color.withValues(alpha: 0.12),
      labelStyle: TextStyle(color: color, fontWeight: FontWeight.w600),
    );
  }
}
